# Aura — Phase 3.1: Monetization Architecture & Revenue Sources

**Date:** September 22, 2026 · **v2 alignment:** December 20, 2026<br>
**Document Status:** Locked Specification — v2 aligned (PP-Integrated, Virtual Items Policy Edition)<br>
**Parent Document:** Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition) — **authoritative economics**<br>
**Related Documents:** Phase 3.2 — Delivery Monetization & Rider Economics; Phase 3.3 — Strategic Differentiation & Radical Transparency v2; Phase 5 — Commercial & Product Rules v3; Phase 5.1 — Technical Product Rules v2; Phase 5.2 — Business CX Operations FAQ

> **Alignment note:** This version retires referrer subscriptions and the proposed 5% social platform fee / 2% Aura withdrawal fee, and aligns the revenue registry with Phase 3 v2. The monetary referral architecture is permanently retired. Gift/donation conversion carries one default **50% all-in** commission and credits the recipient's separate **Payout Balance (EGP)**, never PP. Purchased PP principal and Payout Balance principal are never Aura revenue. Where this document conflicts with Phase 3 v2, **Phase 3 prevails**.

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

Aura's revenue model is organized into six commercial layers (with Stage-2 PP commerce separated as Layer 5b).

```text
LAYER 1 — TRANSACTION
Platform One Fee
Delivery Platform Fee (11% of delivery fee)

LAYER 2 — RECURRING SOFTWARE
Merchant subscriptions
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

LAYER 5 — SOCIAL PAYMENTS (conditional)
Gift / donation conversion commission (50% all-in default; Android/web; iOS decision-gated)

LAYER 5b — PP COMMERCE (Stage 2, licensing-gated)
Purchased PP issuance
Payout Balance withdrawal
(principal is safeguarded customer funds, never Aura revenue; only commission is revenue)

LAYER 6 — FUTURE COMMERCIAL PRODUCTS
Mission campaign management
Advanced APIs
Aggregate benchmark products
```

Layers 1–4 and Layer 5 (where legally enabled) are approved commercial directions. Layer 5b is Stage 2 and licensing-gated. Layer 6 remains subject to validation and later release approval.

---

# 3. Revenue Source Master Registry

| Revenue Source             | Customer            | Model                     | Status                    | Revenue Type         |
| :------------------------- | :------------------ | :------------------------ | :------------------------ | :------------------- |
| Platform One Fee           | Merchant            | % of MNS (category ladder) | **Core**                 | Transaction          |
| Delivery Platform Fee      | Customer            | 11% of delivery fee       | **Core (at delivery launch)** | Transaction / Logistics |
| Merchant Growth            | Merchant            | Monthly subscription      | **Core**                  | Recurring            |
| Merchant Scale             | Merchant            | Monthly subscription      | **Core**                  | Recurring            |
| Enterprise                 | Merchant            | Custom (min EGP 20,000/mo) | **Core**                 | Recurring / Contract |
| Promotional Push           | Merchant            | CPM / campaign            | **Core**                  | Marketing            |
| Banner / Time-Limit Ads    | Merchant            | CPM                       | **Core**                  | Advertising          |
| Sponsored Discovery        | Merchant            | Sponsored CPM             | **Approved**              | Advertising          |
| AI Business Assistant      | Merchant            | Monthly add-on            | **Approved**              | Software             |
| AI Sales / Booking         | Merchant            | Monthly add-on            | **Approved**              | Software             |
| Enterprise AI              | Enterprise Merchant | Custom                    | **Approved**              | Software             |
| Gift / Donation Conversion Commission | User     | 50% default all-in on gross gift/donation at finalization | **Approved (Android/web; iOS decision-gated)** | Social payment / Service |
| Consumer Platform Subscription | User     | Monthly, usage-access only (price TBD) | **Approved design (§40)** | Access / Recurring |
| Per-Use Feature Fees | User     | One-time fee per excess creation/hosting/meetup | **Approved design (§40)** | Access / Transaction |
| Sponsored Game Organizer Fees | Business / Org | Trial → tier or per-use; prizes sponsor-funded | **Approved design (§41)** | Access / Marketing |
| Business Job-Posting Fee | Business | Fixed fee per successful hire | **Approved design (§42)** | Access / Transaction |
| Person-Task Escrow Commission | User     | % TBD on released EGP bid (principal excluded) | **Approved design (§42)** | Access / Transaction |
| Mission Campaign Suite     | Merchant            | Future fee/subscription   | **Deferred**              | Campaign Software    |
| Integration / API Services | Enterprise          | Setup + contract          | **Deferred / Enterprise** | Services             |
| Aggregate Benchmarking     | Merchant            | Subscription / Enterprise | **Deferred**              | Analytics            |

