# Phase 7.2 — Technical Implementation Roadmap

**Status:** DEFINITIVE
**Date:** December 5, 2026
**Revision:** v3 — Phase-only roadmap (December 22, 2026)
**Audience:** Engineering, Architecture, DevOps, Security, Product
**Companion Documents:** `Phase 7 — Technology Stack — Detailed Specification` (v2), `Phase 7.1 — Technical Architecture — Detailed Specification`, `Phase 7.3 — Repository & Infrastructure Setup — Detailed Specifications`, `Phase 7.4 — Build Setup Walkthrough (Two Tracks)`, `Phase 7.4.1 — Schema Reconciliation & Migration Baseline (Track B)`, `Phase 7.5 — Consumer App — Build Slices (Track B)`, `Reasons & Decisions`
**Depends On:** Phase 1, Phase 2, Phase 2.1, Phase 3, Phase 3.1, Phase 3.3, Phase 4, Phase 4.1, Phase 5, Phase 5.1, Phase 6, Phase 6.1, Phase 7, Phase 7.1, Phase 8
**Next Phase:** Phase 7.3 — Repository & Infrastructure Setup

> **v3 alignment note (December 22, 2026):** Phase 3 v2 and Phase 5.1 v2 are authoritative for all financial and product rules. This revision contains the ordered implementation phases and their completion criteria only; it does not duplicate commands, SQL, environment files, or code scaffolds. Use Phase 7.3 for repository and infrastructure specification, Phase 7.4 for setup steps, Phase 7.4.1 for schema reconciliation and the migration baseline before consumer work, and Phase 7.5 for the initial Track B consumer slices. The roadmap remains aligned with Phase 7, Phase 7.1, Phase 7.3, Phase 7.4, Phase 7.4.1, and Phase 7.5.
>
> The implementation baseline is React Native + Expo + TypeScript for the consumer app, SvelteKit + Tailwind + TypeScript for the business console, Supabase/PostgreSQL/PostGIS/pgvector with RLS and bounded Edge Functions, Cloudflare for web/CDN/WAF, and a PostgreSQL transactional outbox feeding a durable queue and replaceable stateless workers. Production does not use a single VPS as its data plane. The monetary referral architecture is retired; non-financial attribution is analytics-only. Platform Points (PP) are a virtual item with one visible spendable balance and internal `PROMO_PP` / `FUNDED_PP` / `PURCHASED_PP` classes. Only a finalized gift or donation converts PP into the recipient's separate Payout Balance (EGP), and Payout Balance withdrawal is Stage 2 only. Purchased PP, virtual card POS, and Payout Balance withdrawal remain Stage-2 licensing and legal gates and are off at MVP.

---

# 1. Purpose

Phase 7 defines the technology stack. Phase 7.1 defines the technical architecture. **Phase 7.2 defines the ordered build phases, the work required in each phase, and the criteria for moving to the next phase.** It is a roadmap, not a command manual or code repository guide.

Implementation details live in the companion Phase 7.x documents:

- **Phase 7.3** — repository structure, environment boundaries, production topology, migrations/RLS/Auth, Edge Functions, outbox/queue/workers, CI/CD, secrets, Cloudflare/EAS, PDPL/data lifecycle, observability, backup/recovery, and operational runbooks.
- **Phase 7.4** — step-by-step setup for Track A (npm workspaces + cloud Supabase) and Track B (pnpm + Turborepo + Docker/WSL2 + local Supabase), ending with the running monorepo foundation.
- **Phase 7.4.1** — schema reconciliation and migration baseline before consumer slices: reconciles existing migrations against Phase 3 v2, Phase 5.1 v2, and Phase 7.1, replaces the historical Phase 7.4 starter, and proves RLS, grants, and database-time behavior with tests.
- **Phase 7.5** — detailed Track B consumer slices: schema/types/RLS handoff verification, consumer auth and profile, business onboarding, native map shell and business pins, and the people layer, with checkpoints after each slice.

The application lives in a separate `aura` repository, not in this documentation workspace. Each phase is complete only when its exit criteria pass; downstream phases may run in parallel only where their dependencies are already satisfied.

---

# 2. Build Phases

## Phase 0 — Setup and Standards

**Objective:** Establish the development environment, provider accounts, repository conventions, and secret-handling standards.

