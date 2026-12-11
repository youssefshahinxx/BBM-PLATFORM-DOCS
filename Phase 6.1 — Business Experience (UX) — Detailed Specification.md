# Phase 6.1 — Business Experience (UX) — Detailed Specification

**Status:** LOCKED
**Date:** September 25, 2026
**Audience:** Product, UX/UI, Engineering, Operations, Business Development
**Companion Document:** `Reasons & Decisions — Phase 6.1.md`
**Depends On:** Phase 1, Phase 2, Phase 2.1, Phase 3, Phase 3.1, Phase 4, Phase 4.1, Phase 5, Phase 5.1, Phase 6

---

# 1. Purpose

Phase 6.1 defines the complete **Business Experience (BX/UX)** for Aura.

Phase 6 defines how consumers discover, evaluate, purchase, book, redeem, earn rewards, and return.

Phase 6.1 defines how businesses:

* join Aura,
* establish their business presence,
* manage locations,
* build their storefront,
* create and manage Activities,
* publish products and services,
* receive and manage transactions,
* handle reservations and redemptions,
* monitor sales,
* understand customer activity,
* manage referrals,
* manage subscriptions,
* purchase advertising,
* use AI capabilities,
* manage staff,
* review financial statements,
* operate delivery where enabled,
* receive support,
* and continuously optimize their marketplace presence.

The business experience must make Aura understandable as a **commercial operating and discovery platform**, not simply as another social profile or advertising dashboard.

The central business question throughout the experience is:

> **"Is Aura helping my business turn nearby demand into measurable business?"**

---

# 2. Business Experience Objective

Aura's consumer experience is centered on discovery.

Aura's business experience is centered on **measurable commercial outcomes**.

The business should be able to move through the following lifecycle:

```text
JOIN
  ↓
BUILD
  ↓
ACTIVATE
  ↓
DISCOVER
  ↓
CONVERT
  ↓
FULFILL
  ↓
RETAIN
  ↓
MEASURE
  ↓
OPTIMIZE
```

The system should always help the business understand:

1. What is happening?
2. Why is it happening?
3. What action can the business take?
4. What commercial result followed?

---

# 3. Business UX Principles

## 3.1 Outcome Before Complexity

The business interface should prioritize commercial outcomes over feature exposure.

The dashboard should not become a collection of disconnected tools.

A merchant should quickly understand:

* customers reached,
* activities performing,
* transactions generated,
* revenue generated,
* rewards attributed,
* outstanding actions,
* and issues requiring attention.

---

## 3.2 One Primary Action Per Context

Each screen should establish one clear primary action.

Examples:

```text
Empty Activities
→ Create Activity

Draft Activity
→ Publish Activity

Low-performing Activity
→ Improve Activity

Pending Order
→ Process Order

Pending Redemption
→ Verify Redemption

Unpaid Subscription
→ Complete Payment

AI Assistant Not Configured
→ Set Up Assistant
```

Secondary actions remain available but should not compete with the principal business task.

---

## 3.3 Progressive Disclosure

The interface should show the amount of information necessary for the current task.

For example, a transaction summary may initially show:

```text
Customer paid
EGP 520
```

with:

```text
View Financial Breakdown
```

opening:

```text
Gross amount
Discount
Net Merchant Sale
Platform fee
Cashback allocation
Referral allocation
Gateway cost
Tax treatment
Delivery fee
Delivery platform fee
Merchant settlement
```

This prevents financial complexity from overwhelming normal operational workflows while preserving complete transparency.

---

## 3.4 Commercial Transparency

The business must never discover platform deductions only after a transaction is completed.

Before publishing a commercially significant Activity or activating a paid product, the business must be able to understand:

* applicable platform fee,
* reward mechanics,
* referral participation,
* advertising cost,
* subscription cost,
* delivery economics where applicable,
* and expected settlement treatment.

---

## 3.5 The Business Controls Its Content

Businesses control the content they provide to Aura.

This includes:

* profile information,
* Activities,
* products,
* services,
* images,
* posts,
* operating information,
* booking availability,
* delivery configuration,
* and supported AI business knowledge.

Aura controls the platform rules, financial calculations, discovery integrity, risk controls, and system-level enforcement.

---

## 3.6 Actionable Analytics

Analytics must not only report numbers.

Where sufficient evidence exists, the interface should translate performance into actionable observations.

Example:

```text
Your Activity received 1,240 views
↓
186 meaningful actions
↓
31 completed transactions
```

Then:

```text
Most activity came from users within 2 km.
```

or:

```text
Your activity receives views, but few users reach checkout.
Review pricing, availability, or offer clarity.
```

Interpretive statements must remain distinguishable from measured facts.

---

## 3.7 No False Financial Success

A business must not see:

* "Paid"
* "Completed"
* "Settled"
* "Earned"

before the underlying state actually supports that status.

Payment, order, transaction, redemption, refund, dispute, and settlement states must remain explicit.

---

## 3.8 Operational Simplicity

A staff member should be able to perform common tasks without understanding Aura's internal architecture.

Common tasks include:

```text
Accept order
Reject order
Prepare order
Mark ready
Verify redemption
Confirm booking
Update availability
Publish activity
Create product
Respond to customer
```

Complex administrative capabilities belong in dedicated areas.

---

# 4. Business Information Architecture

The business interface is organized around the following primary areas:

```text
Dashboard
Business
Activities
Catalog
Orders
Customers
Marketing
Analytics
Rewards & Referrals
AI
Billing & Finance
Team
Settings
Support
```

Not every account needs every section visible.

Capabilities are exposed according to:

* account role,
* business type,
* plan,
* enabled features,
* operational status,
* and product maturity.

---

# 5. Business Roles

Aura supports three core business roles:

| Role        | Primary Purpose                                                 |
| :---------- | :-------------------------------------------------------------- |
| **Owner**   | Full business ownership, finance, settings, team, subscriptions |
| **Manager** | Operational management and business performance                 |
| **Staff**   | Day-to-day operational tasks                                    |

The role system must be reflected in the UI.

A staff member should not see sensitive financial controls that they are not authorized to manage.

---

# 6. Business Onboarding

## 6.1 Onboarding Objective

The onboarding journey should get a legitimate business from:

```text
Account
→ Business Profile
→ Location
→ Commercial Setup
→ First Catalog Item
→ First Activity
→ Publish
→ Activation
```

The goal is not to collect every possible field before the business can see value.

Onboarding should be staged.

---

# 7. Account Creation

The first screen communicates:

> **Grow your business with nearby demand.**

Primary CTA:

```text
Create Business Account
```

Alternative:

```text
Sign In
```

The business can register using supported authentication methods.

Verification must be completed before commercially sensitive or transactional capabilities become available.

---

# 8. Business Creation

The business provides:

* Business name
* Business category
* Business type
* Description
* Contact information
* Primary location
* Operating hours
* Business images
* Primary business identity information

The onboarding experience should visually communicate progress.

Example:

```text
Business Setup
████████░░ 80%

✓ Account
✓ Business information
✓ Location
✓ Contact
○ First Activity
```

---

# 9. Physical vs Virtual Business

The business selects:

```text
Physical Business
```

or

