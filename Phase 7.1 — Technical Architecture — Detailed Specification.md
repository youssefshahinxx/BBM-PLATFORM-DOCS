# Phase 7.1 — Technical Architecture — Detailed Specification

**Status:** DEFINITIVE
**Date:** December 5, 2026
**Audience:** Engineering, Architecture, DevOps, Security, Product
**Companion Documents:** `Phase 7 — Technology Stack — Detailed Specification` (v2), `Reasons & Decisions`
**Depends On:** Phase 1, Phase 2, Phase 2.1, Phase 3, Phase 3.1, Phase 3.3, Phase 4, Phase 4.1, Phase 5, Phase 5.1, Phase 6, Phase 6.1, Phase 7, Phase 8
**Next Phase:** Phase 7.2 — Technical Implementation Roadmap
**Followed By:** Phase 7.3 — Repository & Infrastructure Setup

> **v2 alignment note (December 20, 2026):** This architecture document predates the PP-Integrated, Virtual Items Policy Edition. Architectural principles (server authority, modular monolith, one canonical database, RLS, integer-piaster append-only ledger, idempotency, provider abstraction) remain current, but every financial/domain example below that mentions **referral functions/roles/tables, five logical ledgers, `prepaid_accounts`, the EGP 20,000 cap, old chat-gift/donation fee percentages, or MVP withdrawal** is **superseded by Phase 3 v2 and Phase 5.1 v2**. Required replacements include: six logical ledgers (User Reward, Merchant, Platform + Payment Clearing, Tax, PP, Payout Balance); PP three-class/lot accounting and Payout Balance origin-lot ledger; pair Promo Window state; gift/donation conversion at the default 50% all-in commission with 72h escrow / 7-day donation decline and Stage-2-only Payout withdrawal; no referral role, function, table, or event; Purchased PP (`PURCHASED_PP`) and virtual card POS as Stage-2 licensing-gated features. Where conflicts remain, **Phase 3 v2 and Phase 5.1 v2 prevail**; rebuild the financial schema/functions from Phase 5.1 v2 before implementation.

---

# 1. Purpose

Phase 7 locked **which** technologies Aura uses. **Phase 7.1 defines how they are assembled into Aura's actual production-grade technical architecture** — modules, layers, data model, auth model, API contracts, server authority, financial engine, transaction boundaries, concurrency, realtime, notifications, AI, provider adapters, observability, security, environments, scaling, and operations — without prescribing every table column or endpoint string in advance (those are scaffolded in Phase 7.3 + implementation).

This document is written for a **solo full-stack TypeScript builder** and explicitly **compensates weak areas** (database design, SQL functions/views/triggers, RLS, auth internals, REST authoring, Docker/WSL2, LLM wiring, PostgreSQL administration): give a concrete shape + generated scaffolding + tests; keep complexity minimal; prefer simple patterns; keep business logic in app + Edge Functions while keeping **RLS as the security boundary** and **PostgreSQL as financial source of truth**.

---

# 2. Architectural Principles (carried from Phase 7 + Phases 1/3/5/8)

