# Phase 7 — Technology Stack — Detailed Specification

**Status:** LOCKED
**Date:** December 5, 2026
**Audience:** Product, Engineering, Architecture, DevOps, Security
**Companion Document:** `Reasons & Decisions — Phase 7.md`
**Depends On:** Phase 1, Phase 2, Phase 2.1, Phase 3, Phase 3.1, Phase 4, Phase 4.1, Phase 5, Phase 5.1, Phase 6, Phase 6.1, Phase 8
**Next Phase:** Phase 7.1 — Technical Architecture — Detailed Specification

> **v2 alignment note (December 20, 2026):** This technology-stack document predates the PP-Integrated, Virtual Items Policy Edition. Where it refers to the monetary referral architecture, five logical ledgers, prepaid/wallet accounts, the EGP 20,000 cap, 5% social/2% withdrawal fees, or old product domains, those references are **superseded by Phase 3 v2 and Phase 5.1 v2**. The stack choices themselves (React Native + Expo + TypeScript, SvelteKit + TypeScript, Supabase/PostgreSQL/PostGIS, provider abstractions) remain current; financial/domain implementation details must follow the **six-ledger architecture** (User Reward, Merchant, Platform + Payment Clearing, Tax, PP, Payout Balance), the **PP three-class/Payout Balance** model, and **non-financial attribution only**. Phase 7.1/7.2/7.3 financial schema, events, functions, and roadmap references are listed for v2 rebuild in Phase 5.1 v2 before implementation.

> **Revision note (v2 — skill-aligned restack):** The stack is restacked for a **full-stack TypeScript** developer whose strongest tools are **SvelteKit, React Native, Expo, TypeScript, Supabase, PostgreSQL, Figma, AI agents, n8n**, and whose weaker areas are **Flutter, Dart, PostgreSQL schema design, SQL functions/views/triggers, RLS, auth internals, REST-API authoring, Docker/WSL2, LLM API wiring**. Concretely: **Flutter + Dart is removed; React Native + Expo + TypeScript is the consumer-mobile stack; SvelteKit + Tailwind + TypeScript is the Business Console; TypeScript replaces Dart everywhere; Expo Router replaces go_router; Zustand + TanStack Query replace Riverpod; TypeScript types + Zod replace Freezed; @maplibre/maplibre-react-native replaces maplibre_gl; @supabase/supabase-js replaces supabase_flutter; expo-notifications replaces firebase_messaging; @sentry/react-native replaces sentry_flutter.** Supabase, PostgreSQL, PostGIS, RLS, Edge Functions (TypeScript), provider abstractions, server authority, integer-piaster finance, and all production-grade non-framework requirements are **unchanged**. The optional single-Svelte-stack note: **NativeScript-Svelte** can replace React Native + Expo for mobile if you prefer one Svelte framework across app + console; not locked.

> **Architecture and production-infrastructure update (December 21, 2026):** The selected application frameworks remain in place. Production uses managed Supabase services for the authoritative database, authentication, RLS, storage, and bounded realtime/API work; Cloudflare serves the web console and CDN/edge protections; a separately deployable, stateless worker service handles queued or long-running jobs. Do not make a single VPS the only production database, storage system, or application host. A VPS may host replaceable workers, but the provider/region and managed-compute choice require a latency, legal, cost, and recovery review before launch. The newer Phase 3 and Phase 5.1 models remain authoritative for financial/domain details.

---

# 1. Purpose

Phase 7 defines the **technology stack for Aura**.

The purpose of this phase is to convert the product requirements already established in the previous phases into a concrete technology selection.

This phase answers:

* What language is used?
* What application framework is used?
* What database is used?
* How is authentication handled?
* How is geospatial discovery implemented?
* How are maps rendered?
* How are payments integrated?
* Where are files stored?
* How are push notifications delivered?
* How is AI integrated?
* How is search implemented?
* How is analytics collected?
* How are errors monitored?
* How are background jobs scheduled?
* How is the application deployed?
* How are environments and dependencies managed?

This phase does **not** define the detailed technical architecture of every module. That is the responsibility of Phase 7.1.

---

# 2. Technology Strategy

Aura follows five technology principles.

## 2.1 Prefer a Small Core Stack

The MVP should not require a large collection of independent infrastructure services.

The preferred architecture is:

```text
React Native + Expo / SvelteKit
    ↓
Cloudflare edge ──────── static web + CDN + WAF
    ↓
Supabase managed core ── Auth + PostgreSQL/PostGIS + RLS + Storage + Realtime
    ├── Edge Functions ── short authenticated APIs + verified webhooks
    └── transactional outbox → queue → stateless worker compute
                                  ↓
                         external providers
```

Additional services are introduced only when they solve a concrete requirement. Workers are a workload boundary, not a microservice fleet: begin with one deployable worker image and split only when measured load or isolation needs justify it. The Business Console is a separate **SvelteKit** web app sharing a TypeScript core package, not a third backend.

---

## 2.2 Keep the Financial Core Centralized

Commerce, rewards, referrals, settlements, refunds, and financial reporting require a single source of truth.

The financial core therefore remains centered on:

```text
managed PostgreSQL transactions
+
Supabase Auth/RLS and server-side APIs
+
durable outbox events for non-transactional side effects
```

Financial calculations must not be distributed across mobile clients, web clients, or third-party SaaS platforms.

---

## 2.3 Keep Providers Replaceable

Third-party integrations must sit behind application-level provider interfaces.

Examples:

```text
PaymentProvider
MapProvider
AIProvider
NotificationProvider
StorageProvider
```

The business domain should not depend directly on Paymob, OpenAI, MapTiler, Firebase/APNs, or any other provider.

---

## 2.4 Client Applications Are Not Financial Authorities

The consumer application (React Native + Expo) and Business Console (SvelteKit) are presentation clients.

They can:

* request operations,
* display data,
* collect input,
* render maps,
* initiate checkout,
* show status.

They cannot determine:

* payment success,
* transaction completion,
* cashback entitlement,
* referral attribution or any referral-linked financial outcome (referral attribution is analytics-only),
* settlement,
* financial ledger state,
* or other authoritative financial outcomes.

---

## 2.5 Avoid Premature Distributed Infrastructure

The initial platform uses a **modular monolith** rather than microservices. A small stateless worker deployment is permitted for queued work; it does not own business truth or a separate database.

The technology stack must support clear domain separation without forcing operational complexity before Aura reaches meaningful scale.

---

# 3. Final Stack Overview

| Layer                     | Selection                                                   | Status                      |
| :------------------------ | :---------------------------------------------------------- | :-------------------------- |
| Consumer Application      | React Native + Expo + TypeScript                            | **Locked**                  |
| Consumer Navigation       | Expo Router                                                 | **Locked**                  |
| Consumer Styling          | Tailwind CSS via NativeWind + design tokens                 | **Locked**                  |
| Business Console          | SvelteKit + Tailwind CSS + TypeScript                       | **Locked**                  |
| Optional Mobile Variant   | No alternate mobile framework selected                      | **Not planned**             |
| State Management (UI)     | Zustand                                                     | **Locked**                  |
| State Management (Server) | TanStack Query                                              | **Locked**                  |
| Data Models / Validation  | TypeScript types + Zod                                      | **Locked**                  |
| Backend Platform          | Supabase                                                    | **Locked**                  |
| Database                  | PostgreSQL                                                  | **Locked**                  |
| Geospatial                | PostGIS                                                     | **Locked**                  |
| Backend Functions         | Supabase Edge Functions + TypeScript (bounded request work)  | **Locked**                  |
| Async Work                | Transactional outbox + durable queue + stateless workers    | **Required production pattern** |
| Database Jobs             | Supabase Cron / PostgreSQL scheduling (pg_cron)             | **Locked**                  |
| Authentication            | Supabase Auth                                               | **Locked**                  |
| Authorization             | PostgreSQL RLS + server-side authorization                  | **Locked**                  |
| Storage                   | Supabase Storage                                            | **Locked**                  |
| Vector Search             | pgvector                                                    | **Locked for AI use cases** |
| Map Rendering             | MapLibre via `@maplibre/maplibre-react-native`              | **Locked**                  |
| Map Data / Geocoding      | MapTiler Cloud                                              | **Initial provider locked** |
| Payments                  | Paymob behind PaymentProvider abstraction                   | **Initial provider locked** |
| Notifications             | Expo Notifications → Firebase Cloud Messaging + APNs        | **Locked**                  |
| Error Monitoring          | Sentry (`@sentry/react-native` + `@sentry/sveltekit`)       | **Locked**                  |
| Product Analytics         | First-party event system in PostgreSQL                      | **Locked for MVP**          |
| AI                        | OpenAI API behind AIProvider abstraction                    | **Initial provider locked** |
| AI Automation (optional)  | n8n behind backend boundary (you are `??`)                  | **Optional glue**           |
| Web / Edge                | SvelteKit on Cloudflare Workers; Cloudflare CDN/WAF          | **Locked**                  |
| Production Data Plane      | Managed Supabase project; isolated staging and production   | **Recommended baseline**    |
| Worker Compute             | Managed containers or replaceable VPS workers; no single-host dependency | **Provider to be selected** |
| Source Control            | GitHub                                                      | **Locked**                  |
| CI/CD                     | GitHub Actions                                              | **Locked**                  |
| Mobile Builds             | Expo Application Services (EAS Build) + EAS Submit          | **Locked**                  |
| Local Backend Environment | Supabase CLI + Docker                                       | **Locked**                  |
| Currency                  | EGP                                                         | **Locked for MVP**          |

