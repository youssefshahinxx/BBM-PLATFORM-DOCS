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

1. **Server authority / financial source of truth.** Clients (React Native + Expo; SvelteKit) are presentation. Authoritative outcomes (payment success, transaction, reward, referral, settlement, ledger, map presence, 24h-active, chat-gift, donation) are decided server-side on **Supabase/PostgreSQL** + verified provider events. **"Client Applications Are Not Financial Authorities."**
2. **Modular monolith.** Single Supabase/PostgreSQL app; clear domain boundaries; **no microservices** initially; no premature distributed infra. Extract only on measured pressure.
3. **One canonical database.** PostgreSQL (+PostGIS+pgvector); no second source of truth; Supabase manages infra.
4. **Provider-abstracted integrations.** `PaymentProvider`, `MapProvider`, `AIProvider`, `NotificationProvider`, `StorageProvider`; domain never depends on Paymob/MapTiler/OpenAI/Firebase directly; provider swap = adapter, not redesign (Phase 7 §110; Phase 3.3 openness).
5. **RLS is the security boundary.** `ENABLE ROW LEVEL SECURITY` on every table; least privilege; `auth.uid()`; `SECURITY DEFINER` functions hardened (`search_path`); **service-role key server-side only, never in client.**
6. **Integer-piaster money.** `BIGINT` piasters; no FLOAT/DOUBLE; **UTC `timestamptz`**; deterministic integer math; **append-only, idempotent, reversible-by-compensating** financial events; `request_id`/`operation_id`/`provider_reference` correlation.
7. **Idempotency everywhere** (webhooks, financial events, claims, chat-gift, donations, 24h sweep).
8. **Entertaining-first + commerce pay-through.** Phase 1 loop; Phase 8 map-first people layer is a **first-class domain**, not an add-on; commerce is opt-in "Link."
9. **Privacy & PDPL 2020.** Minimal location; **live location only while app open**; **PRIVACY_EVENT** accounting (Phase 3 Appendix I); consent; DSR; account deletion removes points + data; no PII in logs; no e-money withdrawal MVP (Phase 3.1 #072).
10. **Observability before scale.** Traceable lifecycle for Payment/Order/Transaction/Reward/Referral/Settlement/AI/Advertising/people-presence.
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
                     │                 SUPABASE                    │
                     │ Auth · PostgreSQL+PostGIS · RLS · Storage  │
                     │ Realtime · Edge Functions (TS) · Cron       │
                     │ pgvector · Vault · Database API            │
                     └────────────────────────────────────────────┘
                                       │
          ┌───────────────┬────────────┼───────────────┬─────────────────────┐
          ▼               ▼            ▼               ▼                     ▼
     MapTiler        Paymob       OpenAI          Expo Push          n8n (optional)
    (map/geocode)  (payments)    (AI; AIProvider) → FCM + APNs     (workflow; behind backend)
          │               │            │               │                     │
          └───────────────┴────────────┴───────────────┴─────────────────────┘
                                       ▼
                                   Sentry  (observability; RN + SvelteKit + Edge Functions)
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
- Business lifecycle JOIN→BUILD→ACTIVATE→DISCOVER→CONVERT→RETAIN→OPTIMIZE; activity/catalog/orders/finance/analytics/campaigns/referral/team/AI/people-activity/settings (Phase 6.1).

## 5.3 What clients may NOT do

Determine payment success, transaction completion, reward/referral payout, settlement, ledger state, **map presence truth**, **24h-active truth**, **chat-gift/donation settlement**, business-role escalation; write service-role secret; expose provider keys; bypass RLS; call model APIs directly. (Phase 7 §2.4; §19; §20.2.)

---

# 6. Backend Architecture (Supabase)

## 6.1 Layers

```text
Supabase Edge Functions (TS)   → privileged server logic, provider adapters, webhooks, orchestration
        │
        ▼
PostgreSQL functions (SQL)     → atomic transactions, ledger posting, invariants, triggers, views
        │
        ▼
PostgreSQL + PostGIS + pgvector + RLS  → canonical data + access boundary + geospatial + vector
```

**Modular monolith**; clear domains; **no separate microservice fleet.**

## 6.2 Domain Boundaries (Phase 1 §22 + Phase 8 + Phase 3.1)

```text
Identity · Businesses · Locations · Activities · Catalog · Discovery · Commerce · Payments
Rewards · Referrals · Social / Entertainment (Phase 8 people-story, circles, follows, likes, presence)
Notifications · Analytics · Advertising · Subscriptions · AI · Risk · Tax/Finance · Compliance & Privacy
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
* `chat_threads`, `chat_messages`, `chat_gifts` (Phase 3.1 §37; **verified-follower tier** 0 free <1k; 1k–1,999→5; 2k–3,999→10; 4k–7,999→15; ≥8k→20 EGP; one fee per chat start; money flow viewer→fee→recipient; **Aura % retained**; prepaid instrument; **no e-money withdrawal MVP**).
* `streams`, `donations` (Phase 3.1 §38; **user-chosen amount**; viewer→donation→streamer; **Aura % retained**; prepaid; min-donation flag; anti-abuse caps flag; `Platform %`).

**Commerce:** `carts`, `orders` (CREATED→PAYMENT_PENDING→PAID→COMPLETED→SETTLED + FAILED/REFUNDED/CHARGEBACK/ADJUSTED), `order_items`, `transactions`, `bookings`, `redemptions`, `claims` (claim-limit; concurrency-safe), `inventory`, `fulfillment`.

**Payments (Paymob + PaymentProvider):** `payments`, `payment_intents`, `payment_provider_events` (**idempotent**, raw + verified, HMAC-checked, `request_id`/`provider_reference`), `refunds`, `chargebacks`, `settlements`, `gateway_fees` (pass-through; Phase 7 §98), `prepaid_accounts` (Phase 3.1 Semi-Open Prepaid Card; **no withdrawal MVP**; ledger-backed).

**Financial (Phase 3; Phase 1 §14; Phase 3.1):** `ledger` (append-only, `BIGINT` piasters, `payment_channel`, `reversal_of`, `idempotency_key`, `request_id`, `operation_id`, `transaction_id`, `order_id`, `provider_reference`, `event_id`, `timestamp`), `ledger_accounts`, derived **views**. Five logical ledgers + Payment Clearing sub-ledger; also Chat Gift + Stream Donations revenue + prepaid (Phase 3.1); Platform Ledger + User Reward + Merchant + Referral + Tax.

**Economics (Phase 3 + 3.1; server-authoritative; integer):**
* **POF category ladder C1–C11** (8.5→2.5%); **individual 0.70×**; no welcome rate; no volume tier; **Guardrail A** per-category floor (≥) + **Guardrail B** platform-funded ≤50% POF; stricter wins; auto-reduce bonus; **ETA-visible** POF; cashback **CEM tiered** + **monthly EGP 20,000** + inactivity 24-mo; cashback in-app only no withdrawal; **integer piasters**; full breakdown to merchant; **no hidden revenue**; ledger-backed.
* **Referrals:** single global MVP tier; first-N/time window; merchant match **0% default** opt-in 50/75/100; platform subsidy; caps; clawbacks on refund/reversal/chargeback/fraud; **separate from `follows`**.
* **Rewards:** cashback server-calculated; idempotent; clawback; no silently negative transaction; **people-presence/follows/likes are NOT money** (unless Phase 8 chat-gift/donation which are separate ledger revenue).

**Notifications:** `notifications`, `device_tokens`, `notification_preferences`, `consent`. **Analytics:** `events` (first-party; canonical; no PII), derived views. **Advertising:** `campaigns`, `ad_budgets`, `ad_events`, `sponsorships` (separate from organic; visibly labeled; Phase 3.1; **no POF exemption for ads**). **Subscriptions:** `subscriptions`, `entitlements`, `billing_events`. **AI:** `ai_usage`, `ai_sessions`, `ai_knowledge`, `embeddings` (pgvector; business-scoped; no cross-business; **metered**). **Risk:** `risk_events`, `fraud_flags`, `rate_limits`. **Compliance:** `audit_log`, `privacy_event`, `consent`, `data_subject_request`, `retention`.

## 7.3 People presence ↔ commerce relationship (key insight)

Phase 8 entertainment and commerce share the **same map + PostGIS + Supabase**, but **separate tables + separate revenue**. A **business pin** is commerce; a **person circle** is entertainment; **"Link"** is the explicit user action connecting a person/business on the map to an optional transaction. **People Activity** (Phase 1 §11) and **business Activities** are distinct rows; **chat-gift/donation** are Phase-8-sourced **ledger** revenue (Phase 3.1 §37–§39) **not** POF (POF only on actual commerce MNS); **no e-money**.

---

# 8. Authentication & Authorization Architecture

## 8.1 Authentication (Supabase Auth)

* **Supabase Auth**; consumer + business + staff; email/OTP/social; **JWT**; session; **secure-store** (mobile) + **SSR** (SvelteKit); **`auth.uid()`**.
* **Roles:** `consumer`, `business`, `staff`, `admin`, `referrer`. **Business membership** (`business_members`) for staff.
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
referral-attribute · referral-payout · referral-clawback · match-apply
chat-gift                    # Phase 3.1 §37 verified-follower tier; prepaid; ledger; idempotent
donation                     # Phase 3.1 §38 user-chosen; prepaid; ledger; idempotent
subscription-* · entitlement-check · billing-event
campaign-launch · ad-budget-authorize · ad-delivery · sponsored-rank-separate
notification-send · notification-preference
ai-* (orchestrate; approved context; retrieval; metering; safety; no key to client)   # AIProvider
story-create · story-active-sweep(scheduled) · presence-update · follow · unfollow · like
map-query(PostGIS + presence + 24h + zoom-filter + organic/sponsored separation)
privacy-event · dsr-process · account-delete · consent-update
admin-* (guarded)
```

**Scheduled (pg_cron → Edge Function / SQL):** `story-active-sweep` (24h inactive; Phase 3 §33.2), `presence-sweep`, `analytics-aggregate`, `subscription-check`, `campaign-transition`, `reward-housekeeping`, `reconciliation`, `notification`, **`24h-active expiry`**, `settlement`. (Phase 7 §22.)

**Skill `?/functions`,`?/triggers`,`?/REST`,`?/auth` → generated + tested.**

---

# 11. PostgreSQL functions / triggers / views (SQL; I generate; you run + test)

* **Functions:** `set_updated_at`, `post_ledger(...)` (atomic; `SELECT FOR UPDATE`/advisory lock; idempotent), `set_story_active`, `sweep_24h_active`, `sweep_presence`, `recompute_followers`, `recompute_likes`, `recompute_active_posts`, `visible_points`, `pof_calculate`, `cashback_calculate`, `guardrail_check`, `referral_calculate`, `chat_gift_calculate`, `donation_calculate`, `concurrency_claim`, `audit`, `dsr_anonymize`, `account_delete`. 
* **Triggers:** `updated_at`, `audit_log`, `recompute_counts` (follows/likes/active-posts), `ledger-immutable` (no UPDATE/DELETE on append-only), `24h-active`. 
* **Views:** `ledger_*` (per logical ledger + clearing + chat-gift + donations + prepaid), `map_circles`, `visible_points`, `business_analytics`, `people_engagement`, `settlement_summary`. 
* **pg_cron** schedules. **`pgvector` HNSW.** **PostGIS GiST.** (Skill `?/database design`,`?/views`,`?/triggers` → generated + tested; prefer app+Edge Functions over intricate triggers where practical, keep RLS.) **Tests.**

---

# 12. Financial Architecture (Phase 3 + 3.1; server-authoritative; integer)

## 12.1 Ledger

* **Append-only** `ledger`; `BIGINT` piasters; **no UPDATE/DELETE**; corrections = **new compensating** entries; `reversal_of`; **idempotency**; `payment_channel`; `request_id/operation_id/transaction_id/order_id/provider_reference/event_id/timestamp`. 
* **Five logical ledgers** + **Payment Clearing sub-ledger** + **Chat Gift Revenue** + **Stream Donations Revenue** + **prepaid** (Phase 3.1; Phase 1 §14). **Aura Platform Ledger** retains fee; provider pass-through separate. **No revenue attributed to multiple sources.** **PDPL.**

## 12.2 Transaction boundaries (PostgreSQL `BEGIN/COMMIT` + advisory lock + `SELECT FOR UPDATE` + idempotency key)

```text
commerce transaction: order + payment(verified webhook) + transaction + reward + referral + ledger + inventory/claim — atomic; else rollback; no partial; no negative guardrail; no dup
chat-gift: verified-follower tier + prepaid debit + fee + recipient credit + Aura% + ledger — atomic; idempotent
donation: user-chosen + prepaid debit + donation + streamer credit + Aura% + ledger — atomic; idempotent
refund/chargeback: reverse POF + VAT + cashback + referral + match + subsidy + bonus + (chat-gift/donation) — compensating; idempotent
settlement: provider actual + clearing + pass-through gateway + POF + tax — reconciled
```

**Concurrency tested** (claim limit, inventory, webhook replay, reward credit, refund, referral, campaign budget, settlement, chat-gift, donation, 24h sweep, follow). (Phase 7 §81.)

## 12.3 Payment flow (Paymob + PaymentProvider; Phase 7 §27–§32; Phase 1 §13)

```text
Backend(Edge Fn) → Create Payment Intention → Safe checkout → Client presents provider checkout → Provider processes
→ Callback/webhook → Verify (HMAC + signature + source) → Correlate provider ids → Idempotent → Transaction + Ledger
Frontend Result = UX signal; Verified Webhook/Callback = Payment Authority
```

**No frontend payment truth.** **Paymob secret server-side.** **No artificial gateway markup; actual provider fees recorded + passed through** (Phase 7 §33; §98). **Prepaid instrument ledger-backed; no e-money withdrawal MVP; Paymob/PSP for payments; CBE noted; no direct card issuance MVP.** **POF ETA-visible + taxable separate supply (Phase 3.1 #088); cashback in-app no withdrawal; no PII revenue.**

## 12.4 Economics invariants (server-enforced; Phase 3; Phase 3.1)

POF category ladder + individual 0.70×; Guardrail A + B; stricter; auto-reduce; integer; no silently negative; append-only; idempotent; no hidden revenue; no multi-attribution; **people presence/follows/likes not POF**; **chat-gift/donation separate revenue**; no ads→POF bypass; **`?/database design` → generated; tested.**

---

# 13. Concurrency, Transactions & Data Integrity

* **Atomic PostgreSQL transactions**; `SELECT FOR UPDATE`; `pg_advisory_xact_lock`; unique constraints; idempotency keys; `SERIALIZABLE`/retry where needed. 
* **Claim limits + inventory + campaign budget + settlement + reward credit + referral + chat-gift + donation** concurrency-safe; **no impossible state under concurrency** (Phase 7 §81). 
* **Append-only financial**; **no silent overwrite** (Phase 1 §14.1; Phase 3; Phase 7 §63). 
* **Optimistic concurrency** client-side + server authority. 
* **Outbox pattern** recommended for reliable events → async (notifications/analytics/recon) + **realtime**; **no event loss**; `pg_cron` + retry; **idempotent consumers.** 
* **24h-active sweep** idempotent + scheduled. 
* **Skill `?/database design`,`?/triggers` → generated + tested.**

---

# 14. Realtime & Synchronization

* **Supabase Realtime** (Postgres changes, Broadcast, Presence) where it improves UX: live order/status, notifications, dashboards, booking availability, **people-on-map presence + story updates + circle counts + follow**, **24h-active**. 
* **Realtime ≠ canonical financial DB**; clients refetch/verify authoritative state; **RLS applies.** 
* **Live location only while app open** (Phase 8 §8.2.2; Phase 3 §33.3). **Not** realtime financial source. 
* **Offline:** safe reads; connectivity for money + presence-critical. **Caching:** TanStack + Zustand; **conservative financial**; no Redis MVP. (Phase 7 §60–§62.)

---

# 15. Map Architecture (Phase 8 + PostGIS + MapLibre + MapTiler)

* **MapLibre** RN consumer + `maplibre-gl` admin console; **PostGIS** authoritative; **MapTiler** `MapDataProvider` (tiles/styles/geocode/reverse); provider-abstracted. 
* **Discovery path:** user location (`expo-location` + manual fallback) → **PostGIS** `ST_DWithin` + filters → **eligibility + people-presence + 24h-active + zoom-filter** → **organic vs sponsored separation (labeled)** → **ranking** → **MapLibre render**. Map renderer ≠ ranking. (Phase 7 §65.) 
* **People circles:** profile/emoji; **border segmented by active-post count; dots overflow >3; `MAX_BORDER_SEGMENTS~3`.** 
* **Medium view:** story-skip left/right + profile + name→profile + **prev/next** adjacent people. 
* **Map zoom engagement filtering:** zoomed-out high-engagement; zoomed-in more + lower thresholds. 
* **24h-active sole presence** + **follow-persistence (followed + no active posts)** + **unfollow** + **no 7-day TTL** + **live location only while app open** + **PRIVACY_EVENT** + **account deletion removes points.** 
* **No infinite scroll** + no-tiredness auto-pause etc. (Phase 3 §32.) 
* **Cost:** clustering, viewport, cached styles, server geo filter, controlled reverse geocode, debounced, **circle/zoom batching**; MapTiler request budget. **PostGIS GiST.**

---

# 16. Commerce Architecture (opt-in "Link"; Phase 1 + Phase 3 + 3.1)

```text
Map (person circle + business pin) → optional Link → Business/Activity → Select → Checkout → PaymentProvider(Paymob)
→ Verified Webhook → Transaction → Reward + Referral → Ledger → Fulfillment → Business Analytics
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
**PaymobAdapter initial** (Egypt); **`Subscription → BillingProvider → PaymentProvider`; Aura owns entitlements.** **Prepaid instrument** (Phase 3.1); no withdrawal MVP; no e-money; **Semi-Open Prepaid Card / CBE-licensed Stage-2 noted, not MVP**; **no hidden revenue.**

---

# 18. Notifications Architecture

```text
Event → Backend Decision → Notification Record (DB) → Push Service → Expo Notifications → FCM (Android) + APNs (iOS) → Device
```

**Expo Notifications**; FCM/APNs credentials via EAS; **server-side** decisions; **persisted**; **consent/opt-out**; transactional vs promotional (PDPL); **no PII in push**; **deep links.** Optional **n8n** behind backend (you `??`); not second backend. (Phase 7 §25–§26.)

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

* **Media:** Supabase Storage; separate buckets + policies; **expo-image-picker + controlled upload + validation; expo-image;** DB stores refs not binaries; CDN; image transforms; **PDPL.** (Phase 7 §23–§24; §56.) 
* **Storage:** public/business/activity/user/private/support; least-privilege. **No secrets in storage exposed.**

---

# 21. Security Architecture

* **Least privilege; server authority; RLS; secret isolation; webhook verify; idempotency; audit; encrypted transport (TLS); provider credential isolation; RBAC; data minimization.** (Phase 7 §111.) 
* **Secrets:** Supabase secrets + **Vault**; **service-role server-only**; `.env` gitignore; `EXPO_PUBLIC_*`/`PUBLIC_*` only public; **no secrets in client/logs/git.** 
* **Input validation (Zod); file-upload validation; rate limits; CSRF (SvelteKit); XSS; SQL injection (parameterized; RLS); account isolation; auth-not-just-UI.** 
* **PDPL 2020; audit; append-only; no PII in logs; consent; DSR; deletion/anonymization; retention; PRIVACY_EVENT.** 
* **No e-money withdrawal MVP; no client service-role; no provider key to client.** **`?/auth`,`?/database design` → generated + tested + `SECURITY.md`.**

---

# 22. Observability & Operations

* **Sentry** RN + SvelteKit + Edge Functions; traces; releases. 
* **Logs** INFO/WARN/ERROR; **no PII/secrets**; correlation ids. 
* **Supabase** metrics; **pg logs**; **Cron** monitoring; **provider** health; **business + people-engagement + financial** monitoring; **request correlation; incident runbook; restoration; PDPL.** 
* **Observability before scale** (Payment/Order/Transaction/Reward/Referral/Settlement/AI/Advertising/people-presence traceable). (Phase 7 §89–§90; §120.)

---

# 23. Environments, CI/CD, Deployment

* **Development / Staging / Production.** Local: **Supabase CLI + Docker** (**WSL2** Windows; **you `?/Docker`,`?/WSL2` → copy-paste + checklist; managed hosting reduces ops**); local Supabase + Postgres+PostGIS+Edge Functions; test payment; mocks; **no prod credentials.** 
* **Staging:** separate Supabase project + **EAS staging** + Cloudflare preview + provider sandbox + QA + pilot prep. 
* **Production:** separate Supabase + **EAS production** + Cloudflare + real + backups + monitoring + secrets. 
* **CI/CD GitHub Actions:** PR `tsc`, ESLint, Prettier, tests, generated-types, `supabase db lint`, migration check, build; release integration + **EAS Build/Submit** + **Cloudflare** + `supabase db push` + `functions deploy` + Playwright/Maestro. **Migration-based; committed; no manual prod schema.** (Phase 7 §83–§86.) **`?/Docker` not needed to read workflows; scaffolded.**

---

# 24. Consumer + Console technical flows (concrete)

**Consumer (RN+Expo+TS):** screens→hooks→`@aura/core`→Supabase/Edge→TanStack+Zustand→UI; secure-store; realtime; deep links; offline-safe; i18n/RTL; a11y; Sentry; Expo Notifications; `@maplibre/maplibre-react-native`. **EAS.**

**Console (SvelteKit+Tailwind+TS):** routes→load/actions→`@supabase/ssr`+Edge→server-authoritative views→UI; SSR; guards; Cloudflare; i18n; Sentry; **no client money writes.**

**Phase 8 consumer flow:** map→circle→medium view→optional Link→commerce; post story→24h-active→presence→follow→like→(optional chat-gift/donation). **No scroll.**

---

# 25. Scalability & Migration Path (Phase 7 §109; no premature)

```text
Stage 1 RN+Expo + SvelteKit + Supabase + PostgreSQL+PostGIS + Edge Functions
Stage 2 + Realtime + pgvector + caching(measured) + outbox
Stage 3 + dedicated search + warehouse + specialized workers + additional providers + read replicas
Stage 4 selective service extraction (measured; preserve contracts)
```

**No Redis/microservices/K8s/search-cluster/warehouse/vector-DB initially.** **No Kubernetes.** Provider swap preserves product contract. **`@aura/core` stable.** (Phase 7 §99–§105.)

---

# 26. Technical Decisions & ADRs

* `docs/adr/`; record context/options/decision/status/consequences. 
* **Key locked:** RN+Expo+TS consumer; SvelteKit+Tailwind+TS console (+optional NativeScript-Svelte); shared `@aura/core`; **Supabase+PostgreSQL+PostGIS+RLS+Edge Fn(TS)+Storage+Realtime+Cron+pgvector+Vault**; **MapLibre+MapTiler**; **Paymob+PaymentProvider**; **OpenAI+AIProvider (+n8n optional)**; **Expo Notifications→FCM+APNs**; **Sentry**; **Cloudflare+GitHub Actions+EAS+Supabase CLI+Docker(local)**; **server authority + integer piasters + append-only + idempotent + UTC + UUID + RLS + no service-role-in-client + no e-money-MVP + PDPL + Phase-8-first-class + Phase-3.1-ledger-surfaces + Phase-1-People-Activity + commerce-pay-through**; **modular monolith; no microservices/Redis/K8s**. 
* **Sync Phase 7 + Phase 7.1 + Reasons & Decisions.** **Keep Phase 1/3/3.1/3.3/5.1/8 consistent.**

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

Defines **architecture**. Not every table column, endpoint string, env value, CI YAML, Docker file, secret name, infra sizing, ADR number, sequence diagram, or `package.json` pin — those are **scaffolded in Phase 7.2 (implementation roadmap) + Phase 7.3 (repository & infrastructure) + implementation**, generated + run by you with my help.

---

# 29. Phase 7.1 Locked Outcome

> **React Native + Expo + TS consumer + SvelteKit + Tailwind + TS console + `@aura/core`, on Supabase/PostgreSQL+PostGIS+RLS+Edge Functions(TS)+Storage+Realtime+Cron+pgvector+Vault; server-authoritative, modular monolith, RLS-secure, integer-piaster append-only idempotent financial core (Phase 3/3.1 incl. chat-gift + donations + prepaid + ETA-visible POF + no e-money MVP), Phase-8 entertaining-first people layer first-class + no-scrolling + 24h-active + follow-persistence + live-location-when-open + PRIVACY_EVENT + commerce pay-through, provider-abstracted Paymob + MapTiler + OpenAI(+n8n) + Expo Notifications/FCM/APNs, Sentry observability, PDPL, GitHub Actions + EAS + Cloudflare + Supabase CLI + Docker(local); no microservices/Redis/K8s; weak `?` areas compensated with generated production-grade scaffolding + tests + commands.**

**Next:** **Phase 7.2 — Technical Implementation Roadmap** (ordered build phases + concrete steps), then **Phase 7.3 — Repository & Infrastructure Setup** (repo skeleton + migrations + RLS + auth + Edge Functions + CI + env + secrets + deploy). Tell me to proceed; I'll generate everything ready to run. 

---

**End of Phase 7.1 — Technical Architecture — Detailed Specification**
