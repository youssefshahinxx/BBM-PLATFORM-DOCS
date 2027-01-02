# 04 — External Services (Zoom Level 2)

**Status:** Draft for review (Zoom 2 gate)
**Answers:** Which external services does Aura depend on — messaging, auth, media, contact, analytics, notifications, maps, payments, voice — bought or built, behind which boundaries?

---

## 1. Governing principles

1. **Provider-abstracted, never direct.** Domain code depends on adapters — `PaymentProvider`, `MapProvider`, `AIProvider`, `NotificationProvider`, `StorageProvider`, `VoiceProvider` — never on a vendor SDK/endpoint directly (Phase 7.1 §2.4). A provider swap is an adapter change, not a redesign.
2. **Server-side secrets only.** Provider keys, webhook secrets, and model keys live in Supabase Vault/project secrets (or the worker's secret store). No client bundle, log, or repo file ever contains them (Phase 7.1 §21).
3. **No hidden critical dependency.** If a provider is down, the failure mode is explicit per service below: reads degrade honestly, money paths fail closed and reconcile (§19 pattern, Phase 5.1).
4. **Managed data plane.** Production user data lives in managed Supabase (+PostGIS) with encrypted backups/PITR; a VPS may host replaceable stateless workers only, never the sole database/storage/queue (Phase 7.1 §§23, 26).
5. **Egypt-first fit.** Providers must cover Egypt (EGP, Arabic support, CBE-licensed payment/payout partners, PDPL-compatible data handling) at the stage they are used.

## 2. Service inventory

IDs: `EXT-<AREA>`. **Decision** = locked by a Phase document · **Proposed** = this design's recommendation for the Zoom 2 gate · **TBD** = ADR needed (register in file 13).

| ID | Service | Decision | Boundary / adapter | Failure mode |
|---|---|---|---|---|
| EXT-AUTH | Authentication & sessions | **Decided:** Supabase Auth (email/OTP/social), JWT + `auth.uid()`, secure-store (mobile) / SSR (web) | `AuthProvider` seam in `@aura/core` contracts; RLS is the authorization boundary | Auth outage = signed-out degraded mode; no local credential fallback |
| EXT-DB | Canonical database + geospatial | **Decided:** managed PostgreSQL + PostGIS (+pgvector), RLS on every table | Supabase client (RLS-respecting) + SQL functions; generated types | Single source of truth — outage pauses writes; reads serve stale-with-freshness (§43 UX) |
| EXT-STORAGE | Media storage | **Decided:** Supabase Storage (private originals, signed access, derivatives); story bucket private (Phase 7.4.1) | `StorageProvider`; DB stores references/metadata only | Uploads queue/retry; reads fail closed for private media |
| EXT-MAP | Map tiles, styles, geocoding | **Decided:** MapTiler behind `MapProvider`/`MapDataProvider` (MapLibre renderers) | Tile/style/geocode calls only via adapter; restricted public client token if any | Tiles cached; discovery queries (PostGIS) unaffected |
| EXT-PAY | Payments | **Decided:** Paymob behind `PaymentProvider` (Egypt) | Edge Functions create intentions + verify webhooks (HMAC, idempotent); no frontend payment truth | Unknown state stays pending and reconciles (§19); never assume success |
| EXT-PAYOUT | Payout withdrawal + Purchased PP issuance (S2) | **Decided (S2):** CBE-licensed issuer/remittance partners only | Partner adapters; safeguarding mirrors in ledgers (`INV-011`) | Fail-closed OFF until partner/legal gates (§16.6) |
| EXT-PUSH | Notifications | **Decided:** Expo Notifications → FCM/APNs via EAS credentials | `NotificationProvider` worker from outbox; persisted notification records | Push failure retries; never rolls back a completed transaction |
| EXT-VOICE | In-game voice streaming (Decision #214) | **Proposed:** managed WebRTC provider behind a new `VoiceProvider` adapter (server-provisioned sessions/tokens; no client vendor keys; **no recording by default**) | Voice sessions provisioned by Edge Functions; mute/block/report hooks server-side | Voice unavailable → game offers text-free degraded mode or refuses formats requiring voice; never silently records |
| EXT-GPS | Live session location transport (games/Date) | **Proposed:** bounded server-relayed session channel (Zoom 3 decides Realtime vs WebSocket per workload); **not** background tracking, **not** general presence | Session store separate from `person_presence`; server-enforced expiry (`INV-014`) | Transport loss ends/pauses session sharing; never falls back to last-known broadcast |
| EXT-MSG | In-app messaging (gift chat model) | **Decided (model):** chat threads tied to the gift/escrow model (Phase 3 §14.1); transport **TBD in Zoom 3** (Postgres + Realtime vs dedicated provider) | Messages via server functions; escrow state server-owned | Chat initiation without gift entitlement is impossible server-side |
| EXT-CONTACT | Contact import / trusted-contact linking | **Decided by omission:** **no address-book scraping.** Trusted contacts are app users invited by link/identifier; users choose them manually | Invite links (attribution-safe, non-financial) | No contacts permission requested, ever |
| EXT-ANALYTICS | Product analytics | **Proposed:** first-party events to the canonical DB (outbox → `events`) as system of record; external product-analytics tool **TBD** only if it meets no-PII/PDPL constraints | Event contracts in `@aura/core`; server-emitted for money/entitlement events | Analytics loss never blocks transactions; events buffer via outbox |
| EXT-CRASH | Crash/error reporting | **Decided:** Sentry (RN + SvelteKit + Edge/workers) | No PII/secrets in payloads; correlation ids | Reporting failure is fire-and-forget |
| EXT-PERF | Performance monitoring | **Decided:** platform metrics (Supabase) + Sentry traces + client-observed latency logging (§121 budgets) | Budgets in file 03 | — |
| EXT-CFG | Remote config & feature flags | **TBD (ADR):** server-side flag store (versioned config in DB/Vault) is the minimum viable option; external flag service only if it wins on audit/rollout needs | Flags resolved server-side; clients receive derived entitlements, never raw gate secrets | Flag service down → fail-closed for gated features |
| EXT-AB | A/B experimentation | **TBD (ADR):** lightweight server-side assignment tied to Phase 4 experiment library; no client-side bucketing for money/entitlement variants | Assignment logged server-side with rule versions | Unassigned = control |
| EXT-AI | AI assistant models | **Decided (deferred):** OpenAI behind `AIProvider`, backend-only, metered (Phase 7.1 §19) | Approved merchant context only; no client keys | AI unavailable → honest "ask the business" fallback |
| EXT-KYC | KYC/liveness/screening (S2) | **TBD (partner):** licensed verification vendor(s) for Tier 1/2 + sanctions/PEP screening | Compliance store boundary (`IDT-013`); derived status only to clients | Verification unavailable → gated actions reject, never default-pass |
| EXT-SMSMAIL | Email/SMS delivery for auth & notices | **Proposed:** Supabase Auth mailer/smtp provider + transactional SMS provider TBD in Zoom 3 (cost/PDPL review) | Templates server-side; no marketing content in transactional mail | Auth mail failure surfaces retryable errors |

## 3. Per-service notes (the ones that need Zoom 2 discussion)

### EXT-VOICE — in-game voice (new, Decision #214)

- **Buy, don't build.** WebRTC itself (SFU, NAT traversal, mobile SDKs) is commodity infrastructure; Aura's value is the *game rules around it* (session consent, visibility matrix enforcement, moderation hooks).
- Adapter contract: `createSession(gameId, participants) → client join tokens`, `revokeParticipant`, `reportHook`. Tokens are short-lived, server-issued, scoped to one game session.
- Selection criteria for the ADR: RN/Expo SDK maturity, Egypt-region latency, cost per concurrent voice-minute at pilot scale, moderation/reporting APIs, data-residency/PDPL posture, exit cost. **No recording** unless a future versioned rule explicitly enables it with consent (Phase 5.1 `GAME-005`).
- Budget guardrail: voice minutes are a metered cost like AI usage — caps/rounds owned by Phase 3 parameters if needed (open item for Zoom 3 file 09/12).

### EXT-GPS — live session transport

Options assessed in Zoom 3 file 06 (Supabase Realtime vs dedicated WebSocket). Zoom 2 locks only the boundary: server-relayed, session-scoped, discard-at-end, never presence. High-frequency raw GPS must not be routed through the canonical DB as chatty row writes; the session store/transport choice is a Zoom 3 decision with battery evidence (file 03 `NFR-GAME-02`).

### EXT-MSG — messaging scope honesty

Phase 3's chat is a **gift-gated chat model**, not a general messenger. No standalone consumer messenger is in scope; Zoom 3 must not smuggle one in via a messaging vendor. If thread transport later needs a provider, it inherits the gift-entitlement server checks.

### EXT-ANALYTICS / EXT-CFG / EXT-AB — keep boring

- First-party `events` in the canonical DB are the minimum (Phase 7.1 §22); an external analytics vendor is optional and must accept no-PII payloads.
- Remote config/flags for **money, entitlement, or safety gates must resolve server-side with audit** — a marketing-style flag tool that resolves on-device is disqualified for those uses regardless of vendor.

## 4. Build-vs-buy summary

| Layer | Buy (managed) | Build (Aura-owned) |
|---|---|---|
| Infra/data | Supabase (Auth, Postgres/PostGIS, Storage, Realtime, Cron/Vault), Cloudflare (web/CDN) | Migrations, RLS, SQL functions, outbox/workers |
| External reach | Paymob, MapTiler, Expo/FCM/APNs, Sentry, voice WebRTC vendor (TBD), S2 licensed partners | All adapters, webhook verification, reconciliation |
| Product logic | — | Entitlements, Promo Window/PP/Payout engines, discovery ranking, game/event/Date/job rules, risk |

## 5. Decisions needed at the Zoom 2 gate

| # | Decision | Options / recommendation |
|---|---|---|
| EXT-DEC-01 | Voice provider | ADR with criteria in §3; recommendation: managed WebRTC vendor, server-provisioned |
| EXT-DEC-02 | Session GPS transport shortlist for Zoom 3 | Supabase Realtime vs WebSocket service — decide with file 06 evidence |
| EXT-DEC-03 | Remote config / flags store | DB-backed versioned flags (recommended minimum) vs external service |
| EXT-DEC-04 | A/B assignment home | Server-side in canonical DB (recommended) vs external tool |
| EXT-DEC-05 | Analytics vendor (if any) | First-party only (recommended at pilot) vs vendor with no-PII contract |
