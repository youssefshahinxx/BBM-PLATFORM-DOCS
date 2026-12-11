# Aura — Location-Based Commerce & Discovery Platform

## Phase 2.1 — Product Definition, Validation & Specification

**Document Type:** Public-Facing Product Specification
**Status:** Definitive
**Parent Document:** Phase 1 — Product Strategy & Technical Definition
**Previous Phase:** Phase 2 — Problem Validation & Market Evidence
**Related Documents:** Phase 3 — Business Model & Economics; Phase 3.1 — Monetization Architecture & Revenue Sources; Phase 4 — Validation Framework & Success Metrics; Phase 5 — Commercial & Product Rules
**Chronology:** Follows Phase 2 — Problem Validation & Market Evidence

**Purpose:** Convert Aura's validated strategic direction into a precise, implementation-facing product definition without prematurely defining UX, technical architecture, or financial rates.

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
5. Rewards & Referrals
6. Engagement, Social & Communication

Supporting systems include Analytics, Notifications, AI, Advertising, Subscriptions, Risk & Moderation, Finance, and Compliance & Privacy. Not all supporting systems are MVP features.

**Phase 2.1 does not define financial rates.** Cashback percentages, referral commission rates, merchant match values, and platform subsidy formulas are defined in Phase 3 and Phase 3.1. Phase 2.1 defines only product-level principles and behavior.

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

It combines characteristics of maps, local discovery, digital storefronts, social content, commerce, rewards, customer acquisition, advertising, and merchant software. None of these categories independently defines Aura.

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

**P2.1-005 — Rewards Support Behavior.** Rewards encourage acquisition, transaction, and retention rather than becoming the entire product proposition.

**P2.1-006 — Merchant Value Must Be Measurable.** A merchant must be able to understand what Aura produced.

**P2.1-007 — Organic Discovery Remains Meaningful.** Paid promotion may exist, but it must remain distinguishable from organic relevance.

**P2.1-008 — Product Rules Are Centralized.** Financial, reward, referral, and commercial rules are platform-controlled rather than reimplemented independently by each feature.

**P2.1-009 — MVP Proves the Core Loop.** Secondary capabilities must not prevent validation of the main discovery-to-transaction system.

**P2.1-010 — Regulatory Compliance Is Non-Negotiable.** Consent, data rights, tax, and payment regulation shape the product from day one. See Phase 2 §9.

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
| Commerce | Orders, payment, redemption | Yes |
| Rewards | Cashback | Yes |
| Referrals | Acquisition rewards | Yes, controlled |
| Social | Posts, follows, saves, comments | Basic |
| Notifications | Transactional + controlled promotional | Yes |
| Analytics | Business performance | Basic |
| Risk | Fraud, abuse, and abuse prevention | Yes |
| Finance | Ledger, reconciliation, tax | Yes |
| Compliance & Privacy | Consent, DSRs, PDPL alignment | Yes |
| Advertising | Merchant promotion | Deferred / staged |
| Subscriptions | Merchant / referrer software plans | Staged |
| AI | Merchant assistant | Deferred |
| Enterprise | Advanced commercial operations | Deferred |
| Advanced scoring | Business / user intelligence | Deferred |
| Missions | Engagement / promotion | Deferred |
| Streaks | Retention mechanism | Deferred |

---

## 5. Users & Actors

### 5.1 Consumer User

The standard Aura user can discover businesses, view activities, save activities, follow businesses, interact with content, purchase, book, reserve, claim, receive rewards, and manage their account.

### 5.2 Referrer

A referrer is a consumer user who has satisfied the platform-defined referral qualification. Referrer capabilities are an extension of the consumer account, not a separate account type.

A qualifying user can generate a referral identity, share referrals, see referral performance, and earn qualifying referral rewards.

MVP uses a **single global referrer tier**. Merchant-specific tiering is deferred to a later phase.

### 5.3 Merchant Owner

The merchant owner controls the business account. The owner can manage business information, staff, catalog, activities, commerce settings, referral participation, subscriptions, and enabled commercial products, and can access financial activity and analytics.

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

---

## 6. Identity & Account Model

### 6.1 User Identity

Every consumer is associated with one Aura identity, including authentication credentials, profile, account status, preferences, reward state, transaction history, and engagement history.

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
- Available payment method

Platform internal fees are not silently inserted into the user's payable amount unless the applicable commercial rule explicitly makes them customer-facing.

---

## 16. Payment Definition

The user may pay through an approved payment provider. Initial provider target: **Paymob**.

The platform treats the provider as an external dependency. The Phase 1 **Payment Clearing sub-ledger** reconciles provider settlement, chargebacks, and clearing events.

### 16.1 Payment Confirmation

Payment is confirmed only after the backend verifies a provider event. The frontend cannot mark a transaction as paid.

### 16.2 Payment Failure

Failed payments must leave the order unpaid, avoid reward credit, avoid revenue recognition, and avoid referral reward generation.

---

## 17. Reward Model

Rewards are controlled by Aura's central reward engine. The reward engine supports cashback, referral rewards, performance promotions, and future loyalty mechanics.