```text
Virtual / Online Business
```

The distinction changes relevant UX.

For physical businesses:

* address,
* map position,
* directions,
* operating hours,
* in-person redemption,
* local discovery.

For virtual businesses:

* service area,
* online fulfillment,
* remote services,
* delivery/service coverage,
* online contact.

Certain changes may require operational review.

---

# 10. Location Setup

For physical businesses, the merchant confirms:

* map location,
* address,
* service area where applicable,
* opening hours,
* contact information.

The location preview should appear visually on a map.

Example:

```text
Your Location

[ Map ]

Business Address
Downtown, Cairo

✓ Location confirmed

[Save Location]
```

Accuracy matters because discovery is location-driven.

---

# 11. Business Verification

Verification status should always be visible.

Possible states:

```text
Not Started
Pending
Verified
Needs Attention
Suspended
```

Example:

```text
Business Verification
● Verified
```

The interface should explain what is preventing verification without exposing unnecessary internal risk logic.

---

# 12. Onboarding Completion

The onboarding flow should end with a practical commercial objective:

> **"Create your first Activity."**

Primary CTA:

```text
Create Activity
```

Secondary option:

```text
Complete Storefront First
```

The platform should not encourage businesses to remain passive directory listings.

---

# 13. Business Dashboard

The Dashboard is the business's operational home.

Its primary objective is to answer:

> **"How is my business performing on Aura right now?"**

---

# 14. Dashboard Structure

A standard dashboard may contain:

```text
Good morning, Pizza House

Business Status
● Active

Today's Overview
--------------------------------
Views             486
Actions            72
Orders             18
Revenue      EGP 3,840
--------------------------------

Top Activity
40% OFF Large Pizza
18 orders

Needs Attention
• 2 orders require action
• 1 activity expires today

Performance
This week ↑ 14%

[Create Activity]
```

The dashboard should prioritize current action and meaningful business outcomes.

---

# 15. Business Status Card

The dashboard should clearly identify whether the business is:

```text
Active
Partially Active
Inactive
Restricted
Under Review
Suspended
```

For an inactive business:

```text
Your business is visible on Aura,
but you currently have no active Activity.

[Create Activity]
```

This reinforces that active marketplace participation matters.

---

# 16. Dashboard KPI Cards

The initial KPI set should include:

* Activity Views
* Meaningful Actions
* Orders
* Completed Transactions
* Gross Transaction Value
* Merchant Settlement
* Cashback Attributed
* Referral-attributed Transactions

Advanced plans may expose:

* repeat transaction rate,
* customer acquisition metrics,
* contribution metrics,
* cohort metrics,
* campaign performance,
* AI performance,
* multi-location comparisons.

---

# 17. Dashboard Time Controls

Businesses can choose:

```text
Today
7 Days
30 Days
Custom
```

Comparisons can include:

```text
vs Previous Period
vs Previous Month
vs Same Period
```

The selected comparison must always be clearly stated.

---

# 18. Business Alerts

The dashboard should surface important actions rather than generic notifications.

Examples:

```text
2 orders are waiting for action.

Your top Activity received 43% more views this week.

Your subscription payment needs attention.

One Activity has been suspended.

Your business verification requires additional information.

Your campaign has reached its budget.
```

Each alert leads directly to the relevant action.

---

# 19. Business Storefront Management

The business storefront is the consumer-facing business page.

The merchant interface therefore needs a dedicated:

```text
Storefront Editor
```

---

# 20. Storefront Editor

The editor is divided into:

```text
Header
About
Activities
Catalog
Social
Booking
Gallery
Contact
AI Assistant
Optional Modules
```

The editor should use a structured modular experience.

The business does not design arbitrary UI.

Instead, it configures approved modules.

---

# 21. Storefront Preview

A persistent preview should show what consumers will see.

The business should be able to switch between:

```text
Consumer View
Edit View
```

Example:

```text
[ Edit ] [ Preview ]

Your business page as customers see it
```

This reduces configuration mistakes.

---

# 22. Storefront Publishing

Changes should use explicit state.

```text
Unsaved Changes
```

then:

```text
Save
```

and where relevant:

```text
Publish
```

Critical consumer-facing changes should not silently become public without an explicit action.

---

# 23. Activities

Activities are the central business-side discovery object.

A business creates Activities to become actively discoverable.

Supported types include:

```text
Offer
Event
Product
Service
Booking
Other Supported Activity
```

---

# 24. Activities Dashboard

The business sees:

| Activity       | Status | Views | Actions | Transactions |
| :------------- | :----- | ----: | ------: | -----------: |
| 40% OFF Pizza  | Active | 1,240 |     186 |           31 |
| Weekend Brunch | Active |   620 |      82 |           14 |
| New Dessert    | Draft  |     — |       — |            — |

Filters:

```text
All
Draft
Published
Active
Expired
Suspended
```

---

# 25. Create Activity

The creation workflow should be guided rather than free-form.

Step sequence:

```text
1. Activity Type
2. Basic Information
3. Commercial Value
4. Availability
5. Catalog / Fulfillment
6. Customer Eligibility
7. Reward Preview
8. Review
9. Publish
```

---

# 26. Activity Basic Information

Required information should include:

* title,
* activity type,
* description,
* imagery,
* applicable business/location,
* pricing or commercial value,
* availability details.

The interface should explain missing information before publication.

---

# 27. Commercial Activity Configuration

The merchant should enter the business's commercial values.

Example:

```text
Original Price
EGP 120

Discount
40%

Customer Price
EGP 72
```

Where a fixed price is applicable:

```text
Customer Price
EGP 72
```

The system should calculate platform-side economics rather than requiring the merchant to manually calculate them.

---

# 28. Cashback Preview

Because cashback is platform-controlled, the merchant should see the expected financial effect before publication.

Example:

```text
Customer Price
EGP 72

Eligible transaction base
EGP 72

Estimated customer cashback
EGP 3.04

Platform fee
Based on your current rate

Estimated merchant impact
View breakdown
```

The internal calculation does not need to be exposed as a formula, but the business must have access to the complete financial explanation.

---

# 29. Activity Eligibility

The interface should explain eligibility restrictions before publication.

For example:

```text
Cashback eligible
✓ Eligible

Minimum qualifying transaction
EGP 150

Eligible transaction base
Up to EGP 100,000
```

The merchant does not manually override platform eligibility requirements.

---

# 30. Activity Availability

The business can configure supported commercial availability such as:

* claim limits,
* inventory,
* booking capacity,
* service availability,
* business hours,
* eligible dates.

The interface must distinguish:

```text
Unlimited
Limited
Unavailable
```

Availability changes must immediately affect future customer interactions where supported by the product rules.

---

# 31. Activity Review Before Publishing

Before publication:

```text
Review Activity

40% OFF Large Pizza

Customer Price
EGP 72

Availability
50 claims

Cashback
Eligible

Business economics
View breakdown

[Save Draft]
[Publish Activity]
```

The review screen is a final commercial confirmation.

---

# 32. Activity Performance

Each published Activity has a dedicated performance page.

Example:

```text
40% OFF Large Pizza

Active

Views                1,240
Actions                186
Claims                  74
Completed Transactions 31
Transaction Value   EGP 3,720
```

