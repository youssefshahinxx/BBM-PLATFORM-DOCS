# 03 — Non-Functional Requirements (Zoom Level 1)

**Status:** Draft for review
**Answers:** Under which measurable constraints must Aura run — battery, network, memory, performance, localization, scale?

---

## 1. How to read this file

Each row carries a **Status**: `Sourced` (target stated in a Phase document),
`Proposed target` (this design proposes a number that no source states — your confirmation
needed at the Zoom 1 gate), or `TBD` (must be pinned before the stated gate; the measurement
method is still defined now so the number can be set honestly). No invented number is presented
as if a source stated it.

## 2. Performance

Budgets below are the Phase 7 §121 planning thresholds, to be measured on representative devices
on Egypt-facing networks before public rollout. Client-observed latency is recorded separately
from server processing time.

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-PERF-01 | Warm resume-to-interactive | ≤ 1.5 s | Sourced | Phase 7 §121 — measure on reference devices |
| NFR-PERF-02 | Cold start to interactive | ≤ 3 s on a representative mid-range device | Sourced | Phase 7 §121 |
| NFR-PERF-03 | Tap pin/circle → business/story preview (cached results) | ≤ 300 ms | Sourced | Phase 7 §121; Phase 7.5 §6 checkpoint |
| NFR-PERF-04 | First useful map results after open/move | ≤ 2.5 s on the agreed pilot network | Sourced | Phase 7 §121 |
| NFR-PERF-05 | Viewport/discovery query, server-side p95 | ≤ 300 ms | Sourced | Phase 7 §121; Phase 7.2 Phase 12 |
| NFR-PERF-06 | Core API p95, excluding external-provider time | ≤ 500 ms | Sourced | Phase 7 §121; Phase 7.2 Phase 12 |
| NFR-PERF-07 | Realtime publication after source transaction commits | ≤ 1 s | Sourced | Phase 7 §121; Phase 7.1 §14 |
| NFR-PERF-08 | Discovery is bounded: viewport-only queries, server-side filters, hard row caps (200 in FND baseline for businesses and people) | No unbounded fetch anywhere | Sourced | Phase 7.4.1 §6.4–6.5; `DSCT-014` cache safety |
| NFR-PERF-09 | Media lazy-loads (story media loads on open, not with the map); map styles/tiles cached; viewport preserved on return | Tap-to-preview budget holds on pilot network | Sourced | Phase 7.1 §15 (fast-map path) |
| NFR-PERF-10 | Low-end reference device definition (model, RAM, OS version) for all battery/memory/perf verification | TBD — pin at Zoom 1 gate (OQ-U-02) | TBD | Measurement method exists; device does not yet |

## 3. Battery and power

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-BAT-01 | Location is sampled/published **only** while the app is open and visible, under consent. No background location permission, no continuous publishing when closed | 0 background location events | Sourced | Phase 8 §8.2.2; Phase 3 §24.5; Phase 7.5 §6 |
| NFR-BAT-02 | Viewport queries are debounced; stale requests are cancelled/ignored; circle/zoom updates are batched | No per-render refetch storms (verify via request logs) | Sourced | Phase 7.1 §15; Phase 7.5 §6 |
| NFR-BAT-03 | Foreground map session energy budget on the reference low-end device (e.g. % battery per 30-min active map session) | TBD — propose & pin at Zoom 1 gate, then measure in pilot | TBD (method defined) | No source states a number; OQ-N-01 |
| NFR-BAT-04 | Presence freshness expires server-side (2-minute live window in FND) so stale points cost no ongoing client work | Automatic | Sourced | Phase 7.4.1 §6.5 |

