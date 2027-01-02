# Aura — Phase 6: User Experience (UX) — Detailed Specification — v2 (PP-Integrated, Virtual Items Policy Edition)

**Date:** December 19, 2026
**Document Status:** Locked Specification — Version 2
**Supersedes:** Phase 6 — User Experience (UX) — Detailed Specification v1 (September 25, 2026): cashback wallet and referral surfaces, withdrawal/transfer implications, and pre-Virtual-Items reward language.
**Authoritative Economics:** Phase 3 — Business Model, Economics & Monetization (Unified Final), Virtual Items Policy Edition
**Parent Document:** Phase 5.1 — Technical Product Rules v2
**Previous Phase:** Phase 5 — Commercial & Product Rules v3
**Next Phase:** Phase 6.1 — Business Experience (UX) — Detailed Specification
**Related Documents:** Phase 5.2 — Business CX Operations FAQ; Phase 1 — Product Strategy & Technical Definition; Phase 2.1 — Product Definition, Validation & Specification; Phase 4 — Validation Framework & Success Metrics; Phase 4.1 — Go-to-Market Strategy

---

# 1. Purpose

Phase 6 defines the detailed **consumer-facing user experience** of Aura.

It translates the product definition and technical rules into:

* information architecture,
* navigation,
* screen hierarchy,
* interaction patterns,
* states,
* user journeys,
* component behavior,
* content hierarchy,
* feedback patterns,
* accessibility requirements,
* and UX acceptance criteria.

This document defines **how the user experiences Aura**.

It does not define:

* merchant UX,
* database schema,
* infrastructure,
* implementation architecture,
* exact framework APIs,
* or source-code structure.

Merchant-facing UX is defined in:

> **Phase 6.1 — Business Experience (UX) — Detailed Specification**

**v2 alignment note.** This edition translates the Virtual Items Policy architecture into consumer UX: a single spendable **Platform Points (PP)** balance (internal classes never shown), no monetary referral surfaces, checkout tender in PP, a disclosed **per-user–merchant three-calendar-month Promo Window**, gifts/donations that convert into a recipient's separate **Payout Balance (EGP)** at a disclosed all-in conversion commission (default 50%), Stage-2-gated withdrawal, Purchased PP and virtual card POS, age gates, and Promo PP inactivity expiry / closure forfeiture disclosures. Where this document conflicts with Phase 3, Phase 3 prevails.

---

# 2. UX Product Principle

Aura must communicate one idea immediately:

> **Discover what's worth doing, buying, visiting, or experiencing around you right now.**

The experience should therefore prioritize:

```text
Context
→
Relevance
→
Understanding
→
Action
→
Confidence
→
Transaction
→
Reward
```

The user should not need to understand Aura's internal business model to use the product successfully.

---

# 3. UX Principles

## UX-001 — Map First

The Map is the default home surface.

---

## UX-002 — Local Relevance First

Nearby and currently relevant content receives stronger visual priority than generic content.

---

## UX-003 — Actionable Discovery

A user should be able to move from discovery to an appropriate action without unnecessary navigation.

---

## UX-004 — Progressive Disclosure

Show the information required for the current decision first.

Detailed information appears progressively.

---

## UX-005 — One Primary Action

A screen should have one visually dominant primary action whenever a primary user objective exists.

---

## UX-006 — Explain Before Commitment

Before a user commits to:

* payment,
* booking,
* claiming,
* redemption,
* or reward spending,

the relevant terms must be understandable.

---

## UX-007 — No Hidden Financial Surprises

The user should see the amount they are expected to pay before payment confirmation.

---

## UX-008 — Reward Transparency Without Formula Complexity

Users see actual reward amounts rather than Aura's internal financial formulas.

---

## UX-009 — Organic Discovery Integrity

Sponsored content must remain distinguishable from organic discovery.

---

## UX-010 — Recoverable Errors

UX errors should explain:

1. what happened,
2. whether anything was saved,
3. what the user can do next.

---

## UX-011 — Persistent Orientation

Users should always understand:

* where they are,
* what they are viewing,
* and how to return to their previous context.

---

## UX-012 — Trust Before Conversion

The interface must communicate:

* business identity,
* relevant terms,
* payment state,
* fulfillment state,
* and reward state.

---

## UX-013 — Platform Points Are Not Cash

Never present Platform Points as a wallet balance, bank account, cash, e-money, or withdrawable money. Show PP as points with an EGP equivalent for in-app pricing/display only, and disclose that PP is a virtual item with no monetary value outside Aura and cannot be withdrawn directly.

---

## UX-014 — Conversion Is Disclosed Before Send

Before a user sends a gift or donation, show the gross amount, the applicable conversion commission (default 50% all-in, "typically around 50%"), the net amount the recipient will receive as **Payout Balance (EGP)** — not PP — and the decline/escrow rule. Never show a preview computed on the client.

---

## UX-015 — Stage Honesty

Features not live at the current stage (Payout Balance withdrawal, Purchased PP purchases, virtual card POS, iOS social monetization where deferred) must not be advertised, teased with dates, or shown as active actions. Where explained, label them clearly as not yet available and never imply a launch date.

---

## UX-016 — No Cap or Program-Limit Forfeiture Language

Never tell a user that cashback was "voided" or "forfeited" because a monthly cap, budget, or program limit was hit. Explain that cashback above an applicable limit or eligibility condition was not generated. Only disclosed events remove credited PP: inactivity expiry of Promo PP, refund/chargeback/fraud clawback, and deletion/ban/termination forfeiture (except where mandatory law requires otherwise).

---

## UX-017 — Age and Eligibility Clarity

Gift/donation senders, PP purchasers (Stage 2), and recipients who accrue or withdraw a Payout Balance must be 18+ (or local age of majority; 19+ in South Korea). If an account is not age-eligible or verification is incomplete, explain the requirement and the next step without shaming or exposing compliance details.

---

## UX-018 — Promo Window Disclosure Without Internal Mechanics

Customer surfaces disclose that Aura funds base cashback for the first three calendar months of a user's relationship with each business, starting from the first qualifying completed purchase, and that afterward cashback depends on the merchant enabling it. Do not use merchant-wide or "active merchant month" language and do not expose funding-class internals.

---

## UX-019 — Transparency for Prices and Fees

Show all-in payable amounts before confirmation. Where store pricing differs (Stage 2 Purchased PP), explain that in-app prices are higher because Apple/Google commissions (up to 30%) apply while web checkout avoids them; taxes and third-party FX fees are shown where applicable. No hidden fees.

---

## UX-020 — Real Life Over Screen Time

Discovery succeeds when it moves the user into a real-world action — attending, playing, buying in person, completing a task — not when it extends the session. Random, games, and events must always offer a clear offline next step and an equally clear exit.

---

## UX-021 — Entitlement Honesty

Free limits, subscription benefits, and per-use fees are shown **before** commitment with exact remaining allowance and price (Phase 5.1 `ENTL`). Hitting a limit presents both options neutrally — subscribe or pay per use — with no dark patterns, no fake countdowns, and no silent conversion from trial/free states.

---

## UX-022 — Physical-World Safety Is Visible

For games, gatherings, and Date, consent is a first-class screen state: who can see my live location, for how long, and how to stop it — always visible, always one tap away. Voice participants can mute/block/report without leaving the experience. Sponsored formats are labeled as advertising before entry.

---

# 4. Consumer Information Architecture

Aura is organized around five primary surfaces:

```text
Discover
Business
Social
Explore
User
```

Primary navigation:

```text
┌──────────────────────────────────────┐
│                Content               │
│                                      │
│          Current Surface             │
│                                      │
├──────────────────────────────────────┤
│ Discover │ Explore │ Social │ User  │
└──────────────────────────────────────┘
```

Business pages are contextual destinations rather than permanent primary-navigation tabs.

**Decision #214 expansion surfaces** are contextual destinations inside Discover/User, not new primary tabs: **Random** (one-item serendipity card over the map), **Play** (sponsored/regular game pins entering dedicated game mode), **Events & Meetups** (group events; supervised Date), **Marketplace & Work** (C2C listings, tasks/jobs), and **Access** (subscription, allowances, per-use fees) under User. Navigation, deep links, and back behavior preserve the map viewport through every expansion surface (§82A).

---

# 5. Navigation Model