Additional metrics:

* distance distribution,
* discovery source,
* saves,
* shares,
* repeat customers,
* referral contribution,
* redemption completion.

---

# 33. Activity Optimization

The business may receive evidence-based recommendations.

Example:

```text
Performance Observation

Your Activity receives many views but fewer
customers proceed to checkout.

Possible areas to review:
• price clarity
• availability
• product information
• purchase friction
```

Recommendations must not fabricate causality.

---

# 34. Catalog Management

Catalog is the structured foundation behind commerce.

The business can manage:

```text
Products
Services
Packages
Categories
Variants
Prices
Availability
Images
Descriptions
```

---

# 35. Product Creation

Required core information:

* name,
* category,
* price,
* description,
* image,
* availability.

Optional:

* variants,
* modifiers,
* stock,
* SKU/reference,
* preparation information.

---

# 36. Service Creation

Services should support:

* service name,
* price,
* duration,
* description,
* availability,
* booking requirement,
* capacity.

---

# 37. Pricing Changes

The business can modify prices through the catalog.

Historical transactions retain the commercial snapshot applicable when they occurred.

The business interface should make this clear.

Example:

```text
Current Price
EGP 120

Previous Price
EGP 100

Existing transactions remain unchanged.
```

---

# 38. Catalog ↔ Activity Connection

An Activity may reference catalog items.

Example:

```text
Activity:
40% OFF Large Pizza

Linked Product:
Large Pizza
EGP 120
```

This prevents businesses from maintaining completely separate commercial data for discovery and commerce.

---

# 39. Orders

The Orders area is the primary operational workspace.

It should support:

```text
New
Accepted
Preparing
Ready
Completed
Cancelled
Refunded
Disputed
```

Not every order type requires every state.

---

# 40. Order Queue

Example:

```text
Orders

NEW
--------------------------------
#A1034
Large Pizza × 2
EGP 144
Customer: Ahmed
Payment: Confirmed

[Accept] [Reject]

PREPARING
--------------------------------
#A1031
Burger Combo × 1
EGP 180

[Mark Ready]
```

The interface should optimize for speed during active operations.

---

# 41. Order Detail

The order detail page includes:

* order reference,
* customer information allowed by privacy rules,
* products/services,
* quantities,
* price,
* discount,
* payable amount,
* payment state,
* fulfillment state,
* pickup/delivery/booking method,
* reward information,
* referral information where applicable,
* timestamps,
* audit-relevant events.

---

# 42. Payment Status

Payment states must be explicit.

Examples:

```text
Payment Pending
Paid
Failed
Refund Pending
Refunded
Disputed
```

The business must never be instructed to fulfill an order based only on an unverified client-side payment indication.

---

# 43. Booking Management

For booking-enabled businesses:

```text
Calendar
Appointments
Availability
Capacity
Booking Requests
Completed Bookings
Cancelled Bookings
```

The business can:

* confirm booking,
* reject where permitted,
* reschedule,
* mark attendance,
* record completion.

---

# 44. Claim and Redemption

For Activities that require claim or in-person redemption, the business receives a verification interface.

Example:

```text
Verify Customer

[Scan QR Code]
or
[Enter Code]
```

After successful verification:

```text
Redemption Verified

Activity:
Large Pizza Offer

Transaction:
#A1034

[Complete Redemption]
```

Redemption should never be assumed based solely on customer-provided screenshots.

---

# 45. Refunds and Disputes

The business should be able to initiate supported refund actions.

The UI must explain:

```text
Refund amount
Reward reversal
Referral reward reversal
Settlement adjustment
```

A refund confirmation should clearly state that associated incentives may be reversed according to platform rules.

---

# 46. Delivery Operations

Where delivery is enabled for a transaction, the business experience should support:

```text
Delivery Required
Pickup
```

For delivery:

* customer delivery location,
* delivery status,
* order readiness,
* rider/fulfillment status where operationally appropriate,
* delivery fee,
* tip status where applicable.

The customer-facing delivery charge is platform-calculated and displayed before confirmation.

The business should not manually overwrite the customer-facing delivery price.

---

# 47. Delivery Economics

Where the platform's delivery model applies:

```text
Customer Delivery Fee
EGP X.XX

Platform Delivery Fee — per-transaction, per category rate (Phase 3 §3.1)

Rider Tip
EGP X.XX
```

The platform fee is applied to the delivery price.

The rider tip is separate from the platform delivery fee and is not reduced by Aura's delivery revenue share.

Merchant order reporting should clearly distinguish:

```text
Product/Service Sale
Delivery Charge
Tip
Platform Fees
Merchant Settlement
```

Tip handling must remain separate from platform revenue reporting.

---

# 48. Customer View

Businesses may need access to customer information required to fulfill an order or booking.

The interface should use the minimum information necessary.

Examples:

* customer display name,
* order reference,
* contact information where operationally permitted,
* delivery address where required for fulfillment,
* booking information.

Customer data must not be exposed unnecessarily.

---

# 49. Customers

The customer section is designed around business relationships rather than unrestricted personal-data access.

Initial capabilities may include:

```text
Recent Customers
Repeat Customers
Customers from Activities
Referral-attributed Customers
Booking Customers
```

Advanced customer analytics may include cohort and repeat behavior without exposing unnecessary personal information.

---

# 50. Customer Profiles

Where permitted, the merchant may see:

```text
Customer
Transaction History with Business
Bookings
Rewards Attributed
Referral Source
```

The merchant should not gain access to unrelated consumer activity across other businesses.

---

# 51. Customer Retention

The system may help the business understand:

```text
New Customers
Returning Customers
Repeat Purchase Rate
Average Transaction Value
```

The interface should focus on commercial behavior rather than encourage invasive profiling.

---

# 52. Social Content Management

Businesses can manage their social presence through:

```text
Posts
Media
Captions
Activity Links
Product Links
Booking Links
```

A post may contain direct commerce actions such as:

```text
Buy
Claim Offer
Book Now
View Product
View Business
```

The business should be encouraged to connect content to measurable actions.

---

# 53. Post Creation

Creation flow:

```text
Media
↓
Caption
↓
Optional Commerce Attachment
↓
Preview
↓
Publish
```

Commerce attachment examples:

```text
Attach Activity
Attach Product
Attach Service
Attach Booking
```

---

# 54. Marketing

The business Marketing section groups commercial growth tools.

```text
Activities
Referrals
Promotional Push
Advertising
Sponsored Discovery
Audience Tools
AI
```

The platform should distinguish:

```text
Organic Reach
Paid Reach
Referral Reach
```

This preserves discovery transparency.

---

# 55. Promotional Push

A business may promote an Activity through supported paid distribution.

Before payment:

```text
Estimated Reach
Selected Audience
Duration
Budget
Price
```

Example:

```text
Promotional Push

Budget
EGP 1,000

Estimated Delivery
13,333 impressions

Targeting
High Intent

Total
EGP 1,200
```

Actual delivery is measured separately from estimates.

---

# 56. Advertising Campaigns

The business can create campaigns for:

* Promotional Push,
* Banner advertising,
* Time-Limit advertising,
* Sponsored Discovery.

