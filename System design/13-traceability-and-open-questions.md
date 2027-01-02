# 13 — Traceability and Open Questions

**Status:** Maintained register — created Step 9 (Jan 2, 2027), updated at each zoom gate
**Purpose:** Every requirement in files 01–12 traces to a Phase source; every conflict and open question has one owner and one gate. If a statement in `System design/` cannot be traced here, it is not yet a requirement.

---

## 1. Requirement traceability (by area)

| System design IDs | Requirement area | Authoritative source(s) | Owning phase(s) |
|---|---|---|---|
| `FR-AUTH-01…09` | Identity, profiles, roles/status, age/KYC | Phase 5.1 `IDT-001…016`; Phase 7.4.1 §6.3 | 5.1, 7.4.1 |
| `FR-BIZ-01…08` | Businesses, ownership, members, individual sellers | Phase 3 §3; `IDT-002…008`, `IDT-014`; Phase 7.4.1 §6.3 | 3, 5.1 |
| `FR-MAP-01…10` | Map-first discovery, bounded viewport, ranking, radius | `DSCT-001…015`; Phase 3 §24; Phase 8 §8.6 | 5.1, 7.1 §15 |
| `FR-PPL-01…11` | 24h stories, presence, circles, medium view, zoom, media privacy | Phase 8 §§8.2–8.6; Phase 3 §24.4–24.5; Phase 7.4.1 §6.5 | 8, 7.4.1 |
| `FR-SOC-01…05` | Follows, likes, views, saves/shares/comments | `ENGT-001…012`; Phase 7.4.1 migration 3 | 5.1 |
| `FR-COM-01…08` | Activities, catalog, orders, payments, redemption, refunds | `ACTT`, `COMT`; Phase 7.1 §16 | 5.1 |
| `FR-RWD-01…09` | Cashback, Promo Window, MUCM, PP classes/lots, expiry | Phase 3 §§2, 4–5, 23, 25; `RWDT`, `CWRT` | 3, 5.1 |
| `FR-MON-01…08` | Gifts/donations conversion, Payout Balance, Stage-2 gates | Phase 3 §14; `PPT`; Phase 8 §8.9 | 3, 5.1 |
| `FR-MKT-01…05` | Subscriptions (merchant), marketing, sponsored, AI | Phase 3 §§9–12; `ADVT`, `AIAT` | 3, 5.1 |
| `FR-PLT-01…07` | Privacy events, deletion/DSR, notifications, risk, audit, gates, testing | Phase 3 §24.5; Phase 5.1 §§15–20, `INV` | 5.1 |
| `FR-ENT-01…06` | Free limits, subscription, per-use fees, sponsored exemption, trials | Decision #214; Phase 3 §16.7; Phase 5 `ENT`; Phase 5.1 `ENTL` | 3, 5, 5.1 |
| `FR-RND-01…03` | Random one-item discovery (never Date) | Decision #214; Phase 8 §8.10; Phase 6 §82A.1 | 8, 5.1 |
| `FR-PLY-01…06` | Play classes, creation-vs-participation, sponsored prizes, session GPS/voice, wagering gate | Decision #214; Phase 8 §8.11; Phase 5.1 `GAME` | 3, 8, 5.1 |
| `FR-EVT-01…02`, `FR-DTE-01…04` | Group hosting cap; 18+ Date, trusted-contact supervision, event-window location | Decision #214; Phase 8 §§8.12–8.13; Phase 5.1 `EVNT`/`DATE` | 8, 5.1 + Legal |
| `FR-C2C-01…02` | Individual-seller general goods; zero-cashback snapshot | Phase 3 §§3.3, 16.7.6; `C2C` | 3, 5.1 |
| `FR-JOB-01…03` | EGP escrow tasks; per-successful-hire business fee; applicants free | Decision #214; Phase 3 §16.7.7; `JOB` | 3, 5.1 |
| `NFR-PERF/BAT/NET/MEM/LOC/SCALE/REL/SEC/A11Y/COMP/OBS/COST` | Performance budgets, offline, localization, scale, integrity, security, accessibility, observability | Phase 7 §121; Phase 7.1 §§2,5,14,15,21,22; Phase 6 §§43–57; Phase 5.1 §§19–20 | 7, 7.1 |
| `NFR-GAME/SAFE/ENT-*`, `NFR-OBS-04` | Game-session GPS/voice, asymmetric-visibility safety, event-window sharing, entitlement integrity | Decision #214; Phase 5.1 `GAME/DATE/ENTL`, `INV-013/014` | 5.1, 7.1 |
| `EXT-*` (file 04) | External-service choices and adapter boundaries | Phase 7 (stack), Phase 7.1 §§3,6,17–20; Decision #214 voice | 7.1 (Zoom 2 gate) |
| `ARCH-*` (file 05) | Layers, patterns (MVVM + repositories), module boundaries | Phase 7.1 §§4–6; Phase 7.3 repo; Phase 7.5 slices | 7.1, 7.3 (Zoom 2 gate) |