**Retired registry rows:** Referrer Pro / Advanced / Elite subscriptions; the separate Chat Gift and Streaming Donation 5% platform fees; and the separate 2% PP Withdrawal Fee. There is one all-in conversion commission and no separate Aura withdrawal fee. Purchased PP is not a revenue row at issuance: purchase principal is a safeguarded customer/prepaid balance; only POF on merchant redemption or conversion commission on a finalized gift is revenue.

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

| Plan           |     Monthly Fee | What it sells |
| :------------- | --------------: | :------------ |
| **Free**       |           EGP 0 | Marketplace participation |
| **Growth**     |       EGP 2,500 | Software entitlements |
| **Scale**      |       EGP 7,500 | Advanced software entitlements |
| **Enterprise** | From EGP 20,000 | Custom software/contract entitlements |

**Subscriptions sell software only.** No plan changes POF, cashback eligibility or formula, MUCM, PP class, or a Promo Window. There is no POF-discount axis, no volume tier, and no welcome rate. The old “−0.25 pp / 9.75%” and similar transaction-rate discount claims are retired; changes apply prospectively and never reprice completed transactions.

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

# 9. Revenue Source #3 — Gift & Donation Conversion Commission (Social Payments)

**Referrer subscriptions are retired.** There is no referrer plan, referral commission, referral match, platform referral subsidy, or referral ledger. A referral/invite code may exist only as non-financial acquisition attribution in the analytics domain.

## 9.1 What the revenue source is

Gifts and donations are funded in **Platform Points (PP)**, a spend-only virtual item. A finalized gift or donation debits and extinguishes the sender's PP and credits the recipient's separate **Payout Balance (EGP)** after Aura's conversion commission. The recipient never receives PP.

```text
Conversion_Commission = Gross_Gift_or_Donation × conversion_commission_rate   # default 50% all-in
Payout_Credit         = Gross_Gift_or_Donation − Conversion_Commission
```

The default commission is **50% all-in** (“typically around 50%”), versioned, disclosed before send, and prospective on change. The former **5% social platform fee** and separate **2% Aura withdrawal fee** are retired. Aura adds no separate withdrawal fee; actual processor/bank/FX fees are pass-through and disclosed.

## 9.2 Scope and eligibility

- **Funding:** any PP class (Promo, Funded, or Purchased), consumed in the Promo → Funded → Purchased spend order. No cashback is earned on PP-funded purchases.
- **Age:** sender must be 18+ (or local age of majority; **19+ South Korea**). Stage-2 Payout Balance withdrawal recipients must meet the same age rule and pass KYC/AML.
- **MVP:** social conversion may credit a **non-withdrawable** Payout Balance only if legal confirms accrual is permissible; otherwise gifting/conversion defers to Stage 2. **Payout Balance withdrawal is OFF at MVP.**
- **iOS:** social monetization is decision-gated; Android/web are the baseline where live.

## 9.3 Gift and donation mechanics

- **Gifts (story/chat):** 72-hour escrow. Sender PP is debited into PP Escrow with original class lots; release converts the full amount to the recipient's Payout Balance at the disclosed commission. Decline or timeout returns the **exact original PP lots** with no commission.
- **Chat gifts:** minimum tiers by verified follower count (Phase 3 §14.1); the tier is a minimum and the sender may send more. One gift per chat start or first reply after conversation expiry.
- **Donations:** user-chosen amount, minimum **EGP 5**. At donation, the Payout credit is provisional (`PENDING_DECLINE`) for **7 days** and non-withdrawable. Decline reverses the commission and restores the exact original PP lots; otherwise the conversion finalizes on day 7.
- **Origin holds from finality:** Promo PP **T+14**, Funded PP **T+21**, Purchased PP **T+30**. Mixed-source gifts/donations split proportionally, with each lot carrying its own hold. Donations add the 7-day decline window before the origin hold.