1. **Server authority / financial source of truth.** Clients (React Native + Expo; SvelteKit) are presentation. Authoritative outcomes (payment success, transaction, PP, Payout Balance, settlement, ledger, map presence, 24h-active, gift, donation) are decided server-side on **Supabase/PostgreSQL** + verified provider events. **"Client Applications Are Not Financial Authorities."**
2. **Modular monolith with an async boundary.** Supabase/PostgreSQL owns business state; one stateless worker deployment processes durable queued jobs. No microservice fleet initially; extract only on measured pressure or isolation requirements.
3. **One canonical database.** PostgreSQL (+PostGIS+pgvector); no second source of truth; Supabase manages infra.
4. **Provider-abstracted integrations.** `PaymentProvider`, `MapProvider`, `AIProvider`, `NotificationProvider`, `StorageProvider`; domain never depends on Paymob/MapTiler/OpenAI/Firebase directly; provider swap = adapter, not redesign (Phase 7 §110; Phase 3.3 openness).
5. **RLS is the security boundary.** `ENABLE ROW LEVEL SECURITY` on every table; least privilege; `auth.uid()`; `SECURITY DEFINER` functions hardened (`search_path`); **service-role key server-side only, never in client.**
6. **Integer-piaster money.** `BIGINT` piasters; no FLOAT/DOUBLE; **UTC `timestamptz`**; deterministic integer math; **append-only, idempotent, reversible-by-compensating** financial events; `request_id`/`operation_id`/`provider_reference` correlation.
7. **Idempotency everywhere** (webhooks, financial events, claims, chat-gift, donations, 24h sweep).
8. **Entertaining-first + commerce pay-through.** Phase 1 loop; Phase 8 map-first people layer is a **first-class domain**, not an add-on; commerce is opt-in "Link."
9. **Privacy & PDPL 2020.** Minimal location; **live location only while app open**; **PRIVACY_EVENT** accounting (Phase 3 Appendix I); consent; DSR; account deletion removes points + data; no PII in logs; no e-money withdrawal MVP (Phase 3.1 #072).
10. **Performance and recovery are explicit.** Trace user-visible latency across map, API, realtime, and media paths; trace Payment/Order/Transaction/PP/Payout/Settlement/AI/Advertising/presence; define backup and restore objectives before production.
11. **Type-safe end to end.** Strict TS; Zod at trust boundaries; `supabase gen types`; shared `@aura/core`; **no `any`.**
12. **Open + swappable.** `MapProvider`/`PaymentProvider`/`AIProvider`; no client model keys; **no claim of proprietary lock-in; user owns data + code.**

---

# 3. System Context

```text
                ┌──────────────────────────────────────────────────┐
                │                    AURA                          │
                │   Entertaining-first map + commerce pay-through  │
                └──────────────────────────────────────────────────┘
   Consumers (React Native + Expo + TS)        Business Console (SvelteKit + Tailwind + TS)
        iOS + Android                                   Web (Cloudflare)
                │                                            │
                └──────────────────────┬─────────────────────┘
                                       ▼
                              @aura/core (TypeScript + Zod + generated types)
                                       ▼
                     ┌────────────────────────────────────────────┐
                     │            MANAGED SUPABASE                 │
                     │ Auth · PostgreSQL+PostGIS · RLS · Storage  │
                     │ Realtime · Edge Functions · Cron · Vault   │
                     └──────────────┬─────────────────────────────┘
                                    │
                          PostgreSQL transaction + outbox
                                    │
                             Durable queue
                                    │
                      Stateless worker containers
                                    │
                     Paymob · MapTiler · OpenAI · Expo/FCM/APNs
                                    │
                          Sentry + platform observability
```

External services sit **behind adapters**; none is a hidden critical dependency (Phase 7 §91–§93).

---

# 4. Application Topology & Repo Structure (concrete; scaffolded in Phase 7.3)

```text
aura/
├─ apps/
│  ├─ consumer/                 # React Native + Expo + TS; Expo Router; NativeWind; Sentry RN
│  │  ├─ app/                   # Expo Router routes (file-based; auth + role guards; deep links)
│  │  ├─ src/{components,hooks,lib,features,state,i18n,theme}
│  │  ├─ app.json · eas.json · tsconfig.json
│  ├─ business/                 # SvelteKit + Tailwind + TS; @supabase/ssr; Cloudflare adapter; Sentry
│  │  ├─ src/{routes,lib,app.css} · svelte.config.js · tsconfig.json
├─ packages/
│  ├─ core/                     # @aura/core: domain types · Zod schemas · pure logic · api contracts · error model
│  ├─ supabase/                 # generated DB types · typed clients (mobile/SSR) · RLS helpers · query keys
│  ├─ design-tokens/            # shared tokens → Tailwind/NativeWind + SvelteKit
│  └─ config/                   # shared eslint/tsconfig/prettier
├─ supabase/
│  ├─ migrations/*.sql          # ordered, reviewed, committed; never hand-edit prod
│  ├─ functions/<name>/index.ts # Supabase Edge Functions (TypeScript/Deno-compatible)
│  ├─ seed.sql
│  └─ config.toml
├─ .github/workflows/           # CI/CD (tsc · eslint · tests · supabase db lint · build · EAS · Cloudflare)
├─ docs/adr/                    # architecture decision records
├─ .env.example · .gitignore · README.md · CHANGELOG.md · SECURITY.md
```

**Monorepo:** npm workspaces or pnpm. `@aura/core` has **no RN/Svelte deps**. UI is **not** shared across RN + SvelteKit; types/validation/api/domain are. (Phase 7 §70–§71.)

---

# 5. Client Architecture

## 5.1 Consumer (React Native + Expo + TypeScript)

- **Expo Router** file-based routing; **auth guards + role guards**; typed routes; **deep links** (notification, payment, map-post, referral); RTL.
- **State:** **Zustand** (UI/session-adjacent), **TanStack Query** (server state; caching, invalidation, retries, optimistic updates; **conservative financial cache** `fresh|stale|pending|unknown`).
- **Supabase client:** `@supabase/supabase-js` + **`expo-secure-store`** adapter; **RLS-respecting**; **no service-role**; realtime subscriptions.
- **Screens/features** per Phase 6 + Phase 8; shared `@aura/core`.
- **Offline:** no fully offline transactional marketplace; safe reads + local interaction state; **connectivity required** for payment/order/redemption/refund/settlement/reward (Phase 7 §61).
- **i18n:** i18next + expo-localization; **English + Arabic RTL**; EGP formatting.
- **a11y:** RN accessibility props, scalable text, contrast, non-color state.
- **Sentry** RN; **Expo Notifications**; **expo-location**; **expo-image-picker/image**; **@maplibre/maplibre-react-native**.

## 5.2 Business Console (SvelteKit + Tailwind + TypeScript)

- **SvelteKit** file routing + **SSR**; **`@supabase/ssr`**; **role guards**; server `+page.server` loads + form actions calling Supabase/Edge Functions.
- **Server-authoritative financial views**; read-only ledger views; **no client financial writes**.
- **Same `@aura/core`** + generated types + RLS; **Cloudflare Pages/Workers**; **svelte-i18n**; Sentry SvelteKit; `maplibre-gl` admin map optional.
- Business lifecycle JOIN→BUILD→ACTIVATE→DISCOVER→CONVERT→RETAIN→OPTIMIZE; activity/catalog/orders/finance/analytics/campaigns/team/AI/people-activity/settings (Phase 6.1).

## 5.3 What clients may NOT do

Determine payment success, transaction completion, reward entitlement, settlement, ledger state, **map presence truth**, **24h-active truth**, **gift/donation settlement**, business-role escalation; write service-role secret; expose provider keys; bypass RLS; call model APIs directly. Referral attribution is non-financial analytics only. (Phase 7 §2.4; §19; §20.2.)

---

# 6. Backend Architecture (Supabase)

## 6.1 Layers

```text
Supabase Edge Functions (TS)   → short authenticated APIs, provider adapters, verified webhooks
        │
        ▼
PostgreSQL functions (SQL)     → atomic transactions, ledger posting, invariants, triggers, views
        │
        ▼
PostgreSQL + PostGIS + pgvector + RLS  → canonical data + access boundary + geospatial + vector
        │
        └── transactional outbox → durable queue → stateless workers for long-running work
```

**Modular monolith**; clear domains; one worker deployment for durable async tasks, not a separate microservice fleet. Edge Functions handle short request lifetimes; they do not own durable work or authoritative state outside PostgreSQL.

## 6.2 Domain Boundaries (Phase 1 §22 + Phase 8 + Phase 3.1)

```text
Identity · Businesses · Locations · Activities · Catalog · Discovery · Commerce · Payments
Rewards / PP · Payout Balance · Social / Entertainment (people-story, circles, follows, likes, presence)
Notifications · Analytics · Advertising · Subscriptions · AI · Risk · Tax/Finance · Compliance & Privacy
Games (regular/sponsored Play, session GPS + voice) · Events & Meetups (incl. supervised Date safety)
C2C Marketplace (individual-seller listings) · Jobs & Tasks (escrow, per-hire fees) · Entitlements (limits/subscription/per-use)
        — Decision #214 expansion domains (Phase 3 §16.7; Phase 5.1 §14A); staged per Phase 7.2, no `FND` schema impact
```

Each domain: own tables; explicit contracts; **no cross-domain PII leakage**; **business-level data isolation**; server authority for money + presence.

---

# 7. Data Architecture

## 7.1 Database conventions (apply to every table)

* **PK:** `uuid` (`gen_random_uuid()`); provider ids stored separately (`provider_*`); **never interchangeable** (Phase 7 §115).
* **Timestamps:** `created_at`, `updated_at` `timestamptz` default `now()`; `updated_at` via trigger; **UTC**; `active_at`/`expires_at` for 24h-active; `deleted_at` (soft-delete where required) + hard-delete for PDPL.
* **Money:** `BIGINT` **piasters**; never float; `currency` `'EGP'`; no negative where domain forbids.
* **Geospatial:** `geography(Point,4326)` `location`; **GiST** index; `ST_DWithin` radius; `location` authoritative; **live update only while app open**; `last_*` only for active entities (Phase 3 §33; Phase 8).
* **RLS** `ENABLE ROW LEVEL SECURITY` on **every** table; least-privilege policies.
* **Constraints:** `NOT NULL`, `CHECK`, `UNIQUE`, `FK`, **idempotency `UNIQUE` keys**; `ON DELETE` rules explicit.
* **Enums** as TS const + DB `CHECK`/`enum`; Zod-mirrored.
* **Append-only** financial tables (no UPDATE/DELETE; corrections = new compensating rows).
* **Generated types** `supabase gen types typescript`; **migrations** only; no manual prod schema edits (Phase 7 §86).

## 7.2 Core table groups (schema scaffolded in Phase 7.3; shapes here)

**Identity/Auth:** `profiles` (`id`→`auth.users`, display, avatar, locale, `role`, `verified`, `created_at`), `user_devices`, `consent`, `data_subject_request`, `privacy_event` (Phase 3 Appendix I: `VISIBILITY_CHANGE|ACTIVE_EXPIRY`, `point`, `consent_action`, `timestamp`).

**Businesses:** `businesses` (id, owner, name, category C1–C11 + individual 0.70×, hours, `location`, `visible`, `verified`, ETA-visible, `created_at`), `business_members` (role staff/admin; RLS), `business_settings`, `catalog_items`, `activities` (Offer/Event/Product/Service/Booking/other + lifecycle DRAFT→PUBLISHED→ACTIVE→EXPIRED/SUSPENDED + claim limits + eligibility), `locations`.

**People / Entertainment (Phase 8 + Phase 3 §32–§33 + Phase 1 §11):**
* `people_stories` (`id`, `person_id`, media, caption, `one_time` label, `location`, `created_at`, `active_at`, **`active` 24h**; auto-inactive after 24h; profile-persistent note: content type is one-time **labeled** but profile persists; 24h-active sole presence mechanism; no 7-day TTL).
* `person_presence` (`person_id`, `location`, `last_seen`, `app_open`; **live location only while app open**; `visible`).
* `follows` (`follower_id`, `followed_id`, `created_at`; **followed + no active posts = persistent presence**; unfollow removes; `followed` visible to entity; **verified `followers_count`** for chat-gift tiers Phase 3.1 §37).
* `likes`, `story_views`, `story_taps`, `shares`, `comments`.
* `map_circles` derived view (active-post count → border segments; dots overflow `>3`; `MAX_BORDER_SEGMENTS~3`; profile pic/emoji).
* **No infinite scroll** contract (Phase 3 §32); `PRIVACY_EVENT`.
* `chat_threads`, `chat_messages`, `chat_gifts`, `donations`, and PP escrow/conversion records follow Phase 3 v2 and Phase 5.1 v2: PP lots are consumed in the defined order, gifts use 72-hour escrow, donations have a 7-day decline window, conversion credits a separate Payout Balance, and withdrawal is Stage-2 gated.
* `streams`, `donations`: model stream metadata and donation state; PP conversion, fees, escrow, and Payout Balance credit must follow Phase 3 v2 and Phase 5.1 v2. Do not use a prepaid cash wallet or duplicate financial rules here.
* **Expansion domains (Decision #214; schema deferred to forward migrations after Phase 5.1 §14A rules — no `FND` impact):** `games` (regular/sponsored classes, lifecycle, session store separate from `person_presence`), `group_events`, `date_meetups` + supervision records (event-window sharing), `c2c_listings` (individual-seller classification snapshots), `job_tasks`/`job_posts` (EGP escrow state, per-hire fee), and `entitlement_counters`/subscription state. Access/job fees settle in EGP through the payment rails and Platform Ledger — **never PP, never a wallet** (Phase 3 §16.7).

**Commerce:** `carts`, `orders` (CREATED→PAYMENT_PENDING→PAID→COMPLETED→SETTLED + FAILED/REFUNDED/CHARGEBACK/ADJUSTED), `order_items`, `transactions`, `bookings`, `redemptions`, `claims` (claim-limit; concurrency-safe), `inventory`, `fulfillment`.

**Payments (Paymob + PaymentProvider):** `payments`, `payment_intents`, `payment_provider_events` (idempotent, verified signature/HMAC, `request_id`/`provider_reference`), `refunds`, `chargebacks`, `settlements`, and gateway-fee reconciliation. Do not model PP as a cash wallet or use the retired `prepaid_accounts` example.

**Financial (Phase 3 v2; Phase 5.1 v2 authoritative):** append-only integer-piaster financial events and six logical ledgers: User Reward, Merchant, Platform (with Payment Clearing), Tax, PP, and Payout Balance. PP classes/lots, reserve/escrow, Payout origin lots/holds, and pair Promo Window state must follow Phase 5.1 v2. No Referral Ledger or transaction-level referral liability exists.

**Economics (Phase 3 + 3.1; server-authoritative; integer):**
* Economics are governed by Phase 3 v2 and Phase 5.1 v2: category POF, tiered CEM, card-funded cashback, per-user anti-fraud ceiling, pair-specific Promo Windows, guardrails A–D, PP classes/lots, Payout Balance, gift escrow, and donation decline handling. The former EGP 20,000 monthly cap is retired.
* **Attribution:** referral/invite codes, if retained, are non-financial analytics only. No referrer role, payout, referral commission, or Referral Ledger.
* **Rewards:** PP is server-calculated; events are idempotent and reversible only under the published rules; **people-presence/follows/likes are not financial events**. Gifts/donations convert through the PP/Payout Balance flow, not through a prepaid cash wallet.

**Notifications:** `notifications`, `device_tokens`, `notification_preferences`, `consent`. **Analytics:** `events` (first-party; canonical; no PII), derived views. **Advertising:** `campaigns`, `ad_budgets`, `ad_events`, `sponsorships` (separate from organic; visibly labeled; Phase 3.1; **no POF exemption for ads**). **Subscriptions:** `subscriptions`, `entitlements`, `billing_events`. **AI:** `ai_usage`, `ai_sessions`, `ai_knowledge`, `embeddings` (pgvector; business-scoped; no cross-business; **metered**). **Risk:** `risk_events`, `fraud_flags`, `rate_limits`. **Compliance:** `audit_log`, `privacy_event`, `consent`, `data_subject_request`, `retention`.

## 7.3 People presence ↔ commerce relationship (key insight)

Phase 8 entertainment and commerce share the **same map + PostGIS + Supabase**, but **separate tables + separate revenue**. A **business pin** is commerce; a **person circle** is entertainment; **"Link"** is the explicit user action connecting a person/business on the map to an optional transaction. **People Activity** (Phase 1 §11) and **business Activities** are distinct rows; **chat-gift/donation** are Phase-8-sourced **ledger** revenue (Phase 3.1 §37–§39) **not** POF (POF only on actual commerce MNS); **no e-money**.

---

# 8. Authentication & Authorization Architecture

## 8.1 Authentication (Supabase Auth)

* **Supabase Auth**; consumer + business + staff; email/OTP/social; **JWT**; session; **secure-store** (mobile) + **SSR** (SvelteKit); **`auth.uid()`**.
* **Roles:** `consumer`, `business`, `staff`, `admin`. Referral attribution does not create a user role. **Business membership** (`business_members`) governs business staff.
* Skill `?/auth` → **I generate auth wiring + callbacks + RLS; you review; no client service-role.**

## 8.2 Authorization (two layers; Phase 7 §19)

* **Application** (UI visibility + UX) — **not** security.
* **Database RLS = authoritative** for client-accessible ops. **Server-side authorization** in Edge Functions for privileged ops. **Least privilege.**

## 8.3 RLS patterns (I generate + test; skill `?/RLS`,`?/database design`)

```sql
ALTER TABLE people_stories ENABLE ROW LEVEL SECURITY;
-- own rows write; public read active; business member; admin; service role server-only
-- SECURITY DEFINER functions: SET search_path; REVOKE/GRANT explicit
```

**RLS tests** (anon + two users + cross-business + service-role separation). **Never trust client role.** **RLS is not enough for financial ops** → privileged ops go through **Edge Functions + DB transactions + idempotency**, not raw client writes.

---

# 9. API Architecture

## 9.1 Contracts (Zod + TS; `@aura/core`; Phase 7 §116)

Every operation defines **Request · Response · Error · Status · Idempotency · Authorization**. **`@aura/core`** shared. **Zod** validate at boundaries. **Generated DB types.** **No undocumented provider fields.** **Skill `?/REST APIs` → I define + scaffold; you build on top.**

## 9.2 Transport

* **Supabase Database API** (RLS-respecting) for authorized reads + simple writes.
* **Supabase Realtime** for live (not canonical financial).
* **Supabase Edge Functions (HTTPS)** for privileged + provider + webhook + AI + server actions.
* **No custom API gateway MVP** (Phase 7 §104). **`api.aura.example` reserved.**

## 9.3 Error model (`@aura/core`; Phase 7 §117)

```text
ValidationError · AuthorizationError · NotFoundError · ConflictError · PaymentError · ProviderError · NetworkError · RateLimitError · UnknownStateError
```

UI maps to actionable messages. **No swallowed provider state.**

## 9.4 Idempotency & correlation

`request_id · operation_id · transaction_id · order_id · provider_reference · event_id`. `Idempotency-Key`. **Unique constraints.** `INFO/WARNING/ERROR` logs; **no PII/secrets.** (Phase 7 §90; §46.)

---

# 10. Supabase Edge Functions (TypeScript) — service layer

**Concrete functions (scaffold in Phase 7.3; `supabase/functions/<name>`; small, stateless, idempotent, authenticated, Zod-validated, observable; no long-running):**

```text
auth-callback
payment-intention            # create Paymob intention (server); safe checkout info
paymob-webhook               # verify HMAC; idempotent; reconcile; ledger; no dup
order-create · order-confirm · fulfillment-confirm · redemption-confirm
reward-calculate · cashback-credit · reward-clawback · settlement-create · refund-apply
chat-gift                    # PP debit + escrow + conversion policy; idempotent
donation                     # PP debit + provisional Payout Balance + decline window; idempotent
subscription-* · entitlement-check · billing-event
campaign-launch · ad-budget-authorize · ad-delivery · sponsored-rank-separate
notification-send · notification-preference
ai-* (orchestrate; approved context; retrieval; metering; safety; no key to client)   # AIProvider
story-create · story-active-sweep(scheduled) · presence-update · follow · unfollow · like
random-pick (one-item server selection; hard-excludes Date) · game-create/join/start/finish · sponsored-game-publish (prize obligation) · voice-session provision
group-event-create/join · date-supervision invite/accept · date-meetup confirm · c2c-listing · job-task escrow accept/release · job-hire-confirm (per-hire fee) · entitlement-check/consume
map-query(PostGIS + presence + 24h + zoom-filter + organic/sponsored separation)
privacy-event · dsr-process · account-delete · consent-update
admin-* (guarded)
```

**Scheduled (pg_cron → Edge Function / SQL):** `story-active-sweep` (24h inactive; Phase 3 §33.2), `presence-sweep`, `analytics-aggregate`, `subscription-check`, `campaign-transition`, `reward-housekeeping`, `reconciliation`, `notification`, **`24h-active expiry`**, `settlement`. (Phase 7 §22.)

**Skill `?/functions`,`?/triggers`,`?/REST`,`?/auth` → generated + tested.**

---

# 11. PostgreSQL functions / triggers / views (SQL; I generate; you run + test)

* **Functions:** `set_updated_at`, `post_ledger(...)` (atomic; `SELECT FOR UPDATE`/advisory lock; idempotent), `set_story_active`, `sweep_24h_active`, `sweep_presence`, `recompute_followers`, `recompute_likes`, `recompute_active_posts`, `visible_points`, Phase 5.1 v2 financial and PP operations, `pof_calculate`, `cashback_calculate`, `guardrail_check`, `gift_convert`, `donation_finalize`, `concurrency_claim`, `audit`, `dsr_anonymize`, `account_delete`. No referral payout/calculation function.
* **Triggers:** `updated_at`, `audit_log`, `recompute_counts` (follows/likes/active-posts), `ledger-immutable` (no UPDATE/DELETE on append-only), `24h-active`. 
* **Views:** `ledger_*` (six logical ledgers, Payment Clearing, PP lots, Payout Balance, gifts/donations), `map_circles`, `visible_points`, `business_analytics`, `people_engagement`, `settlement_summary`.
* **pg_cron** schedules. **`pgvector` HNSW.** **PostGIS GiST.** (Skill `?/database design`,`?/views`,`?/triggers` → generated + tested; prefer app+Edge Functions over intricate triggers where practical, keep RLS.) **Tests.**

---

# 12. Financial Architecture (Phase 3 v2 + Phase 5.1 v2; server-authoritative; integer)

## 12.1 Ledger

* Six logical ledgers (User Reward, Merchant, Platform + Payment Clearing, Tax, PP, Payout Balance), as defined in Phase 5.1 v2. Each ledger is append-only where specified; monetary values use `BIGINT` piasters; corrections use compensating entries; every operation carries an idempotency key and correlation identifiers.
* PP classes/lots, reserve/escrow, Payout Balance origin lots/holds, and pair Promo Window state must follow Phase 3 v2 and Phase 5.1 v2. No Referral Ledger or transaction-level referral liability exists.

## 12.2 Transaction boundaries (PostgreSQL `BEGIN/COMMIT` + advisory lock + `SELECT FOR UPDATE` + idempotency key)

```text
commerce transaction: order + verified payment + transaction + PP reward + financial ledger + inventory/claim — atomic; idempotent
gift: PP lots → escrow → finalized conversion → Payout Balance + commission; decline/timeout restores the original PP lots
donation: PP lots → provisional Payout Balance; decline within 7 days reverses conversion and restores original PP lots
refund/chargeback: reverse applicable POF + VAT + cashback/PP + gift/donation conversion effects — compensating; idempotent
settlement: provider actual + Payment Clearing + pass-through fees + POF + tax — reconciled
```

**Concurrency tested** (claim limit, inventory, webhook replay, PP credit/spend, refund, campaign budget, settlement, gift escrow, donation decline/finalization, outbox delivery, 24h sweep, follow). (Phase 7 §81.)

## 12.3 Payment flow (Paymob + PaymentProvider; Phase 7 §27–§32; Phase 1 §13)

```text
Backend(Edge Fn) → Create Payment Intention → Safe checkout → Client presents provider checkout → Provider processes
→ Callback/webhook → Verify (HMAC + signature + source) → Correlate provider ids → Idempotent → Transaction + Ledger
Frontend Result = UX signal; Verified Webhook/Callback = Payment Authority
```

**No frontend payment truth.** **Paymob secret server-side.** Actual provider fees are recorded and treated according to Phase 3. **PP is not a cash wallet; Purchased PP and Payout withdrawal are Stage-2 gated.** **POF and tax handling follow Phase 3 v2; no PII revenue.**

## 12.4 Economics invariants (server-enforced; Phase 3; Phase 3.1)

POF category ladder + individual 0.70×; Guardrail A + B; stricter; auto-reduce; integer; no silently negative; append-only; idempotent; no hidden revenue; no multi-attribution; **people presence/follows/likes not POF**; **chat-gift/donation separate revenue**; no ads→POF bypass; **`?/database design` → generated; tested.**

---

# 13. Concurrency, Transactions & Data Integrity

* **Atomic PostgreSQL transactions**; `SELECT FOR UPDATE`; `pg_advisory_xact_lock`; unique constraints; idempotency keys; `SERIALIZABLE`/retry where needed. 
* **Claim limits + inventory + campaign budget + settlement + PP credit/spend + gift escrow + donation finalization** concurrency-safe; **no impossible state under concurrency** (Phase 7 §81).
* **Append-only financial**; **no silent overwrite** (Phase 1 §14.1; Phase 3; Phase 7 §63). 
* **Optimistic concurrency** client-side + server authority. 
* **Transactional outbox** is required for reliable post-commit events. Queue consumers handle notifications, media processing, analytics aggregation, and reconciliation; retries, dead-letter handling, and idempotent consumers prevent lost or duplicate side effects.
* **24h-active sweep** idempotent + scheduled. 
* **Skill `?/database design`,`?/triggers` → generated + tested.**

---

# 14. Realtime & Synchronization

* **Supabase Realtime** (Postgres changes, Broadcast, Presence) for bounded product events: order status, notification badges, dashboards, booking availability, story updates, circle counts, and low-frequency presence. It is not a durable queue or high-frequency location transport.
* **Realtime ≠ canonical financial DB**; clients refetch/verify authoritative state; **RLS applies.** 
* **Live location only while app open** (Phase 8 §8.2.2; Phase 3 §33.3). **Not** realtime financial source. **Game-session GPS (Decision #214) is likewise not general Realtime presence:** it is a bounded, session-scoped transport with format-specific visibility (mutual race / asymmetric Hide-and-Seek), discarded at game end, and must never write into `person_presence` or be rebroadcast as map presence (`INV-014`).
* **Offline:** safe reads; connectivity for money + presence-critical. **Caching:** TanStack + Zustand; conservative financial data; no Redis MVP. Realtime messages invalidate or update cache; clients refetch authoritative records. (Phase 7 §60–§62.)

---

# 15. Map Architecture (Phase 8 + PostGIS + MapLibre + MapTiler)

* **MapLibre** RN consumer + `maplibre-gl` admin console; **PostGIS** authoritative; **MapTiler** `MapDataProvider` (tiles/styles/geocode/reverse); provider-abstracted. 
* **Discovery path:** user location (`expo-location` + manual fallback) → **PostGIS** `ST_DWithin` + filters → **eligibility + people-presence + 24h-active + zoom-filter** → **organic vs sponsored separation (labeled)** → **ranking** → **MapLibre render**. Map renderer ≠ ranking. (Phase 7 §65.) 
* **People circles:** profile/emoji; **border segmented by active-post count; dots overflow >3; `MAX_BORDER_SEGMENTS~3`.** 
* **Medium view:** story-skip left/right + profile + name→profile + **prev/next** adjacent people. 
* **Map zoom engagement filtering:** zoomed-out high-engagement; zoomed-in more + lower thresholds. 
* **24h-active sole presence** + **follow-persistence (followed + no active posts)** + **unfollow** + **no 7-day TTL** + **live location only while app open** + **PRIVACY_EVENT** + **account deletion removes points.** 
* **No infinite scroll** + no-tiredness auto-pause etc. (Phase 3 §32.) 
* **Fast-map path:** query only the visible viewport; PostGIS `ST_DWithin` + GiST and bounded result sets; use server clustering/vector tiles when profiling warrants it; batch circle/zoom updates; cache map styles and public tiles; debounce search/reverse geocoding; lazy-load story media; preserve viewport on return. Measure query, render, tile, and end-to-end tap-to-preview latency on representative devices and Egypt-facing networks.
* **Privacy:** live coordinates are shared only while the app is open; minimize discovery location, enforce RLS/authorization, and expire transient presence according to Phase 3/8.

---

# 16. Commerce Architecture (opt-in "Link"; Phase 1 + Phase 3 + 3.1)

```text
Map (person circle + business pin) → optional Link → Business/Activity → Select → Checkout → PaymentProvider(Paymob)
→ Verified Webhook → Transaction → PP reward + financial ledger → Fulfillment → Business Analytics
```

* Commerce is **opt-in**; entertainment default; **Link** bridge. **Business pin vs person circle separate; business Activities vs People Activity separate; commerce revenue vs people revenue separate.** 
* Activity lifecycle + claim limits + eligibility (no protected-characteristic discrimination) + fulfillment + booking; orders/transactions states; **no client authority.** 
* **People Activity** not commercially gated; no claim limit; 24h auto-expire. 
* **Phase-8 money surfaces** (chat-gift/donation) separate ledger revenue, not POF.

---

# 17. Payments & Subscriptions Provider Adapters

```text
PaymentProvider
├── createPaymentIntent() · getPaymentStatus() · handleWebhook() · refundPayment()
├── createRecurringAgreement() · cancelRecurringAgreement() · reconcilePayment()
```
**PaymobAdapter initial** (Egypt); **`Subscription → BillingProvider → PaymentProvider`; Aura owns entitlements.** PP and Payout Balance follow Phase 3 v2; Purchased PP, virtual card POS, and payout withdrawal are Stage-2/legal gates.

---

# 18. Notifications Architecture

```text
Business Transaction → Transactional Outbox → Notification Worker → Notification Record (DB) → Expo/FCM/APNs → Device
```

**Expo Notifications**; FCM/APNs credentials via EAS; server-side decisions; persisted; consent/opt-out; transactional vs promotional (PDPL); no PII in push; deep links. Push failure is retried and does not roll back a completed transaction. Optional n8n is not in the critical path. (Phase 7 §25–§26.)

---

# 19. AI Architecture (Phase 3.1; Phase 7 §34–§40; provider-abstracted; you `?` LLM but `??` AI agents/n8n)

* **OpenAI** initial behind **`AIProvider`**; **backend-only**; **no client key.** 
* **Approved business context; no cross-business; scope; tools; safety; conversation; model config.** 
* **Retrieval:** PostgreSQL + **pgvector (HNSW)** + structured + keyword; business-scoped; pgvector not separate DB MVP. 
* **Metering:** `business_id · plan · feature · model · usage · timestamp · cost`; **entitlements; spend/session caps; context size; model selection; no unlimited low-tier**; **cost guardrails.** 
* **Phase 3.1 AI products** (#7–#9 AI Core/Sales/Enterprise + overage) consistent. **Optional n8n** behind backend for workflows (`??`); `??` image-gen/STT/TTS optional; not core. 
* **Portability** OpenAI→future→self-hosted without changing contracts. **Skill `?/LLM APIs` → wired + metered by me; `??` AI agents/n8n leveraged; no client key.**

---

# 20. Notifications/Push + Media/Storage

* **Media:** Supabase Storage or selected compatible object storage; separate private originals and approved public derivatives; signed uploads/downloads; validate ownership, size, content type, and visibility; transcode/resize asynchronously; DB stores references and metadata, not binaries. (Phase 7 §23–§24; §56.)
* **Storage:** private-by-default; least-privilege policies and cache headers; support deletion/takedown and retention workflows; no secrets or unapproved private originals exposed.

---

# 21. Security Architecture

* **Least privilege; server authority; RLS; secret isolation; webhook verify; idempotency; audit; encrypted transport (TLS); provider credential isolation; RBAC; data minimization.** User data stays in managed services with documented encryption, backup/PITR, retention, and restore procedures. (Phase 7 §111.)
* **Secrets:** Supabase secrets + **Vault**; **service-role server-only**; `.env` gitignore; `EXPO_PUBLIC_*`/`PUBLIC_*` only public; **no secrets in client/logs/git.** 
* **Input validation (Zod); file-upload validation; rate limits; CSRF (SvelteKit); XSS; SQL injection (parameterized; RLS); account isolation; auth-not-just-UI.** 
* **PDPL 2020; audit; append-only; no PII in logs; consent; DSR; deletion/anonymization; retention; PRIVACY_EVENT.** 
* **Stage-gate financial capabilities per Phase 3 v2; no client service-role; no provider key to client.** **`?/auth`,`?/database design` → generated + tested + `SECURITY.md`.**

---

# 22. Observability & Operations

* **Sentry** RN + SvelteKit + Edge Functions + workers; traces; releases.
* **Logs** INFO/WARN/ERROR; **no PII/secrets**; correlation ids. 
* **Supabase** metrics; database and queue health; Cron/job monitoring; worker saturation; provider health; backup status; business + people-engagement + financial monitoring; request correlation; incident runbook; restore tests; PDPL. Alert on queue age, failed jobs, DB capacity/latency, storage errors, provider failures, and recovery-point breaches.
* **Observability before scale** (Payment/Order/Transaction/PP/Payout/Settlement/AI/Advertising/people-presence traceable). (Phase 7 §89–§90; §120.)

---

# 23. Environments, CI/CD, Deployment

* **Development / Staging / Production.** Local: **Supabase CLI + Docker** (**WSL2** Windows; **you `?/Docker`,`?/WSL2` → copy-paste + checklist; managed hosting reduces ops**); local Supabase + Postgres+PostGIS+Edge Functions; test payment; mocks; **no prod credentials.** 
* **Staging:** separate Supabase project + **EAS staging** + Cloudflare preview + provider sandbox + QA + pilot prep. 
* **Production:** separate managed Supabase project + **EAS production** + Cloudflare + real providers + queue/worker deployment + encrypted backups/PITR + tested restores + monitoring + secrets. Never rely on one VPS for the database or sole copy of user data.
* **CI/CD GitHub Actions:** PR `tsc`, ESLint, Prettier, tests, generated-types, `supabase db lint`, migration check, build; release integration + EAS Build/Submit + Cloudflare Workers + reviewed Supabase migrations/functions + worker image + Playwright/Maestro. Promote through staging; no direct unreviewed production schema changes. Database rollback is not assumed safe; use a reviewed forward fix or recovery plan. (Phase 7 §83–§86.)

---

# 24. Consumer + Console technical flows (concrete)

**Consumer (RN+Expo+TS):** screens→hooks→`@aura/core`→Supabase/Edge→TanStack+Zustand→UI; secure-store; realtime; deep links; offline-safe; i18n/RTL; a11y; Sentry; Expo Notifications; `@maplibre/maplibre-react-native`. **EAS.**

**Console (SvelteKit+Tailwind+TS):** routes→load/actions→`@supabase/ssr`+Edge→server-authoritative views→UI; SSR; guards; Cloudflare; i18n; Sentry; **no client money writes.**

**Phase 8 consumer flow:** map→circle→medium view→optional Link→commerce; post story→24h-active→presence→follow→like→(optional chat-gift/donation). **No scroll.**

---

# 25. Scalability & Migration Path (Phase 7 §109; no premature)

```text
Stage 1 RN+Expo + SvelteKit + managed Supabase/PostgreSQL+PostGIS + bounded Edge Functions
Stage 2 transactional outbox + durable queue + one stateless worker deployment + measured realtime/media optimizations
Stage 2b (Decision #214): expansion domains ship behind the same modular monolith — games (VoiceProvider adapter + session GPS), events/Date safety, C2C, jobs escrow, entitlements; Date and wagering remain fail-closed until legal gates pass
Stage 3 add capacity (read replicas, specialized workers, search/analytics services) only when measured need and recovery design justify it
Stage 4 selective service extraction (measured; preserve contracts)
```

Do not add Redis, Kubernetes, or a microservice fleet without measured need. A durable queue is required for asynchronous side effects and is not interchangeable with Supabase Realtime. Provider swap preserves product contracts. **`@aura/core` stable.** (Phase 7 §99–§105.)

---

# 26. Technical Decisions & ADRs

* `docs/adr/`; record context/options/decision/status/consequences. 
* **Key locked:** RN+Expo+TS consumer; SvelteKit+Tailwind+TS console; shared `@aura/core`; **managed Supabase + PostgreSQL/PostGIS/RLS + bounded Edge Functions + Storage + Realtime + Cron/Vault**; **transactional outbox + durable queue + stateless worker containers**; **MapLibre+MapTiler**; provider-abstracted Paymob and OpenAI; **Expo Notifications→FCM/APNs**; **Sentry**; **Cloudflare+GitHub Actions+EAS+Supabase CLI+Docker(local)**; server authority, Phase 3 v2/Phase 5.1 v2 financial model, RLS, idempotency, privacy, and recovery controls. No single-VPS production data plane.
* **Sync Phase 7 + Phase 7.1 + Reasons & Decisions.** **Keep Phase 1/3/3.1/3.3/5.1/8 consistent.**
* **Decision #214 (Jan 2, 2027):** expansion domains/services above are locked at product/economics/rules level (Phase 3 §16.7; Phase 5.1 §14A); provider choices (voice) and schemas are Zoom-2/3-level decisions in `System design/` — no `FND` (Phase 7.5) schema or slice changes until their forward migrations.

---

# 27. Weak-Area Compensation (you build it; I help; production-grade)

| You're `?`-weak | Phase 7.1 + generated scaffolding |
| :-- | :-- |
| database design | §7 full schema conventions + table groups; I generate migrations + indexes + types + docs; you run + review + test |
| SQL functions / views / triggers | §11 generated + explained; minimal; tested; prefer app + Edge Fn; RLS retained |
| RLS | §8 generated policies; least privilege; tested anon + 2-users + cross-business + service-role-separation |
| auth | §8 Supabase Auth + roles + `auth.uid()` + secure-store + SSR + guards; generated; reviewed; no client service-role |
| REST APIs | §9 typed Zod + contracts + Edge Functions; generated; documented; no undocumented fields |
| PostgreSQL admin / Docker / WSL2 | local Supabase CLI + Docker; WSL2; **copy-paste commands + checklist**; managed hosting; `supabase` CLI; you don't need deep Docker/PG admin |
| LLM APIs | §19 `AIProvider`; generated; metered; secure; no key to client; `??` AI agents/n8n used wisely |
| Flutter/Dart | **not used**; RN+Expo+TS + SvelteKit+TS (`??`) |
| MySQL / PHP / Python | not used; optional Python later |

---

# 28. Phase 7.1 Boundary

Defines **architecture**. Not every table column, endpoint string, env value, CI YAML, Docker file, secret name, infra sizing, ADR number, sequence diagram, or `package.json` pin — those are defined across **Phase 7.2 (ordered phases and exit criteria)**, **Phase 7.3 (repository and infrastructure)**, **Phase 7.4 (setup walkthroughs)**, **Phase 7.4.1 (schema reconciliation and migration baseline)**, **Phase 7.5 (Track B consumer slices)**, and implementation.

---

# 29. Phase 7.1 Locked Outcome

> **React Native + Expo + TS consumer + SvelteKit + Tailwind + TS console + `@aura/core`, on managed Supabase/PostgreSQL+PostGIS+RLS+bounded Edge Functions+Storage+Realtime+Cron/Vault; transactional outbox + durable queue + stateless workers; server-authoritative six-ledger financial core per Phase 3 v2/Phase 5.1 v2; Phase-8 map-first people layer + live-location-when-open + privacy accounting; provider-abstracted Paymob + MapTiler + OpenAI + Expo/FCM/APNs; Sentry; PDPL; GitHub Actions + EAS + Cloudflare; encrypted backups, tested restoration, measured map/API/realtime/media performance; no single-VPS production data plane or premature microservice fleet.**

**Next:** **Phase 7.2 — Technical Implementation Roadmap** (ordered build phases, work, and exit criteria), then **Phase 7.3 — Repository & Infrastructure Setup** (repository structure, environment boundaries, production topology, migrations/RLS/Auth, Edge Functions, outbox/queue/workers, CI/CD, secrets, Cloudflare/EAS, PDPL, observability, backup/recovery, and runbooks). Phase 7.4 provides the setup walkthroughs, Phase 7.4.1 reconciles the schema migration baseline before consumer work, and Phase 7.5 provides the Track B consumer build slices.

---

**End of Phase 7.1 — Technical Architecture — Detailed Specification**