---

# 4. Application Platform

Aura has two primary client applications plus a shared TypeScript core.

```text
                    Aura Platform
                         │
              ┌──────────┴──────────┐
              │                     │
      Consumer Application    Business Console
              │                     │
   React Native + Expo         SvelteKit + Tailwind
              │                     │
        iOS + Android          Web Browser
              │                     │
              └──────────┬──────────┘
                         │
                 @aura/core (TypeScript)
              types · zod schemas · api · domain
```

The applications share the same backend (Supabase) and core domain contracts via a shared TypeScript package. UI is not shared across the two frameworks; **types, validation (Zod), API clients, and domain logic are**.

---

# 5. Consumer Application

## 5.1 Framework

**React Native + Expo + TypeScript** is the primary consumer application framework.

React Native + Expo remains the locked application technology because:

* the product is mobile-first,
* iOS and Android are required,
* the map is a major UI surface,
* you have strong (`??`) skill in React Native + Expo,
* one TypeScript codebase reduces duplication,
* Expo removes native-toolchain friction (best on Windows/WSL2 for a solo developer),
* Expo provides OTA updates, EAS builds, a huge module ecosystem, and managed native integrations.

**Expo SDK** is the current stable line as of this phase's date; pin an exact version in `package.json` and commit the lockfile.

## 5.1a Skill alignment note

Flutter was considered (it is reliable) but **removed**: you flagged `?/Flutter`, a steep learning curve, and weakness on `?/Dart`. React Native + Expo + TypeScript maps to your `??` strengths. **Optional:** NativeScript-Svelte lets you build the mobile app in Svelte (`??/SvelteKit`) sharing the Svelte ecosystem with the Business Console; not locked, you remain open to it per "special scenarios."

---

# 6. TypeScript

## 6.1 Language

**TypeScript (strict mode)** is the application language for the consumer app, Business Console, shared core, and Supabase Edge Functions.

TypeScript version is pinned in `package.json`; commit the lockfile.

---

## 6.2 Language Rules

The codebase uses:

* `strict: true` (no implicit `any`, `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes` where practical),
* explicit types for domain-critical values,
* immutable data patterns (readonly, structural sharing; e.g. Immer where convenient),
* `async/await` + typed `Result`/error unions for expected failures,
* discriminated unions / sealed-style modeling,
* Zod runtime validation at trust boundaries (network, env, forms, Edge Function inputs),
* no floating `any`, no `@ts-ignore` without justification,
* generated types from the database (`supabase gen types typescript`),
* ESLint + Prettier,
* no `package-lock` drift; committed lockfile.

**Dart is removed.** No code-generation runner (`build_runner`) is required; `supabase gen types` + Zod replace Freezed.

---

# 7. Consumer Platform Targets

## 7.1 Android

Target:

```text
Android 7.0+ / API 24+
```

EAS Build produces the Android artifact. MapLibre RN + Expo modules set the practical baseline; min SDK is pinned in `app.json`/`eas.json`.

## 7.2 iOS

Target:

```text
iOS 15+
```

Release builds use the current Apple/Xcode toolchain supported by the pinned Expo SDK. EAS Build can build iOS on Expo's macOS cloud (no local macOS required); EAS Submit targets App Store Connect.

---

# 8. Business Console

## 8.1 Framework

The Business Console uses:

**SvelteKit + Tailwind CSS + TypeScript** (locked).

SvelteKit (not a second application framework on top of mobile — it is the **web** app) is chosen because:

* you have strong (`??`) SvelteKit skill,
* it is production-grade, SEO-friendly, fast, and TypeScript-native,
* Tailwind matches your comfortable Tailwind skill,
* it shares `@aura/core` TypeScript types/Zod schemas/API client with the consumer app,
* it can call the **same Supabase** backend + Edge Functions with no separate backend,
* it deploys cleanly to **Cloudflare Pages / Cloudflare Workers**.

## 8.2 Why a separate SvelteKit web app (not Flutter Web / not Expo Web)

The Business Console requires dashboards, tables, forms, activity management, catalog management, orders, financial views, analytics, team management. A web-native framework you know well produces a better, faster, more accessible production console than shipping a mobile framework to the browser. It still shares domain models, validation, service abstractions, and generated DB types via `@aura/core`. You noted SvelteKit can also run on **NativeScript**; optionally, `svelte-native`/`NativeScript-Svelte` could reuse Svelte for mobile, but mobile remains React Native + Expo by default.

## 8.3 Consumer mobile is NOT web

The consumer app is mobile-first React Native + Expo. (Expo Web exists as an optional target but is not the Business Console.)

---

# 9. State Management

## 9.1 Zustand (UI state) + TanStack Query (server state)

* **Zustand** for client/UI state (selected tab, modal, filters, temp form, session-adjacent cache).
* **TanStack Query** for server state (orders, activities, profiles, analytics, caching, invalidation, retries, optimistic updates), calling Supabase/Edge Functions.

State must not become a replacement for the database. Server truth remains on Supabase.

## 9.2 Responsibilities

State manages:

* session state,
* user state,
* business context,
* current location,
* discovery queries,
* activities / people stories,
* orders, bookings,
* analytics, notifications,
* cached server state, loading, error states.

## 9.3 Server State vs UI State

```text
Server State (TanStack Query + Supabase)
- Orders, Activities, Transactions, Business Profile, Analytics, Map presence

UI State (Zustand)
- Modal open/closed, selected tab, filters, temporary form, local presentation
```

Server truth remains on Supabase. **Financial data uses conservative caching** (`fresh | stale | pending | unknown`); never present cached financial data as newly confirmed.

---

# 10. Navigation

## 10.1 Expo Router (consumer) + SvelteKit routing (console)

* **Expo Router** (file-based, TypeScript) for the consumer app: deep links, auth guards, typed routes.
* **SvelteKit** file-based routing for the Business Console web app.

## 10.2 Routing Requirements

Routing must support:

* authentication guards,
* business-role guards,
* deep links (incl. notification + payment + map-post links),
* activities + people stories + map circles,
* businesses,
* checkout,
* orders,
* referrals,
* notifications,
* support tickets,
* web URLs for Business Console views.

---

# 11. Data Modeling

## 11.1 TypeScript types + generated DB types

* Hand-authored domain types + **Zod schemas** for runtime validation.
* Database types generated via `supabase gen types typescript`.
* Shared in `@aura/core`.

No Dart Freezed / no `json_serializable` / no `build_runner`.

## 11.2 Validation

Zod validates at every trust boundary: API request/response, Edge Function I/O, env, forms, webhook payloads (after provider verification).

## 11.3 Model Principles