The campaign creation flow must show:

```text
Placement
Audience
Budget
Pricing
Duration
Estimated Delivery
Actual Delivery
Campaign Status
```

---

# 57. Sponsored Discovery

Sponsored Discovery must be clearly separated from organic discovery.

The merchant-facing preview should say:

```text
Sponsored Discovery

Your activity will appear in designated
sponsored placements.

Sponsored placement does not guarantee
organic ranking.
```

---

# 58. Advertising Billing

Before launching a paid campaign:

```text
Campaign Cost
EGP 1,500

Available Balance
EGP 2,100

Remaining After Authorization
EGP 600
```

Where prepaid or budget-reserved advertising is used, the interface must clearly distinguish:

```text
Available
Reserved
Spent
Remaining
Refunded
```

---

# 59. Business Subscriptions

Subscription management must be presented separately from transaction fees.

Primary plans:

| Plan           |   Monthly Price | Commercial Purpose                             |
| :------------- | --------------: | :--------------------------------------------- |
| **Free**       |           EGP 0 | Core marketplace participation                 |
| **Growth**     |       EGP 2,500 | Increased business capabilities                |
| **Scale**      |       EGP 7,500 | Advanced growth capabilities                   |
| **Enterprise** | From EGP 20,000 | Custom commercial and operational requirements |

The exact included entitlements are shown in the plan comparison before purchase.

---

# 60. Subscription Upgrade

The merchant sees:

```text
Current Plan
Growth

Scale
EGP 7,500 / month

Includes:
✓ Advanced analytics
✓ Additional campaign capabilities
✓ Additional business tooling
✓ Advanced operational capabilities
```

The merchant should see the commercial effect before confirming.

---

# 61. Subscription and Transaction Economics

Where a subscription changes applicable platform economics, the merchant should see the relationship clearly.

Example:

```text
Current transaction fee
10.00%

Growth plan benefit
-0.25 percentage points

Effective applicable rate
9.75%

Minimum platform floor still applies.
```

The final transaction calculation remains platform-controlled.

The business never manually enters a special commission value.

---

# 62. Referrals

The business Referral area explains:

```text
Referral Program
ON / OFF
```

The merchant can review:

* referral-generated transactions,
* referred customers,
* referral costs,
* merchant referral contribution,
* referral performance.

---

# 63. Referral Configuration

The merchant may control supported settings such as:

```text
Referral Program
[Enabled]

Merchant Referral Match
Current setting

View impact
```

The UI should never allow a merchant configuration that violates the platform minimum or maximum rules.

---

# 64. Referral Economics Preview

Example:

```text
Referral Performance

Referral-generated GTV
EGP 12,450

Referral Rewards
EGP 187

Merchant Referral Contribution
EGP 140

Platform Subsidy
EGP 47

View Transactions
```

The user-facing business dashboard should emphasize actual monetary impact rather than internal referral terminology.

---

# 65. AI Business Assistant

AI is a business capability, not a separate consumer product.

The Business AI section supports:

```text
AI Assistant
AI Sales & Booking
AI Enterprise
```

---

# 66. AI Setup

The business configures:

```text
Business Information
Products
Services
Activities
Opening Hours
Booking Rules
Policies
FAQs
Contact Rules
Escalation Preferences
```

The interface should show which information the AI is allowed to use.

---

# 67. AI Knowledge Boundary

Example:

```text
AI Knowledge

✓ Business profile
✓ Catalog
✓ Current activities
✓ Opening hours
✓ Booking availability

✕ Information from other businesses
✕ Unapproved external claims
```

The business should understand that AI operates from approved business information.

---

# 68. AI Actions

Depending on enabled capabilities, AI may:

* answer questions,
* recommend products,
* explain Activities,
* help customers book,
* support customer service,
* assist sales,
* escalate to staff.

Actions that create consequential changes should require appropriate confirmation.

---

# 69. AI Usage and Billing

The business should see:

```text
Plan
2,000 sessions included

Used
1,284

Remaining
716
```

For metered usage:

```text
Additional Usage
EGP X

Spend Limit
EGP Y
```

No AI plan should appear unlimited when usage creates uncontrolled business cost.

---

# 70. AI Escalation

The merchant can configure:

```text
Escalate to Staff
```

Examples:

```text
Refund request
Customer complaint
Uncertain answer
Complex booking
Order issue
Sensitive request
```

The staff should receive a clear handoff rather than an unexplained AI failure.

---

# 71. Analytics

Analytics is one of the primary reasons a business uses Aura.

The analytics system must connect:

```text
Exposure
→ Engagement
→ Intent
→ Commerce
→ Fulfillment
→ Retention
```

---

# 72. Core Business Analytics

The first analytics layer includes:

### Discovery

* impressions,
* map views,
* activity views,
* search appearances,
* business page visits.

### Engagement

* saves,
* follows,
* shares,
* post engagement,
* meaningful actions.

### Commerce

* checkout starts,
* completed transactions,
* GTV,
* average transaction value.

### Retention

* repeat customers,
* repeat transaction rate,
* customer return behavior.

---

# 73. Revenue Analytics

The merchant should be able to see:

```text
Gross Transaction Value
- Discounts
= Net Merchant Sales

Platform Fees
Cashback Allocation
Referral Allocation
Gateway Cost
Delivery Cost/Fees
Tax Treatment Where Applicable

= Merchant Settlement
```

This breakdown must reconcile with transaction-level financial records.

---

# 74. Financial Dashboard

The Finance area contains:

```text
Transactions
Settlements
Fees
Rewards
Referrals
Refunds
Disputes
Advertising Charges
Subscriptions
Statements
```

---

# 75. Transaction Financial Detail

Example:

```text
Transaction #TX-10341

Gross Amount             EGP 500.00
Discount                 EGP 50.00
Net Merchant Sale        EGP 450.00

Platform Fee             EGP 49.50
Cashback Allocation      EGP XX.XX
Referral Allocation      EGP XX.XX
Gateway Cost             EGP XX.XX
Applicable Tax           EGP XX.XX

Merchant Settlement      EGP XXX.XX
```

The exact final values are generated by the financial engine.

---

# 76. Settlement Dashboard

The merchant can see:

```text
Pending Settlement
Settled
Held
Adjusted
```

Example:

```text
Next Expected Settlement

EGP 18,430

Includes
127 completed transactions

Settlement Status
Scheduled
```

The interface should distinguish expected settlement from completed settlement.

---

# 77. Statements

Statements should support:

```text
Daily
Weekly
Monthly
Custom Period
```

The merchant may view or export supported statements.

Statements should reconcile to the underlying transaction and ledger records.

---

# 78. Refund and Chargeback Dashboard

Example:

```text
Refunds
12 transactions
EGP 2,420

Chargebacks
1 transaction
EGP 450

Reward Reversals
EGP 38
```

A financial adjustment should clearly identify the original transaction.

---

# 79. Business Economics Dashboard

Advanced merchants should receive a more complete commercial picture:

```text
GTV
Revenue
Platform Costs
Reward Costs
Referral Costs
Advertising Spend
Subscription Cost
Gateway Cost
Refunds
Chargebacks
Merchant Settlement
```

Where the data permits, the platform may additionally show:

```text
Contribution before optional marketing spend
Contribution after marketing spend
```

The system should not falsely attribute all revenue to Aura.

---

# 80. Business Performance

Where the Business Performance Score is enabled, the business can see:

```text
Business Performance
72 / 100
```

The score should show categories rather than an unexplained number.

Example:

```text
Activity Quality
Customer Response
Transaction Reliability
Customer Engagement
Marketplace Participation
```

---

# 81. Score Transparency

The interface should explain:

```text
What affects the score
What does not affect the score
When the score was calculated
```

The business should not be encouraged to manipulate individual metrics solely for scoring.

---

# 82. Team Management

The owner can access:

```text
Team Members
Roles
Invitations
Access
Activity Log
```

---

# 83. Add Staff

Flow:

```text
Team
→ Add Member
→ Enter Contact
→ Select Role
→ Confirm
```

Roles:

```text
Owner
Manager
Staff
```

---

# 84. Role Permissions

Example:

| Capability                | Owner | Manager | Staff |
| :------------------------ | :---: | :-----: | :---: |
| View dashboard            |   ✓   |    ✓    |   ✓   |
| Manage Activities         |   ✓   |    ✓    |   ✓   |
| Manage Catalog            |   ✓   |    ✓    |   ✓   |
| Process Orders            |   ✓   |    ✓    |   ✓   |
| View Financials           |   ✓   | Limited |   —   |
| Manage Subscription       |   ✓   |    —    |   —   |
| Manage Team               |   ✓   | Limited |   —   |
| Change Business Ownership |   ✓   |    —    |   —   |
| Manage AI Billing         |   ✓   |    —    |   —   |

Actual permissions are platform-defined.

---

# 85. Activity Log

Business administration should show relevant administrative events.

Examples:

```text
Manager published Activity
Staff completed redemption
Owner changed subscription
Manager edited product price
Owner invited staff member
```

The activity log supports operational accountability.

---

# 86. Multi-Location Businesses

Where multi-location support is enabled:

```text
Business
├── Location 1
├── Location 2
└── Location 3
```

The merchant can switch context:

```text
All Locations
Location A
Location B
Location C
```

---

# 87. Location-Level Visibility

Each location may have:

* own Activities,
* catalog availability,
* orders,
* bookings,
* operational status,
* location performance.

Financial reporting should support consolidated and location-level views where applicable.

---

# 88. Enterprise Business Experience

Enterprise businesses may receive:

```text
Multi-location management
Advanced analytics
Centralized team administration
API access
Dedicated support
Custom AI capabilities
Enterprise reporting
```

Enterprise UX should remain consistent with the core product rather than creating an unrelated interface.

---

# 89. Notifications

Business notifications are divided into:

### Operational

```text
New order
Booking received
Redemption completed
Refund requested
Payment issue
```

### Commercial

```text
Activity performance update
Campaign budget update
Subscription renewal
Settlement available
```

### System

```text
Verification update
Policy action
Business restriction
Platform announcement
```

---

# 90. Notification Priority

Critical operational events should be more prominent than informational analytics.

Example:

```text
URGENT
2 orders require action
```

rather than:

```text
Your activity received 5% more views.
```

---

# 91. Business Settings

Settings include:

```text
Business Profile
Locations
Hours
Payments
Delivery
Refund Rules
Notifications
Referrals
Subscriptions
AI
Team
Privacy
Security
Support
```

The interface should separate operational settings from account-security settings.

---

# 92. Payment Configuration

Payment settings should allow supported configuration and connection flows.

The interface may show:

```text
Payment Provider
Connected

Settlement Account
Verified

Payment Methods
Available
```

The business should not see internal provider credentials.

---

# 93. Gateway Fees

Gateway fees must be represented as actual provider costs where applicable.

Business reporting should show:

```text
Payment Processing Cost
Actual Provider Charge
```

The interface should not imply an Aura markup when none exists.

---

# 94. Tax Presentation

Where applicable, the business financial view should show the applicable tax treatment.

Example:

```text
Applicable tax treatment
View details
```

The UI should avoid hardcoding tax assumptions into generic business copy where legal treatment may differ.

---

# 95. Billing Center

The Billing Center consolidates:

```text
Business Subscription
Advertising
AI Usage
Enterprise Charges
Invoices
Payment Methods
Billing History
```

---

# 96. Subscription Renewal

Before renewal:

```text
Growth Plan
Renews on October 15

Monthly Charge
EGP 2,500

[Manage Plan]
```

Failed renewal:

```text
Payment unsuccessful

Your plan remains active temporarily,
but action is required.

[Update Payment]
```

The exact grace and restriction behavior is controlled elsewhere by commercial rules.

---

# 97. Advertising Wallet

Where prepaid advertising is supported:

```text
Advertising Balance
EGP 4,250

Reserved
EGP 1,000

Available
EGP 3,250
```

The merchant can add funds through the supported billing flow.

---

# 98. AI Usage Billing

AI usage is shown separately:

```text
AI Core
2,000 included sessions

Used: 1,740
Remaining: 260

Additional usage:
EGP X
```

This prevents merchants from confusing AI costs with transaction costs.

---

# 99. Business Support

Support is a first-class operational feature.

The merchant can:

```text
Open Ticket
View Tickets
Reply
Attach Evidence
Track Status
```

---

# 100. Support Ticket States

```text
Open
Acknowledged
In Progress
Waiting for Business
Escalated
Resolved
Closed
```

The UI should communicate next steps clearly.

---

# 101. Support Categories

Suggested categories:

```text
Payment
Settlement
Order
Refund
Business Account
Verification
Activity
Advertising
AI
Subscription
Technical Issue
Other
```

---

# 102. Business Support SLA

Where the applicable operational SLA applies, the interface may show:

```text
Expected first response
Expected resolution/escalation
```

This should represent an operational target rather than falsely guarantee a resolution time for complex cases.

---

# 103. Error Handling

Business errors must be actionable.

Bad:

```text
Something went wrong.
```

Preferred:

```text
We couldn't publish this Activity.

Missing:
• Customer price

[Fix Activity]
```

Another example:

```text
Payment information could not be verified.

No charge was confirmed.

[Try Again]
[Contact Support]
```

---

# 104. Offline and Weak Connectivity

Where practical, the business app should remain usable under weak connectivity.

Cached information may remain viewable where safe.

Financial actions must never appear successful solely because the device is offline.

Example:

```text
You're offline.

Your last confirmed data is from 12:42 PM.

[Retry]
```

---

# 105. Accessibility

Business UX must support:

* readable typography,
* scalable text,
* sufficient contrast,
* semantic labels,
* accessible controls,
* screen-reader compatibility,
* keyboard/accessibility navigation where supported,
* non-color-only status communication.

Operational statuses must use both:

```text
Label + visual indicator
```

---

# 106. Arabic and English

Arabic and English are first-class product languages.

Requirements include:

* RTL layout,
* translated business UI,
* localized dates,
* localized numbers,
* localized currency display,
* appropriate text expansion,
* Arabic-compatible forms and tables.

The merchant should be able to configure supported consumer-facing business content in supported languages where the product allows it.

---

# 107. Localization