## 5.1 Primary Navigation

The consumer application uses a bottom navigation model.

Recommended structure:

| Tab          | Purpose                                       |
| :----------- | :-------------------------------------------- |
| **Discover** | Nearby map and live activities                |
| **Explore**  | Broader discovery                             |
| **Social**   | Followed businesses and social content        |
| **User**     | Profile, Platform Points, gifts/Payout Balance, orders, settings |

The Business surface is accessed contextually from:

* activities,
* search,
* Explore,
* Social,
* saved content.

---

# 5.2 Discover

Default tab at application launch after onboarding.

Contains:

* map,
* activity pins,
* search entry,
* filters,
* location context,
* optional nearby activity list.

---

# 5.3 Explore

Contains:

* trending,
* near you,
* recommended,
* categories,
* recently active opportunities.

---

# 5.4 Social

Contains:

* followed businesses,
* merchant posts,
* commerce-enabled posts,
* interactions.

---

# 5.5 User

Contains:

* profile,
* Platform Points balance,
* gifts and Payout Balance (where present),
* orders,
* saved activities,
* followed businesses,
* notifications,
* settings,
* support.

---

# 6. Global UX Structure

The application should consistently use:

```text
App Bar
    ↓
Context
    ↓
Primary Content
    ↓
Primary Action
    ↓
Persistent Navigation
```

Context-dependent surfaces may use:

* bottom sheets,
* full-screen detail pages,
* modal confirmation,
* inline states.

---

# 7. Onboarding

# 7.1 Splash Screen

Purpose:

Establish Aura identity while the application initializes.

Content:

```text
AURA
What's happening around you?
```

The splash screen should transition automatically into onboarding or the main application.

---

# 7.2 Welcome Screen

Primary message:

> **What's happening around you?**

Secondary explanation:

> Discover businesses, activities, products, services, and experiences near you.

Primary CTA:

> **Get Started**

Secondary action:

> **Log In**

---

# 7.3 Account Creation

Supported initial account flow:

```text
Get Started
→
Phone / Email
→
Verification
→
Basic Profile
→
Location
→
Discover
```

The account creation process should avoid unnecessary questions before the user reaches discovery.

---

# 7.4 Location Permission

Explain the value before requesting operating-system permission.

Example:

> **See what's around you**
> Aura uses your location to show relevant businesses and activities nearby.

Actions:

```text
Allow Location
Choose Location Manually
Not Now
```

The user may continue with manual location.

---

# 7.5 Manual Location

Users may search for or select:

* city,
* district,
* neighborhood,
* map position.

Manual location becomes the active discovery context until replaced.

---

# 8. Permission States

Location may have:

```text
AVAILABLE
DENIED
RESTRICTED
MANUAL_LOCATION
```

The UX must not repeatedly interrupt users who have denied location access.

---

# 9. Discover — Map Screen

The Map is Aura's primary screen.

## 9.1 Layout

Conceptually:

```text
┌─────────────────────────────────────┐
│ Location / Search                   │
├─────────────────────────────────────┤
│                                     │
│                                     │
│                MAP                  │
│                                     │
│      ●       ◉       ●              │
│            ◉                        │
│                                     │
│                          [Locate]   │
│                                     │
├─────────────────────────────────────┤
│ Filter / Nearby Activities          │
├─────────────────────────────────────┤
│ Discover │ Explore │ Social │ User │
└─────────────────────────────────────┘
```

Exact visual design belongs to implementation/design iteration.

---

# 9.2 Map State

Each business/activity may visually communicate:

### Normal

No currently highlighted active activity.

### Active

Merchant has an active discoverable activity.

### Limited

The activity has limited remaining participation/capacity.

Sponsored status must be represented separately.

---

# 9.3 Map Interaction

Users can:

* pan,
* zoom,
* select pins,
* recenter,
* open filters,
* search,
* change discovery area.

---

# 9.4 Pin Selection

Tapping a pin opens an activity preview rather than immediately leaving the map.

This preserves map context.

---

# 10. Activity Preview Bottom Sheet

The activity preview is the primary bridge between map discovery and detail.

It contains:

* business name,
* category,
* rating where available,
* distance,
* activity title,
* primary value proposition,
* price or discount,
* remaining availability where applicable,
* activity validity,
* primary CTA,
* secondary CTA.

Example:

```text
Pizza House
★★★★☆ 4.7 · 1.2 km

40% OFF Large Pizza

EGP 120 → EGP 72

18 claims remaining

[Claim Offer]
[View Business]
```

---

# 10.1 Activity Preview Actions

### Primary

Depends on activity type:

* Buy
* Claim
* Book
* Reserve

### Secondary

* View Business
* Save
* Share

---

# 10.2 Activity Preview Dismissal

Users can:

* swipe down,
* tap outside where appropriate,
* use system back.

Returning to the map preserves the previous viewport.

---

# 11. Activity Detail

Activity detail provides the information required before taking action.

Sections:

```text
Activity Header
↓
Value Proposition
↓
Commercial Details
↓
Eligibility
↓
Availability
↓
Business Information
↓
Primary Action
```

---

# 11.1 Commercial Information

Where applicable:

* original price,
* current price,
* discount,
* minimum spend,
* participation conditions.

Reward information may show the **actual expected EGP equivalent cashback**, but internal percentage calculations are not exposed. Where cashback is shown, the surface links to the cashback terms: minimum purchase (EGP 150), card-paid share only, the per-user–merchant three-calendar-month Aura window, post-window dependence on merchant enablement, and that Promo Points expire only after 24 consecutive months of inactivity (with notice).

---

# 11.2 Availability

Examples:

```text
18 remaining
Limited availability
Available today
Available until Friday
```

Countdowns may be used for genuinely time-sensitive activity states.

Countdowns are not the default visual mechanic for every activity.

---

# 11.3 Eligibility

Eligibility should be expressed in plain language.

Example:

> Available to first-time customers.

or:

> Minimum purchase: EGP 400.

---

# 11.4 Activity State Messages

Examples:

### Active

> Available now

### Limited

> Limited availability

### Expired

> This activity has ended

### Suspended

> This activity is currently unavailable

---

# 12. Business Page

The Business page is the merchant's permanent consumer-facing storefront.

## 12.1 Header

Contains:

* business name,
* category,
* rating,
* verified state where applicable,
* location,
* distance,
* operating status,
* contact actions.

---

# 12.2 Business Navigation

The page may contain sections such as:

```text
Overview
Activities
Menu / Products
Services
Social
About
```

Exact tab selection depends on available merchant content.

Empty sections should not be displayed.

---

# 12.3 Business Header Actions

Possible actions:

* Follow
* Share
* Directions
* Call / Contact
* View active activity

The primary action depends on merchant context.

---

# 12.4 Business Activities

Active activities appear prominently near the top of the page.

The user should not have to search for current commercial opportunities.

---

# 12.5 Business Catalog

Catalog is grouped by:

* product category,
* service category,
* merchant-defined menu category.

Items show:

* name,
* image where available,
* description,
* price,
* availability.

---

# 13. Product Detail

A product detail page contains:

* image,
* product name,
* description,
* price,
* availability,
* related activity where applicable,
* purchase action.

Optional:

* quantity,
* modifiers,
* package association.

---

# 14. Service Detail

A service detail page contains:

* service name,
* description,
* price,
* duration,
* availability,
* booking action.

The interface should make appointment selection understandable before checkout.

---

# 15. Package Detail

Packages show:

* included items,
* combined price,
* individual value where applicable,
* package conditions,
* purchase/book action.

---

# 16. Search Experience

Search is available from the major discovery surfaces.

Search can find:

* businesses,
* activities,
* products,
* services.

---

# 16.1 Search Entry

The search field should use intent-oriented placeholder text.

Examples:

> Search businesses, offers, services...

or:

> What are you looking for?

---

# 16.2 Search Results

Results should be grouped or clearly differentiated by content type.

Example:

```text
Activities
Businesses
Products
Services
```

---

# 16.3 Search Empty State

Example:

> **Nothing found nearby**

Secondary guidance:

> Try a different search or expand your area.

Actions:

```text
[Expand Area]
[Change Search]
```

---

# 17. Filters

Users may filter by:

* category,
* price range,
* activity type,
* distance.

Additional filters can be introduced after validation.

