# 02 — Features and Functional Requirements (Zoom Level 1)

**Status:** Draft for review
**Answers:** What are we building — features turned into numbered, testable functional requirements.

---

## 1. How to read this file

- One row = one testable requirement: *actor shall …*, with **Stage** (`FND` / `MVP` / `S2` / `DEF`, see README §5), **Source**, and **Notes**.
- Stages matter: `FND` is what Phase 7.5 actually builds now (auth, business onboarding, map shell, people layer — explicitly **no** checkout/payments/rewards). `MVP` rows are full-product requirements built in later roadmap phases. `S2` rows ship **OFF and fail-closed** until their licensing/partner gate passes.
- Server authority is assumed in every row (Phase 5.1 `TPR-001`): clients request; the server/database decides roles, ownership, eligibility, ranking, expiry, presence, and all money outcomes.
- Requirement IDs: `FR-AUTH`, `FR-BIZ`, `FR-MAP`, `FR-PPL`, `FR-SOC`, `FR-COM`, `FR-RWD`, `FR-MON`, `FR-MKT`, `FR-PLT`, plus Decision #214 expansion: `FR-ENT`, `FR-RND`, `FR-PLY`, `FR-EVT`, `FR-DTE`, `FR-C2C`, `FR-JOB` (§12A).
- **Decision #214 expansion (Jan 2, 2027):** §§12A requirements below are additive and fully propagated into Phases 1, 2.1, 3 (§16.7), 5 (§16A), 5.1 (§14A), 5.2 (§20), 6 (§82A), 6.1 (§118A), 7.1, 7.2, 7.4.1 (deferral), 7.5 (future slices), and 8 (§§8.10–8.16). None of them is `FND`.

## 2. Feature map

| Feature area | What it is | Primary sources |
|---|---|---|
| Identity & accounts | Canonical identity, profiles, roles/status, age/KYC gates | Phase 5.1 `IDT`; Phase 7.4.1 §6.3 |
| Businesses | Storefront identity, owner/members, C1–C11, physical/virtual, individual sellers | Phase 3 §3; Phase 5.1 `IDT-002`–`IDT-008` |
| Map & discovery | Map-first home, viewport discovery, search, explore, ranking, sponsored separation | Phase 8; Phase 5.1 `DSCT`; Phase 3 §24 |
| People layer | 24h stories, presence, circles, medium view, zoom filtering | Phase 8 §§8.2–8.6; Phase 3 §24.4–24.5 |
| Social engagement | Follows, likes, saves, shares, comments, views — non-financial | Phase 5.1 `ENGT`; Phase 7.4.1 migration 3 |
| Commerce ("Link") | Activities, catalog, booking/claims, orders, payment, redemption, refunds | Phase 5.1 `ACTT`, `COMT`; Phase 7.1 §16 |
| Rewards (PP) | Cashback engine, Promo Window, MUCM, PP classes/lots, expiry/forfeiture | Phase 3 §§2, 4–5; Phase 5.1 `RWDT`, `CWRT` |
| Social money | Gifts (72h escrow), donations (7-day decline), conversion → Payout Balance | Phase 3 §14; Phase 5.1 `PPT`; Phase 8 §8.9 |
| Marketing & software | Subscriptions, promos, sponsored discovery, AI assistant | Phase 3 §§9–12; Phase 5.1 `ADVT`, `AIAT` |
| Platform | Notifications, analytics, risk/moderation, privacy/consent, audit, stage gates | Phase 5.1 §§15–20; Phase 3 §24.5 |
| Entitlements (access pricing) | Free limits, Platform Subscription, per-use fees, business trials — Core Monetization Principle | Phase 3 §16.7; Phase 5.1 `ENTL`; Phase 5 `ENT` |
| Random discovery | One-item server-selected serendipity from preferences/filters; no feed; never Date | Phase 8 §8.10; Phase 5.1 `DSCT` + `DATE-004` |
| Play (map games) | Regular user-created games (creation limit, free joining) + sponsored business/org/platform games (free entry, sponsor prizes); session GPS + voice | Phase 8 §8.11; Phase 5.1 `GAME` |
| Group Events & Date | Person-hosted meetups (hosting cap); 18+ trusted-contact-supervised Date (event-window location) | Phase 8 §§8.12–8.13; Phase 5.1 `EVNT`, `DATE` |
| C2C Sell/Buy | Individual-seller owned-item listings; buying from merchants or individuals | Phase 3 §§3.3, 16.7.6; Phase 5.1 `C2C` |
| Hire / Get Hired | Person tasks with EGP escrow bids; business jobs with per-successful-hire fee | Phase 8 §8.15; Phase 5.1 `JOB` |