**Work**
- Choose Track A or Track B from Phase 7.4 and use it consistently. Track B uses pnpm, Turborepo, Docker Desktop/WSL2, and local Supabase; staging and production use separate managed Supabase projects and provider credentials.
- Install the required toolchain from Phase 7.3/7.4: Node 22 LTS, Git, editor extensions, Supabase CLI, Expo/EAS tooling, and the selected package manager.
- Create the provider accounts and sandbox access required by the build: GitHub, Expo/EAS, Supabase, Cloudflare, Sentry, MapTiler or the selected map provider, Paymob sandbox, AI provider, and optional automation tools. Record ownership and environment placement for each credential.
- Create the separate `aura` repository baseline described in Phase 7.3/7.4: root workspace configuration, `.gitignore`, `.env.example`, README, CHANGELOG, `SECURITY.md`, ADR directory, EditorConfig/ESLint/Prettier, strict TypeScript, and Conventional Commits/SemVer.
- Enforce secret boundaries: commit no secrets; keep `.env` ignored; expose only public client configuration with `EXPO_PUBLIC_*` or `PUBLIC_*`; keep `SUPABASE_SERVICE_ROLE_KEY`, payment, AI, and other provider secrets server-side only.

**Exit criteria**
- The development environment and provider accounts are ready for the selected track.
- Repository standards and secret-placement policy are documented; a baseline ADR records the selected track and tooling.
- No secret or privileged key is present in the repository, client configuration, or sample files.

---

## Phase 1 — Requirements, Scope, and Acceptance Criteria

**Objective:** Convert the authoritative product, financial, and validation documents into a bounded implementation scope with testable acceptance criteria.

**Work**
- Confirm the MVP boundaries: entertainment-first map and people layer, opt-in commerce ("Link"), the loop **Entertain → Discover → Link → Transact → Reward → Return**, no infinite feed, and live location only while the app is open.
- Reconcile implementation scope with Phase 1, 2, 2.1, 3 v2, 3.1, 3.2, 3.3, 4, 4.1, 5, 5.1 v2, 6, 6.1, and 8. Remove retired rules from the build plan: monetary referral and referrer tiers, wallet/two-balance design, the EGP 20,000 user cap, the old 5% social and 2% withdrawal fees, Active Merchant Month, and legacy prepaid withdrawal.
- Lock the current domain baseline for planning: six logical ledgers (User Reward, Merchant, Platform + Payment Clearing, Tax, PP, Payout Balance); PP single visible balance with internal classes and Promo → Funded → Purchased spend order; per-user/per-merchant three-calendar-month Promo Window; Promo PP 24-month consecutive-inactivity expiry; no cap or program-limit forfeiture; gifts/donations converting to recipient Payout Balance at the default 50% all-in commission with escrow, decline, and origin holds; delivery 11% Aura / 89% rider split plus 100% tips pass-through, with delivery fees and tips excluded from MNS, POF, cashback, CEM, and Promo Window; software-only subscriptions; individual seller exclusion; and Stage-2 gates for Purchased PP, virtual card POS, and Payout Balance withdrawal.
- Select the first thin vertical slice and portfolio/narrative scope. Tie each feature to acceptance criteria, Phase 4 v2 validation metrics and gates, and E2E scenarios.
- Record client boundaries: clients are presentation layers. No authoritative financial calculation, payment-success decision, PP issuance/spend, gift/donation conversion, Payout Balance withdrawal, or ledger write may occur in client code.

**Exit criteria**
- A bounded backlog exists with traceable acceptance criteria for every MVP feature.
- Retired rules and Stage-2 features are explicitly marked out of MVP scope.
- The first vertical slice is selected and ready for design and architecture confirmation.

---

## Phase 2 — Product Design and UX Assets

**Objective:** Produce the design system, flows, and production-ready assets needed by the consumer and business apps.

**Work**
- Map consumer, business, and people-layer journeys from Phase 6, 6.1, and 8 into information architecture, navigation, and state diagrams.
- Build the design system in Figma: color/type/spacing/radius/elevation/motion tokens, light and dark themes, reusable components, and English/Arabic RTL layouts. Export tokens to `packages/design-tokens`.
- Design the core flows: consumer auth/profile, business onboarding, map shell and business pins, 24-hour stories/circles/medium view/follow/like, checkout and PP redemption, gift/donation conversion preview, Payout Balance and Stage-2 withdrawal states, and merchant dashboard/catalog/activities/finance/cashback settings.
- Include required disclosures and loading/empty/error/permission-denied/offline states: Virtual Items Policy, PP expiry and forfeiture, gift/donation conversion commission, age gates, Stage-2 store pricing where applicable, and the rule that PP cannot be withdrawn directly.
- Prepare app icon, splash, store screenshots, accessibility annotations, responsive specifications, and demo/portfolio assets without using real customer or production data.