---

# 17.1 Filter UX

Filters should display current state.

Example:

```text
Category: Food
Distance: 2 km
Price: EGP 100–300
```

The user can:

* apply,
* clear individual filters,
* clear all.

---

# 18. Explore

Explore is the broader discovery surface.

Primary modules:

```text
Trending
Near You
Recommended
Categories
Recently Active
```

The exact modules may change according to available inventory.

---

# 18.1 Trending

Shows opportunities with meaningful current engagement.

Trending should not simply mean "most viewed historically."

---

# 18.2 Near You

Prioritizes geographic proximity.

---

# 18.3 Recommended

Personalized using approved first-party signals.

Possible signals:

* saves,
* follows,
* previous transactions,
* category preferences,
* current location.

---

# 18.4 Recently Active

Surfaces newly published or meaningfully updated opportunities.

---

# 19. Social Experience

The Social surface presents posts from followed businesses and selected recommendations.

Content may contain:

* text,
* image,
* activity reference,
* product reference,
* service reference,
* CTA.

---

# 19.1 Social Post Card

Example:

```text
Pizza House
2h

New family meal available tonight.

[Image]

EGP 280

[View]
```

---

# 19.2 Social Actions

Users can:

* like,
* comment,
* save related activity,
* follow/unfollow,
* share,
* open commerce CTA.

---

# 19.3 Commerce-Enabled Post

A commerce CTA must lead directly to the relevant action.

Example:

```text
[Book Now]
```

opens the booking journey rather than merely opening the business profile.

---

# 20. Comments

Comments are public.

Users can:

* open comments,
* create comments,
* report content,
* view merchant responses.

---

# 20.1 Comment States

```text
Posting
Posted
Failed
Pending Review
Removed
```

---

# 20.2 Comment Error

Example:

> Couldn't post your comment.

Actions:

```text
[Try Again]
```

---

# 21. Save Experience

Saving creates a lightweight relationship with the activity.

When saved:

> Saved

When unsaved:

> Removed from Saved

The interaction should not force navigation away from the current screen.

---

# 22. Follow Experience

Following a business:

```text
Follow
→
Following
```

The user receives that business's content through the Social surface and approved notifications.

---

# 23. Share Experience

Sharing opens the operating system's native share interface where supported.

Aura attaches a trackable destination.

The user should not be forced to copy links manually unless required.

---

# 24. User Profile

The User surface contains the user's personal Aura state.

Primary sections:

```text
Profile
Points
Gifts
Payout Balance (shown only when a balance exists)
Orders
Saved
Following
Notifications
Settings
Support
```

There is no referral section. Invite links, where present, are non-financial sharing options only and never display earnings or progress toward rewards.

---

# 25. Platform Points (PP) Balance

The Points area shows **one spendable balance**. Users do not see internal classes (Promo / Funded / Purchased) or separate class wallets.

```text
Platform Points
120.00 PP  (≈ EGP 120.00)

Pending
EGP 18.50

[Points activity]
```

Copy requirements:

* "Platform Points are a virtual item you can spend in Aura. They are not cash and can't be withdrawn directly."
* PP is displayed with its EGP equivalent for in-app pricing and display only; it is not a guarantee of external value.
* Cashback pending until the transaction completes (or pending risk clearance) is shown separately as Pending and does not appear available.
* No "Cashback Wallet", "Withdraw", or transfer action exists on the Points surface.
* Promo expiry notice (where relevant): "Unused Promo Points expire after 24 consecutive months of account inactivity. We'll notify you at least 30 days before any expiry."
* If points were reversed (refund/chargeback), show an adjustment entry; if the reversal exceeds current points, show a clear explanation that the difference will offset future cashback (see §38).

---

# 25.1 Points Activity Entry

Each points entry may display:

* amount in PP and EGP equivalent,
* source merchant where applicable,
* transaction date,
* status (Pending / Available / Spent / Reversed / Expired / Forfeited),
* link to the related order or gift/donation where applicable.

Internal funding source, class label, formula, or conversion-commission internals are not shown on the sender's points entry. The recipient's Payout Balance entry shows the conversion amount and commission (§27).

---

# 25.2 Using Points at Checkout

When points are usable during checkout, the user sees:

```text
Platform Points available: 210.00 PP (≈ EGP 210.00)

Use Points
[ Toggle ]

Applied: − EGP 50.00 in Points
Remaining to pay by card: EGP 70.00
```

The toggle shows the exact PP applied and the resulting card amount before confirmation (server-authoritative). Points can be applied partially or fully. A brief note states: "Points used on this purchase don't earn cashback." The payable total and primary CTA reflect the remaining card amount once points are applied.

---

# 26. Cashback Information

The user should be able to understand:

* how much cashback was earned (in PP),
* when it became available (after the transaction completes),
* where it came from,
* how it was spent,
* and when it was reversed or adjusted.

The user does not see the internal 45%-of-POF formula, CEM tiers, card-funded-share computation, MUCM, or funding-class labels. The help/terms surfaces explain in plain language:

* cashback applies on eligible purchases at business merchants with a minimum purchase (EGP 150), on the card-paid portion only;
* each user–merchant pair has a three-calendar-month Aura-funded cashback window starting from the first qualifying completed purchase, and after that window cashback depends on the merchant enabling and funding it;
* there is no monthly user cashback cap; a tiered per-transaction eligible-amount limit and a per-user anti-fraud ceiling (EGP 250,000/month, EGP 1,000,000/year) may stop excess cashback from being generated on a transaction — excess is not generated and is never deducted from existing points;
* individually listed sellers do not offer cashback;
* Promo Points expire after 24 consecutive months of account inactivity with at least 30 days' notice; merchant-funded and purchased points do not expire on a time basis while the account is open and in good standing;
* deleting an account starts a 30-day grace period and then forfeits remaining points without refund except where mandatory law requires otherwise; a ban or termination forfeits remaining points.

---

# 27. Gifts, Donations, Conversion and Payout Balance

Gifts and donations are the only path by which PP becomes withdrawable value, and the recipient always receives a separate **Payout Balance (EGP)** — never PP. There is no free-form PP transfer, no referral earnings surface, and no PP withdrawal.

## 27.1 Entry Points and Eligibility

Entry points:

* **Gift** — from a chat or story composer when the recipient is eligible. Chat gift minimums follow the recipient's verified follower tier: < 1,000 free; 1,000–1,999 → PP 5; 2,000–3,999 → PP 10; 4,000–7,999 → PP 15; ≥ 8,000 → PP 20. One gift per chat start (or first reply after conversation expiry).
* **Donation** — from an active or scheduled live stream; minimum EGP 5.

Eligibility gate: sender and recipient must be 18+ (local age of majority; 19+ in South Korea) and verified where required. If not eligible, disable sending with a plain explanation and next step; no payment is initiated.

## 27.2 Send Preview and Disclosure (Before Commitment)

Before confirmation, the server-rendered preview shows:

* gross amount in PP (and EGP equivalent),
* conversion commission rate and amount (default 50% all-in),
* the net amount the recipient will receive as Payout Balance (EGP) — not PP,
* that there is no separate social platform fee and no separate Aura withdrawal fee,
* gift escrow rule: 72-hour escrow; if declined or not accepted/released within 72 hours, the exact points return to the sender with no commission,
* donation rule: recipient may decline within 7 days; if declined, the sender's exact points are restored and the provisional conversion is reversed; if not declined, the conversion finalizes on day 7,
* withdrawal availability notice: "Payout Balance withdrawal isn't available yet" (MVP) or the Stage 2 eligibility summary,
* that third-party processor/bank/FX fees may apply at withdrawal (Stage 2).

If the rate or configuration changed since preview, the app refreshes the preview rather than applying a stale rate.

## 27.3 Gift Flow States

```text
Compose gift
→ Preview & confirm
→ Sent — held in escrow (72h)
→ Recipient sees gift
   → Accepted/released → Converted: recipient's Payout Balance credited; sender's points spent
   → Declined → Returned: exact points restored to sender
   → No acceptance/release within 72h → Returned: exact points restored to sender
```

The sender sees "Points returned" on decline/timeout. The recipient sees the gift and a decline option while escrow is open. No PP is ever credited to the recipient.

## 27.4 Donation Flow States