* immutable models,
* enums via TS `enum`/const objects or Zod enums,
* API responses + DTOs typed,
* **financial values use integer minor units, never floats.** For EGP: `1 EGP = 100 piasters`; store `BIGINT`.

---

# 12. Backend Platform

## 12.1 Supabase

Supabase is the primary backend platform.

```text
PostgreSQL · Auth · Storage · Realtime · Edge Functions · Database API · Extensions · Backups · Local Development
```

Supabase's architecture centers services around a full PostgreSQL database rather than a proprietary database abstraction.

**Skill note:** you're `??` on Supabase; you're `?` on `database design`, `RLS`, `functions`, `views`, `triggers`, `auth`, `REST APIs`. Production-grade still requires this. **I'll generate the SQL migrations, RLS policies, functions, triggers, views, and auth wiring and explain them; you run `supabase` CLI + review.** Keep complexity minimal; prefer simple patterns; put business logic in Edge Functions + app rather than intricate DB triggers where practical, while keeping RLS as the security boundary.

---

# 13. PostgreSQL

## 13.1 Database

**PostgreSQL** is Aura's canonical transactional database.

It stores identities, businesses, locations, activities, catalog, orders, payments, transactions, rewards, referrals, social data, **people stories (Phase 8)**, analytics events, subscriptions, advertising records, AI configurations, audit data, financial ledgers.

## 13.2 Version Strategy

Application doesn't hardcode a minor version; Supabase manages it. Migrations use features supported by the production Supabase environment. Self-hosted baseline: recent PostgreSQL 17 line.

---

# 14. PostGIS

## 14.1 Geospatial Database

**PostGIS** is mandatory.

Powers nearby business discovery, nearby activities, **people-on-map presence + 24h-active (Phase 3 §33 / Phase 8)**, distance, radius filtering, geographic service areas, location-based merchant config, geographic analytics, **map zoom engagement filtering**.

## 14.2 Location Representation

Geographic point types; `location = POINT(longitude, latitude)`; GiST spatial indexes. **Live-location streams only while app is open (Phase 8 §8.2.2).**

---

# 15. Search

## 15.1 Initial Search Engine

No Elasticsearch/OpenSearch/Algolia/Meilisearch for MVP. PostgreSQL full-text + trigram + filters + PostGIS.

## 15.2 Search Responsibilities

Keyword, exact/prefix, category, geographic, business/activity/people filtering, sorting, discovery queries.

## 15.3 Future Search Upgrade Trigger

Dedicated search engine only when latency/throughput/ranking/volume prove PostgreSQL insufficient. Until then **PostgreSQL Search = Default**.

---

# 16. Map Rendering

## 16.1 Rendering Engine

**MapLibre** via **`@maplibre/maplibre-react-native`** (RN/Expo binding; Android + iOS; vector tiles, GeoJSON, custom styles, annotations, layers). Consumer app target. (SvelteKit console may use `maplibre-gl` JS for any admin map.)

## 16.2 Circle UI (Phase 8)

Map renders **people circles**: profile pic/emoji, border segmented by active-post count, dots-border on overflow; medium view with story-skip + prev/next; map zoom filtering. Map renderer does not perform business ranking.

---

# 17. Map Data Provider

## 17.1 Initial Provider

**MapTiler Cloud** (vector tiles, styles, geocoding, reverse geocoding). You're `?` on PostGIS geocoding internals; provider boundary keeps you safe.

## 17.2 Provider Boundary

```text
MapDataProvider
├── getStyle()
├── getTileSource()
├── geocode()
└── reverseGeocode()
```

No MapTiler-specific logic in business code.

---

# 18. Authentication

## 18.1 Supabase Auth

Supabase Auth for consumer, business, staff accounts; session management; JWT; supported email/OTP/social; RLS integration. Skill note `?/auth` → I'll provide auth wiring + RLS; you review.

**Supabase client:** `@supabase/supabase-js` + Expo secure storage adapter on mobile; SvelteKit `@supabase/ssr` on web.

---

# 19. Authorization

Two layers: Application Rules + PostgreSQL RLS.

## 19.1 Application Authorization

Screens/controls/actions visible.

## 19.2 Database Authorization

**RLS is the authoritative boundary for client-accessible DB operations.** Skill note `?/RLS` → I'll generate policies; you run + test. Least privilege.

## 19.3 Service-Role Keys

Service-role/secret keys **never** in client code, web, mobile binaries, public config. Backend-only.

---

# 20. Supabase Client Integration

* Consumer: `@supabase/supabase-js` + `expo-secure-store` adapter.
* Console: `@supabase/supabase-js` + `@supabase/ssr`.
* Generated types via `supabase gen types typescript`.

## 20.1 Client Responsibilities

Auth, authorized reads, authorized simple writes, realtime, storage, Edge Function invocation.

## 20.2 Critical Operations

Server-side controlled execution (Edge Functions + DB transactions):

```text
Create payment intention · Confirm fulfillment · Create financial transaction · Calculate rewards · Create settlement · Apply refund · Record non-financial referral attribution · Launch paid campaign · Gift · Donation
```

No unrestricted client-side writes to financial tables. **You're `?` on REST/functions/triggers → I'll author + secure these Edge Functions + RLS.**

---

# 21. Edge Functions

## 21.1 Runtime

**Supabase Edge Functions** + **TypeScript** (Deno-compatible runtime). TypeScript is your `??`. Authenticated APIs, webhooks, third-party integrations, short-lived server ops.

## 21.2 Edge Function Responsibilities

Authenticated request/response operations, payment-provider initiation and verified webhooks, authorization, signed upload/download URLs, bounded provider calls, and short server actions. Financial state transitions are committed atomically in PostgreSQL transactions/functions. Edge Functions are not unbounded workers or the sole durable record of a job.

## 21.3 Function Design

Small, stateless, **idempotent**, authenticated, independently observable. No long-running work in Edge Functions. Zod-validate inputs. Skill note `?/functions` → I'll scaffold.

---

# 22. Scheduled Jobs

**Supabase Cron / pg_cron** initiates bounded, idempotent schedules such as expiry and reconciliation. Durable or long-running tasks are written to a queue through a transactional outbox and processed by stateless workers. Retries, dead-letter handling, job age, and duplicate delivery are observable; workers must be safe to restart.

---

# 23. Storage

## 23.1 Supabase Storage

Object storage for business images, activity media, product images, avatars, social content, support attachments, and private documents. Uploads use short-lived signed URLs and server-validated ownership, size, content type, and visibility. Private originals are not public by default; serve approved derivatives through the CDN. Keep provider storage behind `StorageProvider`.

## 23.2 Storage Separation

```text
public_derivatives · business_assets · activity_media · user_assets
private_originals · private_documents · support_attachments
```

Exact buckets finalized in implementation. **`expo-image-picker`** + controlled upload; **`expo-image`** rendering.

---

# 24. Media Strategy

Binaries outside PostgreSQL. DB stores object id, metadata, ownership, visibility, references. `expo-image-picker` input → validated → controlled storage upload.

---

# 25. Push Notifications

## 25.1 Expo Notifications → FCM + APNs

**Expo Notifications** (`expo-notifications`) wraps **Firebase Cloud Messaging (Android)** + **Apple Push Notification service (APNs, iOS)**; EAS + FCM/APNs credentials. You're `?` on push internals → I'll wire it.

## 25.2 FCM/APNs Scope

Push transport + device-token management + delivery. Not auth/database/analytics/data store. Supabase remains core.

---

# 26. Notification Architecture

```text
Business Transaction → Outbox Event → Notification Worker → Notification Record → Expo/FCM/APNs → Device
```

The notification record and user preferences are authoritative in PostgreSQL. Push delivery is an asynchronous, retryable side effect; a provider timeout does not roll back a completed transaction. n8n is optional and must not sit in a critical financial or notification-delivery path.

---

# 27. Payments

## 27.1 Initial Payment Provider

**Paymob** (Egypt). Provider abstraction:

```text
Aura Domain → PaymentProvider → PaymobAdapter → Paymob
```

No direct Paymob terminology in domain. Payment, gift, and donation flows use provider abstractions and the server-authoritative Phase 3 v2 / Phase 5.1 v2 PP and Payout Balance model; PP is not a cash wallet.