The merchant interface must use EGP consistently for the initial Egyptian market.

Amounts should be clear:

```text
EGP 1,250.00
```

rather than relying exclusively on symbolic currency formatting.

---

# 108. Empty States

Every primary business section must have a purposeful empty state.

Examples:

### No Activities

```text
Your storefront is ready.

Create your first Activity to become actively discoverable.

[Create Activity]
```

### No Orders

```text
No orders yet.

Your completed transactions will appear here.
```

### No Analytics

```text
You need activity before performance data can be generated.

[Create Activity]
```

---

# 109. Loading States

Loading screens must establish what is being loaded.

Examples:

```text
Loading today's performance...
Loading orders...
Loading financial statement...
```

Skeletons should be used where beneficial.

---

# 110. Confirmation States

Successful operations require explicit confirmation.

Example:

```text
Activity Published

Your Activity is now available for discovery.

[View Activity]
```

---

# 111. Destructive Actions

Actions such as:

* deleting content,
* disabling referral participation,
* deactivating an Activity,
* removing a staff member,
* cancelling a campaign,
* changing major commercial settings

must use confirmation where appropriate.

The confirmation should state the actual consequence.

---

# 112. Commercial Safeguards

Before committing a financially relevant action, the UI must show the important financial consequence.

Examples:

```text
Launch Campaign
Budget: EGP 5,000
```

```text
Upgrade Plan
New monthly price: EGP 7,500
```

```text
Enable Referral Program
Referral costs will apply to qualifying referred transactions.
```

```text
Publish Activity
Customer price: EGP 72
```

No material financial commitment should be hidden behind vague CTAs.

---

# 113. Business Growth Loop

The merchant experience should encourage a measurable cycle:

```text
Create Activity
↓
Gain Discovery
↓
Receive Customer Action
↓
Generate Transaction
↓
Fulfill Transaction
↓
Measure Result
↓
Improve Activity
↓
Create Next Activity
```

The UX should make this loop visible.

---

# 114. Business Activation

A business becomes meaningfully activated through progression rather than simply account creation.

Suggested progression:

```text
Account Created
↓
Profile Complete
↓
Location/Service Area Complete
↓
First Activity Published
↓
Activity Receives Exposure
↓
Meaningful Customer Action
↓
Completed Transaction
```

The dashboard should show the current stage.

---

# 115. Merchant Onboarding Health

Example:

```text
Business Setup
82%

✓ Profile complete
✓ Location verified
✓ Catalog added
✓ Activity published
○ First transaction
```

This gives the business a concrete next step.

---

# 116. Business Performance Funnel

Every activated merchant should be able to understand:

```text
Exposure
   ↓
Views
   ↓
Meaningful Actions
   ↓
Checkout / Booking
   ↓
Completed Transaction
   ↓
Repeat Transaction
```

This aligns merchant analytics with Aura's marketplace funnel.

---

# 117. Business Analytics Integrity

Analytics must distinguish:

```text
Measured Fact
Interpretation
Recommendation
```

Example:

```text
Measured:
1,240 activity views

Observed:
186 meaningful actions

Interpretation:
15% of viewers took a meaningful action.

Recommendation:
Your activity gets attention. Improving transaction
conversion may be more valuable than increasing reach.
```

Recommendations must not be stated as proven causal facts unless the evidence supports them.

---

# 118. Organic vs Paid Performance

Business analytics should clearly separate:

```text
Organic Views
Sponsored Views
Referral Views
```

and similarly:

```text
Organic Transactions
Referral-attributed Transactions
Campaign-attributed Transactions
```

This enables businesses to understand what they actually paid for.

---

# 119. Marketing Attribution

Where attribution is available, the business should see:

```text
Source
→ Activity
→ Customer Action
→ Transaction
```

Example:

```text
Instagram Post
↓
Activity View
↓
Claim
↓
Completed Transaction
```

Attribution should be described as attributed, not guaranteed causation.

---

# 120. Business Notifications for Financial Events

Financial notifications should include:

```text
Payment received
Transaction completed
Settlement generated
Refund processed
Chargeback opened
Settlement adjusted
Subscription charged
Advertising balance charged
```

The merchant should always be able to navigate from the notification to the source record.

---

# 121. Security UX

The merchant should have:

```text
Login history
Active sessions
Password/security controls
Verification status
Team access
```

Sensitive operations should require appropriate re-authentication or authorization.

---

# 122. Business Deactivation

Where business inactivity triggers operational review, the business should receive advance communication.

Example:

```text
Your business has been inactive for an extended period.

To keep your marketplace presence active,
publish or refresh an Activity.

[Create Activity]
[Contact Support]
```

Seasonal businesses should have a supported pause path where applicable.

---

# 123. Business Suspension

Suspended businesses must see:

```text
Business Status
Suspended

Reason
[Permitted explanation]

Affected capabilities
• New Activity publishing
• Transactions

[Review Details]
[Contact Support]
```

The interface must not expose sensitive fraud-detection methods.

---

# 124. Business Lifecycle Visibility

At all times, the merchant should know:

```text
Business Status
Verification Status
Storefront Status
Activity Status
Payment Status
Settlement Status
Subscription Status
Campaign Status
```

Hidden state is a major source of business frustration and support load.

---

# 125. Deep Links

Business notifications should deep-link directly to relevant records.

Examples:

```text
New order
→ Order detail

Activity performance update
→ Activity analytics

Settlement notification
→ Settlement detail

Subscription renewal
→ Billing
```

---

# 126. Cross-Surface Consistency

The same business information should remain consistent across:

```text
Business Profile
Activity
Catalog
Checkout
Orders
Analytics
Finance
```

A business should not have to maintain conflicting values for the same product price or business information.

---

# 127. Consumer ↔ Business Experience Contract

The consumer sees:

```text
Business
Activity
Product
Price
Availability
Order
Reward
```

The business sees:

```text
Business
Activity Performance
Product
Transaction
Settlement
Reward Cost
```

Both experiences must refer to the same underlying commercial reality.

---

# 128. Business Definition of Done

A business-side MVP experience is complete when a merchant can:

```text
1. Create an account
2. Create a business
3. Complete the business profile
4. Configure location/service area
5. Create a catalog item
6. Create an Activity
7. Publish the Activity
8. See the Activity performance
9. Receive a customer order
10. Process the order
11. See verified payment status
12. Complete fulfillment/redemption
13. See the transaction
14. See applicable fees and rewards
15. See settlement information
16. Review basic analytics
17. Manage staff permissions
18. Access support
```

---

# 129. Business UX MVP Scope

## P0 — Required

```text
Business account
Business profile
Location
Verification status
Dashboard
Storefront
Activities
Catalog
Orders
Payment status
Redemption
Basic financial breakdown
Settlement view
Basic analytics
Team roles
Support
```

## P1 — Important

```text
Bookings
Social posts
Referral management
Customer insights
Promotional Push
Advanced financial reporting
Delivery operations
Refund workflows
Multi-location foundations
```

## P2 — Advanced

```text
Advanced advertising
Sponsored Discovery
AI Business Assistant
AI Sales & Booking
Advanced analytics
Business Performance Score
Enterprise management
Advanced customer intelligence
Mission/campaign tools
API/enterprise features
```