## 9.4 Payout Balance and withdrawal (Stage 2)

Payout Balance is a separate EGP ledger. It cannot be bought, spent at merchants, gifted, transferred to another user, topped up, or converted back to PP. Withdrawal is **Stage 2 only**, through a CBE-licensed remittance/payout partner to the recipient's **own verified PayPal or Egyptian bank account** (name match; no third-party payout), with a **minimum EGP 100** and KYC/AML.

| KYC tier | Requirement | Withdrawal limit |
|---|---|---|
| None | No KYC | EGP 0 (cannot withdraw) |
| Tier 1 | Standard KYC (national ID, liveness/selfie, sanctions/PEP/adverse media) | ≤ EGP 10,000/month |
| Tier 2 | Enhanced KYC (proof of address, source of funds/wealth, enhanced review) | Higher, per partner/legal limits |

Funds are safeguarded with the licensed partner; Aura never holds customer payout funds as operating float. Purchased PP principal and Payout Balance principal are never Aura revenue.

## 9.5 Anti-abuse

No self-gifting, self-chat, self-donation, gift rings, third-party resale, or trading. Velocity caps: gross received gifts/donations ≤ **EGP 50,000/day** and ≤ **EGP 500,000/month** per recipient across all senders, before commission. Promo-funded gifts receive the same commission, KYC, hold, velocity caps, ring detection, and clawback; collusive conversion is fraud. Account-takeover controls apply before high-value gifts, donations, and payouts.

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

## 21.5 Monetary Referral Programs

Aura does not operate a monetary referral program of any kind — no referral commission, merchant referral match, platform subsidy, referral bonus, referrer tier, referrer subscription, or financial referral ledger. A referral/invite code may exist only as non-financial acquisition attribution in analytics.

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
       Delivery       AI Plans          Banner
    Gift Conversion                     Sponsored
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
| Gift / donation conversion commission | Small-pool user-to-user monetization (default 50% all-in; conditional) |
| Enterprise             | High-value account revenue        |
| Mission Suite          | Future product monetization       |
| Aggregate Benchmarking | Future strategic revenue          |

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

Finalized gift / donation
→ Gift / donation conversion commission revenue
  (only the commission; recipient Payout Balance principal is not revenue;
   declined/timed-out gifts and declined donations reverse with no revenue)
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
7. PP cashback (Promo + Funded), PP spend, and Promo Window lifecycle
8. Gift / donation conversion commission on Android/web
   (only if legal confirms MVP accrual of a non-withdrawable Payout Balance;
    otherwise social conversion defers to Stage 2; withdrawal remains OFF)
```

These are the simplest monetization mechanisms and rely on already-required marketplace functionality.

**Decision #214 access revenue (January 2, 2027)** joins Stage 1 as the corresponding features ship, under Phase 3 §16.7: consumer Platform Subscription and per-use fees (game creation, event hosting, Date meetups) are usage-access revenue only — never MNS, never cashback-bearing, never a POF discount. Sponsored-game organizer fees and business job-posting fees are business premium-feature revenue (trial → tier or per-use). Person-task bid principal is never revenue; only the task commission on released bids is. Amounts are TBD Phase 3 parameters (§40–§42 below).

---

## Stage 2 — Software, Discovery, PP Commerce and Payout

Add:

```text
9.  AI Core
10. AI Sales / Booking
11. Sponsored Discovery
12. Delivery layer (11% Aura / 89% rider + 100% tips pass-through)
13. Virtual card POS (CBE-licensed issuer; POS-only, no cash withdrawal)
14. Purchased PP (web and app stores; store-commission pricing; age/KYC; refunds)
15. Payout Balance withdrawal (licensed remittance partner; KYC Tier 1/2; holds;
    pass-through processor fees; no Aura withdrawal fee)
