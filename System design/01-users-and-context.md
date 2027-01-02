# 01 — Users and Context (Zoom Level 1)

**Status:** Draft for review
**Answers:** Who is the app for — age, tech level, device, language, region, profession — and in which contexts is it used?

---

## 1. Who Aura is for, in one paragraph

Aura is an entertainment-first, map-driven platform for people in Egyptian cities who share their
daily lives on a live map (24-hour-active, location-tagged stories) and discover nearby content —
with local businesses discoverable as special pinned entities that users may optionally link to and
pay through (Phase 1 §§1–3; Phase 8 §8.1). Since the January 2, 2027 expansion (**Decision #214**,
propagated into Phases 1, 2.1, 3, 5, 5.1, 5.2, 6, 6.1, 7.1, 7.2, 7.4.1, 7.5, and 8), the core loop is
**Entertain → Random → Play · Group Event · Date → Sell · Buy · Hire / Get Hired → Reward → Return
(to real life)**: entertainment without scrolling, one-item serendipitous Random discovery, real-world
map games, gatherings, supervised dating, person-to-person trade, and work — designed to make people
more productive in real life rather than keep them on screen. Every core feature carries a free usage
limit, after which the consumer subscribes or pays per use (Core Monetization Principle, Phase 3 §16.7).
Launch is Egypt-only, piloting in one Cairo district; MENA expansion follows only after Egyptian
unit economics are proven (Phase 2 §8.4).

## 2. Actors

Every person's account has exactly one canonical internal identity (Phase 5.1 `IDT-001`). Two
separate axes must not be conflated (see conflict F-02 in file 02):

- **Global profile role** — `consumer | business | staff | admin` (Phase 7.4.1 §6.3). Owning or
  working for a business does **not** promote the global role (Phase 7.5 §5).
- **Business relationship** — `businesses.owner_id` is the ownership authority; `business_members`
  holds additional staff as `manager | staff` only (Phase 7.4.1 §6.3). Phase 5.1 `IDT-008` names
  merchant roles `OWNER/MANAGER/STAFF`; in this design `OWNER` is the `owner_id` relationship, not
  a membership role, until that terminology conflict is resolved (F-02).

| Actor | Who they are | Source |
|---|---|---|
| Consumer (person) | Discovers people/businesses nearby, posts 24h stories, follows/likes, saves, purchases/books/claims where enabled, earns and spends PP | Phase 2.1 §5.1; Phase 1 §2.2 |
| Business owner | Controls one business account: business info, staff, catalog, activities, commerce and cashback configuration, subscriptions, financial views. Sees only aggregate Promo Window state and own charges — never a customer's PP class, funding source, Payout Balance, holds, or KYC details | Phase 2.1 §5.3; Phase 5.1 `CWRT-019` |
| Merchant manager | Operates within owner-granted permissions: content, activities, catalog, orders, analytics | Phase 2.1 §5.4 |
| Merchant staff | Restricted operations: redeem orders, update order/fulfillment states, view operational info | Phase 2.1 §5.5 |
| Individual seller | A user listing goods/vehicles/real estate with **no** commercial registration, tax ID, or VAT registration. 0.70× POF, **no cashback, no Promo Window**. Services imply a business and are out of this classification. Scope now expressly includes general owned items (phones, laptops, cars) under Decision #214 | Phase 3 §3.3 (scope clarified §16.7.6) |
| Game creator / participant | A consumer who creates a regular map game within the daily creation allowance (2/day free, then subscription/per-game fee) or joins one free. Normal users never create sponsored games or money challenges | Phase 2.1 §5.9; Phase 8 §8.11 |
| Sponsored organizer | A business, organization, certified club/venue, or the platform that creates sponsored games with sponsor-funded prizes (e.g. padel-court tournament, winner coupon for two free games; club medal). Creation is a business premium feature (trial → tier/per-use) | Phase 2.1 §5.10; Phase 8 §8.11 |
| Event host / attendee | A person hosting a real-life group gathering at a place/time (café, park, compound); hosting capped 2/month free, joining always free | Phase 2.1 §5.11; Phase 8 §8.12 |
| Date participant + trusted contact | An 18+ verified user meeting someone under supervision; the **trusted contact** (parent, sibling, friend, relative, anyone trusted) is an app user who accepts supervision and sees live location only during the event window | Phase 2.1 §5.12; Phase 8 §8.13 |
| Task poster / worker / job applicant | A consumer posting a task with an EGP bid in escrow, or a worker completing it; a business posting jobs and paying per successful hire. Applicants always apply free | Phase 2.1 §5.13; Phase 8 §8.15 |
| Subscriber (consumer) | Holder of the Platform Subscription: expanded/unlimited feature access for the billing period. Usage-only — no discounts, no follower/Payout effects (Phase 3 §14.1.4); holder must be 18+ per §14.1.6 | Phase 3 §§14.1.4, 16.7.3 |
| Platform operations | Verify merchants, moderate content, manage disputes, review suspicious activity, suspend activities/accounts, administer platform rules | Phase 2.1 §5.6 |
| Risk & compliance | Investigate fraud, place/release holds, review abnormal behavior (gift rings, duplicate accounts), suspend accounts, review regulated workflows | Phase 2.1 §5.7; Phase 5.1 `RSKT` |
| Platform administrator | System-level configuration, policies, taxonomy, commercial configuration, authorized admin functions | Phase 2.1 §5.8 |
| Signed-out visitor | Browses only what anonymous access permits. In the `FND` baseline, anonymous callers have no profile/business/discovery access at all (Phase 7.4.1 tests) | Phase 7.4.1 §6.7 |

