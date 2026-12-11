# Aura — Phase 3.1: Monetization Architecture & Revenue Sources

**Date:** September 22, 2026<br>
**Document Status:** Locked Specification<br>
**Parent Document:** Phase 3 — Business Model & Economics<br>
**Related Document:** Phase 5 — Commercial & Product Rules v2 

---

# 1. Purpose

Phase 3 defines Aura's transaction economics.

Phase 3.1 extends that model by defining **where Aura can generate revenue across the entire product**.

The objective is not to monetize every feature.

The objective is to establish a small number of durable revenue engines that:

1. are understandable,
2. are scalable,
3. have controlled variable costs,
4. do not create unnecessary regulatory exposure,
5. do not damage the consumer product,
6. do not weaken organic discovery,
7. and do not depend on one single revenue stream.

---

# 2. Revenue Architecture

Aura's revenue model is divided into five commercial layers.

```text
LAYER 1 — TRANSACTION
Platform One Fee

LAYER 2 — RECURRING SOFTWARE
Merchant subscriptions
Referrer subscriptions
AI subscriptions / add-ons

LAYER 3 — MERCHANT MARKETING
Promotional Push
Banner Ads
Sponsored Discovery

LAYER 4 — ENTERPRISE
Enterprise contracts
Implementation
Integrations
SLA / support

LAYER 5 — FUTURE COMMERCIAL PRODUCTS
Mission campaign management
Advanced APIs
Aggregate benchmark products
```

The first four layers are approved commercial directions.

The fifth layer remains subject to validation and later release approval.

---

# 3. Revenue Source Master Registry

| Revenue Source             | Customer            | Model                     | Status                    | Revenue Type         |
| :------------------------- | :------------------ | :------------------------ | :------------------------ | :------------------- |
| Platform One Fee           | Merchant            | % of MNS                  | **Core**                  | Transaction          |
| Merchant Growth            | Merchant            | Monthly subscription      | **Core**                  | Recurring            |
| Merchant Scale             | Merchant            | Monthly subscription      | **Core**                  | Recurring            |
| Enterprise                 | Merchant            | Custom                    | **Core**                  | Recurring / Contract |
| Referrer Pro               | Referrer            | Monthly subscription      | **Approved**              | Recurring            |
| Referrer Advanced          | Referrer            | Monthly subscription      | **Approved**              | Recurring            |
| Referrer Elite             | Referrer            | Monthly subscription      | **Approved**              | Recurring            |
| Promotional Push           | Merchant            | CPM / campaign            | **Core**                  | Marketing            |
| Banner / Time-Limit Ads    | Merchant            | CPM                       | **Core**                  | Advertising          |
| Sponsored Discovery        | Merchant            | Sponsored CPM             | **Approved**              | Advertising          |
| AI Business Assistant      | Merchant            | Monthly add-on            | **Approved**              | Software             |
| AI Sales / Booking         | Merchant            | Monthly add-on            | **Approved**              | Software             |
| Enterprise AI              | Enterprise Merchant | Custom                    | **Approved**              | Software             |
| Mission Campaign Suite     | Merchant            | Future fee/subscription   | **Deferred**              | Campaign Software    |
| Integration / API Services | Enterprise          | Setup + contract          | **Deferred / Enterprise** | Services             |
| Aggregate Benchmarking     | Merchant            | Subscription / Enterprise | **Deferred**              | Analytics            |
| Chat as Payment (Gift)     | User                | Platform % of chat gift revenue | **Approved**        | Social / Transaction-like |
| Streaming Donations        | User                | Platform % of donation revenue | **Approved**         | Social / Transaction-like |

---

# 4. Revenue Source #1 — Platform One Fee

The POF remains Aura's primary transaction revenue source.

```text
POF = MNS × effective_pof_rate
```

### POF schedule (category ladder — Phase 3 v2)

