# Aura — Location-Based Commerce & Discovery Platform

## Phase 2.1 — Product Definition, Validation & Specification

**Document Type:** Public-Facing Product Specification
**Status:** Definitive — v2 alignment (PP-Integrated, Virtual Items Policy Edition, December 20, 2026)
**Parent Document:** Phase 1 — Product Strategy & Technical Definition
**Previous Phase:** Phase 2 — Problem Validation & Market Evidence
**Related Documents:** Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition) — **authoritative economics**; Phase 3.1 — Monetization Architecture & Revenue Sources v2; Phase 4 — Validation Framework & Success Metrics v2; Phase 5 — Commercial & Product Rules v3; Phase 5.1 — Technical Product Rules v2; Phase 5.2 — Business CX Operations FAQ
**Chronology:** Follows Phase 2 — Problem Validation & Market Evidence

**Purpose:** Convert Aura's validated strategic direction into a precise, implementation-facing product definition without prematurely defining UX, technical architecture, or financial rates.

> **Alignment note:** This version aligns the product definition with the Virtual Items Policy. Platform Points (PP) are a spend-only virtual item with one visible balance and internal Promo/Funded/Purchased classes; PP cannot be withdrawn directly. A finalized gift or donation converts PP one-way to the recipient's separate **Payout Balance (EGP)** at the default 50% all-in conversion commission; Payout Balance withdrawal is Stage 2 only. The monetary referral architecture and referrer tiers are retired; only non-financial acquisition attribution remains in analytics. Where this document conflicts with Phase 3 v2, **Phase 3 prevails**.