---

# 130. UX Measurement

Business UX should be measured through the following metrics.

## Onboarding

* Business Account Completion Rate
* Business Profile Completion Rate
* Verification Completion Rate
* Time to First Activity
* Time to First Published Activity

## Activation

* First Activity Publish Rate
* Activity Refresh Rate
* Business Activation Rate
* Time to First Meaningful Action
* Time to First Transaction

## Commerce

* Order Acceptance Rate
* Order Completion Rate
* Redemption Completion Rate
* Booking Completion Rate
* Refund Rate
* Chargeback Rate

## Business Value

* GTV per Activated Business
* Completed Transactions per Business
* Repeat Customer Rate
* Merchant Retention
* Merchant Contribution
* Business-Attributed Customer Acquisition

## Product Usage

* Dashboard Visit Frequency
* Activity Creation Frequency
* Catalog Update Frequency
* Analytics Usage
* Referral Tool Usage
* Campaign Usage
* AI Usage

---

# 131. Business UX Validation

UX validation should test whether businesses can successfully:

### Test 1 — Join

Create and complete a business profile.

### Test 2 — Activate

Publish a real Activity without assistance.

### Test 3 — Operate

Process a real order.

### Test 4 — Fulfill

Complete redemption, booking, pickup, or delivery workflow.

### Test 5 — Understand

Explain how a transaction affected their settlement.

### Test 6 — Optimize

Use analytics to decide what they would change in a future Activity.

### Test 7 — Retain

Understand how Aura contributes to repeat business.

A business should not need a trained Aura operator to perform the core workflows once the product is mature.

---

# 132. Business UX Acceptance Principles

The experience passes business UX review only when:

* core tasks are discoverable,
* financial outcomes are understandable,
* business states are visible,
* customer orders are operationally manageable,
* errors provide actionable next steps,
* role permissions are respected,
* no client-side state is treated as financial truth,
* organic and sponsored performance remain distinct,
* reward and referral effects are explainable,
* and the business can connect activity to actual commercial results.

---

# 133. Final Business Experience Model

The complete Business Experience can be represented as:

```text
JOIN
↓
Create Business
↓
BUILD
↓
Profile + Storefront + Catalog
↓
ACTIVATE
↓
Publish Activities
↓
DISCOVER
↓
Appear in Map / Explore / Search / Social
↓
CONVERT
↓
Receive Orders / Claims / Bookings
↓
FULFILL
↓
Pickup / Delivery / Booking / Redemption
↓
SETTLE
↓
Financial Records + Settlement
↓
MEASURE
↓
Analytics + Customer Insights
↓
OPTIMIZE
↓
Improve Activities + Marketing + Operations
↓
REPEAT
```

This cycle is the business-side counterpart to the consumer loop:

```text
Discover → Evaluate → Act → Transact → Reward → Return
```

Together they create Aura's marketplace loop:

```text
Business Activity
        ↓
Consumer Discovery
        ↓
Customer Action
        ↓
Transaction
        ↓
Business Result
        ↓
Business Optimization
        ↓
Better Activity
        ↓
More Relevant Discovery
```

---

# 134. Phase 6.1 Boundary

This phase defines **business-facing experience and interaction behavior**.

It does not finalize:

* database schema,
* API contracts,
* backend implementation,
* infrastructure,
* cloud architecture,
* exact technology versions,
* UI component libraries,
* payment-provider implementation,
* ranking algorithms,
* ledger implementation,
* or production deployment architecture.

Those decisions belong to later technical phases.

The business experience is therefore the **product behavior contract for merchant-facing UX**, not the implementation specification.

---

# 135. Phase 6.1 Locked Outcome

Aura's business experience is defined as:

> **A measurable commercial operating experience that helps businesses establish their presence, publish live Activities, convert nearby demand into transactions, fulfill those transactions, understand their economics, and continuously optimize their performance.**

The business should never have to ask:

> "What is Aura doing for me?"

The product should make the answer visible through the entire journey:

```text
Visibility
→ Customer Action
→ Transaction
→ Fulfillment
→ Settlement
→ Customer Return
→ Business Growth
```

---

# 136. Companion Reasons & Decisions

The following decisions are locked for the Business Experience UX.

### #145 — Business Experience as a Dedicated Product Surface

**Decision:** Business UX is treated as a first-class product experience rather than an administrative afterthought.

**Reason:** Aura's marketplace cannot create supply quality or merchant retention without a strong business-side experience.

---

### #146 — Business Lifecycle

**Decision:** The primary business lifecycle is:

```text
JOIN → BUILD → ACTIVATE → DISCOVER → CONVERT → FULFILL → RETAIN → MEASURE → OPTIMIZE
```

**Reason:** This represents the complete commercial journey from onboarding to recurring value.

---

### #147 — Dashboard as Operational Home

**Decision:** The business dashboard is the primary operational entry point.

**Reason:** Businesses need a fast view of current performance and outstanding actions before accessing specialized tools.

---

### #148 — Activity as the Primary Growth Object

**Decision:** Activities remain the central business-side commercial object.

**Reason:** A complete business profile without active commercial content behaves like a directory listing rather than an active marketplace participant.

---

### #149 — Guided Activity Creation

**Decision:** Activity creation is a guided multi-step workflow.

**Reason:** Businesses should not have to understand platform internals to publish commercially valid content.

---

### #150 — Financial Preview Before Publication

**Decision:** Businesses can review the expected commercial effects before publishing an Activity.

**Reason:** Financial transparency must exist before commitment, not only after transaction completion.

---

### #151 — Server-Controlled Financial Results

**Decision:** Business UX displays calculated financial results but never allows merchants to define Aura-controlled financial formulas.

**Reason:** Financial rules must remain centralized and consistent.

---

### #152 — Progressive Financial Disclosure

**Decision:** Financial interfaces show a simple summary first and detailed breakdown second.

**Reason:** This provides operational simplicity without sacrificing transparency.

---

### #153 — Transaction-Level Financial Transparency

**Decision:** Every completed transaction has an accessible financial breakdown.

**Reason:** The merchant must be able to reconcile what was sold, what was deducted, and what was settled.

---

### #154 — Payment State Must Be Explicit

**Decision:** Business UX distinguishes payment pending, paid, failed, refunded, and disputed states.

**Reason:** Businesses must never fulfill an order based on an unconfirmed payment state.

---

### #155 — Redemption Requires Verification

**Decision:** Claim and redemption workflows require a verifiable platform-generated mechanism.

**Reason:** Screenshots and customer assertions are insufficient to establish redemption.

---

### #156 — Storefront Uses Structured Modules

**Decision:** Businesses configure approved storefront modules rather than freely designing arbitrary interfaces.

**Reason:** Structured storefronts provide consistency, usability, and predictable consumer experiences.

---

### #157 — Consumer Preview

**Decision:** Business users receive a consumer-facing preview of their storefront and Activities.

**Reason:** Businesses need to understand exactly how consumers experience their presence.

---

### #158 — Organic and Sponsored Separation

**Decision:** Business analytics and previews clearly distinguish organic exposure from paid exposure.

**Reason:** Businesses need to understand what paid distribution actually produced.