## 4. Network and offline behavior

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-NET-01 | No fully offline transactional marketplace. Safe reads and local interaction state work offline; payment, order completion, redemption, refund, settlement, and reward require connectivity | Financial action offline → honest blocked state, never false success | Sourced | Phase 7.1 §5.1; Phase 6 §43 |
| NFR-NET-02 | Previously loaded content and saved items remain visible/accessible offline; local interactions queue only where permitted | Saved items readable offline | Sourced | Phase 6 §43 |
| NFR-NET-03 | Stale discovery shows a freshness indication; prior valid content may remain visible | No silent staleness | Sourced | Phase 6 §44 |
| NFR-NET-04 | All mutations are idempotent and safely retryable (idempotency keys + unique constraints), so a dropped connection mid-action cannot double-apply | Duplicate delivery → single effect | Sourced | Phase 5.1 `TPR-004`; Phase 7.1 §9.4 |
| NFR-NET-05 | Performance budgets in §2 are verified on Egypt-facing/pilot networks, not lab Wi-Fi | Pilot-network measurement recorded | Sourced | Phase 7 §121 |

## 5. Memory and device footprint

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-MEM-01 | No unbounded in-memory lists: discovery, stories, and media are server-bounded and paginated/capped (file 02, FR-MAP-02) | Caps enforced server-side | Sourced | Phase 7.4.1 §§6.4–6.5 |
| NFR-MEM-02 | Story/media binaries are lazy-loaded, downscaled derivatives are served to clients, originals stay server-side | Peak memory bounded on reference device (numeric cap TBD with OQ-U-02) | Proposed target (method) / TBD (number) | Phase 7.1 §20; Phase 7.5 §7 |
| NFR-MEM-03 | App bundle/size budget for the consumer app on mid-range Android | TBD — pin at Zoom 1 gate | TBD | No source number; OQ-N-02 |

## 6. Localization

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-LOC-01 | Arabic and English are both first-class: full RTL layout mirroring, no layout breakage in either direction | 100% of screens verified in ar + en, RTL screenshots in QA | Sourced | Phase 6 §§56–56.1; Phase 7.2 Phase 9/13 |
| NFR-LOC-02 | Arabic numerals where appropriate, localized dates, correct text direction for mixed Arabic/English and merchant-generated Arabic content | Verified with real Arabic merchant content in staging | Sourced | Phase 6 §56.1 |
| NFR-LOC-03 | EGP formatting standardized app-wide; internal piasters precision never exposed | Single formatting component | Sourced | Phase 6 §57 |
| NFR-LOC-04 | Calendar-month budgets, ceilings, and windows use `Africa/Cairo` boundaries; all stored timestamps UTC `timestamptz` | Server-side, not device locale | Sourced | Phase 5.1 `TPR-007` |
| NFR-LOC-05 | Switching language changes presentation only — never business logic, prices, or eligibility | Logic locale-independent | Sourced | Phase 6 §56; Phase 7.1 §5.1 |

## 7. Scale and growth

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-SCALE-01 | Pilot scale: 50 active businesses in one Cairo district; rollout: 500 active businesses in Greater Cairo within 12 months | Capacity plan covers pilot + rollout headroom | Sourced (Tier 3 targets) | Phase 2 §8.3 |
| NFR-SCALE-02 | Geospatial discovery is index-backed (PostGIS GiST) and viewport-bounded, so cost grows with viewport density, not total table size | p95 viewport budget (NFR-PERF-05) holds at pilot density | Sourced | Phase 7.1 §§7.1, 15 |
| NFR-SCALE-03 | Saturation/load targets (concurrent sessions, stories/day, viewport queries/sec) and when to add read capacity | TBD — set from pilot telemetry before Cairo rollout | TBD | No source numbers; OQ-N-03 |
| NFR-SCALE-04 | No premature scaling machinery: no Redis/Kubernetes/microservice fleet until measured need; extract services only on measured pressure | Measured-need gate | Sourced | Phase 7.1 §25 |