**Exit criteria**
- Core consumer, business, and people-layer flows have approved prototypes and component specifications.
- Design tokens, RTL, accessibility, and responsive requirements are documented for implementation.
- Assets and disclosure copy align with Phase 3 v2, Phase 5/5.1 v2, Phase 6/6.1, and Phase 8.

---

## Phase 3 — Architecture Confirmation and ADRs

**Objective:** Confirm the architectural and data decisions that govern implementation before scaffolding.

**Work**
- Review Phase 7, Phase 7.1, and Phase 7.3; confirm service boundaries and production topology: managed Supabase core, Cloudflare web/CDN/WAF, PostgreSQL transactional outbox → durable queue → stateless workers, and provider adapters.
- Confirm repository and domain boundaries, client/server responsibilities, `@aura/core` contracts, generated Supabase types, Zod validation, error model, idempotency, and correlation IDs.
- Confirm identity and authorization: auth-linked profiles, `business_members`, `businesses.owner_id` as the ownership relationship, no global role promotion for ownership, no referrer role, RLS on every client-accessible table, and hardened server-side functions.
- Confirm database conventions and migration policy: UUID keys, UTC `timestamptz`, `BIGINT` piasters, append-only financial tables, constraints and indexes, PostGIS GiST, and database-time authority for 24-hour story and presence rules.
- Confirm the financial and transaction model from Phase 3 v2 and Phase 5.1 v2: six ledgers, PP classes/lots and spend order, per-pair Promo Window, gift escrow and donation decline, Payout Balance origin lots and holds, refunds/chargebacks, and same-transaction outbox emission.
- Confirm security and privacy architecture, environment separation, secret storage, backup/restore objectives, observability, and provider abstraction. Write ADRs for the queue/worker host and region, storage/media pipeline, auth/role model, and any remaining platform decisions.

**Exit criteria**
- Architecture decisions and domain contracts are approved in ADRs.
- The data, ledger, transaction, RLS, and outbox approach is unambiguous and traceable to Phase 3 v2 and Phase 5.1 v2.
- No unresolved legacy financial model remains in the implementation plan.

---

## Phase 4 — Repository and Monorepo Scaffolding

**Objective:** Create the separate `aura` monorepo with working application shells and shared packages.

**Work**
- Follow the selected setup track in Phase 7.4 and the repository structure in Phase 7.3. Create `apps/consumer`, `apps/business`, `apps/worker`, `packages/core`, `packages/supabase`, `packages/design-tokens`, `packages/config`, `supabase/` (migrations, functions, tests), `docs/adr`, and root scripts.
- Configure workspaces, strict TypeScript, shared lint/format/typecheck/test scripts, environment examples, `.gitignore`, and package scripts for development, checking, and building. Keep `@aura/core` free of React Native and Svelte dependencies.
- Initialize the local or cloud Supabase workflow for the chosen track, apply only reviewed setup migrations, configure environment files, and verify that generated database types can be regenerated.
- Verify the consumer and business shells start and package links resolve. No client bundle may contain server-only keys. The legacy SQL examples in Phase 7.3 and Phase 7.4 are historical references, not a feature schema; complete Phase 7.4.1 to reconcile the migration baseline before Phase 7.5 consumer work.

**Exit criteria**
- Both app shells and the worker package build or start in the chosen environment.
- Shared packages are linked; typecheck, lint, format, and baseline tests pass.
- Local database initialization and generated types are reproducible, and no privileged key is exposed to a client.

---

## Phase 5 — Backend, Data Model, and Access Control

**Objective:** Implement the server-authoritative backend, schema, migrations, RLS, database functions, and asynchronous boundary from Phase 3 v2, Phase 5.1 v2, and Phase 7.1.