---

### #159 — Attribution Is Not Causation

**Decision:** Marketing attribution is presented as attribution, not guaranteed causal proof.

**Reason:** A view or transaction associated with a source does not automatically prove that source caused the complete customer decision.

---

### #160 — Business Analytics Must Lead to Action

**Decision:** Analytics should provide measurable facts and, where justified, actionable recommendations.

**Reason:** Reporting numbers without helping the merchant act limits business value.

---

### #161 — Fact vs Interpretation

**Decision:** Measured facts, interpretations, and recommendations must remain distinguishable.

**Reason:** This prevents analytics from presenting assumptions as facts.

---

### #162 — Customer Data Minimization

**Decision:** Merchant-facing customer information is limited to information required for legitimate business operations and supported product functionality.

**Reason:** Business value does not require unrestricted access to consumer information.

---

### #163 — Business-Scoped Customer Visibility

**Decision:** Businesses can see relevant interactions with their own business, not unrelated consumer activity across the platform.

**Reason:** Business analytics must remain scoped to legitimate business context.

---

### #164 — Role-Based Business Experience

**Decision:** Owner, Manager, and Staff experiences use role-based permissions.

**Reason:** Business operations require collaboration without exposing every administrative capability to every employee.

---

### #165 — Owner Controls Commercial Administration

**Decision:** Subscription, billing, ownership, and major account controls remain restricted to authorized roles.

**Reason:** These controls can create significant financial or organizational consequences.

---

### #166 — Staff Optimized for Operations

**Decision:** Staff UX prioritizes orders, bookings, fulfillment, redemption, and customer-service workflows.

**Reason:** Staff should not have to navigate administrative features unrelated to their operational responsibilities.

---

### #167 — Multi-Location as a Shared Business Structure

**Decision:** Multi-location businesses use a shared business experience with location-specific operational views.

**Reason:** Enterprise merchants need consolidated management while preserving location-level accountability.

---

### #168 — Delivery as a Commerce Extension

**Decision:** Where delivery is enabled, the business experience must distinguish the order value, delivery fee, and rider tip.

**Reason:** Delivery is a separate economic component and must not be mixed into the merchant's product/service revenue.

---

### #169 — Fixed Customer Delivery Pricing

**Decision:** The customer-facing delivery price is platform-calculated and cannot be manually altered by the customer after it is presented.

**Reason:** The delivery model depends on a consistent price calculation rather than negotiable delivery charges.

---

### #170 — Delivery Revenue Separation

**Decision:** Aura's delivery revenue share applies to the delivery charge, while the rider tip remains outside Aura's delivery revenue share.

**Reason:** Delivery service revenue and rider gratuity represent different economic flows.

---

### #171 — Subscription Revenue Separate From Transaction Revenue

**Decision:** Business subscriptions are presented and billed separately from transaction-level platform economics.

**Reason:** Merchants must understand recurring software costs independently from per-transaction costs.

---

### #172 — Subscription Benefits Must Be Visible

**Decision:** Every paid business plan clearly shows its entitlements and commercial effect before upgrade.

**Reason:** Businesses should understand what they are purchasing rather than buying an unexplained tier.

---

### #173 — AI Must Be Metered

**Decision:** Business AI capabilities expose usage, entitlement, and applicable additional costs.

**Reason:** AI usage can create variable infrastructure costs and must not create uncontrolled platform exposure.

---

### #174 — AI Business Data Boundary

**Decision:** Businesses can understand what information their AI is permitted to use.

**Reason:** AI must operate within the merchant's approved business context.

---

### #175 — AI Escalation to Humans

**Decision:** AI-supported business interactions must have supported escalation paths.

**Reason:** Some customer interactions require human intervention.

---

### #176 — Paid Marketing Requires Pre-Commitment Transparency

**Decision:** Before launching an advertising or promotional product, the business sees targeting, budget, pricing, and campaign parameters.

**Reason:** Paid acquisition requires explicit commercial consent.

---

### #177 — Advertising Budget States

**Decision:** Advertising interfaces distinguish available, reserved, spent, refunded, and remaining budget.

**Reason:** Budget clarity is required for trust and reconciliation.

---

### #178 — Business Financial State Must Be Traceable

**Decision:** Financial notifications, dashboards, and statements link back to the underlying transaction or financial record.

**Reason:** Businesses need a traceable path from dashboard numbers to individual events.

---

### #179 — Settlement Is Different From Payment

**Decision:** The business experience distinguishes customer payment confirmation from merchant settlement.

**Reason:** A customer payment can be confirmed before the corresponding merchant settlement is completed.

---

### #180 — Refund Consequences Must Be Visible

**Decision:** Refund workflows explicitly explain associated reward, referral, and settlement adjustments where applicable.

**Reason:** Businesses need to understand why a refund may change multiple financial values.

---

### #181 — Business Status Must Be Visible

**Decision:** Verification, activation, restriction, suspension, subscription, and operational statuses remain visible in the business interface.

**Reason:** Hidden platform state creates avoidable confusion and support demand.

---

### #182 — Empty States Must Create a Next Step

**Decision:** Empty business screens provide an action appropriate to the current lifecycle stage.

**Reason:** Empty states should guide activation rather than become dead ends.

---

### #183 — Error States Must Be Recoverable

**Decision:** Business errors explain what failed and provide the next appropriate action.

**Reason:** Operational users need recovery paths, not generic technical messages.

---

### #184 — No False Success

**Decision:** Business UX cannot indicate financial or operational success before the platform has confirmed it.

**Reason:** False success states can cause incorrect fulfillment, accounting errors, and financial disputes.

---

### #185 — Business UX Mirrors Consumer Reality

**Decision:** Merchant-facing Activity, Product, Order, Reward, and Transaction data must remain consistent with the consumer-facing experience.

**Reason:** A marketplace cannot maintain separate commercial realities for businesses and customers.

---

### #186 — Business Analytics Follow the Marketplace Funnel

**Decision:** Business analytics follow:

```text
Exposure
→ View
→ Meaningful Action
→ Checkout / Booking
→ Transaction
→ Repeat
```

**Reason:** This connects business analytics directly to the marketplace's core value creation mechanism.

---

### #187 — Business Value Must Be Measurable

**Decision:** Aura's business experience must make transaction and business outcomes measurable.

**Reason:** The core business proposition is not merely visibility; it is measurable commercial activity.

---

### #188 — Operational UX Before Advanced Features

**Decision:** Orders, fulfillment, financial visibility, Activities, and storefront management receive priority over advanced AI, scoring, and advertising capabilities.

**Reason:** The marketplace must first operate correctly before advanced optimization tools can create meaningful value.

---

### #189 — Phase 6.1 Does Not Define Implementation

**Decision:** Phase 6.1 defines business behavior and interaction design requirements without finalizing technical implementation.

**Reason:** Architecture, data models, APIs, infrastructure, and versions belong to subsequent technical phases.

---

### #190 — Phase 6.1 Locked

**Decision:** This document becomes the locked Business Experience UX baseline for Phase 7 Technology Stack and subsequent technical architecture work.

**Reason:** Technical decisions should implement an agreed product experience rather than determine the product experience accidentally.