```text
Donate (min EGP 5)
→ Preview & confirm
→ Provisional conversion (non-withdrawable)
→ Recipient may decline within 7 days
   → Declined → fully reversed: sender's exact points restored; recipient provisional credit removed
   → Day 7, no decline → Finalized; recipient Payout Balance origin hold clock starts
```

During the 7-day window the recipient sees the credit labeled "Pending decline window — not yet withdrawable." After day 7 the conversion is final and the recipient cannot decline it (except through refund/chargeback/fraud clawback).

## 27.5 Payout Balance (Recipient)

Payout Balance is a separate EGP balance shown only when the recipient has a credit. It is not Points: it cannot be spent with merchants, gifted, transferred, or converted back to points.

Each credit entry shows:

* gross converted amount, commission deducted, and net Payout Balance credit,
* state: Provisional (decline window) / On hold (with maturity date by origin: Promo T+14, Funded T+21, Purchased T+30 days from finality) / Available / Withdrawn / Reversed,
* for mixed-origin conversions, proportional lots with their separate maturity dates (e.g., "EGP 30 available [date]; EGP 20 available [date]"),
* for converted donations, the post-decline-window maturity date.

At MVP, if the legal-accrual gate is not approved, the surface does not offer conversion; if accrual is approved, the balance is shown as **non-withdrawable** and the withdrawal action is absent/disabled with "Withdrawals aren't available yet."

## 27.6 Withdrawal UX (Stage 2 Only)

Withdrawal is OFF at MVP and Stage 2 only. When enabled, the flow shows:

1. **Available to withdraw** — matured, KYC-cleared lots only, and the minimum withdrawal of EGP 100.
2. **KYC status and limits** — No KYC cannot withdraw; Tier 1 (standard KYC) up to EGP 10,000/month; Tier 2 (enhanced KYC) higher limits per partner and law. KYC is completed through secure compliance surfaces.
3. **Destination** — the recipient's own verified PayPal or Egyptian bank account, name-matched to identity. Adding or changing a destination starts a cooling period; third-party accounts are rejected.
4. **Fee disclosure** — no Aura withdrawal fee; the conversion commission was already applied at conversion finality; any partner/processor/FX fees are shown before confirmation.
5. **Confirmation and states:**

```text
Requested → Validated → Processing with payout partner → Paid
                                      ↘ Failed — returned to Payout Balance (with reason)
```

Failed payouts return to the Payout Balance; repeated failures may require re-verification. A negative Payout Balance (after clawback) blocks withdrawals and offsets future credits, with a clear explanation.

## 27.7 Prohibited Activity and Reporting

Surfaces must not offer free-form PP transfer, PP cash-out, third-party payout, or resale/trading. Self-gifting, self-donation, ring gifting, or buy→gift→payout attempts are blocked with a generic policy message; support explains the policy without revealing detection signals. Users can report suspected abuse via the standard report flow.

---

# 28. Orders

The Orders section is the user's transaction history.

Each order displays:

* merchant,
* order number,
* date,
* amount,
* status,
* activity/product,
* reward where applicable.

---

# 28.1 Order States

```text
Payment Pending
Paid
Processing
Ready
Completed
Refunded
Disputed
Cancelled
```

Only applicable states are displayed for the order type.

---

# 28.2 Order Detail

Order detail contains:

* merchant,
* purchased items,
* price,
* discount,
* points applied (PP) where used,
* total paid,
* transaction status,
* redemption instructions,
* points earned, pending, or reversed,
* refund/chargeback adjustment note where applicable,
* support action.

---

# 29. Checkout

Checkout is designed around confidence and clarity.

Structure:

```text
Items
↓
Quantity
↓
Discount
↓
Payable Total
↓
Points Applied (optional)
↓
Points Earned Preview
↓
Payment Method
↓
Confirm
```

---

# 29.1 Checkout Principles

The user must know:

* what they are buying,
* from whom,
* how much they pay (including any points applied and the remaining card amount),
* whether points were applied (and that points-paid portions do not earn cashback),
* what points they will earn, if any,
* and what happens next.

---

# 29.2 Checkout Button

The CTA must state the action and amount.

Example:

> **Pay EGP 120**

rather than:

> Continue

---

# 29.3 Payment Method

Payment methods are presented according to provider availability.

The user cannot select an unavailable payment method.

---

# 29.4 Payment Processing

During payment:

```text
Processing payment...
```

The user should not be encouraged to initiate another payment while the current payment is being resolved.

---

# 29.5 Points Tender States

When points are used at checkout:

* **Points applied:** show `Points applied: − EGP X.XX (Y PP)` and `Card payment: EGP Z.ZZ`, with a single payable total before confirmation. The CTA shows the card amount (`Pay EGP Z.ZZ`) when points cover part, or `Pay with Points` when they cover the full amount.
* **Insufficient points:** the toggle caps at the server-provided available balance; the user cannot apply more than available.
* **Server revalidation:** if the balance or price changed before confirmation, the app refreshes the tender split and shows the updated payable amount before re-confirming.
* **Pending/unknown payment:** if card authorization is pending while points were reserved, show "We're checking your payment" and do not let the user spend points elsewhere; if the card payment fails, reserved points return to the balance and the app says so.
* **Success:** show points applied and points earned (if any) as separate lines. Points-paid portions earn no cashback.

---

# 30. Payment Success

After verified payment success:

```text
Payment Successful

Order #A12345

EGP 120

[View Order]
```

Reward information may be shown where applicable. Where points were used, show `Points applied: −Y PP` and `Points earned: +Z PP (pending)` separately.

---

# 31. Payment Failure

Example:

> **Payment couldn't be completed**

Possible actions:

```text
[Try Again]
[Choose Another Payment Method]
```

The UI must not state that the payment succeeded when provider confirmation is unavailable.

---

# 32. Payment Pending / Unknown State

Example:

> **We're checking your payment**

> Please don't pay again yet.

Actions:

```text
[View Order]
```

This state prevents duplicate payment attempts.

---

# 33. Booking Experience

For services:

```text
Service
→
Date
→
Time
→
Booking Details
→
Checkout
→
Confirmation
```

---

# 33.1 Available Slot

Slots should clearly communicate:

* date,
* time,
* remaining capacity where relevant.

Unavailable slots are visibly disabled.

---

# 34. Reservation Experience

For reservation-based activities:

```text
Activity
→
Date / Time
→
Quantity
→
Reservation Details
→
Confirm
```

Where payment is required, the user continues into checkout.

---

# 35. Claim Experience

Claim flow:

```text
Activity
→
Claim
→
Eligibility Check
→
Confirmation
→
Redemption / Fulfillment
```

---

# 35.1 Claim Confirmation

Example:

> **Offer claimed**

> Show this code at Pizza House.

```text
QR CODE

Claim ID: AH8294
```

---

# 36. Redemption Experience

Primary redemption model:

```text
QR Code
```

Fallback:

```text
Merchant-assisted manual redemption
```

---

# 36.1 QR Presentation

The QR experience must show:

* merchant,
* activity/order,
* status,
* expiration/validity where applicable.

Example:

> **Ready to Redeem**

> Show this QR code to Pizza House.

---

# 36.2 Redeemed State

After successful redemption:

> **Redeemed**

with:

* timestamp,
* merchant,
* order/activity reference.

A successfully redeemed item cannot be presented as available again unless multi-use behavior is explicitly supported.

---

# 37. Refund Experience

The user can request a refund through the order where eligible.

The interface displays:

* refund eligibility and the applicable policy (merchant refund policy; for Purchased PP, App Store/Google Play vs web rules in §37.4),
* relevant deadline,
* refund amount and destination (original payment method),
* points reversal consequences where applicable (§37.1, §37.3),
* delivery fee and tip handling where applicable (delivery-fee refunds reverse the delivery revenue/tip separately and never recalculate MNS/POF).

---

# 37.1 Refund Confirmation

Before submission:

> Request refund?

> This may reverse the Platform Points earned on this transaction. Points you earned and already spent may create a negative points adjustment against future cashback.

Primary:

> **Confirm Refund Request**

Secondary:

> Cancel

---

# 37.2 Refund State

```text
Refund Requested
Refund Processing
Refunded
Refund Rejected
```

---

# 37.3 Points Reversal and Payout Cascade UX

If a transaction is refunded or charged back after points were credited:

* the user sees a points adjustment entry: original points, reversed amount, reason (refund/chargeback), and resulting balance;
* if the points were already spent, the app explains that the reversal creates a points adjustment that offsets future cashback (a negative balance), not a cash charge;
* if the points were gifted or donated and converted, the recipient's Payout Balance is reduced by the corresponding credit and the commission reverses; if the recipient already withdrew, the recipient sees a negative Payout Balance/offset notice and further withdrawals are blocked pending recovery;
* the app never says the reward was "deleted" without explanation and never uses the word "forfeiture" for a refund/chargeback reversal.

---

# 37.4 Purchased PP Refund UX (Stage 2 Only)

Purchased PP is not available at MVP. When enabled:

* **App Store / Google Play purchases:** the refund action directs the user to Apple/Google (the store handles and decides the refund). Aura displays a clear message that Aura cannot directly refund store purchases and shows how to request it from the store. If the store approves, Aura reverses only the unspent Purchased PP.
* **Web purchases:** the user submits a support ticket; refunds are generally final except where local law requires otherwise, are for **unspent** balance only, and return to the original payment method, less any non-refundable payment/FX fees. FX differences are disclosed.
* **Spent/gifted/converted points:** shown as generally non-refundable except where mandatory law requires otherwise.
* **Chargeback:** the surface warns that disputing with a bank instead of the store/support may freeze points and Payout Balance, create a negative balance, require recovery, and lead to account suspension or ban.

Ids used in UI: `REFUND_REQUESTED`, `REFUND_PROCESSING`, `REFUNDED`, `REFUND_REJECTED`, `REFUND_STORE_REDIRECT`, `REFUND_UNSPENT_ONLY`.

---

# 38. Points Reversal, Expiry and Forfeiture UX

## 38.1 Reversal (Refund / Chargeback)

If a transaction is refunded after points were credited:

> **Points adjusted**

The user should see:

* original points,
* reversed amount,
* reason,
* resulting balance or negative adjustment.

The system should avoid language that suggests points vanished without explanation.

## 38.2 Promo Points Inactivity Expiry

Promo Points expire only after 24 consecutive months of account inactivity, with at least 30 days' prior notice (in-app and email/SMS where available). The notice states:

* the Promo Points amount that will expire,
* the expiry date,
* that signing in or completing eligible account activity (spending points, sending a gift/donation, or a completed transaction) resets the inactivity clock,
* that merchant-funded and purchased points do not expire on a time basis while the account is open and in good standing.

If the user signs in or completes eligible activity before expiry, the clock resets and the notice is withdrawn. Expiry is shown as a points entry "Promo Points expired — account inactive", never as cash or revenue to the user.

## 38.3 Voluntary Account Deletion (30-Day Grace)

Deleting an account is a destructive action (§76). The UX shows a confirmation explaining:

* a **30-day grace period** begins; the user can cancel deletion during this period and keep the account;
* normal rules apply during grace (points can be spent; matured Payout Balance may be withdrawn only if Stage 2 withdrawal is live and the account is not frozen);
* if deletion becomes effective, **all remaining Platform Points are forfeited without refund**, except where mandatory law requires otherwise;
* if a Payout Balance exists, unpaid amounts are handled under the licensed partner's rules and applicable law (not automatically erased or treated as cash by Aura);
* required financial/AML/tax records are retained as required by law while personal data is removed or de-identified.

State surface: `Account active → Deletion scheduled (grace ends [date]) → [Cancel deletion] · [Account deleted]`.

## 38.4 Ban or Termination

If an account is banned or terminated, the notice explains that remaining Platform Points are forfeited without refund except where mandatory law requires otherwise, and that any Payout Balance is frozen and handled under partner rules and applicable law. Proven fraud/chargeback losses may be offset. The support route is shown.

---

# 39. Notifications Center

The User surface includes a notification center.

Categories:

```text
Transactions
Points
Gifts & Donations
Payout Balance
Businesses
Promotions
Account
```

---

# 39.1 Notification Priority

Transactional information takes priority over promotional information.

---

# 39.2 Promotional Notifications

Promotional notifications should be visually distinguishable from critical transaction notifications.

Users must have appropriate control over promotional notifications.

---

# 40. Empty States

Every major collection needs a meaningful empty state.

## Saved

> **Nothing saved yet**

> Save activities you want to come back to.

CTA:

> **Discover Nearby**

---

## Following

> **You're not following any businesses yet**

CTA:

> **Explore Businesses**

---

## Orders

> **No orders yet**

CTA:

> **Start Exploring**

---

## Points

> **No points yet**

> Your cashback will appear here as Platform Points after eligible purchases.

---

## Gifts & Donations

> **No gifts or donations yet**

> Gifts you send or receive, and donations on live streams, will appear here with their status.

CTA (only where eligible and live):

> **Explore Live**

---

## Payout Balance

Shown only when the recipient has a credit:

> **No Payout Balance yet**

> When a gift or donation is converted, the net amount appears here as Payout Balance (EGP).

---

# 41. Loading States

Loading should preserve context wherever possible.

Preferred behavior:

* skeletons for structured content,
* map loading indicator,
* button progress state,
* inline refresh state.

Avoid blank screens without explanation.

---

# 42. Error States

Errors are classified as:

### Recoverable

Example:

> Couldn't load activities.

CTA:

> Retry

### Action Error

Example:

> Your payment couldn't be completed.

CTA:

> Try Again

### Permission Error

Example:

> Aura needs access to your location to show nearby results.

CTA:

> Enable Location

### System Error

Example:

> Something went wrong.

CTA:

> Try Again

---

# 43. Offline and Weak Connectivity

Where practical:

* previously loaded content remains visible,
* saved items remain accessible,
* local UI interactions can queue where permitted,
* financial actions require current connectivity.

The user must never be shown a false transaction success because of connectivity loss.

---

# 44. Search / Discovery Failure

When discovery cannot retrieve fresh results:

> **We couldn't refresh nearby activities**

The previous valid content may remain visible with a freshness indication.

---

# 45. Accessibility

Aura UX must support:

* readable text,
* sufficient contrast,
* scalable text,
* accessible touch targets,
* screen-reader labels,
* non-color-only state communication,
* meaningful focus order,
* reduced-motion support where applicable.

Icons cannot be the only communication mechanism for critical information.

---

# 46. Touch Targets

Interactive controls should provide comfortable touch areas.

Primary actions should be visually and physically easier to activate than secondary controls.

Destructive actions must not sit immediately adjacent to primary confirmation actions without adequate differentiation.

---

# 47. Typography Hierarchy

The visual hierarchy should consistently distinguish:

```text
Page Title
Section Title
Business Name
Activity Title
Key Value
Supporting Information
Metadata
```

The most important commercial fact should be visually obvious.

---

# 48. Color and State Semantics

Color should support but not independently define:

* success,
* warning,
* error,
* active,
* limited,
* unavailable,
* sponsored.

The same state must have a textual or structural representation.

---

# 49. Motion

Motion should:

* reinforce state change,
* preserve spatial continuity,
* provide feedback,
* avoid unnecessary decoration.

Recommended areas for motion:

* map pin activation,
* bottom-sheet transitions,
* saved/followed feedback,
* checkout state,
* reward credit animation.

Motion must not delay critical actions.

---

# 50. Accessibility for Map

Map interactions must have a non-map alternative.

Users should be able to access nearby results as a list or equivalent accessible representation.

The product must not make the map the only way to understand nearby opportunities.

---

# 51. User Trust Signals

Trust-sensitive screens should expose useful signals such as:

* verified merchant status,
* rating,
* location,
* fulfillment status,
* payment confirmation,
* reward status,
* transaction history.

These signals must never be fabricated or implied where unavailable.

---

# 52. Sponsored Content UX

Sponsored content must be explicitly identifiable.

Example:

```text
Sponsored
Pizza House
```

The label must remain visible enough to distinguish sponsorship from organic discovery.

---

# 53. Organic Ranking UX

The user should experience organic discovery as naturally relevant.

Aura should not expose unnecessary ranking complexity.

Merchant payment should not visually imply that paid placement is the same thing as organic recommendation.

---

# 54. Merchant AI UX

Where enabled, the Business AI Assistant appears as a contextual business interaction.

Example:

```text
Ask Pizza House

"What vegetarian options do you have?"
```

The UI must identify the assistant as AI.

---

# 54.1 AI Entry

AI can be entered through:

* business page,
* product/service context,
* dedicated merchant assistant button.

---

# 54.2 AI Conversation

The interface includes:

* conversation history,
* user message,
* AI response,
* optional suggested questions,
* escalation option.

---

# 54.3 AI Limitation

When the AI cannot reliably answer:

> **I'm not sure based on the business information I have.**

Action:

> **Contact the Business**

or:

> **Ask a Human**

---

# 54.4 AI Action Confirmation

Where AI can initiate booking/order workflows:

```text
AI Suggestion
↓
Review
↓
User Confirmation
↓
Action
```

The user must remain in control of the consequential action.

---

# 55. User Settings

Settings include:

```text
Account
Location
Notifications
Privacy
Language
Appearance
Payments
Points & Payout
Security
Support
Access & Subscription (remaining free allowances, Platform Subscription, per-use history)
Random Preferences (item categories on/off, distance, safety filters)
Trusted Contacts (Date supervision contacts, active/past supervision windows)
Games & Events (my creations, hosting history, joined events/games)
```

Only settings applicable to the current account are shown. Random preferences and trusted-contact management are settings, not onboarding gates: first-run never blocks discovery on them.

---

# 56. Language

Initial languages:

* Arabic
* English

The interface must support localization without changing the business logic.

---

# 56.1 Arabic UX

Arabic should be treated as a first-class interface rather than a literal translation layer.

The UI must support:

* right-to-left layout,
* Arabic numerals where appropriate,
* localized dates,
* localized text direction,
* mixed Arabic/English content,
* merchant-generated Arabic content.

---

# 57. Currency Presentation

MVP currency is EGP.

Examples:

```text
EGP 120
EGP 1,250.00
```

Actual formatting is standardized across the application.

Users should not be exposed to unnecessary internal financial precision.

Platform Points are displayed as points with an EGP equivalent for in-app pricing/display (e.g., `120 PP (≈ EGP 120.00)`). Foreign-currency displays are indicative at the daily reference rate and never a guaranteed conversion. Where Purchased PP is available (Stage 2), the price screen shows the total payable including applicable taxes and notes that in-app prices are higher than web because store commissions (up to 30%) apply; the price is rounded to the store's available price tier and displayed before purchase.

---

# 58. User Safety and Reporting

Users can report:

* businesses,
* activities,
* posts,
* comments,
* inappropriate content,
* misleading information.

The report flow should be short.

```text
Report
→
Reason
→
Submit
→
Confirmation
```

---

# 59. Support

Support is available from:

* order details,
* AI sessions,
* account settings,
* disputed interactions.

Support requests retain the relevant context where technically permitted.

---

# 60. Deep Links

Aura links should support direct opening of:

* business,
* activity,
* product,
* service,
* post,
* gift or donation (where available),
* order or Payout Balance activity.

If the user is not authenticated:

```text
Deep Link
→
Authentication
→
Return to Original Destination
```

The original destination should be preserved where possible.

---

# 61. Universal User Journey

The preferred end-to-end experience is:

```text id="q9xg27"
OPEN AURA
    ↓
DISCOVER
    ↓
ACTIVITY
    ↓
EVALUATE
    ↓
BUSINESS
    ↓
PRODUCT / SERVICE / OFFER
    ↓
CHECKOUT
    ↓
PAYMENT
    ↓
CONFIRMATION
    ↓
FULFILLMENT / REDEMPTION
    ↓
REWARD
    ↓
RETURN
```

The application should minimize unnecessary transitions between these stages.

---

# 62. Core Journey — Discovery to Purchase

```text
Map
 ↓
Active Pin
 ↓
Activity Preview
 ↓
Activity Detail
 ↓
Product
 ↓
Checkout
 ↓
Pay
 ↓
Success
 ↓
Reward
```

---

# 63. Core Journey — Discovery to Booking

```text
Map
 ↓
Activity
 ↓
Business
 ↓
Service
 ↓
Date / Time
 ↓
Checkout
 ↓
Payment
 ↓
Booking Confirmation
```

---

# 64. Core Journey — Claim

```text
Map
 ↓
Activity
 ↓
Claim
 ↓
Eligibility
 ↓
Claim Confirmation
 ↓
QR
 ↓
Redeem
```

---

# 65. Core Journey — Send a Gift, Convert and Receive Payout Balance

```text
Chat / Story / Live Stream
 ↓
Compose Gift / Donation (eligible 18+, min amount)
 ↓
Server Preview: commission, net Payout Balance, decline/escrow rule
 ↓
Confirm
 ↓
Gift held in escrow 72h  |  Donation provisional 7 days
 ↓
Recipient accepts / releases  |  Recipient does not decline by day 7
 ↓
Conversion finalizes: recipient Payout Balance (EGP) credited
 ↓
Recipient sees Payout Balance and origin hold maturity
 ↓
[Stage 2] KYC + withdrawal to own verified PayPal / bank (min EGP 100)
```

---

# 65A. Core Journey — Earn, Spend and Expire Points

```text
Discover / Activity
 ↓
Complete eligible purchase at business merchant (MNS ≥ EGP 150)
 ↓
Card-paid share earns cashback in Platform Points (Aura-funded inside the pair's 3-calendar-month window; merchant-funded after if enabled)
 ↓
Points available after completion
 ↓
Spend points at checkout (fully or partially) OR gift/donate (→ recipient Payout Balance)
 ↓
If unused Promo Points: 24 consecutive months inactivity → ≥30-day notice → expiry
```

---

# 66. Core Journey — Repeat Usage

```text
Previous Transaction
 ↓
Reward
 ↓
Notification / Followed Business
 ↓
New Activity
 ↓
Discovery
 ↓
New Transaction
```

---

# 67. UX Validation Requirements

The UX must be tested against the Phase 4 validation framework.

The core questions are:

### Comprehension

Can the user understand the activity?

### Relevance

Does the user recognize why the activity is being shown?

### Action

Can the user easily determine what to do next?

### Commerce

Can the user complete the transaction without unnecessary friction?

### Reward

Does the user understand the resulting reward?

### Retention

Does the experience create a reason to return?

---

# 68. UX Success Metrics

Initial UX metrics include:

```text
Activity View Rate
Meaningful Action Rate
Checkout Start Rate
Payment Completion Rate
Transaction Completion Rate
Save Rate
Follow Rate
Search Success Rate
D7 Retention
D30 Retention
```

These are measured according to Phase 4 metric definitions.

---

# 69. UX Funnel

The principal consumer funnel is:

```text
Discovery Impression
      ↓
Activity View
      ↓
Meaningful Action
      ↓
Checkout
      ↓
Payment
      ↓
Completed Transaction
      ↓
Reward
      ↓
Repeat Usage
```

A major UX change should be evaluated against this funnel rather than one isolated interaction metric.

---

# 70. UX Guardrail Metrics

A UX change should also monitor:

* abandonment,
* errors,
* refund rate,
* support requests,
* notification opt-outs,
* fraud indicators,
* user complaints.

A higher conversion rate is not sufficient if it produces materially worse trust or operational outcomes.

---

# 71. UX Component System

The initial component family should include:

```text
App Bar
Bottom Navigation
Search Bar
Map
Map Pin
Activity Card
Activity Bottom Sheet
Business Card
Business Header
Catalog Card
Product Card
Service Card
Package Card
CTA Button
Filter Chip
Status Badge
Points Balance
Points Tender Control
Payout Balance Card
Gift Preview Sheet
Conversion Disclosure
Order Card
Order Timeline
QR Redemption View
Notification Item
Comment Card
Post Card
Empty State
Error State
Loading State
Confirmation Modal
```

Components should be designed for reuse while allowing content-specific variations.

---

# 72. Component State Requirements

Interactive components should support:

```text
Default
Pressed
Selected
Loading
Success
Disabled
Error
Unavailable
```

Financial components may also require:

```text
Pending
Confirmed
Reversed
```

---

# 73. Modal Rules

Modals should be reserved for:

* confirmation,
* destructive actions,
* important warnings,
* focused actions that cannot safely be completed inline.

Routine browsing should use pages or bottom sheets.

---

# 74. Bottom Sheet Rules