| ID | Category | Rate |
| :- | :----- | :--: |
| C1 | Food & Beverage / Cafés / Restaurants | 8.5% |
| C2 | Beauty, Wellness & Personal Care | 8.5% |
| C3 | Retail & General Merchandise | 8.0% |
| C4 | Home, Maintenance & Repair Services | 7.0% |
| C5 | Health, Education, Fitness & Professional Services | 7.0% |
| C6 | Events, Entertainment & Nightlife | 6.0% |
| C7 | Travel, Hotels & Packages | 6.0% |
| C8 | Electronics & High-Value Goods | 5.0% |
| C9 | Furniture & Home Appliances | 4.0% |
| C10 | Vehicles, Motorcycles & Auto Parts | 3.0% |
| C11 | Real Estate (Rental, Sale, Brokerage) | 2.5% |

The rate is assigned by the **category of the listed item** (see Phase 3.3 §3.1). There is no volume-tier system; the highest rate is 8.5% and the base is 2.5%.

Floor rules:

- No effective POF may exceed 8.5% (C1 / C2).
- Per-category Guardrail A floors apply as defined in Phase 3 (§2.3): 4.25% of MNS down to 1.25% of MNS (C11).
- Subscription plans no longer affect POF (see §5.2); there is no subscription discount axis.

---

## 4.1 Why POF Is the Core Revenue Engine

POF is structurally preferable to a large number of small merchant charges because:

* it scales with merchant success,
* it aligns Aura revenue with marketplace activity,
* it creates no separate merchant billing complexity,
* and it funds the core transaction economics.

Aura should therefore continue to treat POF as the financial backbone of the marketplace.

---

# 5. Revenue Source #2 — Merchant Subscriptions

Merchant subscriptions monetize software value rather than forcing Aura to increase transaction fees.

## 5.1 Price Card

| Plan           |     Monthly Fee |   POF Discount |
| :------------- | --------------: | -------------: |
| **Free**       |           EGP 0 |           0 pp |
| **Growth**     |       EGP 2,500 |       −0.25 pp |
| **Scale**      |       EGP 7,500 |       −0.75 pp |
| **Enterprise** | From EGP 20,000 | Up to −1.00 pp |

---

## 5.2 Free

Includes:

* Business profile
* Basic activities
* Basic catalog
* Core discovery
* Basic transactions
* Standard merchant analytics
* Basic customer interactions

Purpose:

```text
Activation
↓
Merchant adoption
↓
GMV
↓
Conversion to paid software
```

The Free plan is an acquisition layer, not the target revenue layer.

---

# 6. Merchant Growth

**EGP 2,500 / month**

Includes:

* Enhanced analytics
* Advanced activity controls
* Promotional campaign tools
* Basic AI Assistant access or discounted AI add-on
* Customer insights
* Advanced reporting
* Saved audience segments
* Mission/campaign tooling
* Priority support

Objective:

> Convert successful merchants from transaction-only users into recurring software customers.

---

# 7. Merchant Scale

**EGP 7,500 / month**

Includes everything in Growth plus:

* Advanced analytics
* Business Performance Score insights
* Advanced customer segmentation
* Advanced campaign tools
* AI automation access
* Multi-staff roles
* Multi-location support foundations
* Advanced reporting
* Priority commercial support
* Higher marketing limits

The Scale plan is the primary software monetization tier for established merchants.

---

# 8. Enterprise

**Minimum target: EGP 20,000/month**

Final price is contract-specific.

Enterprise may include:

* Multi-location
* Dedicated support
* SLA
* Custom integrations
* API access
* Advanced AI
* Custom analytics
* Custom reporting
* Large campaign budgets
* Dedicated onboarding
* Commercial commitments

Enterprise contracts may also include one-time implementation fees.

---

# 9. Revenue Source #3 — Referrer Subscriptions

Referrers are monetized through professional tooling rather than by selling permanently higher transaction commission rates.

## 9.1 Price Card

| Plan     |     Monthly Fee | Rewardable Referred Users / Month |
| :------- | --------------: | --------------------------------: |
| Free     |           EGP 0 |                                25 |
| Pro      |         EGP 500 |                               100 |
| Advanced |       EGP 1,500 |                               300 |
| Elite    |       EGP 4,000 |                             1,000 |
| Business | From EGP 10,000 |                            Custom |