Zoom 3 (`06`–`12`) will extend this table with `PROTO/API/DB/DATA/MEDIA/SEC/OBS` ranges at the Zoom 3 gate. No Zoom 3 requirement may exist without a row here.

## 2. Conflict register (consolidated from file 02 §14 + later findings)

| ID | Conflict | Resolution adopted | Owner / gate |
|---|---|---|---|
| F-01 | Story `active` column (7.1) vs derived-from-`expires_at` (7.4.1) | Follow 7.4.1 | Closed |
| F-02 | `IDT-008` merchant `OWNER` role vs `owner_id` + `manager\|staff` | `OWNER` = ownership relationship; needs ADR in `aura` repo | Open — ADR |
| F-03 | Phase 3 §24.4 "no names" vs bounded `display_name`/`avatar_url` projection | Follow 7.4.1 projection; confirm with product/legal (OQ-U-03) | Open |
| F-04 | Merchant-follow (`ENGT-003`) vs person-follow (map persistence) | Two distinct relationships (FR-SOC-01 vs 04) | Closed by design |
| F-05 | "MVP" scope (2.1 P0 vs 7.5 `FND` vs Phase 3 Stage 1) | Staging tags (`FND`/`MVP`/`S2`/`DEF`) | Closed by design |
| F-06 | Feed surfaces vs no-scroll contract | No infinite feed; bounded views only | Closed by design |
| F-07 | Subscription holder 18+ (§14.1.6) vs no locked general account minimum | §14.1.6 governs holding subscription only; general minimum remains open (OQ-U-01). Do not infer a general 18+ account rule | **Open — product/legal ruling needed** |
| F-08 | Game GPS vs 2-minute presence freshness | Session-scoped separate store, discarded at end (`INV-014`) | Closed by design |
| F-09 | Hire EGP escrow vs PP-funded social money | Distinct rails; bids/fees never PP/Payout | Closed by design |

## 3. Open-question register

| ID | Question | Blocks | Gate / owner |
|---|---|---|---|
| OQ-U-01 | General minimum account age (and story posting)? | Onboarding, compliance, store rating; interacts with F-07 | Product + legal — Zoom 1 follow-up |
| OQ-U-02 | Low-end reference device (model/RAM/OS) | Battery/memory/perf verification (file 03) | Product + eng — Zoom 1 follow-up |
| OQ-U-03 | Is KYC/verified identity ever user-visible, or server-side only? | Discovery projection (F-03) | Product + legal |
| OQ-P-01 | Anti-spam posting caps for stories? | `FR-PPL-11` | Product + risk |
| OQ-P-02 | Zoom → min-likes threshold table values? | `FR-PPL-08` full table | Product |
| OQ-P-03 | Tiredness notice/pause durations? | `FR-MAP-10` | Product |
| OQ-N-01 | Numeric battery budget (foreground map + game sessions)? | `NFR-BAT-03`, `NFR-GAME-02` | Product + eng, pilot measurement |
| OQ-N-02 | Consumer app bundle/install-size budget? | `NFR-MEM-03` | Engineering |
| OQ-N-03 | Load targets (concurrency, queries/sec) pilot → Cairo rollout? | `NFR-SCALE-03` | Product + eng |
| OQ-N-04 | RPO/RTO numbers before production? | `NFR-REL-05` | Engineering + ops |
| OQ-N-05 | Minimum touch-target size / text-scale range? | `NFR-A11Y-03` | UX |
| OQ-N-06 | Voice latency target + per-format GPS update rates? | `NFR-GAME-02/03` | Eng + product — Zoom 2/3 |
| OQ-X-01 | All EGP amounts in Phase 3 §16.7 (subscription, per-use, organizer, job fee, task commission, trial durations)? | Any charging feature | Phase 4 validation → Phase 3 amendment |
| OQ-X-02 | Date legal/safety sign-off criteria; wagering legal opinion? | `FR-DTE-*`, `FR-PLY-04` launch | Legal — fail-closed until done |
| OQ-X-03 | Per-format game safety parameters (age minima, certified formats, zones/capacity)? | `FR-PLY-06` | Product + risk + legal |
| OQ-X-04 | Voice provider + moderation/recording obligations? | File 04 `EXT-VOICE` | Zoom 2 gate / ADR |
| OQ-X-05 | Remote-config / feature-flag and A/B tooling provider? | File 04 `EXT-CFG/AB`, file 12 | Zoom 2 gate / ADR |

## 4. Decision log (summary)

| ID | Decision | Record |
|---|---|---|
| D-01…D-05 | Folder, scope, Egypt/ar-en, build-on-phases, one-file-per-topic | README §4 |
| D-06 / #214 | Additive expansion + Core Monetization Principle; Play/Date/Hire rulings; staging | `Reasons & Decisions.md` #214; Phase 3 §16.7 |

## 5. Maintenance rule

At each zoom gate: add new ID ranges to §1, new conflicts to §2, new questions to §3, and mark closures with date + evidence (test, ADR, legal opinion, or phase amendment). A requirement with no trace row may not be implemented.