## 3. Identity and accounts (`FR-AUTH`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-AUTH-01 | Every account resolves to exactly one canonical internal user ID; exactly one profile per auth user, created server-side with server defaults | FND | `IDT-001`; Phase 7.4.1 §6.3 |
| FR-AUTH-02 | Default profile role is `consumer`. Authoritative roles: `consumer \| business \| staff \| admin`. No `referrer` role exists anywhere | FND | Phase 7.4.1 §6.3; `IDT-010` (retired) |
| FR-AUTH-03 | Account status is explicit, never inferred from missing records. User states: `PENDING, ACTIVE, SUSPENDED, FROZEN, DELETION_GRACE, DEACTIVATED, TERMINATED`. `FROZEN` blocks ledger-consuming/releasing actions, preserves reads. Merchant states: `PENDING, ACTIVE, SUSPENDED, DEACTIVATED` | FND (profile), MVP (full effects) | `IDT-009` |
| FR-AUTH-04 | Clients may edit only `display_name`, `avatar_url`, `locale` on their own profile. `role`, `verified`, `status`, timestamps are server-controlled (column grants + RLS) | FND | Phase 7.4.1 §6.3 |
| FR-AUTH-05 | Signup metadata may supply display data only (e.g. display name). It must never set role, verified, status, or ownership | FND | Phase 7.4.1 §6.3 |
| FR-AUTH-06 | Session is restored on launch; routes are guarded; sign-out is auth-state-driven. Guards are navigation only — RLS/server checks are the security boundary | FND | Phase 7.5 §4 |
| FR-AUTH-07 | Age/KYC eligibility is resolved server-side from a dedicated compliance store; clients see only a derived status. Gated actions reject with `ERR_AGE_NOT_VERIFIED` / `ERR_KYC_REQUIRED` / `ERR_STAGE_NOT_LIVE`. General account minimum age: OQ-U-01 | MVP (KYC), S2 (withdrawal/purchase gates) | `IDT-013` |
| FR-AUTH-08 | Changes to ownership, merchant type, seller classification, staff roles, account status, settlement identity, KYC tier append an audit record | MVP | `IDT-012` |
| FR-AUTH-09 | Duplicate-account signals may set a risk state but never auto-merge accounts from a single signal | MVP | `IDT-011`; `CWRT-016` |

## 4. Businesses (`FR-BIZ`)

Category set (locked): C1 Food & Beverage/Cafés/Restaurants · C2 Beauty/Wellness · C3 Retail ·
C4 Home/Maintenance/Repair · C5 Health/Education/Fitness/Professional · C6 Events/Entertainment/
Nightlife · C7 Travel/Hotels · C8 Electronics · C9 Furniture/Appliances · C10 Vehicles ·
C11 Real Estate (Phase 3 §3.1).

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-BIZ-01 | Every business has exactly one type `PHYSICAL` or `VIRTUAL`. Virtual businesses have **no** map coordinates; physical businesses need ≥1 verified customer-facing location before publishing location-dependent activities | FND (type/location rules), MVP (verified-location gate) | `IDT-003`–`IDT-005` |
| FR-BIZ-02 | Creation goes through `create_business_for_current_user`: server sets `owner_id = auth.uid()`, requires client `p_request_id`, is idempotent via unique `(owner_id, creation_request_id)`, defaults unverified/`ACTIVE`/visible. No owner parameter; direct client insert denied | FND | Phase 7.4.1 §6.3 |
| FR-BIZ-03 | `owner_id`, `verified`, `status`, `visible` are server-controlled. Owners update only `name, category, business_type, is_individual, location, hours, contact`. A new business is never automatically verified | FND | Phase 7.4.1 §6.3 |
| FR-BIZ-04 | Ownership does not promote the global profile role. Additional staff are `business_members` with roles `manager \| staff` only (legacy `admin` → `manager`); no `owner` membership role | FND | Phase 7.4.1 §6.3 — see F-02 |
| FR-BIZ-05 | Members manage only within owner-granted permissions; a member cannot add/escalate members or edit another's business. Cross-business access is denied and tested | FND (ownership tests), MVP (full role matrix) | `IDT-007`, `IDT-008`; Phase 2.1 §§5.3–5.5 |
| FR-BIZ-06 | Seller classification is `BUSINESS` or `INDIVIDUAL_LISTED`. Reclassification to business applies prospectively only; it never backdates a Promo Window or grants retrospective cashback | MVP | `IDT-014`; Phase 3 §3.3 |
| FR-BIZ-07 | Individually listed items: POF ×0.70, cashback always EGP 0, no Promo Window, monthly cap 10 discounted transactions / EGP 25,000 discounted MNS then review. Business-like signals trigger prospective reclassification | MVP | Phase 3 §3.3 |
| FR-BIZ-08 | Legacy `catalog_items` / `activities` client access stays revoked (service-role only) until a later reviewed migration hardens them to `ACTT` rules | FND (revoked), MVP (hardened) | Phase 7.4.1 §6.3 |