The plans do **not** change:

* RC percentage
* UCB percentage
* merchant match
* platform subsidy

---

## 9.2 Free

Purpose:

* create referrals,
* prove the referral mechanism,
* grow the network,
* create future paid demand.

---

## 9.3 Pro — EGP 500

Includes:

* Higher referral volume
* Earnings analytics
* Referral performance history
* Campaign tracking
* Advanced referral dashboard

---

## 9.4 Advanced — EGP 1,500

Adds:

* Larger referral capacity
* Merchant-level performance analytics
* Audience management
* Referral campaign tools
* Advanced reports

---

## 9.5 Elite — EGP 4,000

Adds:

* Professional referral management
* High-volume analytics
* Campaign optimization
* Multi-merchant reporting
* Priority support

---

## 9.6 Business — From EGP 10,000

For professional referral organizations, teams, agencies, or network operators.

Custom features may include:

* Team management
* Reporting
* API
* Custom campaigns
* Dedicated support

---

# 10. Revenue Source #4 — Promotional Push

Promotional push is a merchant-funded marketing product.

## 10.1 Launch Price

```text
EGP 75 CPM
```

Minimum campaign spend:

```text
EGP 750
```

Targeting multiplier:

| Targeting   | Multiplier |
| :---------- | ---------: |
| Standard    |       1.00 |
| High-Intent |       1.20 |
| Premium     |       1.50 |

---

## 10.2 Formula

```text
Campaign Cost
=
Delivered Notifications / 1,000
× Base CPM
× Targeting Multiplier
```

The system bills delivered inventory rather than merely requested inventory.

---

## 10.3 Commercial Safety

Promotional push must have:

* explicit merchant budget,
* targeting constraints,
* delivery limits,
* marketing-consent compliance,
* opt-out handling,
* campaign-level reporting.

Aura must not sell unrestricted access to the user notification channel.

---

# 11. Revenue Source #5 — Banner / Time-Limit Advertising

## 11.1 Launch Price

```text
Base CPM = EGP 100
```

Minimum campaign spend:

```text
EGP 1,000
```

Placement multipliers:

| Placement   | Multiplier |
| :---------- | ---------: |
| Standard    |       1.00 |
| Premium     |       1.25 |
| High-Intent |       1.50 |

---

## 11.2 Pricing Formula

```text
Ad Cost
=
Billable Impressions / 1,000
× Base CPM
× Placement Multiplier
```

---

## 11.3 Frequency

The existing Phase 5 frequency protections remain active.

Paid advertising is never allowed to overwhelm normal product use.

---

# 12. Revenue Source #6 — Sponsored Discovery

Sponsored Discovery is a new monetization surface derived from Aura's core map-and-explore product.

It allows a merchant to purchase clearly identified sponsored placement.

Examples:

* Sponsored Map Pin
* Sponsored Explore Card
* Sponsored Search Placement
* Sponsored Category Placement

---

## 12.1 Launch Price

```text
Base CPM = EGP 150
```

Minimum campaign:

```text
EGP 1,500
```

---

## 12.2 Sponsorship Rule

Sponsored content:

```text
MUST be labeled
MUST be paid
MUST be measurable
MUST NOT masquerade as organic
```

Organic ranking and sponsored ranking remain separate systems.

---

## 12.3 Why This Is Important

Aura's core asset is local discovery.

Sponsored discovery therefore monetizes an asset already present in the product rather than introducing a completely unrelated advertising surface.

The system must nevertheless protect organic ranking integrity.

---

# 13. Revenue Source #7 — AI Business Assistant

The AI Assistant converts Aura from a discovery platform into a recurring merchant software product.

## 13.1 AI Core

**EGP 1,500 / month**

Includes:

* Merchant-trained AI assistant
* Arabic + English
* Product/service recommendations
* Hours and location information
* Contact information
* Merchant-defined tone
* Brand guardrails
* Conversation analytics
* Human handoff notification

Monthly usage cap:

```text
2,000 AI sessions
```

---

# 14. AI Sales & Booking