**Exact rates, eligibility thresholds, and exposure limits are defined in Phase 3 and Phase 3.1.** Phase 2.1 defines product-level behavior only.

### 17.1 Cashback

Cashback is calculated by Aura's central reward engine from the platform-defined transaction economics. Users become eligible for cashback on qualifying transactions per Phase 3 rules.

### 17.2 Cashback Presentation

Users see the actual **EGP reward amount**. Merchants see the complete financial breakdown.

### 17.3 Cashback State

Cashback moves through explicit product states:

```
PENDING → AVAILABLE → SPENT
```

or:

```
PENDING → REVERSED
```

Refunds and chargebacks may trigger clawback. Ledger settlement states (for example, cleared or reconciled) are defined in Phase 3.

### 17.4 Cashback Expiry

Cashback does not expire during active use. If an account is inactive for **24 consecutive months**, cashback credits may expire with prior notice, subject to applicable legal requirements.

### 17.5 Economic Guardrail

Total platform-funded incentives per transaction are capped at **50% of the Platform One Fee (POF)**. Any reward feature that would exceed this guardrail is prohibited. The guardrail is enforced by the reward engine and confirmed in Phase 3.

---

## 18. Referral Model

Referral is a customer-acquisition mechanism layered on top of the marketplace.

**Exact rates and thresholds are defined in Phase 3 and Phase 3.1.** Phase 2.1 defines product-level behavior only.

### 18.1 Referrer Qualification

A consumer becomes eligible to refer after satisfying the platform-defined qualification requirement. The precise threshold is defined in Phase 3.

### 18.2 Referral Attribution

A referred user is associated with a single referrer according to the first valid attribution. Attribution rules, including any merchant-specific attribution, are defined in Phase 3.

### 18.3 Monetary Reward Window

Referral monetary rewards apply within a platform-defined reward window that combines a purchase-count limit and a time limit. Analytics attribution may persist beyond the monetary window.

### 18.4 Referral Qualification

A referred transaction must satisfy the platform-defined minimum threshold, complete successfully, not be refunded, not be charged back, and not be identified as fraudulent.

### 18.5 Referral Tier Progression

MVP uses a **single global referrer tier**. All qualifying referrers receive the same platform-defined referral commission rate. Merchant-specific tiering and multi-tier progression are deferred to a later phase.

### 18.6 Merchant Match

Merchant-funded referral matching is **optional**. The MVP default is **0%**. Merchants may opt into higher matching values within platform-approved options defined in Phase 3.

### 18.7 Platform Onboarding Subsidy

Aura may subsidize merchant onboarding during a defined early window. The subsidy structure, duration, and cap are defined in Phase 3.

---

## 19. Reward and Referral Separation

Cashback and referral rewards remain separately identifiable.

The system must be able to answer:

- How much reward was generated?
- Who funded it?
- Why was it generated?
- Which transaction caused it?
- Was it reversed?
- Was it user cashback?
- Was it referral compensation?
- Was it merchant-funded?
- Was it platform-funded?

This is required for both financial integrity and product analytics.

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

Payment confirmed, order ready, cashback credited, referral earned, activity fulfillment, important account actions. Transactional notifications are part of the product's functional communication layer.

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

Exact entitlements are defined in Phase 3.1 and enforced through Phase 5.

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
  ├── Rewards
  ├── Referrals
  ├── Notifications
  └── Social Activity
```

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

### Journey 5 — Referral

```
Personal Purchase → Referrer Enabled → Share → New User → Qualifying Transaction → Referral Reward → Merchant Match (optional) → Reward Credit
```

### Journey 6 — Merchant Activation

```
Merchant Onboarding → Verification → Business Profile → Catalog → Activity → Publish → Discovery → Transaction → Analytics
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
| **PC-007** | Users see reward outcomes as concrete values without exposure to Aura's internal financial formulas. | Phase 2 V4 |
| **PC-008** | Merchants can determine whether Aura produced measurable value. | Phase 2 V4 |
| **PC-009** | Successful discovery and reward experiences can produce repeat usage. | Phase 2 V4 |
| **PC-010** | Real transaction behavior remains compatible with the Phase 3 economic model and the 50% POF incentive guardrail. | Phase 3 |

---

## 33. Product Acceptance Criteria

Phase 2.1 is considered product-complete when the following are precisely defined:

**User:** identity, discovery, activities, commerce, rewards, referrals, engagement, notifications.

**Merchant:** identity, storefront, catalog, activities, commerce, analytics, commercial settings.

**Platform:** discovery, payments, financial events, rewards, risk, moderation, subscriptions, advertising architecture, compliance.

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
Cashback
Referral attribution
Reward ledger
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
Merchant referral configuration
Refund handling
Basic risk controls
Compliance & Privacy flows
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
                REWARD
                   │
             Cashback
             Referrals
                   │
              MEASUREMENT
                   │
           Merchant Analytics
                   │
           COMMERCIAL LAYERS
                   │
       Subscription / Ads / AI
                   │
              Enterprise
```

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

> **Phase 3 — Business Model & Economics**

which defines the authoritative financial model already established for Aura.

---

**End of Phase 2.1 — Product Definition, Validation & Specification**