## 5. Map and discovery (`FR-MAP`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-MAP-01 | The map is the default home surface. Primary input is moving the map and tapping pins/circles — **no infinite feed/scroll stream** | FND | Phase 6 `UX-001`; Phase 3 §24.3 |
| FR-MAP-02 | Discovery queries the visible viewport only, server-side (PostGIS), with eligibility/visibility filters and a hard result cap (200 in the FND baseline). Clients never fetch-all-then-filter on device | FND | Phase 7.4.1 §6.4; `DSCT-001`, `DSCT-002` |
| FR-MAP-03 | Default discovery radius is **5 km**; the user may expand it. Distance is calculated server-side from authoritative coordinates | FND (nearby RPC), MVP (radius UX) | `DSCT-003` |
| FR-MAP-04 | Only eligible content enters discovery: published, discoverable, not suspended/archived/prohibited. Cached results must never leak content that has entered a prohibited state | FND, MVP | `DSCT-001`, `DSCT-006`, `DSCT-014` |
| FR-MAP-05 | Business and people discovery return fixed public-safe projections only — no owner, contact, hours, status, visibility, or request-ID fields; management rows stay owner/member-only | FND | Phase 7.4.1 §6.4 |
| FR-MAP-06 | Organic ranking considers proximity, freshness (server timestamps, normalized 7 days), engagement (recency-weighted), recency; model is versioned and recorded per impression where measured. Paid placement never mutates organic score and is labeled (boost display cap 6h; listing floor ~10 people/50 m zone) | MVP | Phase 3 §§24.1–24.2; `DSCT-007`–`DSCT-009`, `DSCT-013`, `DSCT-015` |
| FR-MAP-07 | Search ranking: text relevance + proximity + freshness. Explore ranking adds engagement, category relevance, availability. Insufficient personalization data falls back to non-personalized ranking | MVP | `DSCT-007`, `DSCT-008`, `DSCT-012` |
| FR-MAP-08 | Map pin states are activity-driven: `NORMAL / ACTIVE / LIMITED` (LIMITED at configured remaining-capacity threshold, from authoritative availability) | MVP | `DSCT-004`, `DSCT-005` |
| FR-MAP-09 | Location permission is requested only when the user invokes a location action, after explaining value. Denied/unavailable/timed-out falls back to a usable manual/default viewport without nagging | FND | Phase 7.5 §6; Phase 6 §§7.4–7.5, §8 |
| FR-MAP-10 | Health guardrail: advisory notice after configured in-app time (~30–45 min) and platform-enforced pause after configured maximum (~2h), forcing move-mode. Thresholds are configuration, not client choices | MVP | Phase 3 §24.3 |

## 6. People layer (`FR-PPL`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-PPL-01 | A story is active for a **server-set 24-hour window** (`active_at` → `expires_at`). The client-controlled legacy `active` flag does not exist; active state is derived from database time | FND | Phase 7.4.1 §6.5 |
| FR-PPL-02 | Stories are created only via `create_story` (media and/or caption; one-time labeled variant exists). Direct client insert/update/delete of story rows is denied; clients cannot set timestamps, expiry, or another user's media prefix | FND | Phase 7.4.1 §6.5 |
| FR-PPL-03 | A person is on the map **iff** they have active stories, **or** are followed by the viewer while having none (follow-persistence). Unfollowing removes persistent presence immediately | FND | Phase 3 §24.4; Phase 8 §8.2 |
| FR-PPL-04 | Live location updates **only** while the app is open and visible, with valid coordinates and current `LIVE_LOCATION` consent (`update_my_presence`). When closed, the last point shows only while active posts exist. No background location, ever | FND | Phase 8 §8.2.2; Phase 3 §24.5 |
| FR-PPL-05 | Fresh live presence (app-open, visible, consented, ≤2 min old in the FND baseline) overrides the story pin; otherwise the latest active-story location is used; otherwise a consented last-visible point. Stale or consent-withdrawn presence is excluded from discovery | FND | Phase 7.4.1 §6.5 |
| FR-PPL-06 | Person circles: avatar/emoji face; border segmented by active-story count (`MAX_BORDER_SEGMENTS ~3`, dots overflow >3) | FND | Phase 8 §8.4 |
| FR-PPL-07 | Medium view (tap a circle): stories play left/right, prev/next person arrows, profile jump, close returns to the preserved map viewport. Bounded — never an infinite list | FND | Phase 8 §8.5; Phase 7.5 §7 |
| FR-PPL-08 | Zoom filtering: zoomed-out shows high-engagement people only; zooming in lowers the like threshold (versioned threshold table). Implemented as the `p_min_likes` filter + ordering in FND, full table in MVP | FND (filter), MVP (full table) | Phase 8 §8.6 |
| FR-PPL-09 | `expire_stories()` records each expiry exactly once (service-role/scheduler only, idempotent). Story activation/expiry, visibility changes, and consent decisions append `POST_ACTIVATED` / `POST_EXPIRED` / `VISIBILITY_CHANGE` / `CONSENT_DECISION` privacy events with `clock_timestamp()` ordering | FND | Phase 7.4.1 §6.5; Phase 3 §24.5 |
| FR-PPL-10 | Story media lives in the private `story-media` bucket (10 MB, image/video MIME allowlist). Upload/delete only under own `auth.uid()/` prefix; read only own media or media of an active story of an active profile. Expired/unreferenced media is denied to others | FND | Phase 7.4.1 §6.5 |
| FR-PPL-11 | Posting is unlimited per day subject to behavioral anti-spam caps (thresholds to pin — OQ-P-01). One-time content is labeled and single-view per session | FND (label), MVP (caps) | Phase 8 §§8.2–8.3, 8.7 |

## 7. Social engagement (`FR-SOC`)