---

# 28. Paymob Integration Model

Paymob **Payment Intention API** initiated **from backend** (Edge Function). Aura:

```text
Backend → Create Payment Intention → Safe checkout info → Client presents provider checkout → Provider processes → Callback/webhook → Backend verifies → Backend updates payment
```

---

# 29. Payment Authority

Frontend never source-of-truth. `Frontend Result = UX Signal`; `Verified Webhook/Callback = Payment Authority`. Skill note `?/REST`/`?/auth` → I'll implement verification + idempotency.

---

# 30. Payment Security

Server-side secrets, **HMAC verify** webhook, correlate provider IDs, **idempotency**, reject duplicates, preserve provider refs, log lifecycle. Payment confirmation never directly grants PP or changes Payout Balance outside the authoritative server-side flow.

---

# 31. Payment Provider Abstraction

```text
createPaymentIntent() · getPaymentStatus() · handleWebhook() · refundPayment() · createRecurringAgreement() · cancelRecurringAgreement() · reconcilePayment()
```

---

# 32. Subscription Billing

`Subscription → BillingProvider → Payment Provider`. Recurring where supported. Aura owns entitlements. Merchant and AI subscriptions follow the current Phase 3 v2 commercial model; referrer subscriptions are retired.

---

# 33. Gateway Costs

Provider fees not Aura revenue; actual provider charges recorded + passed through; no artificial markup.

---

# 34. AI Platform

## 34.1 Initial Provider

**OpenAI API** behind `AIProvider`. Skill note `?/LLM APIs` → I'll wire securely + meter; **you're `??` on AI agents + n8n** for optional orchestration glue, still behind backend boundary + provider abstraction. **No client receives an API key.**

## 34.2 API Pattern

Backend-only; approved business context; tool access; usage accounting; safety; conversation state; model selection. Business-level data isolation.

---

# 35. AI Model Strategy

Configuration-driven; cost-efficient default for high-volume; higher-capability selectively. (Model pinned in config; verify current OpenAI line at build time.)

---

# 36. AI Provider Portability

Support OpenAI → future provider → self-hosted, without changing business entities/activities/catalog/booking/customer contracts/AI usage accounting. (Phase 3.3 Full Openness; Phase 1 entertainment+commerce contracts preserved.)

---

# 37. AI Knowledge Store

PostgreSQL + **pgvector**. No separate vector DB for MVP. Skill `?/database design` → I'll provide schema.

---

# 38. AI Retrieval

Business Scope → Structured Filters → Keyword/Metadata → Vector Similarity → Context → LLM. Never cross-business data.

---

# 39. Vector Index

**HNSW** preferred. pgvector.

---

# 40. AI Usage Metering

