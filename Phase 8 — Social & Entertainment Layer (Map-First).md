# Aura — Location-Based Commerce & Discovery Platform

## Phase 8 — Social & Entertainment Layer (Map-First)

**Document Type:** Product & UX Specification
**Status:** Specification — Version 2 (PP-Integrated, Virtual Items Policy aligned)
**Companion Documents:** Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition) — **authoritative economics**; Phase 3.3 — Strategic Differentiation & Radical Transparency v2; Phase 5 — Commercial & Product Rules v3; Phase 5.1 — Technical Product Rules v2; Phase 5.2 — Business CX Operations FAQ; Phase 6 — User Experience v2; Phase 6.1 — Business Experience v2

> **Alignment note (December 20, 2026):** This version aligns the social layer with the Virtual Items Policy. Platform Points (PP) are a spend-only virtual item; gifts and donations convert to the recipient's separate Payout Balance (EGP) at the default 50% all-in conversion commission, never to recipient PP. Payout Balance withdrawal is Stage 2 only (OFF at MVP). Where this document conflicts with Phase 3 v2, **Phase 3 prevails**.

> **Expansion note (January 2, 2027 — Decision #214, Reasons & Decisions):** This document now also defines Random bounded discovery (§8.10), Play map games (§8.11), Group Events (§8.12), supervised Date (§8.13), C2C Sell/Buy (§8.14), Hire/Get Hired (§8.15), and expanded Rewards (§8.16). The expansion is additive — §§8.1–8.9 are unchanged in effect. All of it sits under the **Core Monetization Principle**: free usage limits per feature, then a consumer platform subscription or a one-time per-use fee (businesses: trial → tier upgrade or per-use). Rates are Phase 3 parameters and technical rules are Phase 5.1 parameters, both owned by the Decision #214 update batches; where this document conflicts with Phase 3 v2, **Phase 3 prevails**. Date and user-vs-user game wagering are legal/safety-gated fail-closed until their gates pass.

---

# 8.1 Overview — Entertainment-First, Map-First, People-First

Aura is an **entertainment-first, map-driven social layer** for everyone: **people** (users) and **businesses** alike. There is no scrolling; the primary input is moving around the map and tapping people. Beyond entertainment, Aura moves people into real-life activity: serendipitous nearby discovery (Random), physical map games (Play), gatherings (Group Events, supervised Date), person-to-person trade (Sell/Buy), and work (Hire/Get Hired) — the loop **Entertain → Random → Play · Group Event · Date → Sell · Buy · Hire / Get Hired → Reward → Return to real life** (Decision #214).

---

# 8.2 Post-to-Map Entry Rules (People)

| Rule | Content |
|---|---|
| **Appears via posts** | A person is on the map when they have **active posts** (24-hour active — Phase 3 §33.2). No post → no presence (unless followed). |
| **Posting limits** | Unlimited posting per day; posts can be made anytime (subject to behavioral anti-spam caps — see §8.7). |
| **One-time labeled content** | At least one content type is guaranteed to be **one-time** and **labeled** (e.g., "One-time — single view"). |
| **Follow-persistence** | People can "follow" another person. If a followed person has no active posts, they remain **persistently visible on the map**. Followed state is visible to the entity. |
| **Unfollow** | Unfollowing removes the person's persistent presence. |
| **Live location** | The shown location updates **only when the person has the app open** (see §8.2.2). |

### 8.2.2 Live Location Rule

While a person has the app open and visible, the map point **streams with them** (e.g., while walking). When the app is not open, the location does not update — the map shows the last known point. This keeps privacy reasonable while matching user expectations.

---

# 8.3 Content Model

- Content units are **stories** (Stories by Instagram): short, media-rich items with a 24-hour active window (Phase 3 §33.2).
- Content is **time-capped** (e.g., ~30–60 s of engagement window per person — configurable).
- One-time content: marked and viewable once per session.

---

# 8.4 Circle UI (People on the Map)

Each visible person on the map is shown as a **circle**:

- **Face:** profile picture (if set) or an emoji/letter avatar similar to them.
- **Border:** split by the number of available active posts (story items) on the profile — the border shows the "available posts" count in segments, like a Stories ring.
- **Overflow rule:** if the post count exceeds what the circle can fit, the border becomes a **dots border**.

Constants to pin in Phase 8.4.1 (draft, defaults):
- `MAX_BORDER_SEGMENTS`: ~3
- `DOTS_THRESHOLD`: > 3

---

# 8.5 Medium View (Tap a Person Circle)

Tapping a person circle on the map opens a **medium view above the circle** ("a story window"):

- Content plays **Instagram-Stories style**: tap **left / tap right** to skip to the next item.
- A person profile circle + name appear (like Instagram); tapping the profile opens the person's **personal profile** (with their full story feed).
- **Prev/Next arrows at both sides of the person circle** (below the content view) — allow fast-forwarding to the previous/next person ("see their content automatically").

---

# 8.6 Map Zoom — Engagement Filtering

- **Zoomed out** (whole map visible): the user sees only people with **high engagement** (e.g., sorted by likes/following).
- **Zoomed in more:** the user can see more people but with **lower-likes thresholds**.
- Configurable threshold table in Phase 8.6.1 (suggest: zoom levels vs. min likes).

---

# 8.7 People Rules & Safety

- Behavioral caps for posting (thresholds to pin in Phase 8.7.1).
- Unfollow rule (§8.2) — the escape hatch.
- One-time-label requirement (§8.2).

---

# 8.8 Cross-References

- **Phase 3 §32–33:** no-scrolling contract & map presence rules (24h-active + follow persistence).
- **Phase 6 / 6.1:** new "Show Content" view, "Map Explore" view, circles on map, arrows.
- **Phase 5.1:** location streaming, user-content entity schema (story items).
- **Phase 7:** map engine data tables (users-on-map, circles, story feed).
- **Phase 3 Appendix I:** visibility accounting (account deletion).
- **Decision #214 expansion (§§8.10–8.16 below):** Random, Play, Group Events, Date, Sell/Buy, Hire/Get Hired, expanded Rewards — economics in the Phase 3 update batch, technical rules in the Phase 5.1 update batch, UX in the Phase 6/6.1 update batch.

---

# 8.9 Money Surfaces — PP Gifts, Chat, and Donations

Social money surfaces are funded in **Platform Points (PP)**, a spend-only virtual item under the Virtual Items Policy (Phase 3 §2.7). PP has no monetary value outside the app, cannot be withdrawn directly, and is non-transferable except through the designated gifting/donation flow. A finalized gift or donation **debits and extinguishes the sender's PP** and credits the recipient's separate **Payout Balance (EGP)** after Aura's conversion commission. No recipient ever receives PP from a gift or donation.

**Conversion economics and eligibility**

- **Default conversion commission:** **50% all-in** (“typically around 50%”), versioned and disclosed before send; changes apply prospectively. The former 5% social platform fee and separate 2% Aura withdrawal fee are retired.
- **Sender funding:** any PP class (Promo, Funded, or Purchased), consumed in the §2.6 spend order Promo → Funded → Purchased. No cashback is earned on PP-funded purchases.
- **Age gate:** sender must be **18+ (or local age of majority; 19+ in South Korea)**. Stage-2 Payout Balance withdrawal recipients must meet the same age rule and pass KYC/AML.
- **MVP scope:** social conversion may credit a **non-withdrawable** Payout Balance at MVP only if legal confirms accrual is permissible; otherwise gifting/conversion defers to Stage 2. **Payout Balance withdrawal is OFF at MVP** and is Stage 2 only. iOS social monetization is decision-gated.
- **Recipient balance:** Payout Balance is a separate EGP ledger. It is not spendable at merchants, not transferable or giftable, and not convertible back to PP. It is not a PP class.

## 8.9.1 Chat as Payment (Gift Model)

Chat price is set by the recipient's **verified follower count** (Phase 3 §14.1).

| Verified followers | Minimum chat gift |
|---|---|
| < 1,000 | PP 0 (free) |
| 1,000 – 1,999 | PP 5 |
| 2,000 – 3,999 | PP 10 |
| 4,000 – 7,999 | PP 15 |
| ≥ 8,000 | PP 20 |

- **Verified follower:** a follower account that is KYC Tier 1+ verified, at least 90 days old, and not fraud-flagged. The verified count is used, never a self-claimed follower number.
- **Mechanics:** one gift per chat start (or first reply after conversation expiry); the tiers are minimums and the sender may send more. Tier changes only when the verified count crosses a threshold.
- **Escrow:** 72-hour escrow. Sender PP is debited into PP Escrow with original class lots; release converts the full amount to the recipient's Payout Balance at the disclosed commission and extinguishes sender PP. Decline or timeout returns the **exact original PP lots** with no commission.
- **Chat initiation:** the minimum gift is debited into escrow on chat start; release/conversion occurs after the recipient's first reply or at 72-hour escrow release, whichever is earlier. If the recipient never replies, the gift returns to the sender in its original PP class.

## 8.9.2 Streaming and Donations

- Any eligible user may start or schedule live streams on the map. Viewers donate **user-chosen amounts**, minimum **EGP 5**, from any PP class (spending order applies).
- At donation, sender PP is debited and extinguished. Aura records a **provisional** conversion at the 50% default commission and credits the recipient's Payout Balance as `PENDING_DECLINE` for **7 days**; that credit is not withdrawable.
- If the recipient declines within 7 days, the provisional conversion and commission are reversed and the **exact original PP lots** are restored to the sender.
- If not declined, the conversion finalizes on day 7, the commission is recognized, and the origin hold begins.
- **Origin holds from finality:** Promo PP **T+14**, Funded PP **T+21**, Purchased PP **T+30**. Mixed-source gifts/donations split proportionally, and each lot carries its own hold. Donations therefore carry the 7-day decline window **before** the origin hold.

## 8.9.3 Payout Balance and Withdrawal (Stage 2)

- Payout Balance withdrawal is **not available at MVP**. At Stage 2 it runs through a **CBE-licensed remittance/payout partner** to the recipient's **own verified PayPal or Egyptian bank account** (name match; no third-party payout), with a **minimum EGP 100**.
- **KYC tiers:** None = EGP 0 (cannot withdraw); Tier 1 (standard KYC) ≤ EGP 10,000/month; Tier 2 (enhanced KYC) higher per partner/legal limits.
- **No separate Aura withdrawal fee.** The 50% conversion commission is all-in; actual processor, bank, and FX fees are pass-through and disclosed before confirmation.
- Funds are safeguarded with the licensed partner; Aura never holds customer payout funds as operating float.

## 8.9.4 Anti-Abuse and Policy Boundaries

- No self-gifting, self-chat, self-donation, gift rings, third-party resale, or trading. Detection may result in revocation, freeze, or ban.
- Velocity caps: gross received gifts/donations ≤ **EGP 50,000/day** and ≤ **EGP 500,000/month** per recipient across all senders (measured before commission). Per-send and per-sender limits also apply.
- Promo-funded gifts receive no exception: same commission, KYC, hold, velocity caps, ring detection, and clawback. Collusive conversion is treated as fraud.
- Account-takeover controls before gifts, donations, or payout: device binding, step-up authentication for high-value actions, destination-change cooling period, and manual review triggers.

**Cross-references:** Phase 3 §§2.7, 14, 21 (Virtual Items Policy, conversion, abuse); Phase 5.2 §§6–7 (CX scripts); Phase 5.1 (events, ledger, error contracts); Phase 6 (consumer gift/donation/Payout UX); Phase 6.1 (merchant surfaces never expose customer class or Payout details).

---

# 8.10 Random — Bounded Serendipitous Discovery (Decision #214)

Entertain (§8.2) is browse-by-map with **no scrolling**. Random is the deliberate alternative: instead of hunting, the user asks Aura to navigate them to **one** nearby thing matched to their personalization preferences.

| Rule | Content |
|---|---|
| **One item per invocation** | The server selects exactly one eligible nearby item; the client renders one card. No list, no autoplay chain, no infinite feed. |
| **Eligible kinds** | Another person's story/live presence, a group event, a map game, a restaurant/business discount, an individual-seller product, or a task/job offer — whichever the user's enabled categories and filters admit. |
| **User controls** | Category preferences on/off, distance/radius, and safety filters (e.g. hide blocked people/businesses). Preferences are first-party settings; ranking inputs stay server-side and versioned (Phase 5.1 `DSCT`). |
| **Open / Skip / Stop** | Open goes to the item's normal surface (medium view §8.5, event, game preview, product, job). Skip is allowed but bounded; repeated skipping cannot become a de-facto feed. Stop returns to the preserved map viewport. |
| **Hard exclusions** | **Date is never served by Random** (§8.13). Suspended/hidden/ineligible content never appears; expired stories never appear. |
| **Health guardrail** | The tiredness notice/pause (Phase 3 §24.3) applies across Random exactly as on the map. |

---

# 8.11 Play — Real-World Map Games (Decision #214)

Play is **not** in-app mini-games. A game is a physical, real-world competitive experience anchored on the live map, played with live GPS and in-game voice inside a dedicated game-mode screen whose visual appearance is unique to the game type.

| Rule | Content |
|---|---|
| **Two classes only** | **Regular** games are user-created. **Sponsored** games are created only by a business, organization, certified club/venue, or the platform — never by a normal user, and a sponsor can never fund a user-created game. Class is decided by creator type + prize funding, server-verified. |
| **Regular-game economics** | Creating a game consumes the creator's allowance: **2 creations/day free**, then platform subscription entitlement or a one-time per-game creation fee. **Joining/participating is always free and unlimited** — the limit counts creations, never participation. Normal users cannot challenge for money. |
| **Sponsored-game economics** | Entry is **always free**, never counts toward any limit, and is visually distinct on the map (dedicated pin style + Sponsored badge) and in game mode. Prizes are sponsor-funded: coupons (e.g. a padel-court tournament winner receives two free games), medals from certified clubs, or money/physical prizes from certified organizers. Sponsored creation is a business premium feature (trial → tier upgrade or per-use, Phase 6.1/console). |
| **No wagering at launch** | User-vs-user money/PP stakes ("winner gets all PP") are **Stage 2, fail-closed OFF**, pending a written legal opinion. Regular-game rewards are social (followers, badges, unlocks — §8.16). |
| **Race example** | A creator sets a finish line on the map; a challenger elsewhere sees and accepts; both are live-visible to each other with race navigation until finish. |
| **Hide-and-Seek example** | Asymmetric visibility by design: the hunter sees the prey on the map; the prey cannot see the hunter. Both remain connected by voice. Asymmetry is game-session-scoped and mutual-consent only. |
| **GPS/voice consent** | Live location and voice exist **only inside the active game session**, only for opted-in players, and location is discarded at game end (result times may be kept). Mute, block, report, and instant exit are always available; voice is moderated per Phase 5.1 update batch. |
| **Participation** | No headcount cap unless the creator/organizer sets one. Physical/contact formats require certified organizers/venues, age gates, and safety rules owned by the Phase 5.1 update batch. |

---

# 8.12 Group Events — Real-Life Meetups (Decision #214)

Any person can host a **group event**: a real-life gathering at a place and time (café, park, compound, or anywhere) so nearby people can find them there and make moments together. A group event is a *person* happening — distinct from a business **Activity** (offer/event/product/service) and from a person's story post.

| Rule | Content |
|---|---|
| **Hosting** | **2 hosted events/month free**; beyond that, platform subscription or a one-time per-event fee (Core Monetization Principle). The cap counts *hosting/creating*; joining is free. |
| **Discovery** | Events appear on the map/Random (§8.10) while upcoming/active, at their place pin, with host, time, place, and capacity if set. |
| **Presence** | The host's live location follows the standing rules (§8.2.2): app-open + visible + consent. No background tracking is introduced by events. |
| **Safety** | Join/leave, block, and report are always available; behavioral caps and moderation follow §8.7 and the Phase 5.1 update batch. |

---

# 8.13 Date — Paid, Supervised Meetups (Decision #214)

Date is a paid meetup feature built around the user's own safety: the meeting happens under the supervision of a person the user trusts.

| Rule | Content |
|---|---|
| **18+ hard gate** | Only server-verified 18+ users (local majority; 19+ South Korea) may use Date. Client claims never count (`IDT-013` pattern). No gate pass, no Date. |
| **Trusted contact** | The user names a trusted person (parent, sibling, friend, uncle, or anyone they trust). That person must have the app and **accept** the supervision invite for the specific meetup. |
| **Live location, event-scoped** | The trusted contact sees the user's live location **only during the event window**. The user can stop sharing at any time. Outside the window, no Date location exists. |
| **Pricing** | **2/month free**, then platform subscription or a one-time per-meetup fee. Fees pay the platform for the supervised-meetup service; pricing never overrides the safety gate. |
| **Explicit intent only** | Date is never served by Random (§8.10), never inferred from stories/presence, and never exposed to non-participants. |
| **Launch gate** | Date launches only after legal/safety sign-off (fail-closed until then), including reporting, blocking, and emergency-contact flows owned by the Phase 6/5.1 update batches. |

---

# 8.14 Sell / Buy — Person-to-Person Marketplace (Decision #214)

| Rule | Content |
|---|---|
| **Sell** | A normal user lists an owned item for sale (phone, laptop, car, etc.) on the map. Sellers are **individual sellers** under Phase 3 §3.3: POF ×0.70 on transactions through Aura, **no cashback, no Promo Window**. Listing scope extends the existing individual-seller model beyond vehicles/real estate to general owned goods; prohibited items and listing rules are Phase 5 update-batch content. |
| **Buy** | Buying happens from merchants (existing Link commerce) or from individual sellers (this section). Order/payment/refund truth stays server-side (Phase 5.1 `COMT` pattern) — a C2C listing never creates client-declared payment success. |
| **Discovery** | C2C products are Random-eligible (§8.10) and map-discoverable with seller type visibly distinguished from business stores. |

---

# 8.15 Hire / Get Hired — Tasks and Jobs (Decision #214)

| Rule | Content |
|---|---|
| **Person hiring (`Hire`)** | A normal user posts any task/job and sets the amount they offer to **bid/pay (EGP)**, held in escrow until completion rules are met (release/dispute owned by the Phase 5.1 update batch). Any user may apply/accept. |
| **Business hiring** | A business posts roles (waiter, customer support, receptionist, etc.) in the console and pays a **fixed fee per successful hire** (per successfully hired applicant), configured there; the fee amount is a Phase 3 parameter. Applying is free for applicants. |
| **Discovery** | Tasks/jobs are Random-eligible (§8.10) within the viewer's filters; location/service-area rules follow business/virtual rules (§8.14, Phase 5.1 `IDT-005`). |

---

# 8.16 Rewards — Extended (Decision #214)

Rewards now comprise, without cancelling any existing surface:

- **Cashback → PP** — unchanged (Phase 3 §§2, 4–5; §8.9 gift/donation conversion unchanged).
- **Live gifts/donations** — unchanged (§8.9).
- **Sponsored-game prizes** — sponsor-funded coupons, medals, money, or physical prizes (§8.11); never funded by other players' stakes at launch.
- **Follower unlocks** — non-financial milestones earned from **verified** followers (§8.9.1 definition; `IDT-015`): badges and feature eligibility (e.g. hosting/streaming thresholds). Followers are never bought or sold, and raw counts never unlock anything.

Aura's intent across §8.10–8.16 is productive real-life action — played, attended, bought, sold, hired — rather than longer screen time.

---

**End of Phase 8 — Social & Entertainment Layer (Map-First)**