16. iOS social (decision-gated)
```

These should launch only after the respective product behaviors have demonstrated sufficient usage and the Stage 2 legal/partner gates are signed.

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
| PP cashback    | Acquisition / retention cost (Aura Promo + merchant-funded) |
| Gift / donation conversion | Small-pool user monetization (conditional) |
| Delivery       | Independent logistics revenue (11% of fee) |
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
Delivery Revenue
+
Merchant Subscription Revenue
+
Advertising Revenue
+
Sponsored Discovery Revenue
+
AI Revenue
+
Enterprise Revenue
+
Gift Conversion Commission Revenue
+
Future Approved Revenue

Delivery Revenue              = Σ(Delivery Fee × 11%) over completed deliveries (tips excluded)
Gift Conversion Commission    = Σ(Finalized gross gift/donation × conversion_commission_rate)
                                # default 50% all-in; recognized only at finalization
                                # declined/timed-out gifts and declined donations reverse
```

This is **gross Aura revenue before Aura operating costs**.

VAT, gateway/store/issuer fees, payout-partner/processor/FX fees, rider tips, merchant-funded cashback, PP reserve deposits, Purchased PP principal, and Payout Balance principal are not included in Aura revenue.

---

# 32. Recurring Revenue Formula

```text
MRR
=
Merchant Subscription MRR
+
AI Subscription MRR
+
Enterprise Recurring MRR
```

There is no Referrer Subscription MRR; referrer plans are retired.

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

# 37. Revenue Source #12 — Social Payments: Chat Gifts, Streaming, and Donations

Social payments are funded in **Platform Points (PP)**, a spend-only virtual item (Phase 3 §2.7). A finalized gift or donation **debits and extinguishes the sender's PP** and credits the recipient's separate **Payout Balance (EGP)** after the conversion commission. No recipient ever receives PP from a gift or donation.

**Conversion commission:** default **50% all-in** (“typically around 50%”), versioned, disclosed before send, and prospective on change. The former 5% social platform fee and separate 2% Aura withdrawal fee are retired. There is no separate Aura withdrawal fee; actual processor/bank/FX fees are pass-through and disclosed.

**Age gate:** sender must be **18+ (local age of majority; 19+ South Korea)**. Stage-2 Payout Balance withdrawal recipients must meet the same age rule and pass KYC/AML. **MVP scope:** social conversion may accrue a non-withdrawable Payout Balance only if legal confirms accrual is permissible; otherwise gifting/conversion defers to Stage 2. **Withdrawal is OFF at MVP** and Stage 2 only. iOS social monetization is decision-gated.

## 37.1 Chat as Payment (Gift Model) — Price Tiers by Verified Followers

| Verified followers | Minimum chat gift (PP) |
| :------------- | :--------------: |
| < 1,000        | 0 (free)         |
| 1,000 – 1,999  | 5                |
| 2,000 – 3,999  | 10               |
| 4,000 – 7,999  | 15               |
| ≥ 8,000        | 20               |

## 37.2 Pricing Rules

- One gift per chat start (or first reply after conversation expiry).
- **Below 1,000 verified followers: free chat.**
- The tier is a **minimum**; the sender may send more. The price uses the **verified follower count** — a follower account that is KYC Tier 1+ verified, at least 90 days old, and not fraud-flagged. Fake/unverified followers must not inflate tiers.
- Tier changes only when the verified count crosses a threshold.
- Funding may use any PP class (Promo, Funded, or Purchased) in the Promo → Funded → Purchased spend order. The sender's PP is debited into escrow at initiation.

## 37.3 Money Flow (Chat Gift / Story Gift)

```text
Sender PP (any class, original lots)
        ↓
PP Escrow (72 hours)
        ↓  accept / release
Conversion: 50% default all-in commission → Aura conversion commission revenue
Remainder → recipient Payout Balance (EGP; separate ledger, origin-lot holds)
        ↓  decline or timeout within 72h
Exact original PP lots returned to sender; no commission
```

Chat initiation debits the minimum gift into escrow on chat start; release occurs after the recipient's first reply or at 72-hour escrow release, whichever is earlier. If the recipient never replies within 72 hours, the full gift returns in the original PP class.

---

# 38. Revenue Source #13 — Streaming + Donations

## 38.1 Streams

Any eligible user can start/schedule live streams on the map (Phase 8). Streams are product surfaces for the donation layer.

## 38.2 Donations

- Viewers donate user-chosen amounts, **minimum EGP 5**, from any PP class (spending order applies).
- At donation, sender PP is debited and extinguished; Aura records a **provisional** conversion at the 50% default commission and credits the recipient's Payout Balance as `PENDING_DECLINE` for **7 days**. The provisional credit is not withdrawable.
- Decline within 7 days reverses the conversion and commission and restores the **exact original PP lots** to the sender. If not declined, the conversion finalizes on day 7 and the origin hold begins.