**EGP 3,500 / month**

Includes everything in AI Core plus:

* Booking workflows
* Lead qualification
* Order assistance
* Customer support workflows
* Follow-up automation
* Advanced analytics

Monthly usage cap:

```text
5,000 AI sessions
```

The platform does not allow unlimited model usage at a fixed price.

---

# 15. AI Enterprise

**From EGP 10,000/month**

Custom pricing based on:

* usage,
* locations,
* integrations,
* automation complexity,
* SLA,
* support requirements,
* data requirements.

Enterprise AI may use custom commercial commitments.

---

# 16. AI Overage Policy

Aura does not initially use uncontrolled postpaid AI overage.

When the merchant reaches the included usage limit:

```text
Usage Limit Reached
        ↓
AI functionality pauses
        ↓
Merchant may upgrade
```

Exception:

Enterprise contracts may explicitly authorize metered usage.

### Rationale

This protects Aura from a classic SaaS failure mode:

```text
Fixed subscription
+
unlimited AI usage
=
unbounded variable cost
```

The default commercial model avoids this.

---

# 17. Revenue Source #8 — Enterprise Services

Enterprise customers may be charged for services not included in standard plans.

Examples:

* Implementation
* Custom integrations
* Data migration
* API access
* Custom dashboards
* Dedicated onboarding
* SLA
* Dedicated account support
* Custom AI configuration

---

## 17.1 Implementation Fees

Illustrative starting range:

```text
EGP 5,000 – EGP 25,000
```

Final price determined by project scope.

Large enterprise implementation is custom quoted.

---

# 18. Revenue Source #9 — Mission Commercialization

Missions are primarily a merchant-funded customer-promotion system.

Aura should **not** take part of the merchant's reward budget by default during MVP.

However, the system creates two future monetization opportunities.

### Option A — Mission Suite

Merchant software subscription for:

* Mission templates
* Analytics
* Multiple concurrent missions
* Advanced segmentation
* Campaign reporting

### Option B — Campaign Management Fee

A future merchant-funded fee may apply to advanced promotional missions.

This is deferred until the underlying mission feature demonstrates merchant willingness to pay.

### Decision

```text
Mission reward
=
Merchant-funded

Mission software
=
Potential Aura revenue

Mission reward budget
≠
Aura revenue
```

---

# 19. Revenue Source #10 — Advanced Merchant Analytics

BPS and merchant analytics create a software value layer.

Aura does not charge simply to display a score.

Instead, monetization comes from:

* historical analytics,
* benchmarking,
* trend analysis,
* customer cohorts,
* campaign attribution,
* retention analysis,
* category benchmarks,
* advanced reports.

These capabilities are included progressively in Growth, Scale, and Enterprise.

---

# 20. Revenue Source #11 — Future Aggregate Benchmarking

Aura may eventually offer aggregate market intelligence products.

Examples:

* category benchmark reports,
* neighborhood demand reports,
* anonymized performance benchmarks,
* trend intelligence.

However:

```text
Personal customer data
≠
Commercial product
```

Aura does not sell identifiable user data.

Any future aggregate product requires privacy and legal review before commercialization.

---

# 21. Revenue Sources Explicitly Rejected

The following are **not** part of Aura's revenue model:

## 21.1 Gateway Markup

Aura does not mark up the provider's gateway fee.

```text
Provider Cost
=
Pass-through
```

---

## 21.2 VAT as Revenue

VAT collected from a customer or merchant is not Aura revenue.

---

## 21.3 Cashback Breakage as Planned Revenue

Unused cashback is not counted as planned revenue.

Aura's financial model must work without relying on users forgetting to redeem rewards.

---

## 21.4 Personal Data Sales

Aura does not sell personal user data.

---

## 21.5 Permanent Referral Commissions

Aura does not use lifetime referral commissions as a core monetization or acquisition structure.

---

## 21.6 Unlimited AI

Aura does not offer unlimited AI usage on a low fixed-price plan.

---

## 21.7 Pay-to-Win Organic Ranking

Merchants cannot simply pay to increase organic ranking.