**Work**
- Translate the authoritative model into ordered, reviewed migrations covering identity/profiles, businesses and members, catalog and activities, map and people, commerce/orders, payments, six ledgers, PP classes/lots/escrow, Payout Balance origin lots/holds, pair Promo Window state, subscriptions/ads/AI, and notifications/analytics/risk/tax. Exclude referral roles, tables, and ledger entries; `prepaid_accounts`; legacy wallet balances; and the old 20,000 cap. Decision #214 expansion domains (games, events/Date safety, C2C, jobs, entitlements — Phase 5.1 §14A) migrate later in this same phase only after their rule tests exist; they add **no** schema to the Phase 7.4.1 `FND` baseline.
- Implement database conventions and constraints: UUIDs, UTC timestamps, `BIGINT` piasters, append-only financial tables, unique idempotency keys, foreign keys and checks, PostGIS GiST indexes, bounded viewport-query support, and database-time expiry/active calculations.
- Implement Supabase Auth integration, profile defaults, `business_members`, `businesses.owner_id`, route and server guards, and RLS policies on every client-accessible table. Add negative authorization tests for anonymous access, two unrelated users, cross-business access, staff/admin boundaries, and service-role separation.
- Implement server-side SQL functions, triggers, and views for atomic operations: verified payment application, order and transaction state, ledger postings, PP credit/spend/reversal/expiry, gift escrow and donation decline/finalization, Promo Window calculation, and outbox creation. Harden `SECURITY DEFINER` functions and restrict execution grants.
- Implement the transactional outbox → durable queue → stateless worker boundary for post-commit work; use `pg_cron` only for bounded schedules. Add Edge Functions for short authenticated APIs and verified webhooks. Configure Storage with private originals, signed uploads, and approved derivatives; restrict Realtime to bounded events; store sensitive configuration in Vault or project secrets.
- Establish migration discipline: local reset, schema diff, lint, SQL and RLS tests, generated types, review, and promotion through environments. No manual production schema edits; financial corrections use compensating entries.

**Exit criteria**
- An empty local database can be rebuilt from reviewed migrations, with generated types current.
- Phase 5.1 v2 invariants and RLS negative tests pass; no client can write financial tables directly.
- Outbox/queue/worker processing and Edge Function/webhook paths are verifiable in local and staging environments.
- No retired referral, wallet, prepaid, or old-fee model objects remain in schema or functions.

---

## Phase 6 — Consumer Application (React Native + Expo)

**Objective:** Build the consumer app in verified vertical slices on the Track B foundation.

**Work**
- Complete Phase 7.4.1 schema reconciliation, then start with the Track B sequence in Phase 7.5 after Phase 7.4: **Checkpoint 0** (handoff verification of the reconciled schema/types/RLS baseline), **Slice 1** (consumer auth and profile), **Slice 2** (business onboarding), **Slice 3** (native MapLibre map shell, foreground location/fallback, business pins), and **Slice 4** (people layer: 24-hour stories, circles, medium view, follow, like). Complete and commit each checkpoint before the next. These slices add no checkout, financial, referral, or background-location behavior.
- Build the app shell: Expo Router routes and auth/role guards, deep links, secure session storage, typed Supabase client, TanStack Query/Zustand state, Expo notifications, Sentry, English/Arabic RTL, accessibility, theme, and consistent loading/empty/error/offline states.
- Build the opt-in commerce "Link" flow: business and activity selection → checkout → Paymob payment intention and verified server webhook → order/transaction → PP award and six-ledger posting → fulfillment. Implement PP redemption from the single visible balance with the hidden class spend order, refund/chargeback states, and gift/donation flows per Phase 3 v2 and Phase 5.1 v2 and the applicable MVP/Stage-2 gate.
- After Slices 1–4 and the commerce slice: add Decision #214 expansion surfaces in staging order (Phase 8 §82A UX): Random one-item discovery → Group Events → C2C Sell/Buy → Play (regular, then sponsored with organizer verification/prize obligations) → Hire/Get Hired. Entitlement UI (allowances, subscription, per-use) ships with the first gated feature. **Supervised Date and any wagering stay flag-off** until their legal/safety gates pass; game mode includes session GPS/voice consent and instant exit.
- Add saved items, notification preferences, settings, PDPL consent/DSR/account-deletion flows, optional AI features behind server contracts, deep-link handling, and performance profiling on representative devices.
- Enforce client constraints: no authoritative financial calculations or ledger writes; no service-role, provider, or model keys; no direct PP withdrawal. Stage-2 features (Purchased PP, virtual card POS, Payout Balance withdrawal, and live social conversion where not legally cleared) remain flag-off until their gates pass. Produce EAS development, staging, and production builds.

