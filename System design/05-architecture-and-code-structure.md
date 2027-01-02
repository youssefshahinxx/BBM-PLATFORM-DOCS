# 05 — Architecture and Code Structure (Zoom Level 2)

**Status:** Draft for review (Zoom 2 gate)
**Answers:** How is the code layered and patterned (MVVM/MVI, clean architecture, repository), and where do module boundaries fall?

---

## 1. Architectural style (locked by Phase 7.1, restated)

- **Modular monolith + async boundary.** One canonical PostgreSQL database (Supabase) owns all business state; bounded Edge Functions handle short requests/webhooks; one stateless worker deployment processes the durable queue. No microservice fleet until measured pressure (Phase 7.1 §2).
- **Server authority.** Clients are presentation layers. Every entitlement, eligibility, ranking, expiry, presence, escrow, and money outcome is decided server-side (Phase 5.1 `TPR-001`). UI guards are navigation only.
- **One canonical database.** No second store of truth; derived/cached data is disposable (file 09 will formalize offline/SSOT policy).
- **Provider adapters at the edge.** Vendors (file 04) sit behind adapters in the data layer; domain code never imports a vendor SDK.

## 2. Layer model (clean architecture, pragmatic)

```text
┌──────────────────────────────────────────────────────────────┐
│ PRESENTATION (per app)                                        │
│  Consumer: Expo Router screens + ViewModels (features/*)      │
│  Console : SvelteKit routes/loads/actions                     │
│  Owns: rendering, navigation, local UI state, permission UX   │
├──────────────────────────────────────────────────────────────┤
│ DOMAIN (shared, pure)                                         │
│  @aura/core: types, Zod contracts, error model, pure rules    │
│  (pricing/limit math helpers, formatting, entitlement enums)  │
│  Owns: contracts + validation + deterministic pure functions  │
│  NEVER: network, storage, vendor SDKs, authoritative state    │
├──────────────────────────────────────────────────────────────┤
│ DATA (per app capability, server-respecting)                  │
│  Repositories: typed Supabase queries/RPCs, Edge Fn clients,  │
│  Storage uploads, push registration, voice session client     │
│  Owns: transport, retries/idempotency keys, cache policy      │
│  Server state SSOT: TanStack Query; UI state: Zustand         │
├──────────────────────────────────────────────────────────────┤
│ PLATFORM / SERVER                                             │
│  PostgreSQL + RLS + SQL functions (atomic domains)            │
│  Edge Functions (short APIs, webhooks) · Workers (durable)    │
│  Outbox → queue → workers; Scheduler (pg_cron) bounded jobs   │
└──────────────────────────────────────────────────────────────┘
```

Dependency rule: Presentation → Domain ← Data (inverted via repository interfaces in `@aura/core`-adjacent contracts); Platform is reached only through Data (clients) or server functions (console actions/workers). Screens never call Supabase directly except through a feature repository/client.

## 3. Pattern decisions

| Decision | Choice | Rationale |
|---|---|---|
| Screen architecture | **MVVM per feature** (ViewModel = typed hooks/view-state in `features/*`), with unidirectional data flow inside each feature | Matches Expo Router + hooks idiom already scaffolded (Phase 7.5); full MVI everywhere would fight TanStack Query's server-state model for no benefit at this scale |
| Server state | **TanStack Query** is the single source for server data (cache, invalidation, retries, optimistic updates with rollback-safe rules for money-adjacent actions) | Phase 7.1 §5.1; conservative financial cache states (`fresh/stale/pending/unknown`) |
| UI/session state | **Zustand**, session-adjacent only; no duplicate auth stores | Phase 7.5 Slice 1 lesson (single auth provider) |
| Domain logic location | Pure rules/validators in `@aura/core`; **authoritative** versions enforced in SQL/Edge Functions server-side | Client rules are UX aids; server rules are law (`TPR-001`) |
| Repository pattern | One repository per capability area (Profiles, Businesses, Discovery, People, Games, Events, Dating, Marketplace, Jobs, Entitlements, Payments…) exposing domain-shaped operations, hiding Supabase/RPC/Edge transport | Swap transport (REST/RPC/Realtime) in Zoom 3 without touching screens |
| Backend composition | Modular monolith domains (below); Edge Functions thin (authZ + orchestration), PostgreSQL functions own atomic multi-row invariants, workers own durable async work | Phase 7.1 §§6,10,11 |
| Errors | Single error model in `@aura/core` (Phase 7.1 §9.3 + Phase 5.1 §15.3 codes incl. `ERR_FREE_LIMIT_REACHED`, `ERR_TRUSTED_CONTACT_REQUIRED`…) mapped to actionable UX copy | No swallowed provider states |