## 38.3 Money Flow (Donations)

```text
Sender PP (any class, original lots)
        ↓
Provisional Payout Balance credit (PENDING_DECLINE, 7 days, non-withdrawable)
        ↓  day 7 finality (no decline)
Commission (default 50% all-in) → Aura conversion commission revenue
Remainder → recipient Payout Balance (EGP; origin-lot holds from finality)
        ↓  decline within 7 days
Full reversal + exact original PP lots restored; no revenue
```

## 38.4 Origin Holds and Anti-Abuse

- **Origin holds from finality:** Promo PP **T+14**, Funded PP **T+21**, Purchased PP **T+30**. Mixed-source gifts/donations split proportionally, with each lot carrying its own hold. Donations add the 7-day decline window before the origin hold.
- No self-gifting, self-chat, self-donation, gift rings, third-party resale, or trading.
- Velocity caps: gross received gifts/donations ≤ **EGP 50,000/day** and ≤ **EGP 500,000/month** per recipient across all senders, before commission.
- Two-step consent on chat start (user types chat; system asks "Start chat with X?" and confirms before sending).
- Account-takeover controls before gifts, donations, or payouts; Promo-funded gifts receive no exception.

---

# 39. Payout Balance, Withdrawal, and Guardrails & Attribution

## 39.1 Payout Balance and Withdrawal (Stage 2)

Payout Balance is a separate EGP ledger created only by finalized gift/donation conversion. It cannot be bought, spent at merchants, gifted, transferred to another user, topped up, or converted back to PP.

**Withdrawal is OFF at MVP; Stage 2 only**, through a CBE-licensed remittance/payout partner to the recipient's **own verified PayPal or Egyptian bank account** (name match; no third-party payout), **minimum EGP 100**, with KYC/AML:

| KYC tier | Requirement | Withdrawal limit |
|---|---|---|
| None | No KYC | EGP 0 (cannot withdraw) |
| Tier 1 | Standard KYC | ≤ EGP 10,000/month |
| Tier 2 | Enhanced KYC | Higher, per partner/legal limits |

Funds are safeguarded with the licensed partner; Aura never holds customer payout funds as operating float. Processor/bank/FX fees are pass-through and disclosed; there is no separate Aura withdrawal fee.

## 39.2 Attribution

```text
Finalized gift / donation → Gift / Donation Conversion Commission Revenue
  (commission only, default 50% all-in; recipient Payout Balance principal is not revenue)
Declined / timed-out gift or declined donation → no revenue; exact original PP lots restored
```

## 39.3 Revenue Quality Hierarchy Additions

| Revenue Source | Strategic Role |
| :------------- | :------------- |
| Gift / Donation Conversion Commission | User-to-user monetization (small pool; conditional; default 50% all-in) |

## 39.4 Removed Constants

| Setting | Disposition |
| :------ | :---------- |
| Chat gift platform fee 5% (proposed) | **Retired** — replaced by the 50% all-in conversion commission |
| Donation platform fee 5% (proposed) | **Retired** — replaced by the 50% all-in conversion commission |
| Separate Aura withdrawal fee 2% | **Retired** — no separate Aura withdrawal fee; pass-through partner/processor/FX fees only |

---

# 40. Revenue Source #14 — Consumer Platform Subscription & Per-Use Access Fees (Decision #214)

Authority: Phase 3 §16.7 (this section is the monetization-architecture view; Phase 3 prevails on amounts).

## 40.1 What the revenue source is

Access revenue from consumers under the Core Monetization Principle: every core feature carries a free limit; beyond it, the consumer either holds the **Platform Subscription** (Phase 3 §14.1.4 — one monthly product paid to the Platform) for expanded/unlimited access across features, or pays a **one-time per-use fee** for the single gated action.

| Feature | Free allowance | Gated action that consumes a fee/entitlement |
|---|---|---|
| Play — regular games | 2 **creations**/day | Creating a game (joining is always free) |
| Group Events | 2 **hosted** events/month | Publishing a hosted event (joining free) |
| Date (18+, supervised) | 2 **initiated** meetups/month | Confirming a supervised meetup (initiator-paid) |