**Exit criteria**
- Phase 7.5 Checkpoints 0–4 pass on the Track B target; auth, business onboarding, map, and people-layer privacy/RLS tests pass.
- The commerce slice completes end-to-end against local or sandbox services with server-authoritative orders, ledger postings, PP behavior, and reconciliation.
- RTL, accessibility, error states, and device performance checks pass or have documented remediation.
- No client bundle contains secrets; all Stage-2 features remain disabled behind gates.

---

## Phase 7 — Business Console (SvelteKit)

**Objective:** Build the merchant and business web console with server-rendered, role-guarded, read-only financial views and merchant operational controls.

**Work**
- Build the SvelteKit + Tailwind + TypeScript shell with `@supabase/ssr`, server-side sessions, role and membership guards, SSR loads and form actions, Cloudflare adapter, Sentry, English/Arabic RTL, accessibility, and shared `@aura/core` contracts and types.
- Implement onboarding and verification, business profile, catalog and activities, orders and redemptions, read-only financial statements and ledger views, analytics, campaigns/ads, team management, AI add-ons, people-activity, and settings according to Phase 6.1.
- Implement merchant cashback and Promo Window controls: default-off post-window cashback enablement; MUCM options 0/50/75/100% with default 0%; cover mode; cost simulator; aggregate in-window customer counts, roll-off, and Aura budget; and pre-enable prompt data at least 30 days before window end. Show only the merchant's own charges and aggregates; never expose customer PP class, funding source, Payout Balance, holds, or KYC data.
- Remove monetary referral surfaces and legacy controls: no referral settings, matches, bonuses, or referral reporting; no wallet, 20,000 cap, or transaction-rate subscription discounts. Subscriptions sell software entitlements only.
- Add Decision #214 business surfaces: sponsored-game organizer flow (verified organizer, prize-obligation setup, distinct-preview, fulfillment ops), job posting with console-configured per-successful-hire fee, and premium-feature trials (expiry, upgrade-or-per-use, never silent auto-charge). Consumer subscriptions remain usage-only and never alter merchant economics.
- Route financial mutations through server actions, Edge Functions, or database functions with validation, authorization, idempotency, and audit trails; no client-side money writes. Display required disclosures and reconciliation/export states.

**Exit criteria**
- Merchant flows pass against local/staging Supabase with ownership, role, and RLS tests.
- Statements and financial views reconcile to the server ledgers; cashback configuration is versioned and prospective and shows the required aggregate Promo Window state.
- No retired referral, old-fee, 20K-cap, wallet, or rate-discount UI remains, and no service-role key is exposed.
- The console builds and deploys to a Cloudflare preview environment.

---

## Phase 8 — Payments, AI, Notifications, and Durable Automation

**Objective:** Integrate external providers and background workflows through server-side, verified, idempotent boundaries.