Follows/likes/views are **non-financial**: they must never create PP, ledger entries, cashback, or
Payout Balance (Phase 7.1 §7.2; Phase 7.4.1 §3).

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-SOC-01 | Person follow: unique `(follower, followed)`, no self-follow, own insert/delete only, visible to the two people, retry-idempotent. Follow state is visible to the followed entity | FND | Phase 8 §8.2; Phase 7.4.1 §6.5 |
| FR-SOC-02 | Like: unique `(story_id, user_id)`, own insert/delete, gated to active stories of active profiles; raw rows own-only; counts exposed only via `story_like_counts` / `get_story_like_count` (expired → 0) | FND | Phase 7.4.1 §6.5 |
| FR-SOC-03 | Story views: unique `(story_id, user_id)`, viewer/story-owner reads, own inserts only for active stories, server timestamps (clients get insert on `(story_id, user_id)` only) | FND | Phase 7.4.1 §6.5 |
| FR-SOC-04 | Merchant/content engagement (save, follow merchant, share): unique relationships, toggle semantics preserve historical analytics; clients cannot increment counters directly — all counters are derived | MVP | `ENGT-001`–`ENGT-011` — see F-04 |
| FR-SOC-05 | Comments: authenticated, valid target, accepted state; ≤20/hour/user; moderation states `VISIBLE / PENDING_REVIEW / REMOVED`; abuse throttling without auto-suspension | MVP | `ENGT-007`–`ENGT-009`, `ENGT-012` |

## 8. Commerce — the opt-in "Link" (`FR-COM`)

Traceability note for FR-COM-01…08: business `activities` and people stories are **different entities** sharing one map (Phase 7.1 §7.3) — never merge their tables or lifecycles.

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-COM-01 | Activities (Offer/Event/Product/Service/Booking) have explicit lifecycle `DRAFT→PUBLISHED→ACTIVE→EXPIRED/SUSPENDED`, versioned edits, automatic expiry, and owner-only management; snapshots freeze price/terms at transaction time | MVP | `ACTT-001`–`ACTT-013` |
| FR-COM-02 | Claim/inventory counters are atomic and concurrency-safe; eligibility is evaluated server-side without protected-characteristic discrimination | MVP | `ACTT-009`, `ACTT-010` |
| FR-COM-03 | Catalog items (products/services/packages) are business-scoped, versioned, and never expose another business's data | MVP | Phase 2.1 §13; `ACTT` family |
| FR-COM-04 | Orders/transactions follow explicit state machines (`CREATED→PAYMENT_PENDING→PAID→COMPLETED→SETTLED` + failure branches); completion is decided server-side from verified provider events, never the client result | MVP | `COMT-006`–`COMT-010`; Phase 7.1 §12.3 |
| FR-COM-05 | Prices are server-snapshotted at order creation (gross price authority, discounts, MNS), immutable afterward; corrections are compensating entries | MVP | `COMT-001`–`COMT-005`; `TPR-003`, `TPR-005` |
| FR-COM-06 | Payments run through a provider abstraction (`PaymentProvider`, Paymob first — Egypt). Webhooks are signature-verified and idempotent by provider event ID; duplicate delivery creates no duplicate effect | MVP | Phase 7.1 §§12.3, 17; `TPR-004` |
| FR-COM-07 | Redemption is unique and auditable (one-time QR/token consumption); refunds are atomic with partial-refund allocation; chargebacks claw back through compensating entries only | MVP | `COMT-011`–`COMT-017` |
| FR-COM-08 | Delivery (where offered) splits delivery fee and tip into their own ledger entries; delivery launches with its own pricing validation | DEF (at delivery launch) | `COMT-021`; Phase 3 §13 |

## 9. Rewards — Platform Points (`FR-RWD`)

Economics detail lives in Phase 3/5.1; this section states the *functional* behavior the system must implement. `FND` builds none of this (Phase 7.5 §1).

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-RWD-01 | Cashback is computed server-side on the eligible card-funded share only, for verified `BUSINESS` merchants, MNS ≥ EGP 150. No cashback on PP-funded portions or individually listed items, ever | MVP | Phase 3 §23; `RWDT-002`, `RWDT-004` |
| FR-RWD-02 | Funding follows the per-`(user, merchant)` Promo Window: Aura-funded for the first 3 calendar months from the pair's first qualifying completed transaction; afterward merchant-funded only if the merchant opts in (disabled by default), with cover-mode during Aura budget pauses. Window dates are immutable | MVP | Phase 3 §4.2; `CWRT-001`–`CWRT-011` |
| FR-RWD-03 | Merchant match (MUCM) is 0/50/75/100% of base UCB, merchant-funded, configured prospectively with versioned snapshots; merchants see aggregate window state and their own charges only | MVP | Phase 3 §5; `CWRT-012` |
| FR-RWD-04 | PP is **one visible spendable balance** with three internal classes (`PROMO_PP`, `FUNDED_PP`, `PURCHASED_PP`), consumed Promo→Funded→Purchased, stored as integer-piasters lots in the append-only PP Ledger — the sole authority for balances, classes, lots, escrow, backing, expiry | MVP (Promo/Funded), S2 (Purchased) | Phase 3 §§2.5–2.7; `PPT-001`–`PPT-005`; `TPR-009` |
| FR-RWD-05 | No PP without backing: every credit is matched in the same atomic unit by reserve deposit, issuer mirror, or safeguarding mirror. Unbacked credit attempts fail closed with zero partial ledger effect | MVP | `TPR-003`, `TPR-009`, `TPR-010` |
| FR-RWD-06 | Anti-fraud risk ceiling truncates accrual (it is not generated, never "forfeited"); headroom restores per rule version. There is **no** user-facing monthly cashback cap (retired EGP 20,000 rule) | MVP | `RWDT-017`, `RWDT-018`; `RWDT-005` (retired) |
| FR-RWD-07 | Promo PP expires after 24 consecutive months of account inactivity with ≥30 days' notice. Funded (and S2 Purchased) PP do not time-expire while the account is open and in good standing | MVP | Phase 3 §23; `RWDT-022` |
| FR-RWD-08 | Users see PP as points with an EGP-equivalent display value — never as cash, wallet, or withdrawable money. PP can never be withdrawn directly (`ERR_PP_NOT_WITHDRAWABLE`) | MVP | Phase 6 `UX-013`; `PPT-001` |
| FR-RWD-09 | Refunds/chargebacks/fraud claw back credited PP via compensating entries in original-lot order; deletion (after 30-day grace), ban, or termination forfeits remaining PP except where mandatory law requires otherwise | MVP | `RWDT-015`; `PPT-022`–`PPT-024` |