## 40.2 Formula

```text
Access Revenue = Consumer Subscription Revenue (Σ active subscriptions × price per period)
               + Σ GAME_CREATION_FEE consumed + Σ EVENT_HOST_FEE consumed + Σ DATE_MEETUP_FEE consumed
```

All fee parameters are TBD EGP amounts (integer piasters), versioned, prospective-only. A fee is recognized only when its gated action succeeds; unconsumed fees refund in full. Counters reset on the `Africa/Cairo` calendar day/month and are server-side only.

## 40.3 Guardrails

- Subscription/per-use fees are **not MNS**: no POF, no cashback/Promo Window/MUCM interaction, no discount on transactions. The subscription buys usage access only (merchant-plan independence in §5 is mirrored for consumers).
- The §14.1.4 semantics are unchanged: subscription creates no Profile Unlock, no follower relationship, no Payout Credit, and no verified-follower count.
- Sponsored-game entry is always free and outside this source entirely (§41).
- No auto-conversion: trial/free expiry never silently charges; every fee is disclosed and explicitly confirmed before consumption.
- Multi-account allowance farming is treated as abuse (Phase 3 §16.7.2), never as organic demand.

---

# 41. Revenue Source #15 — Sponsored Games & Organizer Premium (Decision #214)

## 41.1 What the revenue source is

Business/organization/platform-created map games with sponsor-funded prizes. Two money flows, kept strictly separate:

1. **Organizer premium** (Aura revenue): sponsored-game creation is a business premium feature — limited-time trial, then tier entitlement (Growth/Scale/Enterprise) or `SPONSORED_GAME_ORGANIZER_FEE` per published sponsored game.
2. **Prize funding** (**not** Aura revenue): the sponsor funds and records the prize obligation before the game opens — coupons (redeemed under normal commerce), medals/physical prizes (fulfilled by the sponsor), or money prizes (disbursed under Phase 3 §19 partner rules; never issued as PP lots).

Entry is always free for participants and never consumes consumer allowances (§40). Sponsored games carry a distinct map badge/presentation and never borrow organic ranking (cf. §12 Sponsored Discovery separation).

## 41.2 Hard boundaries

- Normal users **cannot** create sponsored games, cannot attach sponsor funding or prizes to a user-created game, and cannot challenge for money. User-vs-user money/PP wagering is Stage-2-gated OFF pending written legal opinion (Phase 3 §16.7.4).
- A sponsor can never fund a user-created game to reclassify it; class is creator-type + funding-source, server-verified.
- Certified organizers/venues are required for physical/contact formats (rules in Phase 5.1 update batch).

---

# 42. Revenue Source #16 — Jobs & Tasks Fees (Decision #214)

## 42.1 Business job-posting fee

A business pays a fixed `JOB_POSTING_FEE_PER_HIRE` (TBD) **per successful hire**, configured/confirmed in the business console and recognized at hire confirmation. Posting and applying are free; applicants never pay. The fee is a premium-feature charge under the same trial → tier-or-per-use pattern as §41 when job posting is tier-gated.

## 42.2 Person-task escrow commission

A consumer posts a task with an EGP bid, escrowed in full at acceptance. **Bid principal is pass-through, never revenue** (mirrors the Purchased PP principal rule). On confirmed completion, Aura recognizes `JOB_TASK_COMMISSION_RATE` (TBD %) of the released bid; the remainder settles to the worker through payment rails. Cancelled-before-acceptance tasks refund escrow in full; disputes follow Phase 5.1 escrow rules. Bids and commissions bear no POF and earn no cashback.

## 42.3 C2C note (no new source)

Person-to-person Sell/Buy rides Revenue Source #1 (POF) at the 0.70× individual multiplier with zero cashback (Phase 3 §16.7.6). Listing is free; no separate C2C access fee exists in this model.

---

# 43. Final Phase 3.1 Position

Aura's monetization model is therefore:

```text
                    AURA

                     │
        ┌────────────┼────────────┐
        │            │            │
   TRANSACTION   SOFTWARE     MARKETING
        │            │            │
       POF      Merchant Plans   Push
     Delivery     AI Plans        Banner
   Gift Conv.  Access & Per-Use   Sponsored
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