## 8. Reliability, integrity, and recovery

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-REL-01 | Money/PP arithmetic is integer piasters (`BIGINT`), deterministic, floating-point prohibited; rules are versioned and historical results are never silently recalculated | Zero float money paths | Sourced | Phase 5.1 `TPR-002`, `TPR-006` |
| NFR-REL-02 | Related state changes commit atomically; a failed backing/budget step credits nothing and leaves no partial state | No impossible partial states | Sourced | `TPR-003`; Phase 5.1 §19 |
| NFR-REL-03 | Unknown outcomes (provider timeout, lost webhook) stay *pending* and reconcile — the system never guesses success | Reconciliation job/webhook-driven resolution | Sourced | Phase 5.1 §19 |
| NFR-REL-04 | Async side effects go through a transactional outbox + durable queue with idempotent consumers, retries, and dead-letter handling; Realtime is never the queue | No lost or duplicated side effects | Sourced | Phase 7.1 §§6.1, 13–14 |
| NFR-REL-05 | Encrypted backups/PITR with tested restores; numeric RPO/RTO defined before production | RPO/RTO TBD — pin before prod launch gate | TBD (objective sourced) | Phase 7.1 §§2, 22–23; OQ-N-04 |
| NFR-REL-06 | Stage-gated capabilities fail closed before any reservation or ledger write (`ERR_STAGE_NOT_LIVE`) | Zero gated effects while OFF | Sourced | `TPR-010`; `PPT-029` |

## 9. Security and privacy (constraints; design in file 11)

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-SEC-01 | RLS enabled on every client-accessible table plus explicit least-privilege grants (column grants where protected fields share a table); anonymous role has no public grants and cannot execute reconciled RPCs | pgTAP suite green | Sourced | Phase 7.4.1 §§6.6–6.7 |
| NFR-SEC-02 | Service-role key and provider secrets exist server-side only; never in client bundles, logs, or git | Zero secrets in client artifacts (CI scan) | Sourced | Phase 7.1 §§5.3, 21 |
| NFR-SEC-03 | PDPL 2020: consent capture, visibility/activation/expiry privacy events, account deletion removes map points, data-subject rights, no PII in logs/push | Audit-queryable privacy events | Sourced | Phase 3 §24.5; Phase 7.1 §21 |
| NFR-SEC-04 | Private media is private by default; read only via owner prefix or active-story policy (file 02, FR-PPL-10) | Unrelated-user read denied (tested) | Sourced | Phase 7.4.1 §6.5 |
| NFR-SEC-05 | Rate limits and abuse throttling on engagement/posting paths (comments ≤20/h is the one locked number) | Server-enforced | Sourced | `ENGT-008`, `ENGT-012`; `RSKT-011` |

## 10. Accessibility and compatibility

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-A11Y-01 | Readable + scalable text, sufficient contrast, screen-reader labels, non-color-only state, meaningful focus order, reduced-motion support | QA checklist per screen | Sourced | Phase 6 §45 |
| NFR-A11Y-02 | Map has a non-map alternative (list of nearby results); the map is never the only way to understand nearby options | List parity in staging QA | Sourced | Phase 6 §50 |
| NFR-A11Y-03 | Comfortable touch targets; destructive actions separated from primary confirmations. Numeric minimum size not stated in sources | TBD — pin dp/pt minimum at Zoom 1 gate | TBD | Phase 6 §46; OQ-N-05 |
| NFR-COMP-01 | Consumer app runs on iOS + Android (React Native/Expo); business console is responsive web; Android physical device is the `FND` native checkpoint, iOS builds require macOS locally | Checkpoint matrix passes | Sourced | Phase 7.1 §5; Phase 7.5 §2 |

## 11. Observability (constraints; design in file 12)

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-OBS-01 | Every rule execution can answer: which rule, which version, which object, previous→new state, outcome/error code, retry/replay, override+evidence. Money paths carry full correlation (payment → transaction → PP lot → backing → budget → conversion → Payout lot → partner ref) | Correlation IDs end-to-end | Sourced | Phase 5.1 §20 |
| NFR-OBS-02 | Alerts exist for: unbacked-credit attempts, negative-balance creation, reconciliation breaks, budget overshoot, window mutation, expiry without notice, quote mismatches, abnormal gift velocity, repeated payout failures, stage-flag changes | Alert runbook before pilot | Sourced | Phase 5.1 §20 |
| NFR-OBS-03 | No PII or secrets in logs; crash reporting on consumer, console, Edge Functions, workers | Crash-free sessions tracked from pilot | Sourced | Phase 7.1 §22 |