## 10. Social money (`FR-MON`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-MON-01 | Before any send, the server returns a quote: gross PP, conversion commission (default **50% all-in**, versioned, prospective changes only), net Payout Balance (EGP) the recipient will receive, escrow/decline rule, sender age gate (18+). Clients never compute previews | MVP (Android/web) if legal gate passes, else S2 | Phase 8 §8.9; Phase 6 `UX-014`; `PPT-010` |
| FR-MON-02 | Chat gift: minimum by **verified** follower tier (<1K free; 1K→PP 5; 2K→10; 4K→15; ≥8K→20), one gift per chat start, 72-hour escrow; release converts sender PP → recipient Payout Balance; decline/timeout restores the exact original PP lots | MVP/S2 per FR-MON-01 gate | Phase 8 §8.9.1; `PPT-007`, `PPT-008`, `IDT-015` |
| FR-MON-03 | Donation: user-chosen amount, minimum **EGP 5**, provisional conversion credited `PENDING_DECLINE` for 7 days; decline reverses everything and restores exact lots; finalization starts origin holds (Promo T+14 / Funded T+21 / Purchased T+30 days, split proportionally for mixed lots) | MVP/S2 per FR-MON-01 gate | Phase 8 §8.9.2; `PPT-009`, `PPT-013` |
| FR-MON-04 | Recipients receive **Payout Balance (EGP) — never PP**. Payout Balance is a separate append-only ledger: not spendable at merchants, not transferable/giftable, never convertible back to PP | MVP/S2 per gate | Phase 3 §2.8; `PPT-012` |
| FR-MON-05 | Self-gifting/self-donation, gift rings, resale/trading are blocked and detected; velocity caps apply (gross received ≤ EGP 50,000/day and ≤ EGP 500,000/month per recipient, measured pre-commission) | MVP/S2 per gate | Phase 8 §8.9.4; `RSKT-021`–`RSKT-025` |
| FR-MON-06 | MVP accrual is **conditional**: non-withdrawable Payout Balance may accrue at MVP only if legal confirms accrual is permissible; otherwise all conversion defers to S2. Withdrawal itself is always S2 | MVP (conditional) | Phase 3 §§16.6, 27; `TPR-010` |
| FR-MON-07 | **Stage 2 only, fail-closed OFF:** Purchased PP (licensing-gated, store-vs-web pricing with up-to-30% store commission gross-up, unspent-only refunds) and Payout withdrawal (licensed remittance partner, KYC tiers, min EGP 100, name-matched own destination, cooling period, no separate Aura withdrawal fee) and Virtual Card POS (CBE-licensed issuer, POS-only). Until their gates pass, calls reject `ERR_STAGE_NOT_LIVE` before any reservation or ledger write | S2 | Phase 3 §§14.4–14.5, 17, 27; `PPT-014`–`PPT-021`, `PPT-029` |
| FR-MON-08 | iOS social monetization is decision-gated (App Store Guideline 3.1.1). Social ships Android/web first; no iOS money action is advertised before the decision | S2/DEF | Phase 3 §27; Phase 8 §8.9 |

## 11. Marketing, subscriptions, AI (`FR-MKT`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-MKT-01 | Merchant subscriptions sell software value only (plans Free/Growth/Scale). They never change POF rates, cashback, or Promo Windows | MVP | Phase 3 §§3.4, 9 |
| FR-MKT-02 | Promotional push/banners/sponsored discovery require explicit merchant budget, targeting constraints, delivery limits, and marketing-consent compliance with working opt-out. Sponsored never modifies organic rank and is always labeled | MVP (push/banner), S2 (sponsored discovery) | Phase 3 §10; `ADVT-007`–`ADVT-011` |
| FR-MKT-03 | Boosts are user-funded visibility upgrades: max 6-hour display window, "Ad"/"Featured" badge, fraud-flagged duplicate/bot views excluded. Boosts are not part of POF/cashback/PP/MUCM economics | MVP | Phase 3 §24.2 |
| FR-MKT-04 | Merchant AI assistant answers only from that merchant's approved data, is labeled AI, admits uncertainty, requires user confirmation before any booking/order action, and is metered/entitled per plan. No cross-merchant data access, ever | S2 (AI Core/Sales) | Phase 5.1 `AIAT-001`–`AIAT-017`; Phase 3 §11 |
| FR-MKT-05 | Missions, aggregate benchmarking, enterprise/API products are validation-gated future products — not MVP; mission reward budgets are never Aura revenue | DEF | Phase 3 §15 |

