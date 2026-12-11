# Aura — Location-Based Entertainment & Commerce Platform

## Phase 1 — Product Strategy & Technical Definition

**Document Type:** Public-Facing Product Strategy
**Status:** Definitive
**Scope:** Strategic foundation for all subsequent phases

---

## 1. Executive Summary

**Aura** is an entertainment-first, map-driven platform where normal people share their daily lives on the map — getting likes and followers — and businesses are discovered as a special, pay-through feature. The core experience is people-sharing on a live map, with commerce as a guided, optional layer.

The core thesis is:

> **Entertain first. Discover nearby lives. Link to commerce when you choose.**

Traditional social platforms answer: "What's trending globally?"

Aura answers:

> **"Who's nearby, what are they sharing right now, and what can I do?"**

Aura places people (normal users) at the center of the map, with Stories-style 24-hour-active posts that carry location. Businesses appear as special pinned entities discoverable through the map — users may link to a business and pay through it, but entertainment is the primary experience.

Aura is positioned as an **Entertainment-First, Map-Driven Social Platform** — not a commerce-only directory, not a social clone, and not an offers application in isolation.

The product is designed around one central loop that starts with entertainment and optionally leads to commerce:

```
Entertain → Discover → Link → Transact → Reward → Return
```

The product is architected so that multiple monetization layers can sit on top of the same marketplace: transaction revenue, merchant subscriptions, referrer subscriptions, merchant advertising, sponsored discovery, AI software, and enterprise services. The authoritative financial specification is defined in Phase 3 and Phase 3.1.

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
- **Commerce Layer** — A special, pay-through feature: businesses are discoverable as pinned entities on the map. Users may link to a business and complete a transaction, but this is an optional layer added on top of the entertainment experience.
- **Business Layer** — A digital storefront where a merchant presents identity, products, services, activities, packages, booking options, social content, and AI capabilities where enabled. This layer is accessed when a user chooses to link from the map to a business.
- **Social Layer** — A user-controlled social presence where normal users can publish posts, follow others, gain likes/followers, and engage with people on the map. Distinct from the business-controlled Social Layer.
- **Commerce Layer** (expanded) — The system through which users can purchase, reserve, book, claim eligible activities, redeem, and receive transaction confirmation — but only when the user navigates there from the map to a business.
- **Reward Layer** — A platform-wide reward engine supporting cashback, referral rewards, promotional incentives, and future loyalty mechanics. Governed by Aura's central financial rules rather than individually configured by merchants.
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

```
ENTERTAIN → DISCOVER → LINK → TRANSACT → REWARD → RETURN
```

**Entertain** — The user opens Aura and immediately sees people's live Stories-style posts on the map (24h active, location-tagged). The primary surface: the map with people circles. This is the default experience for all users.

**Discover** — The user explores people content, browses circles, and uses map zoom to engage at the desired level (zoomed-out = high-engagement people; zoomed-in = more people with lower thresholds). People can be followed for persistent presence.

**Link** — The user taps a business or offer pinned on the map. This is the opt-in bridge from entertainment to commerce. The user may choose to link and pay through, or continue browsing entertainment content.

**Transact** — The user completes a supported transaction through Aura's commerce flow (only after choosing to link from entertainment to a business). The system records order, payment, transaction, reward allocation, referral allocation where applicable, and analytics.

**Reward** — After a transaction becomes eligible, cashback may be credited, referral rewards may be generated, and other active promotional incentives may apply. Reward economics are governed centrally by Aura and are not arbitrary merchant-defined values.