`business_id · plan · feature · model · usage · timestamp · cost`. Subscription entitlements, limits, billing, analytics, cost control. (Phase 3.1 AI #7–#9 + cost guardrails.)

---

# 41. Product Analytics

## 41.1 MVP Decision

No external analytics platform for core MVP. First-party event system in PostgreSQL. (Phase 4 metrics.)

---

# 42. Analytics Event Architecture

Client/Backend Event → Canonical Event → PostgreSQL Event Store → Aggregation → Product Metrics → Business Analytics.

---

# 43. Event Types

Includes `activity_view`, `activity_action`, `claim_created`, `checkout_started`, `payment_started`, `payment_completed`, `transaction_completed`, `booking_created`, `redemption_completed`, `save_created`, `follow_created`, `referral_attributed`, `campaign_viewed`, `campaign_clicked`, `ai_session_started`, **`people_story_view`**, **`people_story_tap`**, **`people_story_like`**, **`people_follow_created`**, **`map_presence_active`** (Phase 8). Final taxonomy in Phase 7.1.

---

# 44. Business Analytics

Derived metrics: Activity Views, Meaningful Actions, Orders, Completed Transactions, GTV, Repeat Customers, Referral GTV, Campaign Delivery, AI Sessions, **People Engagement (views/taps/likes/follows, Phase 8)**.

---

# 45. Error Monitoring

## 45.1 Sentry

**Sentry**; `@sentry/react-native` (consumer) + `@sentry/sveltekit` (console); Edge Function errors; traces; release; diagnostics. (You can rely on me to configure.)

---

# 46. Logging

INFO / WARNING / ERROR. No sensitive financial/identity in unrestricted logs. Prefer `event_id, transaction_id, order_id, business_id, request_id`.

---

# 47. Secrets Management

## 47.1 Supabase Secrets

Server credentials in Supabase secrets (Edge Functions). Never client.

## 47.2 Vault

**Supabase Vault** for sensitive secrets in Postgres. (`pgsodium` pending deprecation.)

## 47.3 Secret Rules

Never in client code: Payment secret keys, OpenAI keys, FCM/APNs server creds, Map management secrets, Service-role keys. (Use `.env` + `.env.example`, gitignore; you're `?/auth`/secrets → I'll structure.)

---

# 48. Environment Management

```text
Development · Staging · Production
```

## 48.1 Development

Local coding, local Supabase, test payment creds, mocks, unit/integration tests. **Skill `?/Docker`,`?/WSL2` → I'll give exact commands; Supabase CLI can run local via Docker; you don't need deep Docker knowledge.**

## 48.2 Staging

E2E, provider integration, QA, release candidates, pilot prep. Separate Supabase project + EAS `staging` profile.

## 48.3 Production

Real customers/businesses/transactions/payments/analytics/financial records. Separate Supabase project + EAS `production` + Cloudflare.

---

# 49. Local Development

```text
Supabase CLI + Docker
```

`supabase init` + `supabase start`. Reproduce: React Native + Expo + Supabase Local + Postgres + PostGIS + Edge Functions without production credentials. **You're `?/Docker`,`?/WSL2` → I'll provide copy-paste commands + a setup checklist.**

---

# 50. Local Development Principle

Critical platform reproducible locally without production credentials.

---

# 51. Dependency Management

## 51.1 Version Policy

Explicit constraints + committed lockfile (`package-lock.json`/`pnpm-lock.yaml`). No floating versions. Monorepo via `npm workspaces`/`pnpm`.

## 51.2 Upgrade Policy

Intentional upgrades; must pass `tsc`, ESLint, unit, integration, build, critical user journeys before production.

---

# 52. Baseline Dependency Set

React Native + Expo + TypeScript + SvelteKit. (Exact versions pinned at scaffold time against current registries; **I'll provide the `package.json`.** Representative set:)

**Consumer (React Native + Expo):**

```json
{
  "expo": "~55.0.0",
  "react-native": "*",
  "typescript": "~5.9.0",
  "expo-router": "*",
  "@supabase/supabase-js": "*",
  "expo-secure-store": "*",
  "zustand": "*",
  "@tanstack/react-query": "*",
  "zod": "*",
  "@maplibre/maplibre-react-native": "*",
  "expo-location": "*",
  "expo-notifications": "*",
  "expo-image-picker": "*",
  "expo-image": "*",
  "expo-linking": "*",
  "expo-constants": "*",
  "expo-splash-screen": "*",
  "expo-status-bar": "*",
  "nativewind": "*",
  "tailwindcss": "*",
  "@sentry/react-native": "*",
  "i18next": "*",
  "react-i18next": "*",
  "expo-localization": "*"
}
```

**Consumer dev:** `typescript`, `eslint`, `prettier`, `jest`, `jest-expo`, `@testing-library/react-native`, `maestro`/`detox` (E2E), `eas-cli`.

**Business Console (SvelteKit + Tailwind + TS):**

```json
{
  "@sveltejs/kit": "*",
  "@sveltejs/adapter-cloudflare": "*",
  "svelte": "*",
  "typescript": "*",
  "vite": "*",
  "tailwindcss": "*",
  "@supabase/supabase-js": "*",
  "@supabase/ssr": "*",
  "zod": "*",
  "zustand": "*",
  "@tanstack/svelte-query": "*",
  "@sentry/sveltekit": "*",
  "svelte-i18n": "*",
  "maplibre-gl": "*"
}
```

**Shared `@aura/core`:** TypeScript + Zod + generated Supabase types.

> No Dart, no `supabase_flutter`, no `flutter_riverpod`, no `go_router`, no `freezed`, no `json_serializable`, no `build_runner`, no `firebase_messaging`, no `sentry_flutter`, no `maplibre_gl`, no `geolocator`, no `image_picker`, no `url_launcher`.

---

# 53. Location Services

**`expo-location`** for device location: current, last known, updates, permission state, service state, distance. Manual location fallback. Phase 8 live-location only while app open.

---

# 54. Location Privacy

Requested only where needed, explained, legitimate purpose, minimized, access-controlled. Manual fallback. Phase 3 §33 + PDPL.

---

# 55. External URL Handling

**`expo-linking`** / RN `Linking`. Payment checkout, business websites, phone, email, map links, external resources, **notification + map-post deep links**.

---

# 56. Image Input

**`expo-image-picker`** + **`expo-image`**; validated; controlled storage upload. **`expo-media-library`** optional.

---

# 57. Web Hosting

## 57.1 Business Console Hosting

SvelteKit web app → **Cloudflare Workers** (`@sveltejs/adapter-cloudflare`) for SSR and **Cloudflare CDN** for static assets. Preview and production environments use separate configuration. Cache only public, non-personal assets; authenticated business data is private and authorization-checked on every request.

## 57.2 Hosting Rule

Cloudflare provides web delivery, WAF/rate controls, and CDN—not the canonical data store. Domain and financial logic remain in the Supabase/PostgreSQL application boundary. Keep Cloudflare-specific code limited to adapters and deployment configuration.

## 57.3 Production Compute Boundary

Supabase Edge Functions serve short-lived request work. Queue consumers, media transcoders, and other long-running workloads run in a stateless container service, deployed independently and scaled by queue depth/concurrency. A VPS is acceptable for an early worker deployment only if workers are replaceable and the queue, database, object store, secrets, backups, and monitoring remain external managed services. No single VPS is the only copy of user data or the only production node.

---

# 58. Domain Separation

```text
app.aura.example      consumer web target (optional)
business.aura.example Business Console (SvelteKit)
api.aura.example      reserved; not required if Supabase endpoints used directly
```

Actual production domains finalized in infra setup.

---

# 59. CDN Strategy

Cloudflare serves console/static assets and approved media derivatives. Use private signed access for user-specific or restricted media; never publicly cache authenticated responses, personal data, or financial data. Validate cache headers and purge behavior for takedowns and privacy requests.

---

# 60. Caching

## 60.1 Client Caching

TanStack Query caches server state; Zustand holds transient presentation state. Use viewport-keyed, bounded discovery caches and prefetch only likely next content. Cache invalidation follows authoritative server events. **No Redis initially**; add a shared cache only after profiling demonstrates a need.

## 60.2 Financial Data

Conservative; `fresh|stale|pending|unknown`; never present cached as confirmed.

---

# 61. Offline Strategy

No fully offline transactional marketplace. Safe reads + local interaction state. Requires connectivity: Payment, Order completion, Redemption, Refund, Settlement, Reward.

---

# 62. Data Synchronization

**Supabase Realtime** delivers bounded product updates: order status, notification badges, booking availability, story changes, and low-frequency presence. It is not the canonical financial database, a durable job queue, a media transport, or a high-frequency location-stream service. Clients treat realtime messages as invalidation/update hints and refetch authoritative records. If measured presence fan-out or update rates exceed practical limits, introduce a dedicated ephemeral realtime service behind the existing domain contract.

---

# 63. Financial Data Path

```text
Client → Authorized Request → Server Logic → PostgreSQL Transaction → Ledger → Derived View → Client
```

Client never writes financial ledger directly. (Skill `?/database design`/`?/triggers` → I'll build; you run + test.)

---

# 64. Commerce Technology Path

```text
React Native + Expo → Supabase Auth → Edge Function → Order → PaymentProvider → Paymob → Verified Callback → Transaction → Reward Engine → Ledger
```

---

# 65. Discovery Technology Path

```text
App → User Location → PostGIS Query → Eligibility + People-presence + 24h-active + zoom filter → Organic/Sponsored separation → Ranking → MapLibre (circles + medium view)
```

---

# 66. Business Experience Technology Path

```text
SvelteKit + Tailwind + TS → Supabase Auth → RLS/Server Authorization → Business Domain → Activities/Catalog/Orders/Analytics + People-activity → Dashboard
```

---

# 67. AI Technology Path

```text
Consumer/Console → Supabase Edge Function → Context Validation → Retrieval (PostgreSQL + pgvector) → AIProvider → OpenAI → Validated Result → Client
```

No unrestricted model key to client. Optional n8n behind backend (you `??`).

---

# 68. Advertising Technology Path

```text
Business → Campaign Builder → Budget Authorization → Campaign → Delivery Engine → Impression/Action Events → Billing → Analytics
```

Separate from organic ranking. (Phase 3.1 advertising.)

---

# 69. Subscription Technology Path

```text
Business → Plan Selection → BillingProvider → Payment → Verified Billing Event → Subscription State → Entitlements
```

Aura owns entitlements.

---

# 70. Package Architecture

Monorepo:

```text
apps/
  consumer/      React Native + Expo + TS (Expo Router)
  business/      SvelteKit + Tailwind + TS
packages/
  core/          @aura/core: types · Zod · api · domain (no RN/Svelte deps)
  supabase/      generated types · clients · RLS helpers
  design-tokens/ shared tokens (Tailwind/NativeWind + SvelteKit)
  config/        eslint/tsconfig shared
supabase/
  migrations/    SQL migrations (you run; I generate)
  functions/     Edge Functions (TypeScript)
```

Exact repository layout in Phase 7.3. **Skill `?/database design` → I'll generate migrations + RLS.**

---

# 71. Shared Code

Shared (TS package): models, enums, Zod validation, API abstractions, financial display types, localization primitives, error types, provider interfaces. Consumer-only vs console-only isolated. **UI not shared across RN + SvelteKit.**

---

# 72. Design System

Consumer: NativeWind (Tailwind) + shared tokens + reusable components; console: SvelteKit + Tailwind + same tokens. (You're `??/Figma`,`?/Photoshop`,`?/Illustrator`,`?/XD` → design in Figma first; export tokens.) Supports LTR/RTL, mobile/tablet/desktop-web, English/Arabic.

---

# 73. Internationalization

Consumer: **i18next + react-i18next + expo-localization**. Console: **svelte-i18n**. English + Arabic. RTL, Arabic numbers, EGP formatting, translated validation/notifications, localized dates, business content. (Your `??/Figma` + design skill helps; I'll provide strings + RTL layout guidance.)

---

# 74. Accessibility

Semantic labels (RN `accessibility*` + Svelte a11y), screen readers, scalable text, keyboard web, contrast, focus, reduced motion, non-color-only state. (RN + SvelteKit both support.)

---

# 75. Testing Stack

```text
Unit · Integration · E2E
```

Consumer: **Jest + jest-expo + React Native Testing Library**; **Maestro** (or Detox) E2E. Console: **Vitest + Testing Library (Svelte)** + Playwright E2E. Shared core: Vitest. Backend: SQL tests + Edge Function tests.

---

# 76. Unit Testing

Financial calc, reward, referral, eligibility, state transitions, validators, ranking, date, i18n, Zod schemas. **You're `??` on TS → tests guard; I'll scaffold.**

---

# 77. Integration / Widget / Component Testing

Forms, activity creation, checkout, dashboards, error/loading, a11y, responsive. RN component tests + Svelte tests.

---

# 78. Integration Testing

```text
App ↔ Supabase ↔ Auth ↔ DB ↔ Edge Functions
```

Controlled environments. (Skill `?/database design`/`?/functions`/`?/triggers` → I'll provide test SQL + seeds.)

---

# 79. End-to-End Testing

Primary E2E (entertainment-first + commerce + business):

```text
Business Registration → Business Setup → Product/Activity Creation → Publish
→ Consumer Discovery on Map (people circle + business) → View
→ (Optional) Link to Business → Order → Payment → Verified Webhook → Transaction → Reward → Fulfillment → Business Analytics
```

Plus people-layer E2E (Phase 8): post 24h-active story → appears as circle → medium view skip → follow → like → optional chat-gift/donation. Consumer Maestro; console Playwright.

---

# 80. Payment Testing

```text
Success · Failure · Timeout · Duplicate Callback · Late Callback · Refund · Partial Refund · Chargeback · Webhook Replay
```

---

# 81. Concurrency Testing

```text
Claim Limits · Inventory · Payment Webhooks · Reward Credits · Refunds · Referral Attribution · Campaign Budgets · Settlement State · 24h-active sweep · follow/unfollow
```

No two simultaneous requests create impossible state. (Postgres transactions + `SELECT FOR UPDATE`/advisory locks + idempotency; `?/database design` → I'll build.)

---

# 82. Security Testing

RLS tests, authorization, role boundary, secret exposure, webhook authenticity, API abuse, input validation, file-upload, rate limit, account isolation, **service-role key not in client**.

---

# 83. CI/CD

## 83.1 GitHub Actions

PR minimum: `tsc --noEmit`, ESLint, Prettier check, `npm test`, generated-types check, `supabase db lint`, migration check, build. Release adds integration, build (EAS + SvelteKit), deploy checks, Playwright/Maestro. (You can copy my provided workflows; `?/Docker` not needed to read them.)

---

# 84. Build Artifacts

Consumer iOS + Android (**EAS Build** + **EAS Submit**), SvelteKit console (Cloudflare). Traceable to Git commit, version, env, pipeline. (You're `??/Premiere`/`??/After Effects` for demo/marketing assets — great for a portfolio/demo build.)

---

# 85. Release Strategy

SemVer `MAJOR.MINOR.PATCH`; separate app build number (EAS) + SvelteKit version. EAS channels `development|staging|production`; Cloudflare preview/prod.

---

# 86. Database Migration Strategy

Migration-based; source-controlled `supabase/migrations`; `supabase db diff/pull/push`; no manual prod schema edits. (Skill `?/database design`/`?/triggers` → I'll generate migrations + RLS + functions; you run + review.)

---

# 87. Database Extension Strategy

`PostGIS`, `pgvector`; `pg_cron`; `pgcrypto`/`uuid-ossp` as needed; controlled schemas; documented.

---

# 88. Vector Search Boundary

Semantic retrieval where measurable; AI business knowledge, semantic search, future recommendations. Not embeddings for everything. pgvector.

---

# 89. Observability Model

Application (crashes, exceptions, latency, regressions); Platform (Edge Function errors, DB health, jobs, provider failures); Business (payments, orders, settlements, refunds, campaigns, rewards, people engagement). Sentry + Supabase + logs.

---

# 90. Request Correlation

`request_id · operation_id · transaction_id · order_id · provider_reference`. Trace Customer Action → Backend → Provider → Callback → Transaction → Financial Record. (REST/functions `?` → I'll wire.)

---

# 91. Third-Party Provider Policy

Purpose · Owner · Credentials · Environment · Cost · Failure Mode · Fallback · Replacement Boundary. No hidden critical dependency.

---

# 92. Initial Third-Party Dependency Map

| Provider | Purpose | Criticality |
| :-- | :-- | :-- |
| Supabase | Backend platform | Critical |
| Paymob | Payments | Critical for transactions |
| MapTiler | Map/geocoding data | Critical for location UX |
| Firebase / APNs (via Expo) | Push delivery | Important |
| Sentry | Monitoring | Important |
| OpenAI | AI | Optional until AI launch |
| n8n | AI/workflow automation (optional, behind backend) | Optional (you `??`) |
| Cloudflare | Console hosting + CDN | Important |

---

# 93. Provider Failure Principles

Distinguish Internal / Provider / Network / User / Unknown. Provider-unavailable ≠ payment-failed. Unknown payment unresolved until verified.

---

# 94. Cost Management

Predictable cost centers: DB, storage, map, payment, AI, push, monitoring, web delivery.

---

# 95. Cost Guardrails

Controls for AI Spend, Map Requests, Edge Function Usage, Advertising Delivery, Storage Growth, Analytics Event Volume. (Phase 3.1 + Phase 5.1.)

---

# 96. AI Cost Guardrails

plan entitlement, session/spend limits, model selection, context size, tool access. No low-tier unlimited exposure. (You `?/LLM APIs` → I'll implement.)

---

# 97. Map Cost Guardrails

Viewport-aware queries, clustering, cached styles, server-side geo filtering, controlled reverse geocoding, debounced search, **circle/zoom batching**. MapTiler request volume = engineering cost.

---

# 98. Payment Cost Guardrails

Record actual provider charges; `provider · payment_method · provider_fee · tax_on_fee · transaction_reference`.

---

# 99. No Redis Initially

No Redis MVP. Postgres + Supabase Realtime + TanStack Query/Zustand cache. Add later for demonstrated workload.

---

# 100. No Microservices Initially

Modular monolith; no separate microservices. Demonstrated reason required.

---

# 101. No Dedicated Data Warehouse Initially

No BigQuery/Snowflake/Redshift/ClickHouse for MVP. PostgreSQL. Warehouse later if justified.

---

# 102. No Dedicated Vector Database Initially

pgvector, not Pinecone/Weaviate/Milvus/Qdrant.

---

# 103. No Dedicated Search Cluster Initially

PostgreSQL search first.

---

# 104. No Custom API Gateway Initially

Supabase gateway/auth/function layer; no Kong/NGINX/AWS API Gateway for MVP.

---

# 105. No Custom Kubernetes Infrastructure

No Kubernetes MVP. (You're `?/Docker`; managed Supabase + EAS + Cloudflare reduce ops.)

---

# 106. Web vs Mobile Responsibility

```text
Consumer → React Native + Expo (mobile; optional web)
Business → SvelteKit + Tailwind (web)
Backend → Supabase
Maps → MapLibre
Payments → PaymentProvider / Paymob
AI → AIProvider / OpenAI (+ optional n8n behind backend)
```

---

# 107. Technology-to-Product Mapping

| Product Requirement | Technology |
| :-- | :-- |
| Mobile-first discovery | React Native + Expo + TS |
| People circles + 24h-active stories + medium view (Phase 8) | MapLibre RN + PostGIS + Supabase |
| Business dashboard | SvelteKit + Tailwind + TS |
| Authentication | Supabase Auth |
| Business roles | RLS + server authorization |
| Local discovery + zoom filtering | PostGIS + PostGIS queries |
| Map | MapLibre |
| Geocoding | MapTiler |
| Commerce | PostgreSQL + Edge Functions |
| Payments | Paymob + PaymentProvider |
| Gifts + donations (Phase 3 v2/8) | Edge Functions + server-authoritative PP / Payout Balance flow |
| Rewards | PostgreSQL + server logic |
| Referral / invite attribution | PostgreSQL analytics only; no payout, commission, or financial ledger |
| Business analytics | PostgreSQL event system |
| Push | Expo Notifications → FCM + APNs |
| AI | OpenAI + AIProvider (+ optional n8n) |
| AI retrieval | pgvector + PostgreSQL |
| Media | Supabase Storage + expo-image-picker |
| Monitoring | Sentry |
| Scheduled work | Supabase Cron / pg_cron (incl. 24h-active sweep) |
| Deployment | GitHub Actions + EAS + Cloudflare + managed Supabase |
| Web hosting | Cloudflare Pages/Workers |

---

# 108. MVP Technology Scope

## P0

```text
React Native · Expo · TypeScript (strict) · Expo Router · NativeWind/Tailwind
SvelteKit · Tailwind · TypeScript
Zustand · TanStack Query · Zod · @supabase/supabase-js (+SSR + secure-store)
Supabase · PostgreSQL · PostGIS · Supabase Auth · RLS · Edge Functions (TS) · Supabase Storage
MapLibre (@maplibre/maplibre-react-native) · MapTiler
Paymob · PaymentProvider
Expo Notifications · FCM · APNs
Sentry
GitHub · GitHub Actions · EAS Build/Submit · Supabase CLI · Docker(local)
```

## P1

```text
Supabase Realtime · Cron/pg_cron · pgvector · Advanced analytics aggregation · Recurring billing · Delivery integrations · n8n (optional) · i18n Arabic RTL full
```

## P2

```text
NativeScript-Svelte mobile variant · Dedicated search · Warehouse · Distributed cache · Advanced AI · Additional map/payment providers · Enterprise integrations
```

---

# 109. Technology Scalability Path

Stage 1: RN+Expo + Supabase + PostgreSQL + PostGIS + Edge Functions (+ SvelteKit console). Stage 2: + Realtime + pgvector + caching. Stage 3: + dedicated search + warehouse + specialized workers + additional providers. Stage 4: selective service extraction. Only measured pressure extracts.

---

# 110. Technology Migration Principle

Preserve product contract; e.g. MapTiler→other, Paymob→other, OpenAI→other, Supabase Storage→other object store, PostgreSQL search→dedicated engine, RN+Expo→NativeScript-Svelte/RN bare, SvelteKit→other web framework. No product redesign required.

---

# 111. Security Baseline

Least Privilege · Server Authority · RLS · Secret Isolation · Webhook Verification · Idempotency · Auditability · Encrypted Transport · Provider Credential Isolation · Role-Based Access · Data Minimization. (PDPL + Phase 3.3 transparency; `?/auth`/`?/database design` → I'll build + test.)

---

# 112. Data Protection Baseline

Access controls, audit records, consent-aware notifications, business isolation, controlled customer data exposure, secure storage, retention, deletion/anonymization where legally required (PDPL 2020). (Skill `?` → I'll generate.)

---

# 113. Financial Precision

**BIGINT piasters.** Never FLOAT/DOUBLE. `EGP 120.50 → 12050`. Integer arithmetic. (Phase 3.)

---

# 114. Time Handling

**UTC** storage; client localized rendering; business hours modeled separately. 24h-active uses server time. (Skill `?` → I'll standardize.)

---

# 115. Identifiers

UUIDs (or equivalent) for domain ids; provider references separate; `Aura Order ID` ≠ `Provider Order ID` ≠ `Provider Transaction ID`. (Skill `?/database design` → I'll set up.)

---

# 116. API Data Contracts

Explicit request/response; define Request · Response · Error · Status · Idempotency · Authorization; Zod; no undocumented provider fields. (Skill `?/REST APIs` → I'll define; you build on top.)

---

# 117. Error Model

```text
ValidationError · AuthorizationError · NotFoundError · ConflictError · PaymentError · ProviderError · NetworkError · RateLimitError · UnknownStateError
```

UI translates to actionable messages. Shared in `@aura/core`.

---

# 118. Configuration Strategy

* **Build-Time:** env, app id, public project URL, public keys.
* **Server Secret:** provider secrets, API secret keys, service credentials.
* **Business Config:** merchant settings, pricing, feature entitlements.
* **Runtime Feature:** enabled features, provider selection, model selection, limits.
`.env` + `.env.example`, gitignore; **no secrets in client**; Expo `EXPO_PUBLIC_*` only for public values.

---

# 119. Feature Flags

Gradual release, pilot-only, AI/advertising rollout, experimental. **Financial rules never depend on uncontrolled client flag.**

---

# 120. Observability Before Scale

Payment · Order · Transaction · Reward · Referral · Settlement · AI · Advertising · **People-presence** traceable lifecycle.

---

# 121. Technical Acceptance Criteria

Phase 7 complete when: app stack fixed (RN+Expo+TS; SvelteKit+Tailwind+TS console), backend fixed (Supabase/PostgreSQL/PostGIS), payment provider-abstracted, AI provider-abstracted, map provider-abstracted, notifications selected, storage selected, analytics selected, monitoring selected, CI/CD selected, environment strategy defined, scaling defined, rejected technologies documented, production compute and data boundaries defined, backup and recovery expectations documented, and **weak-area support (SQL/RLS/functions/triggers/auth/REST/Docker/WSL2/LLM-wiring → generated + explained) acknowledged.**

The map, core API, realtime updates, and media path must have explicit performance budgets and be measured on representative devices and Egypt-facing network conditions before public rollout. Initial targets are planning thresholds, not guarantees: warm resume-to-interactive ≤1.5 seconds; cold start ≤3 seconds on a representative mid-range device; tap-to-preview ≤300 ms for cached results; first useful map results ≤2.5 seconds on the agreed pilot network; p95 viewport query ≤300 ms; p95 core API ≤500 ms excluding external-provider time; and server-side realtime publication ≤1 second after the source transaction. Record client-observed latency separately from server processing.

---

# 121A. Expansion Technology Direction (Decision #214, January 2, 2027)

The reality-expansion features (Random, Play, Group Events, supervised Date, C2C Sell/Buy, Hire/Get Hired — Phase 3 §16.7, Phase 5.1 §14A) extend the locked stack without new architectural paradigms:

- **Voice for games** is provider-abstracted behind a `VoiceProvider` adapter (server-provisioned sessions, no client provider keys, no default recording), selected in the Phase 7.1 provider review alongside `PaymentProvider`/`MapProvider` — the client never talks to a voice vendor directly.
- **Live game GPS** is a bounded session transport (foreground, in-session consent, discarded at game end), not background location and not general presence. It reuses the existing location stack; no always-on tracking service is introduced.
- **Money movement reuses existing rails:** per-use/access fees via `PaymentProvider`; person-task bid escrow via provider escrow/holds + Platform (Payment Clearing) ledger entries; sponsored prizes as recorded sponsor obligations. **No new wallet, no PP involvement in access/job fees.**
- **Entitlements** (free-limit counters, subscription resolution) are server-side PostgreSQL state with the same idempotency/outbox discipline as financial paths — never client-computed.
- **Sponsored-game and Date safety tooling** (reports, blocks, supervision records) rides the existing Risk/Compliance and privacy-event infrastructure (§120 observability extended per Phase 5.1 `INV-014`).

---

# 122. Final Technology Stack

```text
CLIENT
────────────────────────────────────
React Native + Expo + TypeScript (strict)
Expo Router · NativeWind/Tailwind · Zustand · TanStack Query · Zod
@supabase/supabase-js (+ SSR + expo-secure-store)
expo-location · expo-notifications · expo-image-picker · expo-image · expo-linking
@maplibre/maplibre-react-native · @sentry/react-native · i18next · expo-localization

CONSUMER
────────────────────────────────────
iOS + Android (EAS Build/Submit) [+ optional Expo Web]

BUSINESS CONSOLE
────────────────────────────────────
SvelteKit + Tailwind + TypeScript
@supabase/ssr + @supabase/supabase-js · svelte-i18n · maplibre-gl · @sentry/sveltekit
Cloudflare Workers (adapter-cloudflare) + CDN/WAF

SHARED
────────────────────────────────────
@aura/core (TypeScript types · Zod · api · domain · generated Supabase types)

BACKEND
────────────────────────────────────
Supabase · PostgreSQL · PostGIS · Supabase Auth · RLS · Supabase Storage
Supabase Realtime · Edge Functions (bounded request work) · Cron/pg_cron · pgvector · Vault
Transactional outbox · durable queue · stateless worker containers

MAPS
────────────────────────────────────
MapLibre · MapTiler Cloud

PAYMENTS
────────────────────────────────────
PaymentProvider abstraction · Paymob initial

AI
────────────────────────────────────
AIProvider abstraction · OpenAI API · pgvector · optional n8n behind backend

NOTIFICATIONS
────────────────────────────────────
Expo Notifications · Firebase Cloud Messaging · APNs

OBSERVABILITY
────────────────────────────────────
Sentry

DEVELOPMENT
────────────────────────────────────
Git · GitHub · GitHub Actions · EAS · Supabase CLI · Docker(local) · npm workspaces/pnpm

CURRENCY
────────────────────────────────────
EGP
```

---

# 123. Technology Architecture Principle

```text
                 React Native + Expo / SvelteKit
                            │
                            ▼
             Cloudflare CDN/WAF + web SSR delivery
                            │
                            ▼
                 Supabase managed application core
             Auth · Postgres/PostGIS · RLS · Storage
             Realtime · Edge Functions · Cron · Vault
                    │                    │
         outbox → durable queue     bounded API/webhooks
                    │                    │
          stateless worker service ──────┤
                    │                    │
          Paymob · MapTiler · OpenAI · Expo/FCM/APNs
                            │
                       Sentry + telemetry
```

---

# 124. Technology Philosophy

> **Use managed infrastructure where it reduces operational complexity, but keep business-critical logic and data under Aura's control. Use the tools you're strongest on; generate the production-grade glue you're weaker on.**

```text
Supabase manages infrastructure; Aura owns domain logic
Paymob processes payments; Aura owns financial records
MapTiler provides map data; Aura owns discovery
OpenAI provides intelligence; Aura owns orchestration + context
Expo/FCM/APNs deliver push; Aura owns notification decisions
Cloudflare hosts web; Aura owns app logic
You own design (Figma) + product + building; I generate SQL/RLS/functions/auth/scaffolding + explain
```

---

## Visual Architecture & Flows

These diagrams describe Aura's app behavior and logical data relationships. Detailed API contracts and component ownership remain in Phase 7.1.

### End-to-end user and transaction flow

```mermaid
flowchart LR
    U[Consumer] --> APP[React Native app]
    APP --> MAP[Map and discovery]
    MAP --> API[Authenticated discovery API]
    API --> GEO[PostGIS viewport query]
    GEO --> MAP
    MAP --> DETAIL[Business or people preview]
    DETAIL -->|Optional commerce link| CHECKOUT[Activity and checkout]
    CHECKOUT --> PAY[Payment provider]
    PAY -->|Signed webhook| VERIFY[Verified server endpoint]
    VERIFY --> TX[Atomic PostgreSQL transaction]
    TX --> LEDGER[Financial ledgers]
    TX --> OUTBOX[Transactional outbox]
    OUTBOX --> Q[Durable queue]
    Q --> WORKER[Stateless workers]
    WORKER --> PUSH[Push and notification providers]
    PUSH --> APP
```

### Map and UX paths

```mermaid
flowchart TD
    HOME[Map home] --> PERM{Location available?}
    PERM -->|Yes| VIEWPORT[Load current viewport]
    PERM -->|No| MANUAL[Manual location or search]
    MANUAL --> VIEWPORT
    VIEWPORT --> LAYERS[Business pins + active people circles]
    LAYERS --> FILTER[Zoom, category, activity and privacy filters]
    FILTER --> TAP{Selected result}
    TAP -->|Business pin| PREVIEW[Activity preview]
    PREVIEW --> ACTION{User choice}
    ACTION -->|Save or follow| ENGAGE[Non-financial interaction]
    ACTION -->|Link to commerce| PURCHASE[Order and checkout]
    TAP -->|People circle| STORY[Story / profile / follow]
    STORY --> SOCIAL[Optional eligible gift or donation]
    PURCHASE --> MAPRETURN[Return to preserved map viewport]
    ENGAGE --> MAPRETURN
    SOCIAL --> MAPRETURN
```

### Core data relationships

```mermaid
erDiagram
    AUTH_USER ||--|| PROFILE : owns
    AUTH_USER ||--o{ USER_DEVICE : registers
    BUSINESS ||--o{ BUSINESS_MEMBER : has
    BUSINESS ||--o{ ACTIVITY : publishes
    BUSINESS ||--o{ CATALOG_ITEM : lists
    AUTH_USER ||--o{ ORDER : places
    ORDER ||--|{ ORDER_ITEM : contains
    ORDER ||--o{ PAYMENT : funds
    PAYMENT ||--o{ PROVIDER_EVENT : receives
    ORDER ||--o{ FINANCIAL_EVENT : records
    AUTH_USER ||--o{ PEOPLE_STORY : publishes
    AUTH_USER ||--o{ FOLLOW : follows
    PEOPLE_STORY ||--o{ MEDIA_OBJECT : references
    FINANCIAL_EVENT ||--o{ LEDGER_ENTRY : posts
    FINANCIAL_EVENT ||--o{ OUTBOX_EVENT : emits
    OUTBOX_EVENT ||--o{ BACKGROUND_JOB : schedules
```

## Tech & Infra Diagrams (Mermaid)

### Stack and service boundaries

```mermaid
flowchart TB
    subgraph CLIENTS[Client applications]
        MOBILE[React Native + Expo]
        CONSOLE[SvelteKit business console]
    end
    subgraph EDGE[Delivery and request edge]
        CF[Cloudflare CDN / WAF / web SSR]
        EF[Supabase Edge Functions]
    end
    subgraph CORE[Managed Supabase core]
        AUTH[Supabase Auth]
        DB[(PostgreSQL + PostGIS + RLS)]
        RT[Supabase Realtime]
        OBJ[(Object storage)]
        OUTBOX[Transactional outbox]
        QUEUE[Durable queue]
    end
    WORKERS[Stateless container workers]
    PROVIDERS[Paymob · MapTiler · OpenAI · FCM/APNs]
    MOBILE --> CF
    CONSOLE --> CF
    MOBILE --> AUTH
    CONSOLE --> AUTH
    CF --> EF
    EF --> DB
    EF --> OBJ
    DB --> RT
    DB --> OUTBOX
    OUTBOX --> QUEUE
    QUEUE --> WORKERS
    WORKERS --> DB
    WORKERS --> OBJ
    EF --> PROVIDERS
    WORKERS --> PROVIDERS
```

### Production deployment topology

```mermaid
flowchart LR
    USERS[Mobile users and merchants] --> DNS[DNS / Cloudflare WAF]
    DNS --> WEB[Cloudflare Workers: SvelteKit SSR]
    DNS --> CDN[Cloudflare CDN: public static and approved media derivatives]
    USERS --> API[Supabase API / Edge Functions]
    WEB --> API
    API --> AUTH[Supabase Auth]
    API --> DB[(Managed PostgreSQL + PostGIS)]
    API --> STORE[(Private object storage)]
    DB --> OUTBOX[Transactional outbox]
    OUTBOX --> QUEUE[Durable queue]
    QUEUE --> WORKER[Stateless worker service]
    WORKER --> DB
    WORKER --> STORE
    API --> EXT[Payment, map, AI and push providers]
    WORKER --> EXT
    DB --> BACKUP[Encrypted backups / PITR / restore drills]
    API --> OBS[Metrics, traces, logs and alerts]
    WORKER --> OBS
    WEB --> OBS
```

Production user data and the authoritative database remain on managed services with documented recovery capability. A VPS may host replaceable workers; it is not the sole database, object store, queue, or production node.

# 125. Phase 7 Boundary

This phase defines **which technologies Aura uses**. Exact DB tables, schemas, indexes, triggers, Edge Function names, API endpoints, repository paths, env config, CI workflow files, Docker files, secret names, infrastructure sizing, module dependency graphs, and detailed sequence diagrams are defined in **Phase 7.1** (architecture), **Phase 7.3** (repository and infrastructure), and implementation; **Phase 7.2** gives the ordered build phases and exit criteria, **Phase 7.4** provides setup walkthroughs, **Phase 7.4.1** reconciles the schema migration baseline before consumer work, and **Phase 7.5** provides the Track B consumer build slices.

---

# 126. Phase 7 Locked Outcome

> **React Native + Expo + TypeScript consumer app + SvelteKit + Tailwind + TypeScript Business Console + Supabase/PostgreSQL/PostGIS + MapLibre/MapTiler + provider-abstracted Paymob + provider-abstracted OpenAI (optional n8n) + Expo Notifications/FCM/APNs + transactional outbox/queue + stateless workers + Sentry + GitHub Actions/EAS/Cloudflare.**

Production-grade MVP; no premature microservices, Redis, Kubernetes, search cluster, or warehouse. Use a managed Supabase production core and a separately deployable stateless worker service; a single VPS is not a production data plane. **Flutter + Dart removed; preserve the selected RN/Expo and SvelteKit frameworks and add capability through measured performance work and sound service boundaries.**

---

**Next phase must define how these selected technologies are assembled into Aura's actual technical architecture (Phase 7.1).**