## 12. Platform (`FR-PLT`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-PLT-01 | Every rule-enforced action is attributable: actor, server timestamp, object, previous/new state, rule+version. Value-affecting admin actions require a logged reason and dual control | MVP | `TPR-008`; `IDT-012` |
| FR-PLT-02 | `privacy_event` is append-only and server-write only; users read only their own events. Event types: `VISIBILITY_CHANGE`, `ACTIVE_EXPIRY`, `POST_ACTIVATED`, `POST_EXPIRED`, `CONSENT_DECISION`. Consent decisions write consent + event atomically (`record_consent_decision`) | FND | Phase 7.4.1 §§6.3, 6.5; Phase 3 §24.5 |
| FR-PLT-03 | Account deletion removes all streamed/last map points (PDPL 2020) and starts the financial 30-day `DELETION_GRACE` (cancellable back to prior state). Deletion-anonymization and retention (AML ≥5 years where required) follow the compliance boundary | FND (points), MVP (full DSR/grace) | Phase 3 §24.5; `IDT-009`, `PPT-022`, `PPT-031` |
| FR-PLT-04 | Notifications are server-decided, persisted, consent/opt-out aware, split transactional vs promotional, carry no PII, and deep-link. Push failure never rolls back a completed transaction | MVP | Phase 7.1 §18 |
| FR-PLT-05 | Risk engine: holds/freezes are reversible enforcements with evidence and audit; financial holds are separated from account holds; identical retries/replays are deduplicated by idempotency key | MVP | `RSKT-001`–`RSKT-028`; `TPR-004` |
| FR-PLT-06 | Any operation that cannot establish backing, eligibility, age/KYC clearance, or an active stage flag **fails closed** with no partial effect. Unknown states stay pending and reconcile — never guessed | MVP, S2 gates | `TPR-010`; Phase 5.1 §19 |
| FR-PLT-07 | Every requirement here is testable in the Phase 5.1 §17 categories: positive, negative, boundary, repeat, concurrency, reversal, permission, backing, stage-gate, expiry/notice, forfeiture/legal, anti-abuse | All | Phase 5.1 §§17–18 |

## 12A. Reality expansion — entitlements, Random, Play, events, Date, C2C, jobs (Decision #214)

Intro: all amounts are TBD Phase 3 parameters (§16.7 registry); structures below are locked. `MVP` = later roadmap phases (never `FND`); Date/wagering rows are fail-closed gates.

### Entitlements (`FR-ENT`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-ENT-01 | Every core feature has a server-side free allowance (game creations 2/day, hosted events 2/month, initiated Date meetups 2/month; Africa/Cairo calendar). Counters increment atomically with the gated action under an idempotency key; clients display, never report, usage | MVP | Phase 3 §16.7.2; Phase 5.1 `ENTL-001` |
| FR-ENT-02 | At a limit, the user gets exactly two paid options shown together with prices before commitment: Platform Subscription (expanded access, billing period) or a one-time per-use fee. Fees consume only on gated-action success; server-side failure auto-refunds in full | MVP | Phase 3 §16.7.1–16.7.2; `ENTL-002/003` |
| FR-ENT-03 | The Platform Subscription is usage-access only (Phase 3 §14.1.4 semantics): no Profile Unlock, follow, verified-follower count, Payout Credit, POF/cashback/Promo Window effect, or ranking effect. Holder must be 18+ (§14.1.6) — see F-07 | MVP | Phase 3 §§14.1.4, 14.1.6, 16.7.3 |
| FR-ENT-04 | Sponsored exemption is server-verified (creator type + recorded prize funding); client flags are ignored. Sponsored entry consumes no allowance, ever | MVP | `ENTL-004`; Phase 5 `ENT-005` |
| FR-ENT-05 | Allowance farming via duplicate accounts is a risk signal; counters may be consolidated prospectively by Risk without merging accounts or touching earned PP/Payout history | MVP | `ENTL-005`; `IDT-011` |
| FR-ENT-06 | Businesses get premium-feature trials (expiry shown, never silent auto-charge), then tier upgrade or per-use. Trial/per-use never changes POF/cashback/MUCM/Promo Window | MVP | Phase 3 §16.7.9; Phase 6.1 §118A |

### Random (`FR-RND`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-RND-01 | Random presents exactly **one** server-selected nearby item per invocation from the user's enabled categories + filters (story/live, group event, game, discount, C2C product, task/job). No list, no autoplay chain, no infinite feed | MVP | Phase 8 §8.10; Phase 6 §82A.1 |
| FR-RND-02 | Skip is bounded and cannot become a de-facto feed; the tiredness notice/pause applies to Random exactly as to browsing; closing returns to the preserved map viewport | MVP | Phase 3 §24.3; Phase 8 §8.10 |
| FR-RND-03 | **Date is hard-excluded server-side** from Random regardless of preferences/parameters; ineligible/suspended content and expired stories never appear | MVP | Phase 5.1 `DATE-004` |