## 12. Cost and operability

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-COST-01 | All external providers sit behind adapters (`PaymentProvider`, `MapProvider`, `AIProvider`, `NotificationProvider`, `StorageProvider`); a provider swap is an adapter change, not a redesign | Swap drill possible pre-launch | Sourced | Phase 7.1 §2.4 |
| NFR-COST-02 | Production data plane is managed (Supabase) — never a single VPS holding the only database/storage/queue copies | Topology review at Zoom 2 | Sourced | Phase 7.1 §§23, 26 |
| NFR-COST-03 | Per-request/cost ceilings for paid providers (AI metering, media processing, push) are enforced server-side with entitlements | No unbounded provider spend | Sourced | Phase 7.1 §19 (`AIAT-012`–`AIAT-014`) |

## 12A. Expansion NFRs — games, supervised meetups, entitlements (Decision #214)

| ID | Requirement | Target | Status | Source / verification |
|---|---|---|---|---|
| NFR-GAME-01 | Game-session GPS updates only inside a `LIVE` game with in-session consent; no background polling, no write to general presence, discard at game end | 0 out-of-session location events (audit-log verified) | Sourced | Phase 5.1 `GAME-004`, `INV-014` |
| NFR-GAME-02 | Game GPS update-rate/power budget on the reference device (Hz while racing vs. checkpoint formats) | TBD — pin with OQ-U-02 before Play ships | TBD (method defined) | No source number; OQ-N-01 applies |
| NFR-GAME-03 | In-game voice latency (mouth-to-ear) on pilot networks | Proposed target: ≤ 400 ms median; **confirm at Zoom 2 gate** | Proposed target | No source number; OQ-N-06 |
| NFR-GAME-04 | Voice is never recorded by default; mute/block/report available without leaving game mode; abuse reports freeze session evidence ids | 0 default recordings | Sourced | `GAME-005` |
| NFR-SAFE-01 | Asymmetric-visibility formats (Hide-and-Seek) require mutual opt-in, session scoping, instant exit, and discard-at-end — verified by negative tests (prey never receives hunter position) | Zero cross-visibility leaks in tests | Sourced | `GAME-004/005` |
| NFR-SAFE-02 | Date sharing window is server-expired; trusted contact sees live location only inside the window; stop-sharing takes effect immediately server-side | 0 post-window reads (audit verified) | Sourced | `DATE-003`; `INV-014` |
| NFR-SAFE-03 | Safety-report rates for Play/Date are hard gates (§15A Phase 4): sustained adverse trends pause feature exposure regardless of growth metrics | Pause thresholds owned by Phase 4 H12 | Sourced (framework) / TBD (thresholds) | Phase 4 §15A.2 |
| NFR-ENT-01 | Entitlement counters decrement atomically with their gated action; replays cannot double-count or double-charge | Idempotency tests green | Sourced | `ENTL-001/003` |
| NFR-ENT-02 | Sponsored exemption verified server-side (organizer status + prize obligation); client flags ignored | Mislabeling attempts rejected + alerted | Sourced | `ENTL-004` |
| NFR-ENT-03 | Allowance-farming signals feed duplicate-account risk without auto-merging accounts | Risk linkage tested | Sourced | `ENTL-005`; `IDT-011` |
| NFR-OBS-04 | Expansion events (§26.8 Phase 4) carry correlation ids; analytics payloads contain **no precise coordinates** (aggregates/coarse cells only) | Payload audit in staging | Sourced | Phase 4 §26.8 |

## 13. Open questions (this file)

| ID | Question | Needed from |
|---|---|---|
| OQ-N-01 | Numeric battery budget per foreground map session on the low-end reference device? | Product + engineering, pilot measurement |
| OQ-N-02 | Consumer app bundle/install-size budget? | Engineering |
| OQ-N-03 | Concurrent-session / query-rate load targets for pilot and Cairo rollout? | Product + engineering |
| OQ-N-04 | RPO/RTO numbers before production? | Engineering + ops |
| OQ-N-05 | Minimum touch-target size (dp/pt) and text-scale range? | UX |
| OQ-N-06 | Voice latency target and game-GPS update rates per format (battery trade-off)? | Engineering + product (Zoom 2/3) |