> **Product expansion note (January 2, 2027 — Decision #214):** Aura expands additively with Random bounded discovery, Play map games (regular user-created vs. sponsored business/org/platform-created), Group Events, 18+ trusted-contact-supervised Date, person-to-person Sell/Buy, and Hire/Get Hired, under the Core Monetization Principle (free limits → consumer subscription or per-use fee; business trial → upgrade or per-use). New actors, domains, journeys, and priorities for the expansion are defined in §§4, 5, 10, 28, and 34 of this document; economics are owned by the Phase 3 update batch and technical rules by the Phase 5.1 update batch. Date and game wagering are legal/safety-gated fail-closed until their gates pass.

---

## 1. Executive Summary

Phase 2.1 defines **what Aura is**, **who uses it**, **what objects exist**, **what users and businesses can do**, **how major product systems interact**, and **what must be true for the product to be considered functionally complete**.

Phase 1 established the strategic direction. Phase 2 established the problem and market evidence. Phase 2.1 translates those findings into a structured product specification.

Aura remains a **Local Commerce Platform** centered on the relationship between:

```
Local Business
      ↓
Commercial Activity
      ↓
Local Discovery
      ↓
Customer Action
      ↓
Transaction
      ↓
Reward / Relationship
      ↓
Repeat Commerce
```

The central product object is the **Activity**.

An Activity turns a business from a static listing into a live commercial opportunity.

The complete product experience follows:

```
Discover → Evaluate → Act → Transact → Reward → Return
```

Phase 2.1 defines the marketplace around six major systems:

1. Identity & Accounts
2. Businesses & Storefronts
3. Activities & Discovery
4. Commerce & Transactions
5. Rewards, Platform Points & Conversion
6. Engagement, Social & Communication

Supporting systems include Analytics, Notifications, AI, Advertising, Subscriptions, Risk & Moderation, Finance, and Compliance & Privacy. Not all supporting systems are MVP features.

**Expansion systems (Decision #214, January 2, 2027):** Random bounded discovery (inside Discovery), **Play** (real-world map games), **Group Events & supervised Date**, **C2C Marketplace** (Sell/Buy), and **Jobs & Tasks** (Hire/Get Hired), all governed by the Core Monetization Principle and a shared Entitlements system (free limits, consumer subscription, per-use fees). These are additive product domains (§4) with their own actors (§5), journeys (§28), and MVP staging (§34); they do not replace the systems above.

**Phase 2.1 does not define financial rates.** Category POF rates, cashback percentages, MUCM options, gift/donation conversion commission, and Payout Balance rules are defined in Phase 3 (Unified Final, Virtual Items Policy Edition). Phase 2.1 defines only product-level principles and behavior. The monetary referral architecture is retired.

---

## 2. Product Definition

### 2.1 Product Statement

Aura helps people discover relevant local opportunities and convert discovery into measurable action.

For users:

> **"Show me what is worth doing, buying, visiting, or experiencing around me."**

For businesses:

> **"Turn nearby demand into measurable business."**

### 2.2 Product Category

Aura is classified as a **Local Commerce & Discovery Platform**.

It combines characteristics of maps, local discovery, digital storefronts, social content, commerce, Platform Points rewards, customer acquisition, advertising, and merchant software. None of these categories independently defines Aura.

### 2.3 Product Differentiation

Aura closes the gap between **static location discovery** and **live commercial discovery**.

Existing channels require users to move between search, social media, messaging, business websites, and payment surfaces. Aura's intended experience is a single connected journey:

```
Discover → Evaluate → Act → Transact
```

---

## 3. Product Principles

**P2.1-001 — Live Over Static.** Business presence exposes current commercial activity, not only permanent business information.

**P2.1-002 — Discovery Must Lead to Action.** Every commercial discovery surface provides a meaningful next action where applicable.

**P2.1-003 — Action Must Be Measurable.** Actions are measurable whenever technically and commercially appropriate.

**P2.1-004 — Commerce Is a Core Product Behavior.** Transactions are not an optional extension of discovery.

**P2.1-005 — Rewards Support Behavior.** Platform Points (PP) rewards encourage acquisition, transaction, spend, and retention rather than becoming the entire product proposition. PP is a virtual item with no monetary value outside the app.

**P2.1-006 — Merchant Value Must Be Measurable.** A merchant must be able to understand what Aura produced.

**P2.1-007 — Organic Discovery Remains Meaningful.** Paid promotion may exist, but it must remain distinguishable from organic relevance.

**P2.1-008 — Product Rules Are Centralized.** Financial, PP class, Promo Window, conversion, and commercial rules are platform-controlled rather than reimplemented independently by each feature.

**P2.1-009 — MVP Proves the Core Loop.** Secondary capabilities must not prevent validation of the main discovery-to-transaction system.

**P2.1-010 — Regulatory Compliance Is Non-Negotiable.** Consent, data rights, tax, and payment regulation shape the product from day one. See Phase 2 §9.

**P2.1-011 — Real Life Over Screen Time.** Aura succeeds when discovery becomes offline productive action — a game played, an event attended, an item bought in person, a task completed — not when screen time grows. Metrics and ranking must reflect this (Decision #214).

**P2.1-012 — Bounded Serendipity, Never a Feed.** Random presents one nearby item at a time from user preferences/filters. There is no infinite scroll, no autoplay chain, and Date is never served through Random.

**P2.1-013 — Safety Supervision Is a Product Feature.** Physical-world features (games with live GPS/voice, gatherings, Date) carry explicit safety mechanics — session-scoped consent, trusted-contact supervision for Date, block/report/exit always available — enforced server-side, never as client decoration.

---

## 4. Product Scope & Domain Table

Aura consists of the following primary product domains.

| Domain | Purpose | MVP |
|---|---|---|
| Identity | Accounts and access | Yes |
| Business | Merchant identity and storefront | Yes |
| Activity | Live commercial opportunities | Yes |
| Discovery | Map, search, Explore | Yes |
| Catalog | Products and services | Yes |
| Commerce | Orders, payment (card and PP), redemption | Yes |
| Rewards | Platform Points cashback (internal Promo/Funded/Purchased classes), PP spend, gift/donation conversion, Payout Balance (Stage 2) | Yes |
| Attribution | Non-financial acquisition/source attribution (analytics only) | Yes, non-financial |
| Social | Posts, follows, saves, comments | Basic |
| Notifications | Transactional + controlled promotional | Yes |
| Analytics | Business performance | Basic |
| Risk | Fraud, abuse, and abuse prevention | Yes |
| Finance | Six logical ledgers, reconciliation, tax | Yes |
| Compliance & Privacy | Consent, DSRs, PDPL alignment, age gates, KYC/AML (Stage 2) | Yes |
| Advertising | Merchant promotion | Deferred / staged |
| Subscriptions | Merchant / AI software entitlements (never changes POF/cashback/Promo Window) + consumer access subscription (usage only, Decision #214) | Staged |
| Random Discovery | One-item bounded serendipitous navigation from preferences/filters; no feed | MVP band |
| Play (Games) | Real-world map games: regular user-created (creation limit) and sponsored (business/org/platform, sponsor-funded prizes, always free to enter) | Staged (after events infra) |
| Group Events | Person-hosted real-life meetups (hosting capped monthly; joining free) | MVP band |
| Date | Paid, 18+, trusted-contact-supervised meetups (event-window live location only) | Legal/safety-gated |
| C2C Marketplace | Individual-seller Sell/Buy (owned items; individual-seller economics) | MVP band |
| Jobs & Tasks | User tasks with EGP bids in escrow; business job posts, fee per successful hire | Staged |
| Entitlements | Free-limit counters, subscriptions, per-use fees, business trials (Core Monetization Principle) | MVP band |
| AI | Merchant assistant | Deferred |
| Enterprise | Advanced commercial operations | Deferred |
| Advanced scoring | Business / user intelligence | Deferred |
| Missions | Engagement / promotion | Deferred |
| Streaks | Retention mechanism | Deferred |

---

## 5. Users & Actors

### 5.1 Consumer User

The standard Aura user can discover businesses, view activities, save activities, follow businesses, interact with content, purchase, book, reserve, claim, receive Platform Points (PP) cashback, spend PP at eligible merchants, and manage their account. Where gifts/donations are live, an eligible user aged 18+ (local age of majority; 19+ South Korea) may send PP gifts/donations; recipients receive a separate **Payout Balance (EGP)**, never PP. Payout Balance withdrawal is Stage 2 only and requires age/KYC.

### 5.2 Non-Financial Attribution (No Referrer Role)

**There is no referrer account, tier, or role.** The monetary referral architecture is permanently retired. A consumer may share an invite or referral code purely for **non-financial acquisition attribution** in analytics (how a user heard about Aura). Attribution creates no transaction-level liability, credit, commission, reward, or financial-ledger entry and cannot be converted to monetary value.

### 5.3 Merchant Owner

The merchant owner controls the business account. The owner can manage business information, staff, catalog, activities, commerce settings, cashback configuration (post-window enablement, MUCM 0/50/75/100%, cover mode), subscriptions, and enabled commercial products, and can access financial activity and analytics. The owner sees only aggregate Promo Window state and their own charges — never a customer's PP class, funding source, Payout Balance, holds, or KYC details.

### 5.4 Merchant Manager

A manager operates within owner-granted permissions. Typical capabilities: content management, activity management, catalog management, order handling, and analytics access. Exact permissions are defined in business authorization rules (Phase 5.1).

### 5.5 Merchant Staff

Staff receive restricted operational permissions: redeem orders, update order states, manage fulfillment, view operational information.

### 5.6 Platform Operations

Aura operations can verify merchants, moderate content, manage disputes, review suspicious activity, suspend activities, manage commercial exceptions, and administer platform rules.

### 5.7 Risk & Compliance

Authorized risk and compliance users can investigate fraud, place holds, review abnormal behavior, suspend accounts, and review regulated workflows.

### 5.8 Platform Administrator

The platform administrator manages platform configuration, system-level policies, taxonomy, commercial configuration, and authorized administrative functions.

### 5.9 Game Creator and Participant (Decision #214)

A **game creator** is a consumer who creates a regular map game (racing/checkpoint games, Hide-and-Seek, skill challenges). Creation consumes the daily creation allowance (2/day free; then subscription entitlement or a per-game creation fee). **Participants** join and play free without limit. Normal users cannot create sponsored games and cannot challenge for money; user-vs-user wagering is Stage-2-gated pending legal review.

### 5.10 Sponsored Organizer

A business, organization, club, venue owner, or the platform itself that creates a **sponsored game** — e.g. a padel-court owner running a tournament whose winner receives a coupon for two free games, or a certified club awarding a medal. Sponsored games are always free to enter, never count toward consumer limits, are visually distinct, and carry sponsor-funded prizes. Sponsored creation is a business premium feature (trial → tier upgrade or per-use) in the console. A sponsor can never fund a user-created game.

### 5.11 Event Host and Attendee

A **host** creates a Group Event at a place and time (café, park, compound) that nearby people can find and join; hosting is capped at 2/month free, then subscription or a per-event fee. **Attendees** join freely. The host's live location is shared only under the presence/consent rules in force (app-open, visible, event-scoped where applicable).

### 5.12 Date Participant and Trusted Contact

Date is available only to **18+** users (server-verified, never client-claimed). A **trusted contact** — parent, sibling, friend, relative, or any person the user trusts — is an Aura user who accepts a supervision invite for a specific meetup and may view the participant's live location **only during that event window**, with instant stop-sharing by the participant. Date is paid: 2/month free, then subscription or a per-meetup fee. Date requires legal/safety sign-off before launch and is never served via Random.

### 5.13 Individual Seller, Buyer, Task Poster, Worker, and Applicant

An **individual seller** is a consumer selling an owned item (phone, laptop, car, etc.) under the individual-seller model (no cashback, no Promo Window). A **task poster** is a consumer hiring for any task with an EGP bid held in escrow; a **worker** accepts and completes it. A business hiring (waiter, customer support, receptionist, etc.) pays a fixed fee per successfully hired **applicant**, set in the business console; applying is free for applicants.

---

## 6. Identity & Account Model

### 6.1 User Identity

Every consumer is associated with one Aura identity, including authentication credentials, profile, account status, preferences, reward state (one spendable PP balance with internal classes), transaction history, and engagement history.

### 6.2 Merchant Identity

A merchant identity represents the legal or business entity operating on Aura. A merchant may contain a business profile, one or more locations, staff, activities, catalog, transactions, financial records, and campaigns.

### 6.3 Physical and Virtual Businesses

Aura supports both **physical** businesses (operating from a physical location) and **virtual** businesses (operating online or without a fixed customer-facing location). The classification affects location behavior but does not change the fundamental merchant model.

### 6.4 Multi-Location Merchant

A merchant may operate multiple locations under one merchant relationship. Each location may have its own activities, availability, operating information, staff, and reporting.

---

## 7. Business Profile Definition

Every published merchant must contain sufficient information for a user to understand what the business is.

Minimum business information: name, category, description, location where applicable, hours, contact, media, verification state.

### 7.1 Category Structure

A merchant has one primary category and up to two secondary categories. The category system remains platform-controlled rather than allowing merchant-created taxonomy.

### 7.2 Business Status

A merchant may exist in states such as:

```
PENDING → VERIFIED → ACTIVE
                       ↓
                  SUSPENDED
                       ↓
                  DEACTIVATED
```

The exact state transitions are governed by Phase 5.

---

## 8. Storefront Model

The Business page is the merchant's primary persistent presence. It combines:

```
Identity + Discovery + Commerce + Social + AI
```

### 8.1 Fixed Core Sections

Every eligible merchant page includes business information, activities, catalog, location/contact, and social content where enabled.

### 8.2 Optional Sections

Depending on merchant capabilities: packages, booking, gallery, events, AI assistant, advanced campaigns, advanced loyalty, multiple locations.

### 8.3 Storefront Principle

The storefront is not a free-form website builder. Aura controls the structural framework; merchants customize content within controlled modules. Detailed layout is deferred to Phase 6.1.

---

## 9. Activity Definition

### 9.1 Activity as the Core Object

An Activity is the primary object used to expose a business opportunity to Aura users. An activity may represent an offer, event, product opportunity, service, booking opportunity, limited availability, promotional campaign, or other supported commercial opportunity.

### 9.2 Activity Components

**Identity:** Activity ID, Merchant ID, Location ID where relevant, Type.

**Content:** title, description, media.

**Commercial:** price or commercial condition, discount where applicable, claim/purchase action, eligibility.

**Availability:** start, expiry, capacity, claim limit where applicable.

**Discovery:** location, category, status, visibility.

### 9.3 Activity Lifecycle

```
DRAFT → PUBLISHED → ACTIVE → EXPIRED
```

or:

```
PUBLISHED / ACTIVE → SUSPENDED
```

Suspended content cannot receive normal discovery traffic until authorized reactivation.

### 9.4 Activity Visibility

An activity can be publicly discoverable, restricted by eligibility, hidden by merchant, suspended by Aura, or expired.

### 9.5 Activity Participation

Activities may support unlimited participation, maximum claim count, time restrictions, eligibility rules, and booking capacity.

---

## 10. Discovery Model

Aura's discovery system is organized around Map, Search, Explore, Business Pages, Social, and Notifications.

### 10.1 Map

The Map answers: *"What is near me?"* It displays businesses, activity-enabled businesses, and active opportunities.

### 10.2 Pin States

MVP pin states:

| State | Meaning |
|---|---|
| Normal | Business without a currently promoted active opportunity |
| Active | Business has an active discoverable activity |
| Limited | Activity has limited remaining participation or capacity |

Sponsored placement is separate from these states.

### 10.3 Search

Search allows discovery of businesses, activities, products, and services. Initial search ranking considers relevance, proximity, and freshness.

### 10.4 Explore

Explore provides broader discovery beyond the immediate map: trending, near you, recommended, categories, recently active. The exact ranking system belongs to the discovery specification.

### 10.5 Discovery Signals

Aura may use distance, freshness, engagement, availability, relevance, category, rating, user preference, and time relevance. No single signal automatically dominates all contexts.

### 10.6 Organic vs Sponsored

Organic results are determined by the approved discovery system. Sponsored placements are separately identified. A merchant paying for promotion does not automatically acquire organic authority.

### 10.7 Random Discovery (Decision #214)

Random is a bounded navigation mode, not a feed. One invocation presents exactly one nearby item selected server-side from the user's category preferences and filters (person story/live, group event, game, restaurant discount, individual-seller product, task/job offer), with distance/eligibility/safety filters applied server-side. The user may open, skip (bounded), or stop; there is no autoplay chain and the tiredness pause applies. **Date is excluded from Random at all times.** Sponsored games may appear only with their sponsored label and distinct presentation.

---

## 11. Evaluation Model

When a user opens an activity, the activity experience must answer:

1. What is it?
2. Who provides it?
3. Where is it?
4. What does it cost?
5. Who is eligible?
6. How long is it available?
7. What can I do now?

The user should not need to open multiple unrelated screens to understand a simple activity.

---

## 12. Action Model

Every activity supports one or more appropriate primary actions:

- View Business
- Claim
- Buy
- Book
- Reserve
- Learn More
- Save
- Share

An activity must not expose actions that its underlying business configuration cannot fulfill.

---

## 13. Catalog Model

A merchant catalog contains products, services, and packages.

### 13.1 Product

A product contains name, description, price, category, media, and availability.

### 13.2 Service

A service additionally contains duration, booking availability where applicable, and capacity.

### 13.3 Package

A package combines products, services, or both, under a defined package price and eligibility structure.

### 13.4 Price Behavior

A price change applies to new orders only. Existing confirmed orders retain the original commercial terms.

---

## 14. Commerce Model

Aura supports four core transaction patterns.

| Pattern | Example |
|---|---|
| Purchase | Buy a product |
| Booking | Book a service |
| Reservation | Reserve capacity |
| Claim + Redemption | Claim an offer and redeem it |

### 14.1 Order

The order represents the customer-facing commerce state.

```
CREATED → PAYMENT_PENDING → PAID → COMPLETED → SETTLED
```

Alternative states:

```
FAILED
REFUNDED
CHARGEBACK
ADJUSTED
```

### 14.2 Transaction

The transaction represents the financial event associated with the order.

```
PENDING → PAID → COMPLETED → SETTLED
```

### 14.3 Redemption

Where physical or service fulfillment requires it, redemption may use QR code, merchant scan, or merchant manual confirmation. Redemption must create an auditable event.

---

## 15. Checkout Definition

Checkout exposes the commercial facts required for a user to make an informed decision:

- Selected item(s)
- Quantity
- Base price
- Merchant discount where applicable
- User payable amount
- Applicable transaction information
- Available payment method (card, and PP where eligible for in-app redemption)
- Available PP balance and the PP amount to be applied (single visible balance; internal spend order Promo → Funded → Purchased is hidden)
- Where PP is issued, its EGP-equivalent display value and the applicable Virtual Items Policy disclosure preview

Platform internal fees are not silently inserted into the user's payable amount unless the applicable commercial rule explicitly makes them customer-facing. The minimum purchase / PP redemption threshold (MNS ≥ EGP 150 at a verified business, non-fraud, card-funded share eligible for cashback) is applied per Phase 3; checkout may state a PP redemption minimum without exposing Aura's internal fee ladder. Individual sellers are excluded from cashback and Promo funding.

---

## 16. Payment Definition

The user may pay through an approved payment provider. Initial provider target: **Paymob**.

The platform treats the provider as an external dependency. The Phase 3 six-ledger architecture and its **Payment Clearing sub-ledger** reconcile provider settlement, chargebacks, issuer funding, and clearing events. PP balances live in the PP Ledger and converted EGP entitlements in the Payout Balance Ledger.

### 16.1 Payment Confirmation

Payment is confirmed only after the backend verifies a provider event. The frontend cannot mark a transaction as paid.

### 16.2 Payment Failure

Failed payments must leave the order unpaid, avoid reward credit, avoid revenue recognition, avoid PP issuance, and avoid any Payout Balance conversion. Reversed or failed payment events must be idempotent and must not generate duplicate PP or conversion entries.

---

## 17. Reward Model — Platform Points (PP)

Rewards are controlled by Aura's central reward engine. The reward engine supports **Platform Points (PP)** cashback, merchant-funded cashback/MUCM, Promo Window lifecycle, and future loyalty mechanics. The monetary referral model is retired.

**Exact rates, eligibility thresholds, PP class rules, and exposure limits are defined in Phase 3.** Phase 2.1 defines product-level behavior only.

### 17.1 Platform Points (PP) as a Virtual Item

PP is a **spend-only virtual item** with no monetary value outside the app, governed by the Virtual Items Policy (Phase 3 §2.7). It is not cash, e-money, a security, property, or a claim on an external balance. It cannot be directly withdrawn, sold, transferred to another user (except through the designated gifting/donation flow), or used outside Aura.

PP has three internal classes — `PROMO_PP` (Aura-funded), `FUNDED_PP` (merchant-funded), and `PURCHASED_PP` (Stage 2, licensing-gated) — but the user sees **one spendable PP balance**. Legacy wallet/two-balance designs are retired. Cashback is calculated by Aura's central reward engine from the platform-defined transaction economics on the eligible **card-funded share** of a qualifying transaction at a verified business (MNS ≥ EGP 150, non-fraud). Cashback is never earned on PP-funded portions or on individually listed items.

### 17.2 PP Presentation and Funding

Users see PP as a **PP amount with its EGP-equivalent display value**, not Aura's internal calculation percentage. Merchants see the complete financial breakdown of their own charges (POF, cashback funding where enabled, MUCM) and aggregate Promo Window state, never a customer's PP class, funding source, Payout Balance, holds, or KYC details.

- Inside each verified `(user_id, merchant_id)` pair's **three-calendar-month Promo Window**, Aura funds base cashback as Promo PP (subject to per-merchant EGP 50,000/month and platform Guardrail D budgets).
- After the window, cashback is disabled by default unless the merchant explicitly enables and funds it prospectively; MUCM is optional (0/50/75/100% of base UCB, default 0%).
- PP is spent at eligible merchants/orders in the internal Promo → Funded → Purchased order; the single balance hides class allocation.

### 17.3 PP State

PP moves through explicit product states:

```
PENDING → AVAILABLE → SPENT
```

or:

```
PENDING → REVERSED
```

Refunds and chargebacks may trigger clawback or negative-balance handling. Ledger settlement states (for example, cleared or reconciled) are defined in Phase 3 and Phase 5.1. Gifts/donations move sender PP into escrow and, on finality, convert one-way to the recipient's separate **Payout Balance (EGP)**; declined or timed-out gifts restore the exact original PP lots.

### 17.4 PP Expiry and Forfeiture

- **Promo PP** expires after **24 consecutive months of account inactivity** with at least 30 days' prior notice. There is no cap or program-limit forfeiture of credited PP.
- **Funded PP and Purchased PP** do not expire on a time basis while the account is open and in good standing.
- Account deletion, ban, or termination forfeits remaining PP **without refund**, except where mandatory law requires otherwise.

### 17.5 Economic Guardrail

Total platform-funded incentives per transaction are capped at **50% of the Platform One Fee (POF)**. Any reward feature that would exceed this guardrail is prohibited. The guardrail is enforced by the reward engine and confirmed in Phase 3. Merchant-funded cashback/MUCM and Promo Window budgets are separate from this cap; there is no user-facing monthly cashback cap and no cap/program-limit forfeiture of credited PP.

---

## 18. PP Conversion, Payout Balance, and Attribution Model

### 18.1 Monetary Referral Retired

The monetary referral model is permanently retired: no referral commission, no merchant referral match, no platform subsidy, no referrer tier, no referrer subscription, and no Referral Ledger. A referral/invite code may exist **only as non-financial acquisition attribution** in analytics, creating no financial entry or value.

### 18.2 Gifts and Donations — PP to Payout Balance

Only designated gifting and donation flows convert PP into withdrawable value, and only one way:

- **Sender age:** 18+ (local age of majority; 19+ South Korea) to buy PP or send gifts/donations.
- **Funding:** any PP class may fund a gift or donation; spend order Promo → Funded → Purchased applies.
- **Gifts (chat/story):** 72-hour escrow; release converts the full gift at the disclosed conversion commission to the recipient's Payout Balance; decline or timeout restores exact original PP lots.
- **Donations:** user-chosen amount, minimum EGP 5, 7-day recipient decline window; provisional non-withdrawable credit (`PENDING_DECLINE`); decline restores exact original PP lots.
- **Conversion commission:** default **50% all-in** (“typically around 50%”), versioned, disclosed before send, and prospective on change. The former 5% social platform fee and separate 2% Aura withdrawal fee are retired.
- **Recipient balance:** a separate **Payout Balance (EGP)** ledger. It is not spendable at merchants, not transferable or giftable, not convertible back to PP, and not a PP class.

### 18.3 Payout Balance Holds and Withdrawal (Stage 2)

- **Origin holds from conversion finality:** Promo-origin **T+14**, Funded-origin **T+21**, Purchased-origin **T+30**; mixed-source conversions split proportionally by origin lot. Donations add the 7-day decline window before the origin hold.
- **Withdrawal is OFF at MVP** and **Stage 2 only**, through a CBE-licensed remittance/payout partner to the recipient's own verified PayPal or Egyptian bank account (name match; no third-party payout), minimum **EGP 100**, with recipient age/KYC/AML (KYC Tier 1 ≤ EGP 10,000/month; Tier 2 enhanced limits). Processor/bank/FX fees are disclosed pass-through; there is no separate Aura withdrawal fee.
- **MVP accrual:** social conversion may credit a non-withdrawable Payout Balance at MVP only if legal confirms accrual is permissible; otherwise gifting/conversion defers to Stage 2.
- Funds are safeguarded with the licensed partner; Aura never holds customer payout funds as operating float.

### 18.4 Anti-Abuse

No self-gifting, self-chat, self-donation, gift rings, third-party resale, or trading. Recipient velocity caps: gross received gifts/donations ≤ EGP 50,000/day and ≤ EGP 500,000/month across all senders, before commission. Promo-funded gifts receive the same commission, KYC, hold, velocity caps, and clawback.

---

## 19. Virtual Item, Payout, and Funding Separation

PP classes, Payout Balance, cashback funding sources, and acquisition attribution remain separately identifiable:

The system must be able to answer:

- How much PP was generated, in which class, and who funded it (Aura Promo or merchant)?
- Why was it generated, and which transaction caused it?
- Was it reversed, clawed back, expired, or forfeited?
- Was it spent, and in what internal order?
- Was it converted through a gift/donation, at what commission, and with which origin holds?
- Was it user cashback, merchant-funded cashback, or Aura Promo?
- Which Promo Window and budget applies to this `(user_id, merchant_id)` pair?

This is required for both financial integrity and product analytics. PP is not withdrawable; Payout Balance is not spendable or transferable.

---

## 20. Social Model

Businesses can publish social content: text, image, activity reference, product reference, service reference, and CTA.

### 20.1 Social CTAs

Supported CTA types:

```
Buy
Claim Offer
Book Now
Learn More
```

### 20.2 Social Relationship

Users can follow businesses, like posts, comment, share posts, and open related activities.

### 20.3 Moderation

Social content is subject to automated screening where available, platform moderation, reporting, and removal.

---

## 21. Engagement Model

- **Save** — A user saves an activity for future consideration.
- **Follow** — A user follows a business.
- **Share** — A user shares an activity or post via a tracked destination.
- **Like** — A user expresses lightweight interest.
- **Comment** — A user participates in public conversation subject to moderation.

---

## 22. Notifications

### 22.1 Transactional

Payment confirmed, order ready, PP cashback credited, PP spent, gift/donation status, Payout Balance conversion (where live), Promo PP expiry notice (≥30 days), activity fulfillment, important account actions. Transactional notifications are part of the product's functional communication layer.

### 22.2 Promotional

New merchant activity, campaign promotion, targeted merchant notification, sponsored discovery notification where permitted. Promotional communication is governed by applicable commercial, consent, and privacy rules (see Phase 2 §9).

---

## 23. Merchant Marketing Model

### 23.1 Organic

Free discovery through Map, Search, Explore, Social, and followers.

### 23.2 Paid

Potential commercial products: Promotional Push, Banner Ads, Sponsored Discovery. These are separate from organic ranking.

---

## 24. Merchant Subscription Model

The merchant software model includes:

| Plan | Core Purpose |
|---|---|
| Free | Marketplace participation |
| Growth | Advanced merchant software |
| Scale | Advanced operations + analytics |
| Enterprise | Custom commercial infrastructure |

Subscriptions sell **software entitlements only**. No plan changes POF, cashback eligibility or formula, MUCM, PP class, or a Promo Window. There are no referrer plans. Exact entitlements are defined in Phase 3.1 and enforced through Phase 5.

**Consumer access subscriptions and per-use fees (Decision #214).** Consumers likewise receive usage entitlements: each core feature includes a free limit (e.g. 2 game creations/day, 2 hosted group events/month, 2 supervised Date meetups/month for 18+ users); past the limit a consumer either subscribes to the platform for expanded/unlimited access across features or pays a one-time per-feature fee. A consumer subscription buys **usage access only** — it never changes POF, cashback, MUCM, PP class, or a Promo Window, and sponsored-game entry is always free and outside all limits. Businesses follow the same pattern on premium features: limited-time trial, then tier upgrade or per-use fee set in the console. All counters and checks are server-side; amounts are Phase 3 parameters.

---

## 25. AI Product Model

AI is a merchant product capability.

- **AI Core** — Business questions, catalog explanations, recommendations, hours/location/contact.
- **AI Sales / Booking** — Booking assistance, lead qualification, support, follow-up, order assistance.
- **AI Enterprise** — Custom integrations, high-volume usage, SLA, advanced workflows.

Detailed AI UX and system behavior are deferred to later phases.

---

## 26. Merchant Analytics Model

Every merchant should be able to understand the commercial funnel.

**Discovery:** impressions, views, visits.

**Engagement:** saves, follows, shares, comments.

**Commerce:** claims, bookings, purchases, revenue, refunds.

**Retention:** repeat customers, repeat transactions, customer return rate.

**Campaign:** spend, reach, clicks, conversions, attributed revenue.

**AI:** sessions, questions, escalations, conversion outcomes.

Not every metric is available in MVP.

---

## 27. Commercial Object Relationships

At a conceptual level:

```
Business
  ├── Locations
  ├── Staff
  ├── Catalog
  │     ├── Products
  │     ├── Services
  │     └── Packages
  ├── Activities
  ├── Posts
  ├── Orders
  ├── Transactions
  ├── Campaigns
  └── AI Configuration
```

Users connect to:

```
User
  ├── Saves
  ├── Follows
  ├── Transactions
  ├── PP Balance (one visible balance; internal Promo/Funded/Purchased classes)
  ├── Payout Balance (separate EGP ledger; Stage 2 withdrawal)
  ├── Attribution (non-financial, analytics only)
  ├── Notifications
  └── Social Activity
```

There is no Referral object in the commercial model. Promo Window state is tracked per verified `(user_id, merchant_id)` pair.

---

## 28. Core User Journeys

### Journey 1 — Discovery Only

```
Open Aura → Map → Activity → Evaluate → Exit / Save / Follow
```

Success does not always require an immediate transaction.

### Journey 2 — Purchase

```
Map → Activity → Business → Product → Checkout → Payment → Completion → Reward
```

### Journey 3 — Booking

```
Map → Activity → Service → Available Slot → Checkout → Payment → Booking Confirmation
```

### Journey 4 — Claim and Redeem

```
Map → Activity → Claim → Confirmation → Visit → QR / Merchant Scan → Redeemed
```

### Journey 5 — PP Spend and Gift/Donation Conversion

```
PP Earned → PP Balance → Spend at Eligible Merchant (Promo → Funded → Purchased)
                 │
                 └── Gift / Donation → Escrow (72h) or 7-day Donation Decline
                         ├── Decline/Timeout → Exact Original PP Lots Restored
                         └── Finalize → 50% Default All-In Conversion Commission
                                      → Recipient Payout Balance (EGP; origin holds)
                                      → Stage 2 Only: KYC + Withdrawal (min EGP 100)
```

There is no referral journey. Invite/share links may carry a non-financial attribution code for analytics only.

### Journey 6 — Merchant Activation

```
Merchant Onboarding → Verification → Business Profile → Catalog → Activity → Publish → Discovery → Transaction → Analytics
```

### Journey 7 — Random to Real-Life Action (Decision #214)

```
Open Aura → Random (filter by preference) → One Nearby Item (story / event / game / discount / C2C product / job)
→ Open or Skip (bounded) → Join / Buy / Apply / Attend → Offline Action Completed → Reward / Return
```

### Journey 8 — Play a Map Game (Decision #214)

```
Creator Creates Game (within free daily creation limit, subscription, or per-game fee)
→ Opponent/Participants Join Free → Dedicated Game-Mode Map (live GPS + voice, session consent)
→ Race to Finish / Checkpoint / Hide-and-Seek Completes → Result + Social Reward → Location Discarded at Game End
```

Sponsored variant: `Business/Org/Platform Creates Sponsored Game → Free Entry (distinct badge) → Sponsor-Funded Prize (coupon / medal / prize)`.

Normal users cannot create sponsored games or money challenges; no participant fee exists for regular games.

### Journey 9 — Group Event and Supervised Date (Decision #214)

```
Host Creates Group Event (2/month free hosting, then subscription/per-event fee) → Nearby Users Join Free → Meet at Place/Time
Date (18+ only): Participant Requests Date → Trusted Contact Accepts Supervision in App → Meetup (live location visible to trusted contact during event only) → Ends / Reporting available
```

### Journey 10 — Sell, Buy, Hire (Decision #214)

```
Sell: Individual Seller Lists Owned Item → Buyer Purchases (individual-seller economics, no cashback)
Buy: Merchant Link Commerce (existing flow) or C2C purchase
Hire (person): Poster Sets EGP Bid in Escrow → Worker Accepts → Task Completed → Escrow Released (dispute path applies)
Hire (business): Business Posts Job → Applicants Apply Free → Successful Hire → Fixed Per-Hire Fee Charged to Business (console-configured)
```

---

## 29. Merchant Success Definition

A merchant is considered **activated** when the merchant has:

1. Completed verification.
2. Completed the minimum profile.
3. Published at least one activity.
4. Received discovery exposure.
5. Completed at least one measurable customer action.

A stronger commercial activation state exists when the merchant completes a transaction attributed to Aura.

---

## 30. User Activation Definition

A user is considered **activated** when they:

1. Create an account.
2. Access discovery.
3. View at least one business or activity.
4. Perform a meaningful action.

A stronger commercial activation state requires a meaningful action plus a completed transaction.

---

## 31. Marketplace Activity Definition

A marketplace is considered active when it has measurable activity across supply, user demand, discovery, and commerce.

The exact threshold is defined in Phase 4. Phase 2.1 intentionally avoids hard-coding a single marketplace success number.

---

## 32. Product Conditions for Validation

Phase 2.1 does not define validation methodology. Phase 2's V1–V4 framework and Phase 4's metric system own that. Phase 2.1 defines the **product capabilities that must exist** in order for validation to be possible.

| ID | Product Condition | Enables |
|---|---|---|
| **PC-001** | Users can access discovery and understand the value of live local activities. | Phase 2 V1–V2 |
| **PC-002** | Activities present enough information for users to comprehend what they are and what action to take. | Phase 2 V2–V3 |
| **PC-003** | Businesses can create, publish, and manage activities without manual platform intervention. | Phase 2 V1, V4 |
| **PC-004** | Businesses can see measurable outcomes (visits, claims, transactions) attributable to Aura. | Phase 2 V4 |
| **PC-005** | A meaningful share of discovery sessions can produce a trackable action. | Phase 2 V3 |
| **PC-006** | Users can move from activity interaction to a measurable transaction through a supported payment path. | Phase 2 V3 |
| **PC-007** | Users see PP as a virtual item (PP amount + EGP-equivalent value, one balance) without exposure to internal PP classes, formula rates, or conversion-lot details. | Phase 2 V4 |
| **PC-008** | Merchants can determine whether Aura produced measurable value. | Phase 2 V4 |
| **PC-009** | Successful discovery and PP reward-spend experiences can produce repeat usage. | Phase 2 V4 |
| **PC-010** | Real transaction behavior remains compatible with the Phase 3 v2 economic model, the 50% POF incentive guardrail, the Virtual Items Policy, and the six-ledger architecture. | Phase 3 |

---

## 33. Product Acceptance Criteria

Phase 2.1 is considered product-complete when the following are precisely defined:

**User:** identity, discovery, activities, commerce, PP rewards (one balance; internal classes), PP spend, gift/donation conversion (where live), Payout Balance (Stage 2), non-financial attribution (analytics only), engagement, notifications — with age gates (18+ local majority; 19+ South Korea) for PP purchase/gifting and Stage-2 withdrawal KYC.

**Merchant:** identity, storefront, catalog, activities, commerce, analytics, commercial settings.

**Platform:** discovery, payments, financial events, six-ledger architecture, PP rewards, Promo Window lifecycle, conversion/Payout Balance, risk, moderation, subscriptions, advertising architecture, compliance.

**Expansion (Decision #214):** Random bounded discovery, Play map games (regular vs. sponsored), Group Events, supervised Date actors/flows, C2C Sell/Buy, Hire/Get Hired, and the Entitlements system (free limits, consumer subscription, per-use fees, business trials) — each with actors, journeys, safety mechanics, and staging defined in §§4–5, 10.7, 24, 28, and 34.

**Cross-System:** object relationships, state transitions, major user journeys, reward ownership, commercial ownership, measurable outcomes.

---

## 34. MVP Functional Priority

### P0 — Required to Prove the Marketplace

```
Authentication
Business onboarding
Business profile
Activities
Map
Discovery
Search
Business page
Catalog
Checkout
Payment
Orders
Transactions
Basic redemption
PP cashback (Promo + Funded)
PP spend (single balance)
PP ledger (classes hidden)
Non-financial attribution analytics (no financial entry)
Merchant financial view
```

P0 blocks launch.

### P1 — Required for a Strong MVP

```
Basic analytics
Save
Follow
Share
Comments
Notifications
Basic social feed
Merchant staff roles
Merchant cashback configuration (post-window opt-in, MUCM, cover mode, cost simulator)
Merchant Promo Window dashboard (in-window customer count; no customer classes or Payout details)
Refund handling
Basic risk controls
Compliance & Privacy flows
Random bounded discovery (Decision #214; filters, no Date, no feed)
Group Events hosting/joining (hosting free-limit + entitlements)
C2C Sell/Buy for owned items (individual-seller economics)
Consumer entitlements: free-limit counters, subscription, per-use fees
```

P1 may ship slightly after launch but before commercial scale.

### P2 — Deferred / Post-MVP

```
Advanced AI
Advanced advertising
Sponsored discovery
Advanced scoring
Missions
Streaks
Advanced loyalty
Enterprise
Advanced benchmarking
Complex multi-location management
Advanced merchant automation
Gift/donation conversion commission on Android/web (only if legal confirms MVP non-withdrawable accrual; otherwise Stage 2)
Payout Balance withdrawal (Stage 2 only; licensed remittance partner; KYC Tier 1/2)
Purchased PP (Stage 2, licensing-gated; store-vs-web pricing)
Virtual card POS (Stage 2, licensing-gated; no cash withdrawal)
iOS social monetization (decision-gated)
Play map games — regular user-created (after events infrastructure) and sponsored business/org/platform games (Decision #214)
Supervised Date (18+, trusted-contact safety gate; legal sign-off required before launch)
Hire / Get Hired (person tasks with EGP escrow; business job posts with per-successful-hire fee)
User-vs-user money/PP game wagering (Stage 2 only, fail-closed pending written legal opinion; normal users can never run sponsored games or money challenges)
```

---

## 35. Non-Goals of Phase 2.1

This phase does not finalize screen-by-screen UX, visual design, database schema, infrastructure topology, deployment architecture, source-code structure, exact API contracts, exact technology versions, complete GTM execution, complete validation scoring thresholds, or specific financial rates.

Those are delegated to later phases.

---

## 36. Traceability

| Product Area | Source Phase |
|---|---|
| Product positioning | Phase 1 |
| Market problem | Phase 2 |
| Product structure | Phase 2.1 |
| Transaction economics | Phase 3 |
| Revenue sources | Phase 3.1 |
| Validation metrics | Phase 4 |
| Go-to-market | Phase 4.1 |
| Commercial rules | Phase 5 |
| Technical product rules | Phase 5.1 |
| User UX | Phase 6 |
| Business UX | Phase 6.1 |
| Technology | Phase 7 |
| Architecture | Phase 7.1 |
| Implementation | Phase 7.2 |
| Repository / infrastructure | Phase 7.3 |

This document is intentionally the bridge between strategy and detailed specification.

---

## 37. Final Product Definition

```
                 AURA
          LOCAL COMMERCE LAYER
                   │
        ┌──────────┼──────────┐
        │          │          │
    DISCOVERY   COMMERCE   RELATIONSHIP
        │          │          │
       Map       Buy        Follow
     Search      Book       Save
    Explore     Claim       Share
                Pay        Social
                Redeem
                   │
            PP REWARD & SPEND
                   │
        PP Balance (one visible)
        Promo / Funded / Purchased (internal)
                   │
         Gift / Donation (18+)
                   │
        Payout Balance (EGP, Stage 2 withdrawal)
                   │
              MEASUREMENT
                   │
           Merchant Analytics
                   │
  REAL-LIFE EXPANSION (Decision #214)
                   │
 Random · Play (regular/sponsored) · Group Events · Date (18+, supervised)
 Sell/Buy (C2C) · Hire/Get Hired · Entitlements (limits → subscribe or per-use)
                   │
           COMMERCIAL LAYERS
                   │
       Subscription / Ads / AI
                   │
              Enterprise
```

Non-financial acquisition attribution is analytics-only and is not a reward or commercial layer. The monetary referral architecture is retired.

The product's central relationship remains:

```
Business → Activity → Discovery → Action → Transaction → Reward → Retention → Merchant Value
```

Everything else must strengthen it, monetize it, measure it, or scale it.

---

## 38. Phase 2.1 Completion Status

**Status:** Complete.

Phase 2.1 establishes the formal product definition, actors, product domains, core objects, core journeys, product behavior, MVP priorities, product conditions for validation, commercial integration, and traceability into later phases.

The next phase is:

> **Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition)**

which defines the authoritative financial model for Aura.

---

**End of Phase 2.1 — Product Definition, Validation & Specification**