### Play (`FR-PLY`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-PLY-01 | Two classes only: **regular** (consumer-created) and **sponsored** (verified business/org/platform-created). Class is fixed at creation; sponsors can never fund/relabel a user game | MVP (staged) | Phase 8 §8.11; `GAME-001` |
| FR-PLY-02 | Regular creation consumes the creator's daily allowance (2 free, then subscription/per-game fee). **Joining is always free/unlimited** and never checks the joiner's counters | MVP (staged) | Phase 3 §16.7.4; `GAME-002` |
| FR-PLY-03 | Sponsored games: entry always free, visually distinct badge/pin pre-entry, prize obligation (coupon/medal/money/physical) recorded before open and fulfilled by the sponsor; unfulfilled obligations block further sponsored publishes. Money prizes never issue as PP | MVP (staged) | Phase 3 §16.7.4; `GAME-003` |
| FR-PLY-04 | Normal users cannot create sponsored games or money challenges. User-vs-user money/PP wagering rejects `ERR_WAGER_NOT_LIVE`/`ERR_STAGE_NOT_LIVE` before any escrow until the legal gate passes | S2 (wagering) | `GAME-006`; Phase 3 §27 |
| FR-PLY-05 | Live GPS + voice exist only inside a `LIVE` game session under mutual in-session consent (race = mutual visibility; Hide-and-Seek = sanctioned asymmetry). Game locations never write to general presence and are discarded at game end; mute/block/report/instant-exit always available; no voice recording by default | MVP (staged) | `GAME-004/005`; `INV-014` |
| FR-PLY-06 | Physical/contact formats require certified organizers/venues, per-format age minima, and capacity/zone bounds (versioned parameters) | MVP (staged) | `GAME-007` |

### Group Events & Date (`FR-EVT`, `FR-DTE`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-EVT-01 | A group event is a distinct person-hosted object (not a business Activity, not a story): place, time window, optional capacity; lifecycle Upcoming→Live→Ended/Cancelled | MVP | Phase 8 §8.12; `EVNT-001` |
| FR-EVT-02 | Hosting: 2/month free, then subscription/per-event fee. Joining free, idempotent, capacity enforced atomically. Event presence never enables background tracking | MVP | Phase 3 §16.7.5; `EVNT-002` |
| FR-DTE-01 | Date requires server-verified **18+** at request time (`ERR_AGE_NOT_VERIFIED` consumes nothing). No compliance-store pass, no Date object | Gated (legal/safety) | `DATE-001`; Phase 8 §8.13 |
| FR-DTE-02 | Every meetup requires an **accepted trusted-contact** supervision record (app user, per-meetup, no silent mid-meetup swaps); decline/expiry cancels and refunds any consumed fee | Gated | `DATE-002` |
| FR-DTE-03 | Live location is readable only by participant + accepted trusted contact, only during the event window (server-enforced expiry, one-tap stop-sharing); all grants/accesses append privacy events | Gated | `DATE-003`; `INV-014` |
| FR-DTE-04 | Pricing: 2 initiated/month free, then subscription or initiator-paid per-meetup fee. Pricing never overrides FR-DTE-01/02 | Gated | Phase 3 §16.7.5 |

### C2C & Jobs (`FR-C2C`, `FR-JOB`)

| ID | Requirement | Stage | Source |
|---|---|---|---|
| FR-C2C-01 | Individual sellers may list general owned goods (phones, laptops, cars…); services remain business-only; business-like volume triggers review/prospective reclassification. Listings are visually distinguished from business stores | MVP | Phase 3 §§3.3, 16.7.6; `C2C-001` |
| FR-C2C-02 | C2C transactions snapshot the 0.70× individual multiplier with cashback/MUCM/Promo forced to zero; completion/refund/chargeback follow commerce state machines | MVP | `C2C-002` |
| FR-JOB-01 | Person tasks: EGP bid (never PP) escrowed at acceptance; release on confirmed completion minus the versioned task commission; disputes freeze escrow; pre-acceptance cancellation refunds in full | MVP (staged) | Phase 3 §16.7.7; `JOB-001` |
| FR-JOB-02 | Business jobs: posting/applying free; fixed per-successful-hire fee charged once at console-confirmed hire (idempotent per job+applicant), reversible only inside the versioned rescission window | MVP (staged) | `JOB-002` |
| FR-JOB-03 | Applicants are never charged. Clients cannot release escrow or confirm hires on behalf of the counterparty | MVP (staged) | `JOB-003` |

## 13. Out of scope, deferred, retired