Bottom sheets are appropriate for:

* activity previews,
* map-context information,
* filter controls,
* lightweight selection.

They should not contain long multi-step forms.

---

# 75. Primary CTA Rules

The primary CTA must communicate:

```text
Verb + Object
```

Examples:

```text
Buy Pizza
Book Service
Claim Offer
Reserve Spot
Use Points
Send Gift
Donate
```

Payment CTAs may additionally include amount:

```text
Pay EGP 120
```

---

# 76. Destructive Actions

Examples:

* refund request,
* account closure,
* removing account-related data.

These require:

* clear consequence,
* confirmation,
* recoverability where applicable.

---

# 77. UX Consistency Rules

The same concepts must use the same language throughout the application.

For example:

```text
Activity
Business
Claim
Book
Reserve
Purchase
Platform Points
Gift
Donation
Payout Balance
Order
Redeem
```

Terminology must not change between Map, Business, Checkout, and User surfaces.

---

# 78. UX Content Rules

Content should be:

* concise,
* action-oriented,
* locally understandable,
* explicit about important conditions,
* free of unnecessary internal terminology.

Avoid exposing terms such as:

* POF,
* UCB,
* CEM,
* CFEM,
* MUCM,
* RC,
* MRM,
* PP class labels (`PROMO_PP`, `FUNDED_PP`, `PURCHASED_PP`),
* platform contribution,
* budget guardrails.

These belong to internal or merchant-facing financial contexts, not normal consumer UX. Exception: the conversion commission, the escrow/decline windows, origin hold durations, minimum withdrawal, and store-pricing explanation must be disclosed in plain language before commitment.

---

# 79. Trust-Critical Language

Use direct wording.

Examples:

> Payment successful.

> Payment is still being verified.

> Cashback is pending.

> Cashback available as Platform Points.

> Offer expired.

> Refund requested.

> Points adjusted after refund.

> Your gift is held for 72 hours. If it isn't accepted, your points return to you.

> Your gift was converted. The recipient received Payout Balance, not points.

> Payout Balance withdrawal isn't available yet.

> Unused Promo Points expire after 24 consecutive months of account inactivity. We'll notify you at least 30 days before expiry.

> Deleting your account starts a 30-day grace period. After that, remaining Platform Points are forfeited without refund, except where the law requires otherwise.

Avoid ambiguous wording such as:

> Something happened.

Also avoid banned wording:

> Withdraw your cashback / points.

> Cashback forfeited because you hit the monthly cap.

> The merchant's first three months (merchant-wide clock).

> Referral earnings. (Monetary referral is retired.)

---

# 80. PP, Gifting and Payout Balance Surface Requirements

## 80.1 Surface Map

| Surface | Must show | Must not show / do |
|---|---|---|
| Points balance (§25) | One spendable PP amount with EGP equivalent, pending separately, points activity | Internal classes, "wallet", "withdraw", cash framing |
| Points activity entry (§25.1) | Amount, merchant/source, date, status, order/gift link | Funding formula, class tags |
| Checkout points tender (§25.2, §29.5) | Toggle, applied PP and EGP, remaining card amount, note that points-paid portion earns no cashback | Cashback estimate computed on points-paid share |
| Gift composer / preview (§27.2) | Gross PP, commission rate/amount, net Payout Balance, 72h escrow, decline rule, withdrawal not live | "Recipient receives your Points"; hidden fees |
| Gift status (§27.3) | Sent/held, accepted/converted, declined/returned, timed out/returned | Conversion without commission disclosure |
| Donation composer / preview (§27.2, §27.4) | Minimum EGP 5, commission, net Payout Balance, 7-day decline window | Promise of immediate withdrawable cash |
| Payout Balance (§27.5) | Net credit, commission, state (provisional/hold/available/withdrawn/reversed), maturity dates per origin lot | Points/PP mixing; "bank account"; spend/gift/transfer actions; withdrawal when Stage 2 is off |
| Withdrawal (§27.6, Stage 2) | Available matured amount, EGP 100 minimum, KYC tier limit, own verified destination, pass-through fees disclosure, states | Withdrawal when stage flag off; third-party destination; launch-date promises |
| Account closure (§38.3) | 30-day grace, cancellation path, forfeiture disclosure, Payout handling | One-tap deletion without consequence disclosure |
| Store pricing (Stage 2) | Total price incl. tax, rounded store tier, higher-than-web explanation due to store commissions up to 30% | Undisclosed tax; blaming Aura for store commission |
| Expiry notice (§38.2) | Amount, expiry date, reset condition, 30-day notice | Expiry of Funded/Purchased points; expiry without notice |

## 80.2 Mandatory Copy

* "Platform Points are a virtual item you can spend in Aura. They have no cash value outside Aura, are not transferable except through designated gifting, and can't be withdrawn directly."
* "When a gift or donation is converted, the recipient receives Payout Balance in EGP — not Platform Points. Aura's all-in conversion commission is [rate] (typically around 50%); no separate Aura withdrawal fee applies. Third-party processor or bank fees may apply at withdrawal."
* "Payout Balance is not spendable, giftable, transferable, or convertible back to Points."
* "Payout Balance withdrawal is not available at MVP." / "Not available yet — planned for a later stage." (no date promises)

## 80.3 Accessibility and Inclusion

Gift previews, points tender controls, and Payout Balance cards must meet the accessibility rules in §45 (screen reader labels include PP and EGP amounts; state is not conveyed by color alone; bottom sheets remain scrollable with large text/RTL). Error states for age/KYC must be plain-language and localizable in Arabic and English.

---

# 81. Age, KYC and Restricted States

## 81.1 Age Gate

* Surfaces: sending or receiving a gift/donation, buying Purchased PP (Stage 2), and accruing/withdrawing a Payout Balance.
* Requirement: 18+ (or local age of majority; **19+ in South Korea**), verified where required. Age status comes from the server-side compliance store.
* Not verified: show a clear explanation of why the feature requires age eligibility, the local threshold, and how to verify; disable the action; never initiate payment.
* Verified: proceed normally; do not re-prompt unnecessarily.

## 81.2 KYC States (Stage 2 Withdrawal)

```text
Not started
In progress (document capture / liveness)
Pending review
Verified — Tier 1 (≤ EGP 10,000 withdrawal per month)
Verified — Tier 2 (higher limits per partner/legal)
More information needed
Rejected (reason + appeal/support route)
```

KYC capture uses secure, compliant surfaces; documents are never shown to merchants or other users, and are retained only per `DAT-016` / `PPT-031`. Users see tier limits and monthly usage in plain language.

## 81.3 Blocked and Restricted States

| State | UX |
|---|---|
| Self-gift / self-donation | Generic "This gift can't be sent" — never reveal detection logic |
| Gift/donation velocity cap | Explain the daily/monthly receive limit without disclosing risk thresholds |
| Risk hold / account freeze | "This action is temporarily unavailable while we review your account. Contact support." Show no sensitive signals |
| Destination name mismatch | "The payout account name must match your verified identity." Offer re-entry/verification |
| Processing / partner outage | "We're checking your payout" — do not imply success or failure; no duplicate request |

---

# 82. Promo Window, Expiry and Forfeiture Disclosure Surfaces

## 82.1 Promo Window Disclosure

* Customer-facing reward terms state: "Aura funds base cashback for your first three calendar months with each business, starting from your first qualifying completed purchase at that business (minimum purchase EGP 150). After that, cashback at that business depends on the business enabling it."
* Activity/business/cashback surfaces must not imply a merchant-wide clock or "three active months"; the window does not pause or extend.
* When a pair's window ends, the app does not need a pop-up; the terms and help center remain accurate. Where cashback is no longer offered because the merchant disabled it, show "No cashback at this business right now" rather than "cashback expired".
* Where Aura budget pauses apply, the customer-facing effect is simply that Aura-funded cashback is unavailable on affected transactions; no "extension" is promised.

## 82.2 Promo Expiry Notice

* Sent at least 30 days before expiry, in-app and email/SMS where available.
* Shows affected Promo Points amount, expiry date, and how to reset the inactivity clock (sign in or complete eligible activity).
* If activity resets the clock, retire the notice and show the updated status in Points terms.
* User-facing terms must state: Promo Points expire after 24 consecutive months of inactivity; merchant-funded and purchased points do not expire on a time basis while the account is open and in good standing.