## 3. User base by dimension

| Dimension | Definition for this design | Source / status |
|---|---|---|
| **Age** | No minimum age for general browsing/posting is stated in any source — **open question OQ-U-01** (Decision #214 did not close it; see F-07 in file 13). Age gates that *are* locked: **18+** (or local age of majority; 19+ in South Korea) to send gifts/donations, buy PP (S2), accrue/withdraw Payout Balance, **hold the Platform Subscription** (Phase 3 §14.1.6), and **use Date at all** (Phase 8 §8.13). Age/KYC state comes from a dedicated compliance store, never from client claims (`IDT-013`) | Phase 3 §§14.1.6, 23; Phase 5.1 `IDT-013`; Phase 8 §§8.9, 8.13 — `Sourced`, general minimum `TBD` |
| **Age (financial tiers)** | Payout withdrawal (S2): KYC None = EGP 0; Tier 1 (national ID, liveness, screening) ≤ EGP 10,000/month; Tier 2 (enhanced) higher per partner/legal limits. Destination must be the recipient's own verified PayPal/Egyptian bank account, name-matched, with cooling period on change (`IDT-016`) | Phase 5.1 `IDT-013`, `IDT-016`; Phase 8 §8.9.3 |
| **Tech level** | Consumers already research local businesses across maps, social media, search, reviews, and messaging, and actively verify information before acting — but discovery is fragmented across channels. Design consequence: explain before commitment, minimal questions before first discovery, manual-location fallback, recoverable errors | Phase 2 §6 (Tier 1A/1B findings); Phase 6 `UX-006`, `UX-010`; §7.3–7.5 |
| **Device** | Mobile-first: domestic smartphone penetration is high in urban centers including Greater Cairo, and mobile internet dominates access (Tier 1A). Consumer app: React Native + Expo on iOS/Android. Business console: responsive web (SvelteKit). `FND` native checkpoint is a physical Android device; a local iOS build requires macOS | Phase 2 §4.2; Phase 7.1 §5; Phase 7.5 §2 |
| **Device (reference)** | Performance targets are defined on a "representative mid-range device" (Phase 7 §121). The low-end reference device for battery/memory budgets is not yet pinned — OQ-U-02 / file 03 | Phase 7 §121 — `TBD` |
| **Language** | Arabic and English, Arabic as a **first-class** interface, not a literal translation: full RTL layout, Arabic numerals where appropriate, localized dates and text direction, mixed Arabic/English content, merchant-generated Arabic content. Localization must not change business logic | Phase 6 §§56–56.1; Phase 7.1 §5.1 |
| **Region** | Launch: Egypt only. Pilot: one Cairo district (50 active businesses). Rollout: 500 active businesses in Greater Cairo within 12 months. MENA only after positive unit economics on ≥100 real transactions. Calendar-month budgets/ceilings use `Africa/Cairo` | Phase 2 §§8.3–8.4 (Tier 3 targets); Phase 5.1 `TPR-007` |
| **Currency / locale formats** | EGP throughout; amounts stored as integer piasters, displayed standardized (e.g. `EGP 1,250.00`). PP displayed as points with EGP equivalent, never as cash | Phase 6 §57; Phase 5.1 `TPR-002` |
| **Profession** | Two-sided market. Supply side is MSMEs: ~3.5–4.0M in Egypt (Tier 1A), target categories ~60–70% of urban MSMEs, mostly independent businesses without dedicated digital commerce infrastructure (Tier 3). Categories C1–C11 (file 02). Demand side: city residents discovering people and local offers. Decision #214 adds working roles on both sides: consumers as game creators, event hosts, individual sellers, task posters and workers; businesses/organizers as sponsored-game organizers and employers (per-hire fee) | Phase 2 §§4.3, 8.1–8.2; Phase 3 §3.1; Phase 8 §§8.11–8.15 |

## 4. Contexts of use

| Context | What happens | Design consequence | Source |
|---|---|---|---|
| Walking around with app open | Live map point streams with the person; circles update | Location updates **only** while app is open and visible and consent is granted; foreground-only, no background tracking | Phase 8 §8.2.2; Phase 3 §24.5; Phase 7.5 §7 |
| App closed / backgrounded | Location stops updating; last point shown only while active posts exist | No background location permission; no indefinite last-known presence | Phase 3 §24.5; Phase 7.5 §6 |
| Denied/restricted location permission | User still browses via manual location (city/district/neighborhood/map position) | Permission asked only after explaining value, only when invoking a location action; never nag repeatedly | Phase 6 §§7.4–7.5, §8; Phase 7.5 §6 |
| Weak / intermittent connectivity (commuting, congestion) | Loaded content stays visible; financial actions block honestly | No false success; freshness indicated on stale results; connectivity required for payment/order/redemption/reward | Phase 6 §§43–44; Phase 7.1 §5.1 |
| In-store moment | User links from map to a business, pays/books/claims, redeems (QR) | Commerce is opt-in "Link"; payment truth comes from verified provider webhook, never the client | Phase 1 §3; Phase 7.1 §§12.3, 16 |
| Business back office (web) | Owner/manager/staff manage catalog, activities, orders, analytics | Server-authoritative financial views; no client money writes; role-guarded console | Phase 7.1 §5.2 |
| Long session | Advisory health notice after configured in-app time; automatic pause after configured maximum | No-scrolling contract: platform-enforced move-mode pause (Phase 3 §24.3) | Phase 3 §24.3 |
| Invoking Random | User taps Random instead of browsing; server presents one nearby item from their preferences/filters | One item per invocation, bounded Skip, no autoplay chain; **Date never served**; tiredness pause still applies | Phase 8 §8.10; Phase 6 §82A.1 |
| In a live game | Racing to a finish line or playing Hide-and-Seek, live-visible (or asymmetric) with in-game voice | Dedicated game-mode screen; session-scoped GPS/voice consent only; instant exit/block/mute/report; location discarded at game end (never `person_presence`) | Phase 8 §8.11; Phase 5.1 `GAME-004/005` |
| At a group gathering / supervised date | Host/participant meets people at a real place; for Date, a trusted contact supervises in-app | Event-scoped presence only; Date: 18+ verified, trusted-contact live view during the window only, one-tap stop-sharing | Phase 8 §§8.12–8.13; Phase 5.1 `DATE-002/003` |
| Trading / working offline | Selling an owned item, buying in person, performing a task or starting a job | C2C/hire truth stays server-side (escrow, snapshots); offline world is where value completes (H12 metrics) | Phase 8 §§8.14–8.15; Phase 4 §15A (H12) |

## 5. Goals, frustrations, success

| Actor | Goal | Frustration today | Success looks like |
|---|---|---|---|
| Consumer | "Who's nearby, what are they sharing right now, and what can I do?" | Fragmented discovery across maps/social/search; no live local layer | Taps a nearby circle/pin and acts within a few taps, in ≤3 activity views per session (hypothesis H3) |
| Creator-registrant (poster) | Share daily life on the map; gain likes/followers | Social posts scattered across apps with no map link to nearby audience | Posts a story in seconds; appears on nearby maps for 24h |
| Business owner | Be found by nearby people; measurable visits/sales, not raw impressions | Offers spread across social/messaging/ads/signage, hard to measure | Publishes an activity/offer and sees attributable outcomes (H4, H5) |
| Merchant staff | Fast redemption/fulfillment at the counter | Manual, error-prone claim handling | One-time redemption with atomic claim counting |
| Operations / risk | Keep discovery trustworthy and the ledger clean | Fraud, fake engagement, duplicate accounts | Holds/suspensions with audit trail; no unbacked credit possible |
| Game creator / host | Create a race/game or gathering nearby people can join | No map-native way to gather players in real life | Publishes in a minute; players join free; session ends cleanly with location discarded |
| Sponsored organizer | Fill courts/venues and advertise through a real tournament with a sponsor-funded prize | Reach costs with no measurable participation | Sponsored game fills, prize fulfilled on record, organizer premium transparent |
| Date participant / trusted contact | Meet someone new with a trusted person able to follow along live, briefly | Meeting strangers via feeds/DMS with no safety layer | Accepted supervision, event-only location window, one-tap stop, fee only past the free allowance |
| Worker / applicant | Find paid tasks or jobs near them; get paid through escrow/per-hire confirmations | Gig hunting scattered across chats with no payment protection | Escrow-funded bid, release on completion evidence, business pays only on confirmed hire |

Targets H1–H11 are product hypotheses with validation thresholds, not facts (Phase 2 §7) — they are
carried into file 02 as acceptance references, not as user-base claims.

## 6. Explicitly excluded / out of scope users

- **Non-Egyptian launch users** — out until the MENA gate passes (Phase 2 §8.4).
- **Under-18 users for gated money/social actions** — gifts, donations, PP purchase (S2), Payout accrual/
  withdrawal, **holding the Platform Subscription, and Date** are hard-blocked server-side (`IDT-013`,
  Phase 3 §14.1.6, Phase 8 §8.13). General account minimum age: OQ-U-01.
- **Normal users as sponsored-game organizers or money-challenge creators** — sponsored games and prize
  funding are business/org/platform-only; user-vs-user wagering is fail-closed Stage 2 (Phase 8 §8.11).
- **Date via Random or inference** — Date is explicit-intent only and excluded from Random/discovery inference.
- **Businesses impersonating the individual-seller classification** to dodge fees/cashback rules —
  prohibited use, triggers review and prospective reclassification (Phase 3 §3.3).
- **Anonymous writers** — no anonymous profile, business, story, presence, like, or follow writes
  anywhere in the baseline (Phase 7.4.1 §6.7).

## 7. Open questions (this file)

| ID | Question | Why it blocks | Needed from |
|---|---|---|---|
| OQ-U-01 | Minimum age for a general Aura account and for posting stories? Sources lock only the 18+ money gates | Onboarding, compliance store, app-store age rating | Product + legal |
| OQ-U-02 | Low-end reference device (model/RAM/Android version) for battery/memory/performance budgets? | File 03 targets cannot be verified without it | Product + engineering |
| OQ-U-03 | Is a verified-follower/KYC identity ever shown to other users, or only used server-side for tiers? | Privacy projection in discovery (file 02, F-03) | Product + legal |