Sponsored placement is a separate surface.

---

# 22. Monetization Stack

The commercial architecture is therefore:

```text
                      AURA REVENUE

                           │
          ┌────────────────┼────────────────┐
          │                │                │
      Transaction      Recurring        Marketing
          │             Software            │
          │                │                │
         POF       Merchant Plans       Push
                       Referrer Plans    Banner
                       AI Plans          Sponsored
          │                │
          └────────────────┼────────────────┘
                           │
                       Enterprise
                           │
                  Custom services
```

---

# 23. Revenue Quality Hierarchy

The sources are not equally important.

| Revenue Source         | Strategic Role                    |
| :--------------------- | :-------------------------------- |
| POF                    | Core marketplace revenue          |
| Merchant subscriptions | Core recurring software           |
| AI add-ons             | High-value recurring software     |
| Advertising            | Scalable merchant marketing       |
| Sponsored Discovery    | High-value discovery monetization |
| Referrer subscriptions | Network monetization              |
| Enterprise             | High-value account revenue        |
| Mission Suite          | Future product monetization       |
| Aggregate Benchmarking | Future strategic revenue          |
| Chat as Payment (User) | User-to-user monetization (small pool) |
| Streaming Donations (User) | User-to-user monetization (small pool) |

The model deliberately avoids making advertising the primary revenue engine.

---

# 24. Commercial Flywheel

Aura's revenue architecture follows this loop:

```text
More merchants
      ↓
More activities
      ↓
More users
      ↓
More transactions
      ↓
More merchant ROI
      ↓
Higher POF revenue
      ↓
More merchants willing to subscribe
      ↓
More merchants willing to advertise
      ↓
More AI adoption
      ↓
Higher merchant retention
      ↓
More transactions
```

The subscription and advertising layers therefore reinforce the transaction marketplace rather than replace it.

---

# 25. Revenue Attribution

Every revenue event must be attributable to exactly one commercial source.

Examples:

```text
Transaction
→ POF

Merchant subscription
→ Merchant subscription revenue

Referrer subscription
→ Referrer subscription revenue

Push campaign
→ Advertising revenue

Banner campaign
→ Advertising revenue

Sponsored pin
→ Sponsored Discovery revenue

AI plan
→ AI software revenue

Enterprise contract
→ Enterprise revenue

Chat gift
→ Chat Gift Revenue

Stream donation
→ Stream Donations Revenue
```

No revenue may be attributed to multiple sources.

---

# 26. Billing and Settlement Rules

## 26.1 Subscriptions

```text
Subscription
↓
Billing Cycle
↓
Invoice / Charge
↓
Entitlement
↓
Revenue Ledger
```

---

## 26.2 Advertising

```text
Campaign Budget
↓
Campaign Delivery
↓
Billable Delivery
↓
Campaign Ledger
↓
Revenue
```

---

## 26.3 AI

```text
AI Plan
↓
Usage Entitlement
↓
Usage Meter
↓
Limit Check
↓
Revenue / Upgrade
```

---

## 26.4 Enterprise

```text
Contract
↓
Implementation
↓
Service Period
↓
Billing
↓
Enterprise Revenue
```

---

# 27. Revenue Guardrails

All revenue features follow these rules:

| Guardrail                       | Requirement                      |
| :------------------------------ | :------------------------------- |
| Currency                        | EGP                              |
| Hidden fees                     | Prohibited                       |
| Double billing                  | Prohibited                       |
| Unbounded AI liability          | Prohibited                       |
| Paid organic manipulation       | Prohibited                       |
| Personal-data sale              | Prohibited                       |
| Gateway markup                  | Prohibited                       |
| VAT counted as revenue          | Prohibited                       |
| Merchant transaction economics  | Must remain within Phase 3 rules |
| Campaign overspend              | Automatically blocked            |
| AI overspend                    | Automatically blocked            |
| Subscription entitlement bypass | Prohibited                       |

---

# 28. Launch Sequencing

## Stage 1 — Core Monetization

Launch first:

```text
1. POF
2. Free Merchant Plan
3. Growth Plan
4. Scale Plan
5. Promotional Push
6. Banner Advertising
```

These are the simplest monetization mechanisms and rely on already-required marketplace functionality.

---

## Stage 2 — Network and Software Monetization

Add:

```text
7. Referrer subscriptions
8. AI Core
9. AI Sales / Booking
10. Sponsored Discovery
```

These should launch after the respective product behaviors have demonstrated sufficient usage.

---

## Stage 3 — Enterprise

Add:

```text
11. Enterprise plans
12. Enterprise AI
13. Custom integrations
14. Implementation services
15. SLA / premium support
```

---

## Stage 4 — Future Commercial Products

Evaluate:

```text
16. Mission Suite
17. Mission Campaign Fees
18. API services
19. Aggregate benchmarking
20. Advanced merchant intelligence
```

Each requires its own validation before becoming a locked revenue stream.

---

# 29. Commercial Feature Decision Framework

A proposed monetization feature is approved only when:

```text
1. A real customer is willing to pay.
2. The billing unit is clearly measurable.
3. Variable delivery cost is understood.
4. The feature does not create uncontrolled platform liability.
5. The feature does not compromise user trust.
6. The feature does not bypass privacy requirements.
7. The feature does not undermine organic ranking.
8. Refund behavior is defined.
9. Financial ledger entries are defined.
10. Revenue attribution is unambiguous.
```

---

# 30. Economic Role of Each Product Area

| Product Area   | Primary Economic Role        |
| :------------- | :--------------------------- |
| Map            | Acquisition / transaction    |
| Activity       | Transaction                  |
| Catalog        | Transaction                  |
| Social         | Engagement / retention       |
| Cashback       | Acquisition / retention cost |
| Referrals      | Acquisition / network growth |
| Streaks        | Retention cost               |
| Missions       | Merchant-funded promotion    |
| Merchant Score | Product quality / retention  |
| User Score     | Engagement / loyalty         |
| Advertising    | Merchant marketing revenue   |
| AI             | Software revenue             |
| Subscriptions  | Recurring revenue            |
| Enterprise     | High-value recurring revenue |

This prevents product teams from treating every feature as a separate monetization opportunity.

---

# 31. Phase 3.1 Core Formula

Total Aura revenue during a period is:

```text
Total Revenue
=
POF Revenue
+
Merchant Subscription Revenue
+
Referrer Subscription Revenue
+
Advertising Revenue
+
Sponsored Discovery Revenue
+
AI Revenue
+
Enterprise Revenue
+
Chat Gift Revenue
+
Stream Donations Revenue
+
Future Approved Revenue
```

This is **gross Aura revenue before Aura operating costs**.

VAT and gateway pass-through amounts are not included in Aura revenue.

---

# 32. Recurring Revenue Formula

```text
MRR
=
Merchant Subscription MRR
+
Referrer Subscription MRR
+
AI Subscription MRR
+
Enterprise Recurring MRR
```

---

# 33. Advertising Revenue Formula

```text
Ad Revenue
=
Push Revenue
+
Banner Revenue
+
Sponsored Discovery Revenue
```

---

# 34. Transaction Revenue Formula

```text
POF Revenue
=
Σ(MNS × effective_pof_rate)
```

Only qualifying Aura platform transactions are included.

---

# 35. Example Commercial Stack

Consider a merchant with:

```text
MNS
+
Growth Subscription
+
AI Core
+
Push Campaign
+
Sponsored Discovery
```

Aura may simultaneously earn:

```text
1. Transaction revenue
2. Monthly subscription revenue
3. AI software revenue
4. Push campaign revenue
5. Sponsored placement revenue
```

These are separate commercial events.

The existence of one does not automatically create an additional hidden fee in another.

---

# 36. Revenue Mix Principle

Aura should not optimize for maximum fee extraction.

The preferred long-term revenue structure is:

```text
Transaction Revenue
        +
Recurring Software
        +
Merchant Marketing
        +
Enterprise
```

rather than:

```text
Very High Transaction Fee
+
Low Merchant Value
```