**Work**
- **Payments:** implement a `PaymentProvider` adapter and Paymob sandbox-to-production integration. Create payment intentions, verify webhook signatures against the raw payload, enforce idempotent replay handling, and apply order, transaction, and ledger changes atomically with outbox emission. Cover success, failure, timeout, duplicate, refund, and chargeback fixtures; fail closed on unknown states and reconcile provider reports.
- **AI:** implement an `AIProvider` adapter for the configured model provider. Enforce approved context/retrieval, pgvector storage, metering, usage caps, moderation/safety, and no model key in clients. Optional automation platforms stay behind backend or queue contracts and never receive direct database credentials.
- **Notifications:** connect Expo notifications to FCM/APNs through server-side dispatch. Enforce notification consent and preferences, deep links, retry/idempotency, and preference-aware scheduling.
- **Voice (Decision #214):** select and integrate a `VoiceProvider` adapter for in-game voice (server-provisioned sessions, no client vendor keys, no default recording, mute/block/report evidence hooks). No voice surface ships before its moderation/consent tests pass.
- **Durable jobs:** implement worker handlers and queue contracts for outbox dispatch, media processing, notification delivery, reconciliation, 24-hour story and expiry cleanup, Promo PP inactivity expiry notices and processing, donation decline/finalization, and other scheduled or retryable work. Configure retries, dead-letter handling, health/readiness checks, and graceful shutdown.
- Financial paths for subscriptions, advertising, AI billing, PP/Payout Balance, gifts/donations, and delivery must follow Phase 3 v2 and Phase 5.1 v2 and remain server-side. Stage-2 features remain off until legal and licensing gates pass. Delivery split and tip rules, including exclusions from MNS/POF/cashback/CEM/Promo Window, must be enforced wherever delivery is enabled.

**Exit criteria**
- Provider sandbox tests pass for payments, AI, and notifications; webhook signature and replay tests pass.
- Worker jobs are idempotent, observable, retryable, and recoverable from dead-letter state; queue health is visible.
- No provider, model, or service credential is present in any client.
- All financial paths are server-authoritative and align with Phase 3 v2 and Phase 5.1 v2; no cash-wallet model or retired fee exists.

---

## Phase 9 — Testing and Quality Engineering

**Objective:** Establish automated verification for domain, database, client, provider, and end-to-end behavior.

**Work**
- **Unit tests:** integer-piaster arithmetic, category POF ladder and individual multiplier, UCB/MUCM, CEM/guardrails/risk ceiling, pair Promo Window lifecycle, PP classes/lots/spend order/expiry/forfeiture, gift escrow/donation decline/50% commission, Payout Balance holds, six-ledger invariants, delivery split and exclusions, Zod schemas, identity/roles, and 24-hour presence and story rules. Maintain the highest coverage for financial and authorization logic.
- **Component and UI tests:** RNTL for consumer components and Svelte tests for console components, covering loading, empty, error, permission-denied, offline, RTL, and accessibility states.
- **Database and integration tests:** migrations from an empty database, RLS negative matrix (anonymous, two users, cross-business, staff/admin, service-role separation), SQL/pgTAP-style tests, API and Edge Function contracts, and concurrency/idempotency cases for payment webhooks, claims/inventory, PP credit/spend/reversal, refund/chargeback, gift escrow, donation finalization, Promo Window, outbox retry, story expiry, and follow/like.
- **End-to-end tests:** Maestro consumer flows and Playwright console flows for auth/onboarding, map/people, commerce/payment/PP, cashback configuration, statements, and error/recovery paths in staging with provider sandboxes.
- Add security, payment, accessibility, performance, recovery, and regression checks. Use isolated test data and no production secrets. Add the critical suites as required merge and release gates.

**Exit criteria**
- Unit, component, database/RLS, integration, and E2E suites run in CI with deterministic results.
- Financial, authorization, and concurrency tests cover every MVP-critical path and Phase 5.1 v2 invariant.
- Accessibility, performance, security, and recovery checks are executed and tracked.
- Merge and release gates block on failing critical tests.

---

## Phase 10 — CI/CD, Environments, and Infrastructure

**Objective:** Deliver repeatable builds, isolated environments, and production infrastructure controls.

**Work**
- **GitHub Actions workflows:** pull requests run typecheck, lint, format check, unit/integration tests, generated-types check, migration and database lint, and builds for consumer, console, and worker. Releases handle EAS build/submit, Cloudflare deployment, reviewed Supabase migrations/functions, and worker image rollout with required approvals and environment protection.
- **Environments:** maintain separate local, staging, and production Supabase projects, credentials, EAS channels/profiles, and Cloudflare environments. Local uses local Supabase or the Track A cloud workflow; staging uses provider sandboxes; production uses real credentials and restricted access. Never reuse production secrets or data in lower environments.
- **Secrets:** manage provider and CI secrets through GitHub Actions secrets/environments, Supabase secrets/Vault, EAS, and Cloudflare. Apply least privilege, rotation, and audit; keep secrets out of the repository, logs, and client bundles.
- **Production topology:** managed Supabase provides the authoritative database, Auth, Storage, bounded Realtime, and bounded Edge Functions; Cloudflare serves the console, CDN, and WAF; a transactional outbox feeds a durable queue and a stateless worker service with health/readiness checks, retries, dead-letter monitoring, and queue-depth scaling. A VPS may host replaceable workers only if approved by ADR; it is not the authoritative data plane.
- **Resilience and delivery:** configure encrypted backups and PITR where supported, define RPO/RTO, and run and record restore drills. Use expand/migrate/contract migrations, backward-compatible deployment, mobile EAS channels and OTA policy, web preview/production deployments, and documented rollback or forward-fix procedures.

**Exit criteria**
- CI passes on main and pull requests; staging and production deployments are repeatable and access-controlled.
- Local, staging, and production environments are isolated with documented secret ownership and rotation.
- The backup restoration drill passes against the defined recovery objectives.
- Queue/worker health, deployment, and rollback runbooks are approved and exercised.

---

## Phase 11 — Security, Privacy, and Compliance Hardening

**Objective:** Verify that security, privacy, and regulatory controls are enforced before production launch.

**Work**
- **Security controls:** verify RLS on every client-accessible table, server authority for financial and presence outcomes, no service-role/provider/model keys in clients, webhook verification, idempotency, Zod validation at trust boundaries, signed uploads, rate limiting and abuse controls, CSRF/XSS/injection defenses, dependency and secret scanning, least-privilege grants, audit logging, append-only financial records with compensating corrections, and provider isolation.
- **Privacy and PDPL:** implement consent and notification preferences; DSR handling for access, rectification, erasure, portability, and objection; account deletion and anonymization with map points and personal data removed; retention rules; financial-record retention under lawful basis; location minimization and live-only-while-open behavior; `PRIVACY_EVENT` accounting; and no PII or secrets in logs.
- **Financial compliance gates:** enforce PP Virtual Items Policy disclosures; enforce age gates of 18+ (local age of majority; 19+ South Korea) for PP purchase, gifting, and donations, and age/KYC for Payout Balance withdrawal. Keep Stage-2 legal and regulatory gates fail-closed: AML and obliged-entity allocation, remittance/payout perimeter, MVP Payout Balance accrual permissibility, forfeiture enforceability, age controls, store pricing and anti-steering, KYC/AML tooling, virtual card POS issuer arrangements, and ETA/VAT. Do not enable Purchased PP, virtual card POS, or Payout Balance withdrawal without written sign-off and executed partner agreements.
- Document `SECURITY.md`, incident response, vulnerability reporting, privacy and store labels, the legal gate register, and operational ownership.

**Exit criteria**
- Security, authorization, and RLS tests pass; no unresolved high-severity findings remain.
- Privacy, DSR, and account-deletion flows are verified and documented.
- The legal and compliance gate register is signed or affected features remain disabled.
- Security, incident, and privacy runbooks are in place.

---

## Phase 12 — Performance, Observability, and Cost Controls

**Objective:** Validate performance targets, make production behavior observable, and bound provider costs.

**Work**
- **Performance:** review PostGIS GiST indexes and bounded viewport queries; apply TanStack caching and scoped Realtime; use map clustering and tiles based on measurements; batch circle and zoom updates; cache styles; debounce geocoding; lazy-load media; and profile bundle size and device performance. Validate payment, PP, and queue paths under load. Initial targets: p95 viewport query ≤300 ms; p95 core API ≤500 ms excluding provider time; Realtime publication ≤1 s after commit. Validate client-observed latency separately under realistic network conditions.
- **Observability:** connect Sentry for React Native, SvelteKit, Edge Functions, and workers; use structured logs without PII; propagate correlation and request IDs; monitor Supabase, API, queue, worker, backup, and provider health; build business, people-engagement, and financial dashboards; define alert thresholds and incident runbooks; and test restore and recovery procedures.
- **Cost controls:** set per-provider budgets and alerts for database, storage, maps, payments, AI, push, monitoring, and egress; enforce AI, map, edge, and advertising caps and rate limits; track usage and cost-review cadence. Keep Promo Window budgets, `Launch_Subsidy_Budget`, and per-user risk ceilings enforced in server logic per Phase 3 v2 and Phase 4 v2, not in client code.

**Exit criteria**
- Performance targets are met or deviations are documented with remediation.
- Dashboards, alerts, logs, traces, and restoration/incident runbooks are operational.
- Provider budgets, caps, and cost alerts are configured, and no PII appears in logs.
- Client and server measurements demonstrate acceptable map, API, and Realtime behavior on representative devices and networks.

---

## Phase 13 — Staging QA, Pilot Readiness, Launch, and Demo

**Objective:** Complete end-to-end validation, pilot readiness, production launch, and portfolio deliverables.

**Work**
- Run staging E2E and manual QA with provider sandboxes (Paymob, MapTiler, AI, push) across the device and network matrix, accessibility, Arabic RTL, responsive layouts, offline and permission cases, and error recovery. Verify feature flags and Stage-2 gates keep gated features off.
- Execute pilot readiness and measurement instrumentation aligned with Phase 4 v2 (H1–H11, VAL-011/VAL-012, gates, and budgets) and Phase 4.1 GTM stage gates, including CX and support materials from Phase 5.2. Stage-2 readiness is limited to tabletop, sandbox, legal, and partner preparation until gates pass. Do not market gated features or dates. Decision #214 expansion follows Phase 4 H12: pilot Random/Group Events/C2C first; Play only with safety-reporting live; Date and wagering stay unmarketed and fail-closed until legal/safety sign-off.
- Complete the production launch checklist: reviewed migrations applied, secrets stored, RLS verified, queue/worker health confirmed, monitoring and alerts active, backups and restore drill complete, incident runbook ready, docs and ADRs current, CI green, version/SemVer tagged, app-store metadata and privacy labels submitted, production smoke tests passed, and rollback/forward-fix plan approved.
- Prepare portfolio and demo assets: demo script, sanitized screenshots and video, and architecture summary without production data or secrets.

**Exit criteria**
- Staging QA and E2E are green; pilot and GTM readiness criteria are evidenced and approved, while legal and licensing gates remain hard gates.
- The production checklist is signed and smoke tests pass after deployment.
- Rollback or forward-fix plan and ownership are documented.
- Demo and portfolio assets are complete and sanitized.

---

## Phase 14 — Iteration and Maintenance

**Objective:** Operate, maintain, and evolve the platform without weakening financial, security, or privacy invariants.

**Work**
- Maintain CI/CD, dependency and toolchain upgrades, security patching, migration discipline, backup and restore drills, observability, incident reviews, and provider-cost reviews. Replace providers behind adapters when needed.
- Review Phase 4 validation metrics, Phase 4.1 GTM results, CX and support feedback, and operational telemetry. Maintain a prioritized backlog of fixes and measured enhancements.
- Update ADRs, runbooks, `Reasons & Decisions`, and affected Phase 7.x documentation when architecture or implementation changes. Keep Phase 3 v2 and Phase 5.1 v2 authoritative for financial and product rules.
- Scale infrastructure only on measured need. Preserve server authority, RLS, append-only ledgers, idempotency, and Stage-2 legal and licensing gates. Never reintroduce retired referral, wallet, prepaid, old-fee, or 20K-cap models.

**Exit criteria**
- Operational reviews, upgrades, security patches, restore drills, and cost reviews run on a documented cadence.
- Decisions and documentation are current; changes have owners and evidence.
- No regression compromises financial invariants, privacy or security controls, or Stage-2 gates.

---

# 3. Execution Rules

- Execute phases in order unless a documented dependency allows parallel work.
- Repository setup in Phase 4 follows Phase 7.3 and Phase 7.4. Complete Phase 7.4.1 schema reconciliation before consumer work. Consumer work in Phase 6 starts with Phase 7.5 Checkpoint 0 handoff verification and Slices 1–4 after the Track B environment in Phase 7.4 and the reconciled migration baseline from Phase 7.4.1 are ready.
- Backend authorization, RLS, server-side financial logic, and idempotency must be implemented before exposing a feature in a client.
- Do not begin Phase 13 production launch until Phases 0–12 exit criteria are satisfied and the legal and licensing gate register is complete.
- Commands, SQL, environment values, and code scaffolds are intentionally not duplicated in this roadmap; use the companion Phase 7.x documents.

---

# 4. Phase 7.2 Boundary and Next

Phase 7.2 defines the ordered build phases and exit criteria. Phase 7.3 defines repository structure, environments, production topology, and operational controls; Phase 7.4 provides setup instructions; Phase 7.4.1 reconciles the migration baseline; Phase 7.5 provides the detailed Track B consumer slices. Phase 3 v2 and Phase 5.1 v2 remain authoritative for the financial and domain model.

**Next:** **Phase 7.3 — Repository & Infrastructure Setup** (repository structure, environment boundaries, production topology, migrations/RLS/Auth, Edge Functions, outbox/queue/workers, CI/CD, secrets, Cloudflare/EAS, PDPL, observability, backup/recovery, and runbooks).

---

**End of Phase 7.2 — Technical Implementation Roadmap**