## 82.3 Closure and Forfeiture Disclosures

* Signup and terms disclose: deletion has a 30-day grace period; after effective deletion remaining points are forfeited without refund except where mandatory law requires otherwise; ban/termination forfeits remaining points; Payout Balance is frozen and handled under the licensed partner's rules and applicable law.
* Destructive-action screens follow §76 and §38.3.

## 82.4 Stage-Gated Feature Labels

Help-center and settings entries for Stage 2 features (withdrawal, Purchased PP, virtual card POS) may exist only if labeled "Not available yet" and describing eligibility, age, KYC, holds, fees, and store-pricing rules without promising dates or suggesting they are live. iOS social gifting follows the current platform-availability decision and is not advertised on iOS while deferred.

---

# 82A. Reality Expansion UX — Random, Play, Group Events, Date, Sell/Buy, Hire (Decision #214)

Detailed surface behavior for the January 2, 2027 expansion (Phase 8 §§8.10–8.16). Economics: Phase 3 §16.7. Technical rules: Phase 5.1 §14A. Every surface below must ship its loading, empty, error, permission-denied, offline, and entitlement states per §84.

## 82A.1 Random

- Entry is an explicit **Random** action on the map (never automatic rotation). One tap presents **one** server-selected item card over the preserved map viewport.
- The card shows: kind badge (story / live / event / game / discount / product / job), distance, key facts, one primary action (Open / Join / View), Skip, and close. Skip is bounded and never chains into an autoplay sequence; the tiredness notice/pause (§9 map states, Phase 3 §24.3) interrupts Random exactly like browsing.
- Filters live in Settings (§55 Random Preferences) and a lightweight on-card filter shortcut. **Date never appears** — no preference can enable it.

## 82A.2 Play — Game Mode

- **Map distinction:** regular games use the standard game pin; **sponsored games carry a distinct pin style + "Sponsored" badge** visible before entry (§52 sponsored-content rules extend here). Preview sheets state prize funding (sponsor) vs. no-money regular format before joining.
- **Creation flow:** pick format/area → set finish/checkpoints or zones → review allowance: remaining free creations today, or the exact choice (subscribe / per-game fee) with price shown (UX-021). Joining never shows a paywall for regular or sponsored games.
- **Dedicated game mode:** accepting a game replaces the screen with a game-specific interactive map (unique visual treatment per format): live positions per the format's visibility matrix, finish/checkpoint navigation, elapsed/result state, and persistent safety controls (mute voice, block, report, leave). Leaving asks one confirmation only when it would end the session for others; otherwise it is instant.
- **Voice:** in-game voice consent is explicit at join (mic permission + who can hear/be heard, symmetric or format-defined), with per-participant mute/block visible without leaving game mode. No recording indicator exists because no recording occurs by default.
- **Results:** finish screen shows result, social reward (badge/followers), and sponsor prize status for sponsored games (coupon issued / medal / prize pending fulfillment by sponsor name). Game location detail disappears from the UI at game end.

## 82A.3 Group Events

- Creation: title, place (map pin), time window, optional capacity, description. The hosting-allowance state is shown on the create screen (remaining free hostings this month, or subscribe/per-event price) before publish.
- Discovery: event pins/cards on map and Random with host, place, time, and joined count. Join/leave are free and reversible; capacity-full states are honest.
- During the event, the host's presence follows standing consent (§8 permission states); attendees see only event-scoped information.

## 82A.4 Date — Supervised Meetup Flow

- **Eligibility-first:** the Date entry point checks server-verified 18+ status before showing any creation UI; ineligible users see a respectful explanation and next step (UX-017), never a paywall.
- **Trusted-contact setup:** choose/create a trusted contact → in-app invite → state machine visible to the user (invited/accepted/declined/expired). The meetup screen cannot proceed to confirmation until `accepted`; on decline the user can pick another contact or cancel (any per-use fee auto-refunds).
- **Meetup screen:** who the trusted contact is, sharing status ("Sharing live location with [name] — ends when the meetup ends"), a prominent **Stop sharing** action, and report/block. The trusted contact's in-app view shows name/photo, live position during the window only, meetup time/place, and a safety report action. After the window, both views collapse to "sharing ended" with no retained track.

## 82A.5 Sell / Buy (C2C)

- Listing creation distinguishes **individual seller** listings visually from business storefronts (seller-type label on card/detail). Price, condition, photos, and fulfillment (pickup/delivery) are required fields per Phase 5.1 §14A.
- Buy flow reuses checkout/order states (§§28–32) with the seller-class disclosure: individual-seller terms shown before commitment (no cashback language anywhere on C2C purchases).

## 82A.6 Hire / Get Hired

- **Person tasks:** post screen states the EGP bid, escrow explanation ("held securely until you confirm completion"), commission disclosure, deadline, and place/service area. Apply/accept shows the poster's terms and the worker's net on release. Escrow states (funded/in-progress/submitted/released/disputed) are timeline-visible to both parties.
- **Business jobs** are consumed from the consumer side as normal listings; the per-hire fee is never shown to applicants.

## 82A.7 Entitlement and Limit UX (all features)

- Allowance displays ("2 free game creations left today") appear at the point of action, sourced from server counters — the client never computes them.
- Limit-hit sheet offers exactly: **Subscribe** (what it unlocks, price, period, cancel anytime) or **Pay for this one** (exact fee) or **Not now**. Sponsored-game entry never triggers this sheet. Trial/free expiry never auto-charges (Phase 3 §16.7).

---

# 83. Final UX Architecture

Aura's consumer experience is organized as:

```text
                         AURA
                           │
          ┌────────────────┼────────────────┐
          │                │                │
       DISCOVER          EXPLORE          SOCIAL
          │                │                │
         MAP          Recommendations      Posts
          │                │                │
       ACTIVITY        BUSINESS            CONTENT
          │
       BUSINESS
          │
     CATALOG / SERVICE
          │
       COMMERCE
          │
       CHECKOUT
          │
       PAYMENT
          │
     FULFILLMENT
          │
        REWARD
          │
        RETURN
          │
        USER
          │
   Points / Gifts / Orders /
   Payout Balance / Saves /
   Following / Settings
```

---

# 84. UX Definition of Done

Phase 6 is complete when every MVP consumer journey has:

```text
Screen Definition
+
Navigation Path
+
Primary Action
+
Secondary Actions
+
Loading State
+
Empty State
+
Error State
+
Success State
+
Permission State where applicable
+
Accessibility Requirements
+
Analytics Event Definition
```

The UX must cover at minimum:

* onboarding,
* location,
* discovery,
* activity,
* business,
* catalog,
* purchase,
* booking,
* claim,
* payment,
* redemption,
* cashback / Platform Points,
* points tender at checkout,
* gifts and donations (preview, escrow, decline, conversion),
* reality-expansion journeys (Decision #214): Random one-item flow, both Play classes incl. game mode/voice/GPS consent, Group Event hosting/joining, supervised Date (18+ gate, trusted-contact lifecycle, event-window sharing), C2C Sell/Buy, Hire/Get Hired — each with its §82A states incl. allowance/limit/subscription/per-use-fee states,
* Payout Balance (provisional, hold, available; withdrawal disabled state at MVP),
* expiry and forfeiture disclosures,
* age/KYC eligibility states,
* social,
* notifications,
* profile,
* settings,
* support.

---

# 85. Phase 6 Final Position

Aura's UX is built around one continuous experience:

```text
SEE
  ↓
UNDERSTAND
  ↓
ACT
  ↓
TRANSACT
  ↓
RECEIVE VALUE
  ↓
RETURN
```

The Map is the entry point.

The Activity is the discovery object.

The Business is the destination for deeper evaluation.

Commerce turns discovery into measurable action.

Platform Points, gifting and conversion create an additional reason to return while remaining honest that points are virtual items, conversion is disclosed, and Payout Balance withdrawal is a later stage.

Social and following create persistent relationships.

Subscriptions, advertising, and AI remain commercial layers behind the product rather than becoming distractions from the core consumer experience.

The intended user perception is simple:

> **Aura shows me what is worth doing around me, lets me act on it, and gives me a reason to come back.**

---

**End of Phase 6 — User Experience (UX) — Detailed Specification (Version 2)**