**Return** — The user returns because Aura continuously combines new nearby entertainment content (people's stories), useful discovery, commercial convenience when chosen, social content, saved businesses, and rewards.

---

## 4. Product Surfaces

Aura is organized around five primary consumer surfaces.

| Surface | Purpose |
|---|---|
| **Map (primary) — People Circles + Content** | "Who's near me and what are they sharing?" — the default entertainment surface: people's Stories-style 24h-active posts on the map, with circle UI, zoom filtering, and medium view. |
| **Business — The Storefront** (opt-in) | "What does this business offer?" — identity, location, category, hours, activities, products, services, packages, booking, social content, AI assistant. Accessed when the user chooses to link from a people circle to a business on the map. |
| **Social — People Social Presence** | "What are people sharing right now?" — normal users' map posts, likes, follows, circle interactions, and medium-view content. The primary social surface is people-to-people, not business-to-audience. |
| **Explore — Universal Discovery** | "What's worth knowing beyond my immediate map?" — trending people stories, recommended businesses (when chosen), category discovery across both entertainment and commerce layers. |
| **User — Personal Layer** | "What have I saved, bought, earned, or followed?" — profile, rewards, transactions, saved activities, followed businesses, followed people, referral activity, notifications, preferences, settings. |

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

Users are free to join and use the core consumer product. The user is not charged a general Aura membership fee in the MVP.

### 8.2 Merchant Economics

Merchants are the primary commercial customer. Aura may earn from transaction, subscription, promotion, advertising, AI, and enterprise contracts.

### 8.3 Referrer Economics

Users may become referrers after satisfying the defined qualification. Referral rewards are part of Aura's controlled growth mechanism. Referrer subscriptions monetize advanced referral tooling. Subscription plans do not purchase permanently higher referral commission percentages.

### 8.4 Economic Guardrail

Platform-funded incentives per transaction must respect the Phase 3 contribution guardrail. Aura will not introduce a reward feature that can silently turn a healthy transaction into an economically negative one. Total platform-funded incentives per transaction are capped at **50% of Platform One Fee (POF)**.

---

## 9. Reward Architecture (Product Level)

Cashback is a marketplace reward mechanism, not Aura's standalone business model. The authoritative formula is defined in Phase 3.

**Product-level principles:**

- Users see cashback as an **EGP amount**, not Aura's internal calculation percentage.
- Merchants receive the full financial breakdown.
- Cashback is issued as in-app credit. No cash withdrawal is included in the MVP.
- Cashback does not expire during active use. If an account is inactive for 24 consecutive months, credits may expire with prior notice, subject to legal requirements.
- Cashback is governed by Aura's central financial rules, not merchant-configurable.

---

## 10. Referral Architecture (Product Level)

Referral is an acquisition mechanism layered on top of the marketplace.

**Product-level principles:**

- A user becomes eligible to refer after satisfying Aura's defined qualification.
- Referral rewards are calculated on a platform-defined commission base.
- Referral rewards apply within a defined reward window that combines a purchase count and a time limit.
- Analytics attribution may persist beyond the monetary reward window.
- Merchant-funded referral matching is optional and merchant-configurable within platform-approved values.
- Referrer subscriptions provide tooling and analytics; they do not purchase permanently higher commission percentages.

Exact percentages, thresholds, windows, and merchant match values are defined in Phase 3 and Phase 3.1.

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

Aura uses five logical financial ledgers.

| Ledger | Tracks |
|---|---|
| **User Reward Ledger** | Cashback, cashback spending, cashback clawbacks, reward adjustments. |
| **Merchant Ledger** | Sales, POF, VAT, gateway charges, merchant referral match, refunds, settlements. |
| **Platform Ledger** | POF revenue, cashback allocation, platform referral subsidy, performance bonus expense, crew bonus expense, subscription revenue, advertising revenue, AI revenue, enterprise revenue, reserves, and adjustments. |
| **Referral Ledger** | Referral commission, merchant match, performance bonus, crew bonus, crew leader bonus, clawbacks. |
| **Tax Ledger** | VAT, tax adjustments, reporting periods, tax liabilities. |

The Platform Ledger includes a **Payment Clearing sub-ledger** for provider settlement, chargebacks, and reconciliation.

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

Organic discovery and paid sponsored placement are separate concepts. Paid merchants may purchase sponsored map visibility, sponsored Explore placements, and sponsored search-adjacent placement. Sponsorship is visibly labeled. Payment does not silently modify organic ranking.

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
| Transaction | POF revenue |
| Merchant software | Subscription revenue |
| Referrer tooling | Referrer subscription revenue |
| Promotions | Campaign revenue |
| Sponsored discovery | Advertising revenue |
| AI | Software revenue |
| Enterprise | Contract revenue |

---

## 21. MVP Definition

The MVP exists to prove:

> **A user can discover a relevant local activity, understand its value, act on it, complete a measurable transaction, receive the correct reward, and create measurable value for the business.**

### 21.1 MVP — In

**Consumer:** Account creation, authentication, location, manual location, map, business discovery, activity discovery, activity details, search, filters, business pages, products/services, basic social feed, save, follow, share, checkout, payment, order status, redemption/fulfillment, cashback, referral attribution, reward ledger, transaction history, notifications.

**Merchant:** Merchant onboarding, verification, business profile, location, staff membership, product/service catalog, activity creation, publishing, management, basic analytics, transaction history, financial statements, referral settings, merchant match configuration.

**Backend:** Auth, RLS, PostGIS, commerce, payment integration, webhooks, financial calculations, five logical ledgers, reward calculation, referral calculation, refund handling, basic fraud controls, analytics event pipeline.

### 21.2 MVP — Out

Advanced AI, advanced merchant automation, streaks, missions, advanced ad marketplace, sponsored discovery, advanced business scoring, advanced user scoring, enterprise, advanced benchmark products, multi-currency, cash withdrawal, virtual card, advanced loyalty mechanics, advanced dynamic page builder, complex multi-location operations.

The product architecture allows these to be added later without forcing them into the initial implementation.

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
Referrals
Social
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
- **Discovery** — Geospatial search, map results, Explore, ranking, filtering, organic vs sponsored separation.
- **Commerce** — Carts, orders, transactions, redemption, refund, fulfillment.
- **Payments** — Payment initiation, provider integration, webhook verification, idempotency, reconciliation.
- **Rewards** — Cashback, reward balances, reward spending, reward clawbacks.
- **Referrals** — Referral identity, attribution, qualification, tier calculation, referral rewards, merchant matching, platform subsidy, clawbacks.
- **Subscriptions** — Merchant plans, referrer plans, AI plans, entitlements, billing periods.
- **Advertising** — Campaigns, budgets, targeting, delivery, reporting, sponsored placement.
- **AI** — Merchant configuration, AI entitlements, usage metering, conversation sessions, AI data boundaries.
- **Risk** — Identity abuse, payment anomalies, self-referral, referral collusion, campaign abuse, reward farming, account suspension.
- **Finance** — Ledger entries, reconciliation, financial reporting, tax references, revenue attribution.
- **Compliance & Privacy** — Consent management, data subject requests, PDPL alignment, audit obligations.

---

## 23. Technical Financial Principles

- **Integer Piaster Storage** — All stored financial amounts use 1 EGP = 100 piasters. Monetary calculations must not rely on binary floating-point arithmetic.
- **Append-Only Financial Events** — Financial events cannot be silently overwritten. Corrections create new reversing or adjusting entries.
- **Idempotency** — Payment webhooks and financial events must be idempotent. A duplicated external event must never create duplicate transactions, cashback, referral earnings, or revenue.
- **Refunds** — Refunds reverse or adjust the corresponding economic components: POF, VAT, cashback, referral commission, merchant match, platform subsidy, bonuses.
- **Economic Guardrail** — Platform-funded incentives must respect the Phase 3 transaction contribution guardrail. The platform will not introduce a reward feature that can silently turn a healthy transaction into an economically negative one.

---

## 24. Notifications

**Transactional:** payment confirmation, order status, cashback, referral earnings, fulfillment, activity expiry.

**Promotional:** merchant campaigns, activity promotions, paid push, relevant discovery alerts.

Promotional communication remains subject to the applicable consent, opt-out, privacy, and regulatory requirements.

---

## 25. Risk and Abuse Foundation

Initial protections include duplicate account detection, self-referral prevention, duplicate referral prevention, circular-referral prevention, payment anomaly detection, cashback velocity controls, reward clawbacks, account suspension, merchant verification, and campaign abuse detection.

Risk is a first-class product system because many Aura features directly create financial incentives.

---

## 26. Product Metrics Foundation

Detailed success metrics are defined in Phase 4. Phase 1 establishes the metric groups:

- **Marketplace** — Active businesses, active users, active activities, activity density.
- **Discovery** — Activity impressions, activity views, map interactions, search interactions.
- **Commerce** — Claims, transactions, GMV, conversion, repeat transactions.
- **Reward** — Cashback issued, cashback redeemed, referral transactions, referral contribution.
- **Business Value** — Attributable revenue, customer acquisition, repeat customers, campaign performance.
- **Revenue** — POF revenue, subscriptions, advertising, AI, enterprise.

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

- Aura is positioned as an **Entertainment-First, Map-Driven Social Platform**.
- The core loop is **Entertain → Discover → Link → Transact → Reward → Return**.
- The MVP proves the core entertainment-to-discovery-to-transaction loop before advanced expansion.
- Marketplace strategy is **density before geography**, beginning in Cairo — with people's stories as the primary density unit.
- Aura uses a **multi-layer commercial model** rather than relying permanently on transaction fees alone; entertainment is the default, commerce is the opt-in layer.
- Rewards and referrals are **platform-governed**, with exact economics defined in Phase 3.
- Platform-funded incentives are capped at **50% of POF per transaction**.
- Merchant referral matching is **optional**, with a default of 0% in MVP.
- MVP uses a **single global referrer tier**; merchant-specific tiering is deferred.
- Cashback is issued as **in-app credit**; no cash withdrawal in MVP.
- Cashback does not expire during active use; inactivity-based expiry after 24 months.
- Technical direction: **modular monolith**, Flutter + Dart, Supabase/PostgreSQL/PostGIS, MapLibre, Paymob with provider abstraction.
- Financial system uses **five domain ledgers** plus a **Payment Clearing sub-ledger**.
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
| Chat gift price tiers by verified followers; streaming donation percentage | Phase 3.1 §37–§39 |
| People activity analytics (views, taps, likes, follows on stories) | Phase 6 / Phase 8 |

---

**End of Phase 1 — Product Strategy & Technical Definition**