## 4. Repository structure (`aura` app repo — Phase 7.3/7.1 §4, expansion folders added)

```text
aura/
├─ apps/
│  ├─ consumer/                  # RN + Expo + TS (Expo Router)
│  │  ├─ app/                    # route groups: (auth) / (app) incl. map-first shell
│  │  └─ src/
│  │     ├─ features/
│  │     │  ├─ auth/ profile/ business/ map/ people/   # FND slices 1–4 (Phase 7.5)
│  │     │  ├─ random/ games/ events/ dating/          # Decision #214 (staged)
│  │     │  ├─ marketplace/ jobs/ entitlements/        # Decision #214 (staged)
│  │     │  └─ commerce/ rewards/ social-money/ notifications/
│  │     ├─ components/ hooks/ lib/ state/ i18n/ theme/
│  ├─ business/                  # SvelteKit console (SSR, @supabase/ssr)
│  │  └─ src/routes/…            # incl. sponsored-games, jobs, premium trials (§118A)
├─ packages/
│  ├─ core/                      # @aura/core — domain types, Zod, error model, pure logic
│  ├─ supabase/                  # generated DB types, typed clients, repository impls
│  ├─ design-tokens/             # shared tokens (RN + web)
│  └─ config/                    # shared eslint/tsconfig/prettier
├─ supabase/
│  ├─ migrations/                # incl. Phase 7.4.1 baseline; expansion = later forwards
│  ├─ functions/<name>/          # Edge Functions (see Phase 7.1 §10 + §14A additions)
│  ├─ tests/                     # pgTAP authorization/behavior suites
│  └─ config.toml
├─ .github/workflows/ · docs/adr/ · README/CHANGELOG/SECURITY
```

Expansion feature folders are created **with their slices**, not scaffolded empty in `FND`.

## 5. Domain boundaries (server)

Identity · Businesses · Locations · Activities · Catalog · Discovery (incl. Random selection) · Commerce · Payments · Rewards/PP · Payout Balance · Social/Entertainment (stories, circles, follows, likes, presence) · **Games** (regular/sponsored, session GPS/voice) · **Events & Meetups** (incl. supervised Date) · **C2C Marketplace** · **Jobs & Tasks** (escrow) · **Entitlements** (counters, subscription, per-use) · Notifications · Analytics · Advertising · Subscriptions · AI · Risk · Tax/Finance · Compliance & Privacy.

Boundary rules: each domain owns its tables and invariants; cross-domain writes go through server functions/outbox events (correlation ids, `INV-004`); no cross-domain PII leakage (e.g. game sessions never read/write general presence rows; Date location never enters discovery indexes).

## 6. Cross-cutting structure

| Concern | Structure |
|---|---|
| i18n/RTL | i18next (consumer) / svelte-i18n (console) over `@aura/core` strings discipline; RTL mirroring is layout-level, logic locale-independent (Phase 6 §56) |
| Accessibility | RN a11y props + list alternative to the map (§50 Phase 6); console semantic SSR |
| Observability hooks | Sentry on all runtimes; correlation/idempotency ids minted server-side and threaded through outbox→workers |
| Testing seams | Repositories are the test boundary client-side; pgTAP suites are the authority boundary server-side (Phase 7.4.1 §6.7 pattern extended per domain) |
| Feature gating | Server-resolved flags/entitlements only (file 04 `EXT-CFG`); clients render derived states |

## 7. What clients may NOT do (architecture-level, enforced by construction)

Determine payment/escrow success, entitlement or allowance state, sponsored classification, prize obligations, eligibility (age/KYC), ranking, story expiry, presence truth, game visibility truth, Date supervision state, or hire confirmation; write service-role/provider keys; bypass RLS; call model/voice vendors directly with privileged tokens. (Extends Phase 7.1 §5.3 with Decision #214 surfaces.)

## 8. Decisions proposed at the Zoom 2 gate

| # | Decision | Proposal |
|---|---|---|
| ARCH-01 | MVVM vs MVI | **MVVM per feature + TanStack/Zustand split** (above) — confirm or require MVI |
| ARCH-02 | Repository granularity | One per capability area (above); confirm list incl. expansion areas |
| ARCH-03 | Voice/session transport home | Adapter client in Data layer now; transport vendor/mechanism decided in Zoom 3 (file 06) |
| ARCH-04 | Flag/config home | Server-side versioned store (file 04 `EXT-DEC-03`) — confirm before Zoom 3 file 12 |
