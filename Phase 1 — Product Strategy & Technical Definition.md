# Aura — Location-Based Entertainment & Commerce Platform

## Phase 1 — Product Strategy & Technical Definition

**Document Type:** Public-Facing Product Strategy
**Status:** Definitive — v2 alignment (PP-Integrated, Virtual Items Policy Edition, December 20, 2026)
**Scope:** Strategic foundation for all subsequent phases

> **Alignment note:** The authoritative economics are in **Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition)**. This edition aligns Phase 1 with that model: Platform Points (PP) are a spend-only virtual item; the monetary referral architecture is retired (non-financial attribution only); cashback funding follows per-user, per-merchant Promo Windows; gifts/donations convert PP to a separate recipient Payout Balance (EGP) at the default 50% all-in commission; Payout withdrawal, Purchased PP, and virtual card POS are Stage 2 only. Where this document conflicts with Phase 3 v2, **Phase 3 prevails**.

> **Product expansion note (January 2, 2027 — Decision #214):** Aura expands additively with Random serendipitous discovery, Play (real-world map games), Group Events, supervised Date, person-to-person Sell/Buy, and Hire/Get Hired, under a **Core Monetization Principle**: every core consumer feature carries a free usage limit, after which the user subscribes for expanded access or pays a one-time per-use fee; businesses follow the same trial → tier-upgrade-or-per-use logic on premium features. This expansion does not cancel any existing layer. Rates and entitlement rules are defined by the Phase 3 / Phase 5.1 update batches (Decision #214); Date and user-vs-user money/PP wagering in games are legal/safety-gated and fail-closed until those gates pass.

---

## 1. Executive Summary

**Aura** is an entertainment-first, map-driven platform where normal people share their daily lives on the map — getting likes and followers — and businesses are discovered as a special, pay-through feature. The core experience is people-sharing on a live map, with commerce as a guided, optional layer.

The core thesis is:

> **Entertain first. Discover nearby lives. Play, meet, trade, and work in real life. Link to commerce when you choose.**

Traditional social platforms answer: "What's trending globally?"

Aura answers:

> **"Who's nearby, what are they sharing right now, and what can I do?"**

Aura places people (normal users) at the center of the map, with Stories-style 24-hour-active posts that carry location. Businesses appear as special pinned entities discoverable through the map — users may link to a business and pay through it, but entertainment is the primary experience.

Aura is positioned as an **Entertainment-First, Map-Driven Social Platform** — not a commerce-only directory, not a social clone, and not an offers application in isolation.

The product is designed around one central loop that starts with entertainment, branches into real-life activity and trade, and optionally leads to commerce (expanded January 2, 2027 — Decision #214):

```
Entertain → Random → Play · Group Event · Date → Sell · Buy · Hire / Get Hired → Reward → Return (to real life)
```

The product is architected so that multiple monetization layers can sit on top of the same marketplace: transaction revenue (Platform One Fee and delivery), merchant subscriptions, advertising and sponsored discovery, AI software, enterprise services, gift/donation conversion commission — only where legally enabled — and, under the Core Monetization Principle, consumer access subscriptions and per-use feature fees. The monetary referral architecture is retired. The authoritative financial specification is defined in Phase 3 (Unified Final, Virtual Items Policy Edition).

---

## 2. Product Definition

### 2.1 The Core Problem

There is a structural disconnect between people wanting to share their lives and nearby audiences wanting to discover them. At the same time, businesses need a way to be found by people who are already engaged in an entertainment-first experience.

**People** today have fragmented ways to share daily moments — they scatter across Instagram, Snapchat, TikTok, Facebook, and messaging apps, with no single map-linked surface that connects "who's near me" to "what they're sharing right now." Meanwhile, businesses cannot reliably answer: *"Which nearby people am I connected to, and how do I offer them something pay-through when the moment is right?"*

**Users** also have fragmented discovery behavior. They can search maps, social media, search engines, recommendation sites, and messaging channels, but no single surface consistently answers: *"What is worth doing right now, near me?"* — especially when the primary experience should be entertainment, not commerce.

Existing map products are highly useful for static information — location, opening hours, reviews, directions, contact information. They are significantly less focused on what people are sharing live, what is changing today through personal stories, and whether an interaction can move into a guided commerce moment.

Aura adds a **live social + commerce layer** to local discovery, with entertainment as the primary surface.

### 2.2 The Product

Aura consists of connected product capabilities:

- **Entertainment Layer** — The primary surface: a live map where normal people post Stories-style content (24h active, location-tagged). People gain likes and followers. This is the default experience for all users.
- **Random Layer** — Bounded serendipity: instead of scrolling, the user invokes Random and the server presents **one** nearby item matched to the user's personalization preferences and filters (another person's story/live, a group event, a game, a restaurant discount, an individual-seller product, or a task/job offer). One item at a time, user-filterable, never an infinite feed (Decision #214).
- **Play Layer** — Real-world, map-based games: physical competitive experiences anchored to live locations (e.g. GPS races to a creator-set finish line, checkpoint runs, Hide-and-Seek with asymmetric visibility), played in a dedicated interactive game-mode screen with in-game voice. Two classes only: **regular** user-created games (creator pays/swings on the creation limit; participation always free; no money challenges by normal users) and **sponsored** games created only by a business, organization, or the platform with sponsor-funded prizes (always free to enter, visually distinct). User-vs-user money/PP wagering is Stage-2-gated pending legal review.
- **Events & Meetups Layer** — Person-hosted **Group Events** (a real-life gathering at a café, park, compound, or other place, discoverable and joinable on the map) and supervised **Date** meetups. Date is paid (free monthly allowance, then subscription/per-use), 18+ hard-gated, and requires a trusted contact who accepts supervision and sees live location only during the event window. Date is never served by Random.
- **Marketplace (C2C) Layer** — **Sell:** a normal user offers an owned item (phone, laptop, car, etc.) for sale under the individual-seller model. **Buy:** purchase from merchants (the existing commerce flow) or from individual sellers.
- **Work Layer** — **Hire / Get Hired:** a normal user posts a task with a bid amount (EGP, escrowed); a business posts jobs and pays a fixed fee per successfully hired applicant, configured in the business console.
- **Commerce Layer** — A special, pay-through feature: businesses are discoverable as pinned entities on the map. Users may link to a business and complete a transaction, but this is an optional layer added on top of the entertainment experience.
- **Business Layer** — A digital storefront where a merchant presents identity, products, services, activities, packages, booking options, social content, and AI capabilities where enabled. This layer is accessed when a user chooses to link from the map to a business.
- **Social Layer** — A user-controlled social presence where normal users can publish posts, follow others, gain likes/followers, and engage with people on the map. Distinct from the business-controlled Social Layer.
- **Commerce Layer** (expanded) — The system through which users can purchase, reserve, book, claim eligible activities, redeem, and receive transaction confirmation — but only when the user navigates there from the map to a business.
- **Reward Layer** — A platform-wide cashback engine issuing Platform Points (PP), a spend-only virtual item. PP has internal classes (Promo, Funded, Purchased) but one spendable balance; cashback funding follows per-user, per-merchant Promo Windows and optional merchant-funded cashback. Gifts/donations may convert PP to a separate recipient Payout Balance only where live. Governed by Aura's central financial rules rather than individually configured by merchants.
- **Marketing Layer** — Merchant-funded promotional campaigns, targeted push, banner advertising, sponsored discovery, and future campaign products.
- **Intelligence Layer** — Transaction analytics, campaign analytics, activity performance, customer behavior insights, and merchant performance data.
- **AI Layer** — Merchant-facing AI capabilities delivered as progressive software products. The initial AI surface focuses on answering business questions, product/service recommendations, hours, location, contact, and merchant-defined information. Advanced capabilities such as bookings, order support, lead qualification, and automated follow-up are commercial add-ons, not MVP assumptions.
- **Entertainment Analytics** — Likes, follows, views, shares, and engagement metrics for people's map posts — tracked separately from commerce analytics.

### 2.3 Product Positioning

> **Aura is the entertainment-first, map-driven social platform where people share daily lives and businesses are a special pay-through feature.**

Aura is not a traditional directory, a discount-only marketplace, a social-media clone, a cashback wallet, an advertising network, or an AI-only product. Those are individual capabilities within a larger system. The distinguishing feature: entertainment is the default; commerce is the guided, opt-in layer.

### 2.4 Core Product Thesis

The platform creates value by connecting:

```
People (Supply of daily stories) + Nearby Audience (Demand for entertainment) + Commercial Intent (opt-in pay-through) + Transaction Infrastructure + Measurable Outcomes
```

The product becomes stronger as more people publish meaningful 24h-active stories and more users engage with them — and as businesses become discoverable through the entertainment layer when the user chooses.

---

## 3. Core Product Loop

```text
Entertain → Random → Play · Group Event · Date → Sell · Buy · Hire / Get Hired → Reward → Return (to real life)
```

**Entertain** — The user opens Aura and immediately sees people's live Stories-style posts on the map (24h active, location-tagged). The primary surface: the map with people circles. This is the default experience for all users. Entertainment is deliberately **no-scrolling**: browse by moving the map and tapping people, not by consuming an endless feed.

**Random** — When the user wants serendipity instead of browsing, Random presents exactly **one** nearby item chosen server-side from the user's preferences and filters (person story/live, group event, game, restaurant discount, individual-seller product, task/job offer). The user may open it, skip it (bounded), or stop — there is no autoplay chain, and the tiredness pause still applies. Date is never offered through Random.

**Play** — Real-world map games in a dedicated game-mode screen: live GPS within the game session only, in-game voice, and a visual appearance tailored to the game type. Regular games are user-created (limit counts *creations* — 2/day free, then subscription or a per-game creation fee; joining is always free). Sponsored games are created only by a business, organization, or the platform, are always free to enter, never count toward limits, are visually distinct on the map, and carry sponsor-funded prizes (coupons, medals, money/physical prizes from certified organizers). Normal users cannot create sponsored games or money challenges.

**Group Event / Date** — A person hosts a real-life gathering at a place and time so nearby people can find and join them (café, park, compound). Group hosting is free for 2 events/month, then subscription or a per-event fee; joining is free. Date is the paid, supervised variant: 18+ only, a trusted contact (parent, sibling, friend, relative, or anyone the user trusts) must accept the supervision invite inside the app and sees the user's live location only during the event window; free 2/month, then subscription or a per-meetup fee.

**Link** — The user taps a business or offer pinned on the map. This is the opt-in bridge from entertainment to commerce. The user may choose to link and pay through, or continue browsing entertainment content.

**Sell / Buy** — Sell: a normal user lists an owned item (phone, laptop, car, etc.) under the individual-seller model. Buy: the user purchases from a merchant (the Link commerce flow) or from an individual seller.

**Hire / Get Hired** — A normal user hires for any task with a bid amount (EGP escrow); a business hires for roles (waiter, customer support, receptionist, etc.) and pays a fixed fee per successfully hired applicant set in the business console.

**Transact** — The user completes a supported transaction through Aura's commerce flow (only after choosing to link from entertainment to a business). The system records order, payment, transaction, PP cashback allocation, Promo Window state, and analytics.

**Reward** — After a transaction becomes eligible, cashback may be credited as Platform Points (PP) on the eligible card-funded share, with the funding source determined by the pair's Promo Window and merchant configuration. Rewards also include live gifts/donations where live, sponsored-game prizes, and non-financial follower-unlock milestones. Monetary referral rewards are retired. Where gifts/donations are live, PP may convert one-way to the recipient's separate Payout Balance (EGP); PP itself is never withdrawable. Reward economics are governed centrally by Aura and are not arbitrary merchant-defined values.

**Return** — The user returns because Aura continuously combines new nearby entertainment content (people's stories), serendipitous Random finds, games and real-life gatherings, useful discovery, commercial convenience when chosen, social content, saved businesses, and rewards — Aura is designed to move people into productive offline activity, not to maximize screen time.

---

## 4. Product Surfaces

Aura is organized around five primary consumer surfaces.

| Surface | Purpose |
|---|---|
| **Map (primary) — People Circles + Content** | "Who's near me and what are they sharing?" — the default entertainment surface: people's Stories-style 24h-active posts on the map, with circle UI, zoom filtering, and medium view. |
| **Business — The Storefront** (opt-in) | "What does this business offer?" — identity, location, category, hours, activities, products, services, packages, booking, social content, AI assistant. Accessed when the user chooses to link from a people circle to a business on the map. |
| **Social — People Social Presence** | "What are people sharing right now?" — normal users' map posts, likes, follows, circle interactions, and medium-view content. The primary social surface is people-to-people, not business-to-audience. |
| **Explore — Universal Discovery** | "What's worth knowing beyond my immediate map?" — trending people stories, recommended businesses (when chosen), category discovery across both entertainment and commerce layers. |
| **Random — Serendipity** | "Surprise me with one nearby thing worth doing" — one server-selected item per invocation from the user's preferences/filters (story/live, group event, game, discount, C2C product, task/job). Bounded, filterable, never a feed; Date is never served here. |
| **Play — Map Games** | "Play something real near me" — dedicated game-mode map screen with live GPS + voice. Regular user-created games vs. visually distinct sponsored games (business/org/platform-created, sponsor-funded prizes). |
| **Events & Meetups** | "Gather in real life" — person-hosted Group Events at a place/time, and supervised Date meetups (18+, trusted-contact live location during the event only). |
| **Marketplace & Work** | "Sell mine, buy theirs, hire or get hired" — individual-seller listings, merchant buying, user tasks with EGP bids, business job posts. |
| **User — Personal Layer** | "What have I saved, bought, earned, or followed?" — profile, PP rewards, transactions, saved activities, followed businesses, followed people, Payout Balance (Stage 2), notifications, preferences, settings. |

---

## 5. User Experience Strategy

### 5.1 Mental Model

> **Open Aura and see what's around you right now — people first, commerce second.**

### 5.2 First Launch

The first-run experience establishes the product proposition:

```
What's happening around you?
[ Get Started ]
```

Location permission is explained as a user benefit. The user may choose current location or a manually selected location. Location permission is never the only discovery method.

### 5.3 Home = The Map (Entertainment-First)

The map is the default consumer home surface. People's Stories-style posts appear as the primary entertainment content. Businesses are not represented only as static locations; they appear as discoverable pinned entities when the user chooses to link from the entertainment layer.

**Pin States (MVP):** Normal, Active, Limited.

A future sponsored state may exist independently of organic activity state. The concept of a permanent "High-Performance Pin" is not part of the MVP definition.

### 5.4 Circle UX (People on the Map)

Each visible person on the map is shown as a **circle**:

- **Face:** profile picture (if set) or an emoji/letter avatar.
- **Border:** split by the number of available active posts (story items) on the profile — the border shows the "available posts" count in segments, like a Stories ring.
- **Overflow rule:** if the post count exceeds what the circle can fit, the border becomes a **dots border**.

Constants to pin (draft, defaults):
- `MAX_BORDER_SEGMENTS`: ~3
- `DOTS_THRESHOLD`: > 3

Tapping a person circle opens a **medium view above the circle** (story window):

- Content plays Instagram-Stories style: tap **left / tap right** to skip.
- A person profile circle + name appear; tapping the profile opens the person's **personal profile**.
- **Prev/Next arrows at both sides of the person circle** (below the content view) — allow fast-forwarding to the previous/next person.

### 5.5 Activity Urgency

Aura communicates urgency through actual commercial signals: participation remaining, claim availability, activity expiration, current activity status. Decorative countdown clocks are not part of the default activity card. A countdown may be used where the business has an actual time-bound activity and the product experience supports it.

### 5.5 Activity Card

When the user taps an activity, a contextual bottom-sheet provides enough information to make a decision:

> **Pizza House** — ★★★★☆ 4.7 · 1.2 km
> **40% OFF Large Pizza**
> 18 claims remaining
> [View Business] [Claim Offer]

The exact presentation belongs to Phase 6 — User Experience.

### 5.6 Business Page

The business page follows a standard information architecture while allowing controlled customization.

- **Core Information:** name, category, rating, location, contact, hours.
- **Core Commerce:** current activities, products, services, packages, booking/reservation.
- **Social:** merchant posts, follow, comments.
- **AI:** assistant where the merchant has an eligible entitlement.
- **Future Modules:** loyalty tools, advanced events, campaigns, advanced analytics, advanced personalization.

### 5.7 People Social Page

Normal users can publish Stories-style posts (24h active, location-tagged) to the map. Followers gain likes and follows. The page shows a person's active posts, follower count, and follow button. This surface is distinct from the business-controlled Social Page.

### 5.8 Purchase Journey

```
Entertain → Discover → Link → Activity / Business → Select Product / Service / Offer → Checkout → Payment → Payment Provider Confirmation → Order Completed → Reward Calculation → Redemption / Fulfillment
```

The frontend never determines that a payment succeeded. Payment confirmation comes from the verified payment-provider event. The user may choose to skip from entertainment directly back to the map at any point.

---

## 6. Business Experience

### 6.1 Business Problem

Local businesses need to acquire nearby customers, fill capacity, move inventory, create repeat business, promote new products, and understand marketing performance. Existing channels make it difficult to connect a specific offer to a specific location, audience, and transaction. Aura is designed around that connection.

### 6.2 Business Proposition

> **Turn nearby demand into measurable business.**

Aura provides merchants with five commercial capabilities: **Discoverability, Conversion, Retention, Promotion, Measurement.**

AI and automation become an additional software layer rather than a requirement for basic marketplace participation.

### 6.3 Business Lifecycle

```
JOIN → BUILD → ACTIVATE → DISCOVER → CONVERT → RETAIN → OPTIMIZE
```

- **JOIN** — Create and verify the business.
- **BUILD** — Storefront, catalog, products, services, business information.
- **ACTIVATE** — Publish at least one meaningful commercial activity.
- **DISCOVER** — Activity becomes discoverable through map, search, Explore, social.
- **CONVERT** — Users act and transact.
- **RETAIN** — Rewards, follow relationships, social content, campaigns, AI, customer insights.
- **OPTIMIZE** — Analytics drive improvement of activities, campaigns, conversion, retention, performance.

### 6.4 Business Flywheel

```
More Businesses → More Activities → More Discovery → More Users → More Transactions → More Merchant Value → More Merchant Retention → More Businesses
```

Monetization layers sit on top of this flywheel.

---

## 7. Marketplace Strategy

### 7.1 Cold Start

The largest early marketplace risk is insufficient local density. An empty map destroys the discovery proposition.

> **Density before geography.**

### 7.2 First Marketplace Unit

Illustrative initial validation target:

```
50 active businesses
500 active users
100+ active activities
Real completed transactions
```

These are validation targets, not permanent product limits.

### 7.3 Supply Acquisition

Initial merchant acquisition is **founder-led, concierge onboarding**. Aura helps merchants verify their business, build their storefront, create activities, configure products/services, understand the commercial model, and receive initial analytics.

### 7.4 Demand Acquisition

Initial user acquisition is business-assisted. Businesses promote Aura through existing channels: Instagram, WhatsApp, in-store communication, existing customers, direct community channels. The goal is to leverage existing trust rather than depend on broad consumer advertising.

### 7.5 Market Expansion

```
Pilot District → Proven Local Market → Adjacent District → City Cluster → Broader City → Additional Market
```

Detailed launch and expansion plans belong to Phase 4.1 — Go-to-Market Strategy.

---

## 8. Commercial Product Implications

Aura's financial model is defined in Phase 3 and Phase 3.1. Phase 1 defines the product implications only.

### 8.1 User Economics

Users are free to join and use the core consumer product. The user is not charged a general Aura membership fee to join or browse. Under the **Core Monetization Principle** (Decision #214), specific core features carry free usage limits (e.g. creating map games, hosting group events); past a limit, a user either subscribes to the platform for expanded/unlimited feature access or pays a one-time per-use fee for that feature. Exact limits and amounts are Phase 3 parameters. Sponsored games are always free to enter and never count toward limits.

### 8.2 Merchant Economics

Merchants are the primary commercial customer. Aura may earn from transaction (POF and delivery), subscription, promotion, advertising, AI, enterprise, sponsored-game and job-posting fees (Decision #214, defined in Phase 3), and — where legally enabled — gift/donation conversion commission. Merchant-funded cashback and MUCM are merchant costs, not Aura revenue; the PP Reserve Deposit is their backing allocation, not a second charge.

### 8.3 User Rewards, PP, and Social Conversion

Users earn cashback as **Platform Points (PP)**, a spend-only virtual item under Phase 3 §2.7. PP is not cash, e-money, a security, property, or a claim on an external balance, and it cannot be withdrawn directly. Aura maintains internal classes (`PROMO_PP`, `FUNDED_PP`, `PURCHASED_PP`) while users see one spendable PP balance; spend order is Promo → Funded → Purchased. Promo PP expires after 24 consecutive months of account inactivity with prior notice; Funded and Purchased PP have no time-based expiry while the account is open and in good standing. A finalized gift or donation converts PP one-way to the recipient's separate **Payout Balance (EGP)** at the default **50% all-in** conversion commission; the recipient never receives PP, and Payout Balance withdrawal is Stage 2 only. There is no monetary referral program; invite/share attribution is analytics-only.

### 8.4 Economic Guardrail

Platform-funded incentives per transaction must respect the Phase 3 contribution guardrail. Aura will not introduce a reward feature that can silently turn a healthy transaction into an economically negative one. Total platform-funded incentives per transaction are capped at **50% of Platform One Fee (POF)**.

---

## 9. Reward Architecture (Product Level)

Cashback is a marketplace reward mechanism, not Aura's standalone business model. The authoritative formula is defined in Phase 3.

**Product-level principles:**

- Users see cashback as a **PP amount** with its EGP-equivalent display value, not Aura's internal calculation percentage. The single spendable balance hides internal class allocation.
- Merchants receive the full financial breakdown of their own charges and aggregate Promo Window counts, but never a customer's PP class, funding source, Payout Balance, holds, or KYC details.
- Cashback is earned only on the card-funded share of eligible purchases at verified business merchants (MNS ≥ EGP 150), never on PP-funded portions or individually listed items.
- Aura funds base cashback as Promo PP inside each verified `(user_id, merchant_id)` pair's three-calendar-month Promo Window, subject to per-merchant and platform budgets. After the window, cashback is disabled by default unless the merchant explicitly enables and funds it; MUCM is optional and merchant-funded.
- PP is spendable at merchants and is not directly withdrawable. A finalized gift/donation may convert PP to a separate recipient Payout Balance (EGP) at the default 50% all-in commission; recipient withdrawal is Stage 2 only.
- Promo PP expires after 24 consecutive months of account inactivity with at least 30 days' notice. Funded and Purchased PP do not expire on a time basis while the account is open and in good standing. Deletion, ban, or termination forfeits remaining PP without refund except where mandatory law requires otherwise.
- There is no user-facing monthly cashback cap and no cap/program-limit forfeiture of credited PP. Tiered per-transaction CEM caps and a per-user anti-fraud risk ceiling limit future generation only.
- Cashback is governed by Aura's central financial rules. Merchants may configure only MUCM, post-window cashback enablement, cover mode, and an optional monthly cap, prospectively.
- Rewards beyond cashback/gifts are: **sponsored-game prizes** (sponsor-funded money, coupons, medals, or physical prizes — never a user-vs-user wager), and **non-financial follower-unlock milestones** (badges and feature eligibility earned from verified followers). Followers are never bought or sold.
- Aura's product intent is productive real-life activity: games played, events attended, items traded, and tasks completed offline are first-class outcomes, weighted above raw screen time.

---

## 10. Referral and Non-Financial Attribution (Product Level)

**The monetary referral architecture is permanently retired.** There is no referral commission at any rate or tier, no merchant referral match (MRM), no platform match subsidy (PMS), no referrer subscription, no referral ledger, no referral reward window, and no performance/crew bonus calculated from referral activity.

**Product-level principles:**

- A referral or invite code may exist **only as non-financial acquisition attribution** for marketing analytics (first-touch/source measurement).
- Attribution may record how a user heard about Aura, but it creates no transaction-level liability, credit, commission, reward, or financial-ledger entry.
- Attribution lives in the analytics domain, not the financial ledger, and cannot be converted to monetary value.
- No referral metrics exist in product, GTM, or validation reporting.

Where any legacy document refers to referral rewards, tiers, matching, subsidies, or referrer subscriptions, that language is historical and superseded by Phase 3 v2 and Phase 4 v2 (H1–H11, no referral hypothesis).

---

## 11. Activities

Activities are the central product object. An activity represents something a business wants people to notice and potentially act upon — and also represents a person's 24h-active Story post on the map.

**Supported categories:** Offer, Event, Product, Service, Booking opportunity, **People (Story) — 24h-active person post**, other supported commercial opportunity.

### 11.1 Activity Identity

Each activity contains: Activity ID, Business ID (for business activities), Person ID (for people stories), Type, Title, Description, Media, Status.

### 11.2 Activity Commercial Rules

Activities can contain price, discount, claim limit, eligibility, start date, expiry, and fulfillment or booking constraints. The merchant does **not** define Aura's platform fee or cashback rate. Those are platform-wide financial rules. People stories (People category) are not commercially gated — they are entertainment content with a 24h active window.

### 11.3 Activity Eligibility

Merchants may configure commercially relevant eligibility such as first-time customers, all users, minimum spend, and category-specific restrictions. Eligibility cannot discriminate using prohibited protected characteristics. People stories are eligible for all users by default (24h active window).

### 11.4 Activity Lifecycle

```
DRAFT → PUBLISHED → ACTIVE → EXPIRED
```

or:

```
PUBLISHED / ACTIVE → SUSPENDED
```

Suspended activities require authorized reactivation. People stories auto-expire after 24h; they cannot be manually suspended before expiry.

### 11.5 Activity Claim Limits

Merchants may define a maximum claim count. When the maximum is reached, the activity moves to EXPIRED / CLOSED according to the activity type. People stories (People category) have no claim limits — they are entertainment content viewable once per session.

### 11.6 Activity Analytics

Where applicable, each activity tracks impressions, views, taps, saves, shares, claims, purchases, revenue, refunds, conversion, and retention outcomes. People stories track: views, taps forward/backward, likes, follows, and engagement duration (configurable 30–60 s window).

---

## 12. Commerce Model

Aura supports several commerce patterns: **Purchase, Booking, Reservation, Claim.** The underlying financial and fulfillment behavior depends on the activity type.

### 12.1 Order Model

```
CREATED → PAYMENT_PENDING → PAID → COMPLETED → SETTLED
```

Alternative states:

```
PAYMENT_PENDING → FAILED
PAID → REFUNDED
COMPLETED → CHARGEBACK
SETTLED → ADJUSTED
```

### 12.2 Transaction Model

```
PENDING → PAID → COMPLETED → SETTLED
```

Alternative states:

```
PENDING → FAILED
PAID → REVERSED
COMPLETED → REFUNDED
SETTLED → CHARGEBACK
```

---

## 13. Payment Architecture

Aura uses an external payment provider rather than assuming that Aura itself operates a regulated payment service.

### 13.1 Initial Provider Direction

The initial Egypt-market integration target is **Paymob**. The implementation maintains an abstraction layer so the payment provider can be changed later.

### 13.2 Payment Flow

```
User → Aura Checkout → Aura Backend → Payment Provider → Secure Payment → Provider Webhook → Webhook Verification → Transaction Creation → Financial Calculation → Ledger Entries
```

### 13.3 Payment Source of Truth

The frontend is never the source of truth for payment completion. The source of truth is a **verified payment-provider event.**

### 13.4 Gateway Fees

Gateway fees are provider-dependent, recorded using actual provider charges, passed through at cost, and not marked up by Aura. The production system does not hard-code historical indicative percentages into the financial engine.

### 13.5 Settlement

Target settlement is **T+2** where supported. Actual settlement timing depends on provider schedule, fraud review, disputes, payment method, and regulatory constraints. Aura records provider settlement rather than independently guaranteeing it.

### 13.6 Payment Custody

Aura does not assume custody of merchant funds unless an appropriately authorized legal and payment structure exists. Merchant settlement is handled through the contracted payment infrastructure.

---

## 14. Financial Architecture

Aura uses **six logical financial ledgers** (Phase 3 §20).

| Ledger | Tracks |
|---|---|
| **User Reward Ledger** | Cashback economic events, cashback spending, clawbacks, expiry, forfeiture; PP entries mirror to the PP Ledger. |
| **Merchant Ledger** | Sales, POF, VAT, gateway charges, merchant-funded cashback (base/MUCM/cover), refunds, chargebacks, settlements. |
| **Platform Ledger** | POF revenue, Aura-funded Promo expense, delivery revenue, subscription/advertising/AI/enterprise revenue, gift/donation conversion commission, pass-through recharges, reserves, and adjustments. |
| **Tax Ledger** | VAT, tax adjustments, reporting periods, tax liabilities. |
| **PP Ledger** | Authoritative store of PP balances, classes (`PROMO_PP`/`FUNDED_PP`/`PURCHASED_PP`), lots, PP Redemption Reserve, PP Escrow, and (Stage 2) PP Issuer Mirror. |
| **Payout Balance Ledger** | Separate EGP converted entitlements, origin lots, holds, withdrawal state, and partner mirror. Purchased PP principal and Payout Balance principal are customer funds, never Aura revenue. |

The Platform Ledger includes a **Payment Clearing sub-ledger** for provider/store settlement, chargebacks, issuer funding, and reconciliation. There is **no Referral Ledger**; referral attribution is analytics-only.

### 14.1 Ledger Principles

All financial ledger entries are **append-only, immutable, attributable to a source transaction, and reversible through compensating entries.** No financial record is silently overwritten.

---

## 15. Discovery Architecture

### 15.1 Map

The map is the primary discovery interface. The system must support geospatial queries, radius-based discovery, and filtering by category, activity, price, and distance.

### 15.2 Default Radius

Initial product behavior: **5 km default.** Users can expand the geographic area.

### 15.3 Search

Search supports businesses, activities, products, and services. Initial ranking factors include textual relevance, proximity, and freshness.

### 15.4 Explore

Explore surfaces trending activities, recommended activities, category discovery, and nearby opportunities. Ranking combines product-approved discovery signals.

### 15.5 Organic and Sponsored Discovery

Organic discovery and paid sponsored placement are separate concepts. Paid merchants may purchase sponsored map visibility, sponsored Explore placements, and sponsored search-adjacent placement. Sponsorship is visibly labeled. Payment does not silently modify organic ranking. **Sponsored games** (Decision #214) are a distinct sponsored surface: created only by a business, organization, or the platform, always free to enter, bearing sponsor-funded prizes, and visually distinct on the map from regular user-created games; they never borrow organic ranking.

---

## 16. Engagement Architecture

Aura supports Save, Follow, Share, Like, and Comment. Engagement strengthens discovery, retention, and merchant relationships. It is not required to become a separate monetization mechanism.

- **Saves** — Adds an activity to the user's saved collection.
- **Follows** — Adds a business's content to the user's personalized social experience.
- **Shares** — Uses a tracked deep link or tracked destination.
- **Comments** — Public and moderated.
- **Engagement Analytics** — Saves, follows, shares, likes, comments, and related events.

---

## 17. Social Architecture

Businesses may publish posts containing text, images, product references, activity references, and commerce CTAs. Supported CTAs: **Buy, Claim Offer, Book Now, Learn More.** The Social surface is explicitly connected to the Commerce surface.

---

## 18. AI Product Architecture

AI is a future product layer, not a prerequisite for the basic marketplace.

### 18.1 AI Core

Initial AI capabilities: answer business questions, explain products and services, provide hours, provide location/contact, recommend merchant offerings.

### 18.2 AI Data Scope

AI may use business profile, business catalog, activities, and approved merchant-provided content. It may not access another merchant's data.

### 18.3 AI Language Support

Initial target languages: **Arabic and English.** The merchant may select a preferred default.

### 18.4 Advanced AI

Advanced features may include booking, order assistance, lead qualification, support workflows, human escalation, and automated follow-up. These are monetizable software capabilities defined in Phase 3.1 and governed by Phase 5.

### 18.5 AI Usage Economics

AI usage must be metered. The platform must prevent unlimited fixed-price AI usage from creating uncontrolled variable cost.

---

## 19. Merchant Analytics

The merchant analytics foundation measures:

- **Discovery** — impressions, views, map exposure, search exposure.
- **Engagement** — saves, follows, shares, comments.
- **Commerce** — claims, purchases, bookings, revenue, refunds.
- **Performance** — activity conversion, repeat behavior, campaign performance.
- **AI** — sessions, escalation, usage, customer interaction outcomes where enabled.

---

## 20. Commercial Architecture

Phase 1 establishes the product surfaces that create future revenue. Authoritative monetization structure is defined in Phase 3.1.

| Product Capability | Commercial Role |
|---|---|
| Transaction | POF revenue; delivery platform fee (11% of delivery fee, separate from POF) |
| Merchant software | Subscription revenue (entitlements only; never changes POF/cashback) |
| Social payments | Gift/donation conversion commission (default 50% all-in; only where legally enabled) |
| Promotions | Merchant-funded campaign revenue |
| Sponsored discovery | Advertising revenue |
| AI | Software revenue |
| Enterprise | Contract revenue |

---

## 21. MVP Definition

The MVP exists to prove:

> **A user can discover a relevant local activity, understand its value, act on it, complete a measurable transaction, receive the correct reward, and create measurable value for the business.**

### 21.1 MVP — In

**Consumer:** Account creation, authentication, age gate where required, location, manual location, map, business discovery, activity discovery, activity details, search, filters, business pages, products/services, basic social feed, save, follow, share, checkout (card and/or PP), payment, order status, redemption/fulfillment, PP cashback (Promo/Funded), PP spend, PP ledger/history, non-financial attribution analytics, transaction history, notifications. Gifts/donations and a non-withdrawable Payout Balance may be enabled only if legal confirms MVP accrual is permissible; Payout withdrawal is not MVP. Per Decision #214, Random discovery, Group Events, and person-to-person Sell/Buy join the MVP band **only** through their Phase 3 / Phase 5.1 rule batches; Play (non-wagering) follows the events infrastructure; Date and any game wagering remain legal/safety-gated out of MVP until their gates pass.

**Merchant:** Merchant onboarding, verification, business profile, location, staff membership, product/service catalog, activity creation, publishing, management, basic analytics, transaction history, financial statements, cashback configuration (default off after window), MUCM (0/50/75/100%), cover mode, cost simulator, Promo Window dashboard, statement reconciliation.

**Backend:** Auth, RLS, PostGIS, commerce, payment integration, webhooks, financial calculations, six logical ledgers (User Reward, Merchant, Platform + Payment Clearing, Tax, PP, Payout Balance), PP calculation and class/lot handling, Promo Window state, cashback funding lifecycle, refund/reversal handling, basic fraud controls, analytics event pipeline. No referral calculation.

### 21.2 MVP — Out

Advanced AI, advanced merchant automation, streaks, missions, advanced ad marketplace, sponsored discovery, advanced business scoring, advanced user scoring, enterprise, advanced benchmark products, multi-currency, direct PP cash withdrawal, virtual card POS, Purchased PP, Payout Balance withdrawal, iOS social monetization where deferred, advanced loyalty mechanics, advanced dynamic page builder, complex multi-location operations, user-vs-user money/PP game wagering, and Date meetups before its 18+/trusted-contact safety gate is legally signed off.

The product architecture allows these to be added later without forcing them into the initial implementation. Purchased PP, virtual card POS, and Payout Balance withdrawal are Stage 2 and licensing-gated; social conversion at MVP may accrue a non-withdrawable Payout Balance only if legal confirms it is permissible, otherwise it defers to Stage 2.

---

## 22. Technical Definition

Detailed technology selection and architecture are deferred to Phase 7.x. Phase 1 defines the direction.

### 22.1 Architecture

Aura is initially designed as a **modular monolith** with clear domain boundaries. Core principle:

> **One authoritative transactional system with clear domain boundaries.**

### 22.2 Initial Technology Direction

| Layer | Direction |
|---|---|
| Mobile | Flutter + Dart |
| Backend | Supabase |
| Database | PostgreSQL |
| Geospatial | PostGIS |
| Authentication | Supabase Auth |
| Authorization | PostgreSQL RLS + application rules |
| Map | MapLibre / Flutter MapLibre integration |
| Payments | Paymob with provider abstraction |
| Storage | Supabase Storage |
| Server logic | Supabase Edge Functions + background job queue for async reconciliation, webhook retries, and settlement processing |
| Analytics | Event-driven application analytics |
| Push | FCM / APNs |
| Financial arithmetic | Integer piasters + deterministic decimal logic |

This is a technical direction, not the final Phase 7 lock.

### 22.3 Domain Boundaries

```
Identity
Businesses
Locations
Activities
Catalog
Discovery
Commerce
Payments
Rewards
Attribution (analytics only)
Social
Games (Play)
Events & Meetups (incl. supervised Date)
Marketplace (C2C Sell/Buy)
Jobs & Tasks (Hire / Get Hired)
Entitlements (consumer access: subscriptions, per-use fees, free limits)
Notifications
Analytics
Advertising
Subscriptions
AI
Risk
Tax / Finance
Compliance & Privacy
```

Not all domains are implemented in MVP. The domain structure exists to prevent tight coupling.

### 22.4 Domain Responsibilities

- **Identity** — Users, merchant accounts, staff, roles, authentication, verification.
- **Businesses** — Business profile, category, location, hours, verification, staff membership.
- **Activities** — Creation, publishing, eligibility, lifecycle, participation limits, discoverability.
- **Catalog** — Products, services, prices, packages, availability.
- **Discovery** — Geospatial search, map results, Explore, ranking, filtering, organic vs sponsored separation, bounded Random selection.
- **Games (Play)** — Regular user-created and sponsored (business/org/platform) real-world map games, game-session GPS/voice, creator limits, sponsor-funded prizes. No normal-user money challenges; wagering Stage-2-gated.
- **Events & Meetups** — Person-hosted group gatherings and supervised Date meetups (18+, trusted-contact event-window location).
- **Marketplace (C2C)** — Individual-seller listings and person-to-person buying under the individual-seller economics.
- **Jobs & Tasks** — User tasks with EGP bids in escrow; business job posts with a per-successful-hire fee set in the console.
- **Entitlements** — Free-limit counters, consumer access subscriptions, per-use fees, business premium-feature trials/upgrades. Server-enforced; never client-reported.
- **Commerce** — Carts, orders, transactions, redemption, refund, fulfillment.
- **Payments** — Payment initiation, provider integration, webhook verification, idempotency, reconciliation.
- **Rewards** — PP cashback, PP classes/lots, Promo Window funding, PP spending, gift/donation conversion, Payout Balance (Stage 2), expiry/forfeiture, clawbacks.
- **Attribution** — Non-financial acquisition/source attribution for analytics only. No referral identity, commission, tier, reward, match, subsidy, or financial-ledger entry.
- **Subscriptions** — Merchant plans, AI plans, consumer access subscriptions, entitlements, billing periods. No referrer plans. Consumer subscriptions buy usage access only; they never change POF, cashback, MUCM, PP class, or a Promo Window.
- **Advertising** — Campaigns, budgets, targeting, delivery, reporting, sponsored placement.
- **AI** — Merchant configuration, AI entitlements, usage metering, conversation sessions, AI data boundaries.
- **Risk** — Identity abuse, payment anomalies, multi-account/device farms, gift/donation rings, self-dealing, Promo Window abuse, campaign abuse, PP/cashback farming, chargeback abuse, account suspension.
- **Finance** — Ledger entries, reconciliation, financial reporting, tax references, revenue attribution.
- **Compliance & Privacy** — Consent management, data subject requests, PDPL alignment, audit obligations.

---

## 23. Technical Financial Principles

- **Integer Piaster Storage** — All stored financial amounts use 1 EGP = 100 piasters. Monetary calculations must not rely on binary floating-point arithmetic.
- **Append-Only Financial Events** — Financial events cannot be silently overwritten. Corrections create new reversing or adjusting entries.
- **Idempotency** — Payment webhooks and financial events must be idempotent. A duplicated external event must never create duplicate transactions, PP cashback, Payout Balance credits, or revenue.
- **Refunds** — Refunds reverse or adjust the corresponding economic components against their original source and lot: POF, VAT, cashback (Promo or Funded class), merchant-funded cashback/MUCM, delivery revenue, and gift/donation conversion (restoring exact original PP lots on decline/timeout).
- **Economic Guardrail** — Platform-funded incentives must respect the Phase 3 transaction contribution guardrail. The platform will not introduce a reward feature that can silently turn a healthy transaction into an economically negative one.

---

## 24. Notifications

**Transactional:** payment confirmation, order status, PP cashback, PP spend, gift/donation status, Payout Balance conversion, Promo PP expiry notice (≥30 days), fulfillment, activity expiry.

**Promotional:** merchant campaigns, activity promotions, paid push, relevant discovery alerts.

Promotional communication remains subject to the applicable consent, opt-out, privacy, and regulatory requirements.

---

## 25. Risk and Abuse Foundation

Initial protections include duplicate-account/device-farm detection, payment anomaly detection, PP/cashback velocity controls, Promo Window identity dedupe, self-gift/self-donation and gift-ring detection, chargeback monitoring, reward clawbacks, account suspension, merchant verification, and campaign abuse detection. Monetary referral fraud is no longer a risk category because the referral architecture is retired.

Risk is a first-class product system because many Aura features directly create financial incentives.

---

## 26. Product Metrics Foundation

Detailed success metrics are defined in Phase 4. Phase 1 establishes the metric groups:

- **Marketplace** — Active businesses, active users, active activities, activity density.
- **Discovery** — Activity impressions, activity views, map interactions, search interactions.
- **Commerce** — Claims, transactions, GMV, conversion, repeat transactions.
- **Reward** — PP issued (by class), PP spent, PP redeemer rate, Promo Window coverage, post-window cashback enablement, MUCM distribution, gift/donation conversion, Payout Balance origin mix.
- **Business Value** — Attributable revenue, customer acquisition, repeat customers, campaign performance.
- **Revenue** — POF revenue, subscriptions (merchant and consumer access), advertising, AI, enterprise, per-use feature fees, sponsored-game and job-posting fees.
- **Real-Life Activity** — Random-to-action conversion, games created/joined/finished, group events hosted/attended, Date meetups completed under supervision, C2C listings/sales, tasks posted/completed, jobs filled. Offline productive actions are weighted alongside — not replaced by — screen-time metrics.
- **Safety** — Reports, blocks, trusted-contact supervision completion, game-session incidents, limit-evasion (multi-account) detections. Safety regressions block expansion of Play/Date exposure.

---

## 27. Phase Dependency Map

```
Phase 1  — Product Strategy & Technical Definition
Phase 2  — Problem Validation & Market Evidence
Phase 2.1 — Product Definition, Validation & Specification
Phase 3  — Business Model & Economics
Phase 3.1 — Monetization Architecture & Revenue Sources
Phase 4  — Validation Framework & Success Metrics
Phase 4.1 — Go-to-Market Strategy
Phase 5  — Commercial & Product Rules
Phase 5.1 — Technical Product Rules
Phase 6  — User Experience (UX) — Detailed Specification
Phase 6.1 — Business Experience (UX) — Detailed Specification
Phase 7  — Technology Stack — Detailed Specification
Phase 7.1 — Technical Architecture — Detailed Specification
Phase 7.2 — Technical Implementation Roadmap
Phase 7.3 — Repository & Infrastructure Setup
```

Phase 1 is the strategic and technical foundation for all later documents.

---

## 28. Locked Strategic Decisions

Phase 1 locks the following:

- Aura is positioned as an **Entertainment-First, Map-Driven Social Platform** that moves people into productive real-life activity.
- The core loop is **Entertain → Random → Play · Group Event · Date → Sell · Buy · Hire / Get Hired → Reward → Return (to real life)** (expanded January 2, 2027 — Decision #214; supersedes the previous loop wording).
- The **Core Monetization Principle** applies to all features: free usage limits, then consumer subscription or one-time per-use fee; businesses get trial → tier-upgrade-or-per-use on premium features. Sponsored games (business/org/platform-created only) are always free to enter and never count toward limits. Regular game limits count *creations*, never participation.
- Random is bounded one-item serendipity with user filters — never an infinite feed, never Date. Play is real-world GPS/voice map games with session-scoped consent; normal users cannot run sponsored games or money challenges, and user-vs-user wagering is Stage-2-gated pending legal review. Date is 18+ and trusted-contact-supervised (event-window location only).
- The MVP proves the core entertainment-to-discovery-to-transaction loop before advanced expansion.
- Marketplace strategy is **density before geography**, beginning in Cairo — with people's stories as the primary density unit.
- Aura uses a **multi-layer commercial model** rather than relying permanently on transaction fees alone; entertainment is the default, commerce is the opt-in layer.
- Rewards are **platform-governed**, with exact economics defined in Phase 3 v2. The monetary referral architecture is **retired**; non-financial attribution is analytics-only.
- Platform-funded incentives are capped at **50% of POF per transaction**; merchant-funded cashback/MUCM is separate and merchant-funded.
- **MUCM** is optional, merchant-funded, default **0%**, with options **0/50/75/100%** of base UCB.
- Cashback is issued as **Platform Points (PP)**, a spend-only virtual item with one visible balance and internal Promo/Funded/Purchased classes.
- **No direct PP withdrawal** exists at any stage. Gifts/donations may convert PP to a separate recipient **Payout Balance (EGP)** at the default 50% all-in commission; Payout withdrawal is Stage 2 only. Purchased PP and virtual card POS are Stage 2 and licensing-gated.
- **Promo PP** expires after **24 consecutive months of account inactivity** with prior notice; Funded and Purchased PP have no time-based expiry while the account is open and in good standing. Deletion/ban/termination forfeits PP without refund except where mandatory law requires otherwise.
- There is **no user-facing monthly cashback cap** and no cap/program-limit forfeiture; tiered per-transaction CEM caps and a per-user anti-fraud risk ceiling limit future generation only.
- Technical direction: **modular monolith**, Flutter + Dart, Supabase/PostgreSQL/PostGIS, MapLibre, Paymob with provider abstraction.
- Financial system uses **six logical ledgers** (User Reward, Merchant, Platform + Payment Clearing, Tax, PP, Payout Balance); there is no Referral Ledger.
- **Compliance & Privacy** is a first-class domain boundary.
- EGP only for MVP.
- People Activity category (§11) is **mandatory** for 24h-active person stories across all users.
- Entertainment Layer (§2) is the primary product tier for all users; Commerce Layer is the special pay-through feature for businesses.

---

## 29. What Phase 1 Does Not Lock

| Topic | Owner Phase |
|---|---|
| Detailed problem evidence | Phase 2 |
| Detailed product specification | Phase 2.1 |
| Exact economics and formulas | Phase 3 |
| Revenue-source structure | Phase 3.1 |
| Validation metrics | Phase 4 |
| Go-to-market | Phase 4.1 |
| Commercial rules | Phase 5 |
| Technical product rules | Phase 5.1 |
| User UX | Phase 6 |
| Business UX | Phase 6.1 |
| Detailed technology versions | Phase 7 |
| Detailed technical architecture | Phase 7.1 |
| Implementation roadmap | Phase 7.2 |
| Repository / infrastructure | Phase 7.3 |
| People Activity category definition and 24h-active rule | Phase 3 §33 / Phase 8 |
| Entertainment Layer vs. Commerce Layer structure and UX flow | Phase 8 (Social & Entertainment Layer) |
| Circle UI border mechanics, dots threshold, medium view arrows | Phase 8 §8.4–§8.5 |
| Map zoom engagement filtering thresholds | Phase 8 §8.6 |
| Chat gift tiers, donation minimums, 50% all-in conversion commission, Payout Balance holds, and age gates | Phase 3 §14 / Phase 5.2 §6–§7 / Phase 8 §8.9 |
| People activity analytics (views, taps, likes, follows on stories) | Phase 6 / Phase 8 |
| Random discovery, Play (map games), Group Events, supervised Date, C2C Sell/Buy, Hire/Get Hired product behavior | Phase 8 §§8.10–8.16 (product layer); Phase 2.1 actors/domains/journeys |
| Core Monetization Principle rates: free limits, consumer subscription, per-use fees, business trial/upgrade/per-use, sponsored-game and job fees | Phase 3 update batch (Decision #214) |
| Entitlement, game-session GPS/voice, trusted-contact, escrow/prize, and anti-evasion technical rules | Phase 5.1 update batch (Decision #214) |

---

**End of Phase 1 — Product Strategy & Technical Definition**
