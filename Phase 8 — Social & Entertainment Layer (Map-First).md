# Aura — Location-Based Commerce & Discovery Platform

## Phase 8 — Social & Entertainment Layer (Map-First)

**Document Type:** Product & UX Specification
**Status:** Specification — Version 2 (PP-Integrated, Virtual Items Policy aligned)
**Companion Documents:** Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition) — **authoritative economics**; Phase 3.3 — Strategic Differentiation & Radical Transparency v2; Phase 5 — Commercial & Product Rules v3; Phase 5.1 — Technical Product Rules v2; Phase 5.2 — Business CX Operations FAQ; Phase 6 — User Experience v2; Phase 6.1 — Business Experience v2

> **Alignment note (December 20, 2026):** This version aligns the social layer with the Virtual Items Policy. Platform Points (PP) are a spend-only virtual item; gifts and donations convert to the recipient's separate Payout Balance (EGP) at the default 50% all-in conversion commission, never to recipient PP. Payout Balance withdrawal is Stage 2 only (OFF at MVP). Where this document conflicts with Phase 3 v2, **Phase 3 prevails**.

---

# 8.1 Overview — Entertainment-First, Map-First, People-First

Aura is an **entertainment-first, map-driven social layer** for everyone: **people** (users) and **businesses** alike. There is no scrolling; the primary input is moving around the map and tapping people.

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

**End of Phase 8 — Social & Entertainment Layer (Map-First)**