| Item | Disposition | Source |
|---|---|---|
| Monetary referrals (referrer role/qualification, referral commission/ledger, self/circular/duplicate referral rewards) | **Retired.** Invite codes, if kept, are non-financial analytics attribution only | Phase 3 §6; `IDT-010`; `RWDT-011`–`RWDT-014` |
| `prepaid_accounts` / wallet-balance model; withdrawable PP; class-preserving gifts | **Retired** (Virtual Items Policy supersedes) | Phase 3 §§2.7–2.8, 27 |
| EGP 20,000 monthly user cashback cap; 5% social fee; 2% withdrawal fee | **Retired** (50% all-in conversion commission replaces the fees) | Phase 3 §§4.4, 27; `RWDT-005` |
| Merchant-wide "Active Merchant Month" clock; volume-tier/welcome/subscription POF discounts | **Retired/superseded** by per-pair Promo Window | Phase 3 §§3.4, 4.2 |
| Background location; client authority over expiry/presence/money | **Excluded** by design | Phase 7.5 §§6–7; `TPR-001` |
| Purchased PP, virtual card POS, Payout withdrawal, iOS social money | **S2, fail-closed OFF** until licensing/partner/legal gates pass | FR-MON-07/08 |
| Enterprise plans, Mission Suite fees, aggregate benchmarking, advanced APIs, international/multi-currency | **DEF**, validation-gated | Phase 3 §§15–16.6 |

## 14. Flagged conflicts (not silently overridden)

| ID | Conflict | Positions | Design treatment until resolved |
|---|---|---|---|
| F-01 | People-story `active` storage | Phase 7.1 §7.2 lists an `active` 24h column; Phase 7.4.1 drops it and derives activeness from server `expires_at` | Follow Phase 7.4.1 (later, binding baseline). FR-PPL-01 |
| F-02 | Merchant "owner" role | `IDT-008` lists merchant roles `OWNER/MANAGER/STAFF`; Phase 7.4.1: ownership lives in `owner_id`, memberships are `manager\|staff` only | Follow Phase 7.4.1; treat `IDT-008 OWNER` as the ownership relationship. Needs an ADR |
| F-03 | What people discovery may show | Phase 3 §24.4: "only location point, visibility state, approximate time — no names… by default" vs Phase 7.4.1/7.5 bounded projections returning `display_name`/`avatar_url` and medium view showing name | Follow Phase 7.4.1 projection (display name + avatar only, no contact/PII). Flagged for product/legal confirmation (OQ-U-03) |
| F-04 | Follow semantics | `ENGT-003` defines following a *merchant*; Phase 8/7.4.1 define following a *person* with map persistence | Two distinct relationships; never overload one table with both meanings without a reviewed decision. FR-SOC-01 vs FR-SOC-04 |
| F-05 | "MVP" scope | Phase 2.1 §34 P0 includes checkout/payment/PP cashback; Phase 7.5 `FND` slices explicitly exclude them; Phase 3 Stage 1 includes core monetization | Resolved by staging tags (`FND` ≠ `MVP`). Roadmap order stays Phase 7.2's |
| F-06 | Feed vs no-scroll | Phase 6 has Social/Explore surfaces; Phase 3 §24.3 + Phase 8 impose a no-scrolling contract with a tiredness pause | No infinite feed anywhere; social surfaces are bounded views. FR-MAP-01/10 |
| F-07 | Subscription holder age (Decision #214) | Phase 3 §14.1.6 requires subscription holders to be 18+; general features (games/events) have no locked account minimum (OQ-U-01) | Keep §14.1.6 as written for subscription holding; under-18 access to non-subscription features stays governed by per-feature gates + free/per-use paths only where lawful. **Needs product/legal ruling** — do not infer a general 18+ account rule from it (Phase 5 conflict log #19) |
| F-08 | Game GPS vs presence freshness | Standing presence is app-open/visible/consented with a 2-minute live window (Phase 7.4.1); games need continuous mutual/asymmetric tracking | Resolved by session scoping: game GPS lives in a separate session store, never `person_presence`, discarded at game end (`INV-014`, `GAME-004`). FR-PLY-05 |
| F-09 | Hire money rails vs PP-only social money | Gifts/donations are PP-funded (Phase 3 §14); task bids/fees are EGP escrow | Distinct rails by design: bids/fees are EGP payment-provider flows, never PP, never Payout Balance (§16.7.7). FR-JOB-01/02 |

## 15. Open questions (this file)

| ID | Question | Needed from |
|---|---|---|
| OQ-P-01 | Anti-spam posting caps (count/window/thresholds) for stories? | Product + risk |
| OQ-P-02 | Zoom → min-likes threshold table values (Phase 8 §8.6.1)? | Product |
| OQ-P-03 | Tiredness notice/pause durations (Phase 3 §24.3 suggests 30–45 min / 2h)? | Product |
| OQ-X-01 | EGP amounts: subscription price, `GAME_CREATION_FEE`, `EVENT_HOST_FEE`, `DATE_MEETUP_FEE`, `SPONSORED_GAME_ORGANIZER_FEE`, `JOB_POSTING_FEE_PER_HIRE`, `JOB_TASK_COMMISSION_RATE`, trial durations? | Phase 4 validation → Phase 3 amendment |
| OQ-X-02 | Date legal/safety sign-off criteria and wagering legal opinion — owners and evidence required? | Legal + product |
| OQ-X-03 | Per-format game safety parameters (age minima, certified-format list, zone/capacity bounds)? | Product + risk + legal |