This creates a more resilient commercial relationship.

---

# 37. Revenue Source #12 — Chat as Payment (Gift Model)

## 37.1 Price Tiers by Profile Metrics (Followers)

| User Followers | Chat Price (EGP) |
| :------------- | :--------------: |
| < 1,000        | 0 (free)         |
| 1,000 – 1,999  | 5                |
| 2,000 – 3,999  | 10               |
| 4,000 – 7,999  | 15               |
| ≥ 8,000        | 20               |

## 37.2 Pricing Rules

- One fee per chat start (or first reply after conversation expiry).
- **Below 1,000 followers: free chat.**
- The follower count used is the **verified follower count** — user-chosen "Follow" actions from accounts, tracked against verified accounts (see 37.3.1 / flag for product team); fake/unverified followers must not inflate tiers.
- Price may only change when followers cross the thresholds above.

### 37.3.1 Verified Follower Count — Flag

- Track: `followers_count` = count of distinct verified follower accounts.
- Each tier uses the threshold of its band; price = the EGP of the row the count falls in.
- Open flag: how fake followers are filtered (allSeeOne/trust score) — to be pinned at launch.

## 37.3 Money Flow (Chat Gift)

```text
Viewer (Prepaid Balance)
        ↓
Chat Gift (platform fee = chat fee × PLATFORM_FEE %)
        ↓
Recipient Balance
```

**Platform fee (Aura):** `plat_fee% × chat fee` — decided at launch (proposed 5%).

---

# 38. Revenue Source #13 — Streaming + Donations

## 38.1 Streams

Any user can start/schedule live streams on the map (Phase 8.1–8.2). Streams are product surfaces for the donation layer.

## 38.2 Donations

- Viewers donate to a streamer; donation amount is **user-chosen at the moment of the transaction** (no fixed tiers).
- Donations are user-to-user; **platform takes a percentage** of each donation.

## 38.3 Money Flow (Donations)

```text
Viewer (Prepaid Balance)
        ↓
Donation (Aura revenue: plat_fee% of donation)
        ↓
Streamer Balance
```

**Platform fee (Aura):** `plat_fee% × donation` — decided at launch (proposed 5%).

## 38.4 Anti-Abuse

- Rate caps on chat/donation per user per day.
- Minimum donation amount (flag: proposed minimum).
- Two-step consent on chat start (user types chat; system asks "Start chat with X?" and streams the effect after confirmation).

---

# 39. Chat Gift & Donation — Guardrails & Attribution

## 39.1 Attribution

```text
Chat Gift → Chat Gift Revenue
Donation → Stream Donations Revenue
```

## 39.2 Revenue Quality Hierarchy Additions

| Revenue Source | Strategic Role |
| :------------- | :------------- |
| Chat as Payment (User) | User-to-user monetization (small pool) |
| Streaming Donations (User) | User-to-user monetization (small pool) |

## 39.3 Platform Fee Constants

| Setting | Value | Status |
| :------ | :---: | :----- |
| Chat gift platform fee | 5% (proposed) | Flag for user decision |
| Donation platform fee | 5% (proposed) | Flag for user decision |

---

# 40. Final Phase 3.1 Position

Aura's monetization model is therefore:

```text
                    AURA

                     │
        ┌────────────┼────────────┐
        │            │            │
   TRANSACTION   SOFTWARE     MARKETING
        │            │            │
       POF      Merchant Plans   Push
                Referrer Plans   Banner
                AI Plans        Sponsored
        │            │            │
        └────────────┼────────────┘
                     │
                 ENTERPRISE
                     │
           Custom contracts/services
```

The commercial strategy is deliberately structured so that:

```text
Core marketplace
    generates transaction revenue

Successful merchants
    generate subscription revenue

Merchant demand for customers
    generates advertising revenue

Merchant demand for automation
    generates AI revenue

Large merchants
    generate enterprise revenue
```

This gives Aura multiple independent ways to monetize the same marketplace without forcing one mechanism to carry the entire business.

---

**End of Phase 3.1 — Monetization Architecture & Revenue Sources**
