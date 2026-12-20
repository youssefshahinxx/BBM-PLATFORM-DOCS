# Aura — Phase 3.2: Delivery Monetization & Rider Economics

**Date:** September 24, 2026 · **v2 alignment:** December 20, 2026
**Document Status:** Locked Specification — v2 aligned (PP-Integrated, Virtual Items Policy Edition)
**Parent Document:** Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition) — **authoritative economics**
**Related Documents:** Phase 3.1 — Monetization Architecture & Revenue Sources v2; Phase 5 — Commercial & Product Rules v3; Phase 5.1 — Technical Product Rules v2; Phase 5.2 — Business CX Operations FAQ

> **Alignment note:** Delivery remains a separate revenue layer: Aura earns **11% of the completed delivery fee**, the rider receives **89% of the fee plus 100% of tips**, and tips are never Aura revenue. Delivery fees and tips are excluded from **MNS, POF, cashback, CEM, and Promo Window** calculations. **No surge pricing and no small-order penalties** apply (Phase 3 TRA-009/TRA-010). Referrer-subscription lines and the old flat “8.5–11%” merchant POF example are removed. Where this document conflicts with Phase 3 v2, **Phase 3 prevails**.

---

# 1. Purpose

Phase 3.2 introduces Aura's delivery monetization layer.

The delivery system allows users to purchase eligible products, services, or merchant orders through Aura and receive them at a clearly calculated delivery price.

The objective is to create a delivery model that is:

1. predictable for customers,
2. financially sustainable for riders,
3. transparent about Aura's revenue,
4. independent from merchant transaction commission,
5. resistant to fee manipulation,
6. easy to understand,
7. auditable through the financial ledger,
8. and scalable across different delivery distances and order values.

The delivery model is therefore treated as a separate commercial layer from the merchant Platform One Fee.

---

# 2. Delivery Revenue Architecture

Aura's delivery economics are:

```text
Customer
   │
   │ pays
   ▼
Delivery Fee
   │
   ├───────────────┐
   │               │
   ▼               ▼
Aura              Rider
11%               89%
                    +
                100% Tip
```

The delivery fee is a customer-paid logistics charge.

Aura earns a fixed percentage of the delivery fee for providing the delivery marketplace, coordination, technology, and transaction infrastructure.

The rider receives the remaining delivery amount.

Optional customer tips are passed through entirely to the rider.

---

# 3. Revenue Source — Delivery Fee

## 3.1 Delivery Platform Fee

Aura's delivery revenue is:

```text
Delivery Platform Revenue
=
Delivery Fee × 11%
```

The rider delivery allocation is:

```text
Rider Delivery Earnings
=
Delivery Fee × 89%
```

If the customer provides a tip:

```text
Rider Total Earnings
=
Delivery Fee × 89%
+
100% of Tip
```

Aura does not take a percentage of the rider's tip.

---

# 4. Delivery Fee Example

For a delivery fee of:

```text
EGP 100
```

The settlement is:

```text
Customer pays:
EGP 100 delivery fee

Aura:
EGP 11

Rider:
EGP 89
```

If the customer additionally leaves:

```text
EGP 20 tip
```

The final rider earnings are:

```text
EGP 89 delivery allocation
+
EGP 20 tip
=
EGP 109
```

Aura retains:

```text
EGP 11
```

from the delivery fee and:

```text
EGP 0
```

from the tip.

---

# 5. Delivery Fee Is Separate From POF

The delivery fee is not included in the merchant Platform One Fee calculation.

The commercial layers are therefore:

```text
Merchant Transaction
        │
        └── POF
             ↓
        Aura Revenue

Delivery Service
        │
        └── Delivery Fee
             ├── 11% → Aura
             └── 89% → Rider

Customer Tip
        │
        └── 100% → Rider
```

Aura must not apply the merchant POF to the delivery fee.

This prevents double monetization of the same delivery value.

**Exclusion from transaction economics:** Delivery fees and tips are excluded from **MNS, POF, cashback eligibility/formula, cashback-eligible MNS (CEM), CEM per-transaction caps, and Promo Window** calculations (Phase 3 §13). A delivery order's merchant transaction economics are computed only on the item/subtotal MNS; the delivery fee and tip are separate line items and never enter the cashback or Promo funding base.

---

# 6. Delivery Fee Calculation

The customer is shown a delivery fee before confirming the order.

The fee is calculated by Aura's delivery pricing engine.

A simplified model is:

```text
Delivery Fee
=
Base Delivery Component
+
Distance Component
+
Time / Service Component
+
Applicable Operational Adjustments
```

The exact pricing parameters may vary by operating area.

However, the customer must always see the final delivery price before confirming the order.

---

# 7. Fair Pricing Principle

Aura's delivery pricing engine must produce a commercially reasonable delivery price based on the actual delivery requirements.

The system should consider factors such as:

* pickup location,
* delivery location,
* estimated route distance,
* estimated delivery duration,
* delivery area,
* vehicle or delivery mode,
* operating hours,
* applicable operational costs,
* and minimum delivery economics.

The purpose is not to maximize the delivery fee.

The purpose is to calculate a price that supports:

```text
Customer affordability
+
Rider compensation
+
Aura delivery infrastructure
```

---

# 8. Fixed Customer Delivery Price

Once the customer reaches checkout:

```text
Delivery Location
        ↓
Route Calculation
        ↓
Delivery Pricing Engine
        ↓
Final Delivery Fee
        ↓
Customer Confirmation
```

The final delivery fee is displayed before the order is confirmed.

After confirmation:

```text
Delivery Fee = Locked
```

The customer cannot manually change the delivery fee.

The customer cannot negotiate the delivery fee with Aura or the rider.

The rider cannot increase the delivery fee after accepting the order.

---

# 9. No Rider Negotiation

Aura does not use a customer-rider price negotiation model.

The rider cannot request:

* a higher delivery fee,
* an additional mandatory payment,
* an undisclosed distance charge,
* an unofficial service fee,
* or a replacement delivery charge outside the platform.

All mandatory delivery charges must originate from Aura's pricing system.

This protects both sides of the marketplace.

---

# 10. Customer Tip

Tipping is optional.

The customer may optionally provide a tip to the rider.

```text
Tip
=
Optional
+
Customer-controlled
+
100% Rider Allocation
```

Aura takes:

```text
0%
```

of the rider tip.

---

# 11. Tip Presentation

The tip must remain clearly separate from the mandatory delivery fee.

Checkout should therefore display:

```text
Order Subtotal
EGP XXX

Delivery
EGP XX

Tip
EGP 0 / Optional

Total
EGP XXX
```

The customer must never be required to tip in order to complete a delivery.

A default tip may not be treated as mandatory.

The customer must be able to select:

```text
No Tip
```

without penalty.

---

# 12. Tip Allocation

Every successful tip is allocated to the rider associated with the delivery.

```text
Customer Tip
      ↓
Tip Ledger
      ↓
Rider Earnings Ledger / Earnings Balance
```

No portion of the tip is recognized as Aura revenue.

Tips must also remain separately identifiable in financial reporting.

---

# 13. Delivery Revenue Ledger

Every delivery creates separate financial records.

At minimum:

```text
Delivery Transaction
├── Delivery Fee
├── Aura Delivery Revenue
├── Rider Delivery Allocation
├── Customer Tip
└── Applicable Payment Costs
```

Example:

```text
Delivery Fee = EGP 100

Aura Revenue = EGP 11

Rider Allocation = EGP 89

Tip = EGP 20

Rider Total = EGP 109
```

The accounting system must never classify the EGP 20 tip as Aura revenue.

---

# 14. Delivery Revenue Formula

For each completed delivery:

```text
Aura Delivery Revenue
=
Delivery Fee × 11%
```

Total delivery revenue during a period:

```text
Total Delivery Revenue
=
Σ(Delivery Fee × 11%)
```

Tips are excluded:

```text
Total Delivery Revenue
≠
Delivery Fees + Tips
```

Instead:

```text
Total Delivery Revenue
=
11% of qualifying Delivery Fees
```

---

# 15. Rider Earnings Formula

For each completed delivery:

```text
Rider Delivery Earnings
=
Delivery Fee × 89%
```

Total rider earnings:

```text
Total Rider Earnings
=
Σ(Delivery Fee × 89%)
+
Σ(Tips)
```

The tip component is passed through at:

```text
100%
```

---

# 16. Delivery Fee and Order Value

The delivery fee should not automatically increase simply because the customer's order value increases.

Delivery pricing should primarily reflect the logistics required to complete the delivery.

Therefore:

```text
Higher Order Value
≠
Automatically Higher Delivery Fee
```

Exceptions may apply where the order materially changes delivery requirements, such as:

* unusually large orders,
* special handling,
* additional delivery capacity,
* multiple packages,
* or other explicitly disclosed operational requirements.

Such adjustments must be displayed before checkout.

---

# 17. Distance and Route Changes

The delivery price is calculated using the delivery route available when the customer confirms the order.

If the customer changes the delivery destination before confirmation:

```text
New Location
↓
New Delivery Calculation
↓
New Fee Displayed
```

If the customer confirms the order:

```text
Destination Locked
Delivery Fee Locked
```

A customer-requested destination change after confirmation may create a new delivery quote where operationally supported.

The new price must be displayed and explicitly accepted before the change becomes effective.

---

# 18. No Hidden Delivery Charges

The customer must not encounter mandatory delivery charges that were not disclosed before confirmation.

Prohibited examples include:

```text
Hidden distance fee
Hidden rider fee
Hidden handling fee
Hidden platform delivery fee
Hidden peak fee
Hidden mandatory tip
```

Any mandatory fee must be:

1. calculated,
2. displayed,
3. included in the checkout total,
4. and recorded in the transaction ledger.

---

# 19. No Surge Pricing; Predictable Delivery Pricing

**Aura does not use surge pricing** on delivery fees (Phase 3 v2 TRA-009). **Small-order penalties are prohibited** (TRA-010). The delivery model prioritizes transparent, predictable pricing.

Any delivery pricing mechanism must still follow these rules:

```text
Must be calculated before confirmation
Must be visible to the customer
Must have defined limits
Must be auditable
Must not be manually changed by riders
Must not create hidden charges
```

No surge or dynamic-demand multiplier is permitted under this edition. Any future change requires a Phase 3 amendment.

---

# 20. Delivery Minimum

Aura may define a minimum delivery fee for each operating market.

The minimum exists to prevent economically unsustainable deliveries.

```text
Calculated Delivery Fee
        ↓
Minimum Fee Check
        ↓
Final Customer Delivery Fee
```

If the calculated amount is below the approved minimum:

```text
Final Delivery Fee
=
Minimum Delivery Fee
```

The minimum must be determined using actual operating economics (route, distance, time, and service cost) rather than arbitrary pricing. It must never operate as a **small-order penalty** tied to order value (Phase 3 TRA-010) or as **surge pricing** (TRA-009).

---

# 21. Delivery Maximum

Aura may also define a maximum delivery fee for standard delivery.

The purpose is to prevent extreme customer charges.

If a route exceeds the supported economic range:

```text
Route Outside Standard Economics
        ↓
Delivery Not Available
```

rather than automatically producing an unreasonable delivery price.

Long-distance delivery can later be introduced through a separately validated pricing tier.

---

# 22. Rider Incentive Principle

The delivery model should make rider economics transparent.

For every delivery:

```text
Customer Delivery Fee
        ↓
89% Rider Allocation
        +
Optional 100% Tip
```

This gives riders a predictable relationship between the displayed delivery fee and their platform earnings.

Aura's 11% delivery revenue is therefore not deducted from the rider's tip.

---

# 23. Delivery Completion Requirement

Aura's delivery revenue becomes earned only when the delivery reaches its defined completion state.

Example:

```text
Delivery Accepted
        ↓
Pickup
        ↓
In Transit
        ↓
Delivered
        ↓
Delivery Revenue Finalized
```

A delivery that is cancelled before completion follows the applicable cancellation and compensation rules.

Revenue must not be recognized merely because a rider accepted a delivery.

---

# 24. Cancellation Economics

Cancellation handling must distinguish between:

### Customer cancellation before rider commitment

Normally:

```text
Delivery Revenue = 0
Rider Delivery Earnings = 0
```

subject to the applicable cancellation policy.

### Cancellation after rider commitment

Aura may provide a rider cancellation/compensation amount where justified by the operational state.

The amount must be recorded separately from normal completed-delivery revenue.

### Merchant-side cancellation

Merchant-caused cancellation may trigger the applicable merchant liability or rider compensation rules.

The financial treatment must be defined by the order state rather than handled manually.

---

# 25. Failed Delivery

A delivery that cannot be completed because of:

* incorrect customer information,
* customer unavailability,
* refused delivery,
* inaccessible destination,
* or other documented causes

must be handled according to the delivery exception policy.

The platform must record:

```text
Failure Reason
Delivery State
Rider Time / Effort
Customer Responsibility
Merchant Responsibility
Financial Outcome
```

No rider or merchant should manually invent additional charges.

---

# 26. Refund Treatment

If a delivery fee is refunded:

```text
Refunded Delivery Fee
        ↓
Corresponding Aura Delivery Revenue Reversed
```

The accounting system must reverse the associated 11% Aura delivery revenue where applicable.

If a tip is refunded:

```text
Refunded Tip
        ↓
Rider Tip Ledger Reversed
```

Tips remain separate from Aura revenue throughout the refund process.

---

# 27. Payment Processing

Payment-provider costs are treated according to Aura's existing gateway policy.

Aura does not represent payment-provider charges as delivery revenue.

Therefore:

```text
Customer Payment
        ↓
Gross Transaction
        ├── Delivery Fee
        ├── Tip
        └── Other Order Amounts
```

Payment processing costs are recorded separately from:

```text
Aura Delivery Revenue
```

and:

```text
Rider Earnings
```

---

# 28. Delivery and Merchant POF Example

Consider:

```text
Order Value (MNS) = EGP 500
Delivery Fee = EGP 100
Tip = EGP 20
Category = C1 (Food & Beverage), POF = 8.5% (category ladder; illustrative)
```

Merchant transaction economics:

```text
POF
=
EGP 500 × 8.5%
=
EGP 42.50
```

VAT on POF, where applicable, is separate (illustrative 14% = EGP 5.95 and is not Aura revenue).

Delivery economics:

```text
Aura Delivery Revenue
=
EGP 100 × 11%
=
EGP 11
```

Rider:

```text
EGP 100 × 89%
=
EGP 89

+ EGP 20 tip

= EGP 109 total rider earnings
```

Aura's gross commercial revenue from the transaction plus delivery is therefore:

```text
POF Revenue
+
Delivery Revenue

=
EGP 42.50
+
EGP 11

=
EGP 53.50
```

The EGP 20 tip is not included in Aura revenue. The delivery fee and tip are excluded from MNS, POF, cashback, CEM, and Promo Window calculations; only EGP 500 is the merchant MNS. POF rates follow the Phase 3 category ladder (C1/C2 8.5% down to C11 2.5%; individually listed items ×0.70), not a flat 11%.

---

# 29. Commercial Separation

The system must maintain separate revenue categories:

| Revenue      | Paid By                          | Aura Revenue | Rider Revenue |
| :----------- | :------------------------------- | :----------: | :-----------: |
| Merchant POF | Merchant / transaction economics |      Yes     |       No      |
| Delivery Fee | Customer                         |      11%     |      89%      |
| Customer Tip | Customer                         |      0%      |      100%     |
| Gateway Cost | Applicable party                 |      No      |       No      |

This separation must exist both commercially and technically.

---

# 30. Delivery Revenue Registry

The master revenue registry is extended with:

| Revenue Source        | Customer | Model               | Status               | Revenue Type            |
| :-------------------- | :------- | :------------------ | :------------------- | :---------------------- |
| Delivery Platform Fee | Customer | 11% of Delivery Fee | **Core**             | Transaction / Logistics |
| Rider Tip             | Customer | 100% pass-through   | **Not Aura Revenue** | Rider Compensation      |

The tip is included in the financial system for settlement purposes but is explicitly excluded from Aura revenue.

---

# 31. Updated Revenue Architecture

Aura's monetization architecture becomes:

```text
LAYER 1 — TRANSACTION
Platform One Fee
Delivery Platform Fee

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
(principal is safeguarded customer funds, never Aura revenue)

LAYER 6 — FUTURE COMMERCIAL PRODUCTS
Mission campaign management
Advanced APIs
Aggregate benchmark products
```

Delivery is therefore part of the transaction ecosystem but remains financially distinct from merchant POF.

---

# 32. Updated Core Revenue Formula

Aura's total revenue becomes:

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
```

Where:

```text
Delivery Revenue
=
Σ(Delivery Fee × 11%)
```

Tips are excluded from this formula. Also excluded from Aura revenue: VAT, gateway/store/issuer/payout-processor/FX pass-through fees, rider tips, merchant-funded cashback, PP reserve deposits, Purchased PP principal, and Payout Balance principal.

---

# 33. Updated Transaction Revenue Formula

Transaction revenue now has two independent components:

```text
Transaction Revenue
=
POF Revenue
+
Delivery Revenue
```

Where:

```text
POF Revenue
=
Σ(MNS × effective_pof_rate)
```

and:

```text
Delivery Revenue
=
Σ(Delivery Fee × 11%)
```

The two revenue streams must remain separately attributable.

---

# 34. Delivery Financial Flow

The complete financial flow is:

```text
                    CUSTOMER
                       │
                       │
              ┌────────┴────────┐
              │                 │
          Order Value       Delivery Fee
              │                 │
              ▼                 ▼
          Merchant             11%
          Economics             │
                                ▼
                              AURA
                                │
                                │ 89%
                                ▼
                              RIDER
                                ▲
                                │
                         100% of Tip
                                │
                              CUSTOMER
```

---

# 35. Delivery Operational Flow

```text
Customer selects delivery
          ↓
Customer enters location
          ↓
Route calculated
          ↓
Delivery price calculated
          ↓
Customer sees final fee
          ↓
Customer confirms order
          ↓
Delivery fee becomes locked
          ↓
Rider receives delivery request
          ↓
Rider accepts
          ↓
Pickup
          ↓
Delivery
          ↓
Completion
          ↓
Settlement
          ↓
11% Aura
89% Rider
100% Tip → Rider
```

---

# 36. Delivery Economics Guardrails

| Guardrail                    | Requirement                       |
| :--------------------------- | :-------------------------------- |
| Delivery price               | Calculated by Aura                |
| Customer price               | Visible before confirmation       |
| Customer modification        | Prohibited                        |
| Rider price modification     | Prohibited                        |
| Aura delivery rate           | 11%                               |
| Rider delivery allocation    | 89%                               |
| Tip allocation               | 100% to rider                     |
| Aura tip share               | 0%                                |
| Hidden delivery fees         | Prohibited                        |
| Mandatory tip                | Prohibited                        |
| POF on delivery fee          | Prohibited                        |
| Double delivery charging     | Prohibited                        |
| Revenue recognition          | Completed/eligible delivery state |
| Refunds                      | Ledger-backed                     |
| Cancellation                 | State-based                       |
| Rider compensation           | Ledger-backed                     |
| Delivery revenue attribution | Required                          |

---

# 37. Delivery Pricing Integrity

Aura's delivery pricing system must not allow operational staff or riders to arbitrarily modify customer prices.

All delivery prices must originate from the pricing engine.

Any administrative override, if ever required, must:

* require authorization,
* record the reason,
* record the original price,
* record the revised price,
* identify the operator,
* and create an auditable ledger event.

The default system must operate without manual price negotiation.

---

# 38. Rider Tip Integrity

Tips are treated as rider funds.

Therefore:

```text
Tip
≠
Aura Revenue
```

Tips must not be used to:

* offset Aura delivery revenue,
* reduce the rider's contractual delivery allocation,
* fund merchant discounts,
* fund advertising,
* subsidize unrelated Aura services,
* or satisfy Aura revenue targets.

The rider's 89% delivery allocation remains independent of the tip.

---

# 39. Delivery Revenue Quality

Delivery monetization is intentionally limited.

Aura does not attempt to monetize:

```text
Delivery Fee
+
POF on Delivery
+
Tip Percentage
+
Hidden Rider Fee
+
Hidden Customer Fee
```

Instead:

```text
Delivery Fee
        ↓
11% Aura
89% Rider

Tip
        ↓
100% Rider
```

This creates a simple and auditable commercial model.

---

# 40. Launch Pricing Decision

The initial delivery model launches with:

```text
Aura Delivery Fee Share = 11%

Rider Delivery Allocation = 89%

Aura Tip Share = 0%

Rider Tip Allocation = 100%
```

The 11% rate should remain fixed during the initial commercial validation period.

Any future change requires a separate economics review based on:

* delivery operating costs,
* rider retention,
* customer price sensitivity,
* delivery completion rate,
* average delivery distance,
* average delivery duration,
* cancellation rate,
* contribution margin,
* and market-specific regulatory/tax requirements.

---

# 41. Delivery Economics Validation

The delivery system must track:

```text
Average Delivery Fee
Average Distance
Average Delivery Duration
Average Rider Earnings
Average Rider Earnings / Delivery
Average Rider Earnings / Hour
Aura Revenue / Delivery
Delivery Cancellation Rate
Delivery Completion Rate
Tip Rate
Average Tip
Customer Delivery Conversion
Delivery Refund Rate
```

These metrics determine whether the 11% platform allocation remains economically sustainable.

---

# 42. Delivery Unit Economics

Aura's delivery contribution should be calculated separately from merchant transaction economics.

The basic formula is:

```text
Delivery Contribution
=
Aura Delivery Revenue
−
Delivery-Specific Aura Costs
```

Where:

```text
Aura Delivery Revenue
=
Delivery Fee × 11%
```

Delivery-specific costs may include:

* delivery technology,
* dispatch infrastructure,
* maps/routing,
* customer support,
* fraud prevention,
* payment processing attributable to delivery,
* delivery insurance where applicable,
* operational support,
* refunds and delivery guarantees,
* and other directly attributable costs.

Tips are excluded from Aura's contribution calculation because they are rider pass-through funds.

---

# 43. Delivery Business Rule

Aura's delivery business must not depend on rider tips to achieve positive unit economics.

The platform must be economically viable based on:

```text
11% Delivery Revenue
```

without assuming:

```text
Customer Tips
```

as Aura revenue.

Tips are a rider compensation mechanism, not a platform subsidy.

---

# 44. Delivery Commercial Position

Aura's delivery model therefore creates a second transaction revenue engine:

```text
Merchant Activity
        ↓
Merchant Transaction
        ↓
POF

Customer chooses delivery
        ↓
Delivery Fee
        ↓
11% Aura
89% Rider

Customer optionally tips
        ↓
100% Rider
```

The delivery layer increases Aura's monetizable transaction surface without increasing the merchant's POF rate.

---

# 45. Phase 3.2 Final Decisions

## Decision #086 — Delivery Is a Separate Revenue Layer

Aura may monetize delivery independently from merchant POF.

---

## Decision #087 — Aura Delivery Share Is 11%

Aura retains:

```text
11% of the customer-paid delivery fee
```

as delivery platform revenue.

---

## Decision #088 — Rider Receives 89%

The rider receives:

```text
89% of the delivery fee
```

before any separately defined rider adjustments.

---

## Decision #089 — Tips Belong to Riders

Aura retains:

```text
0%
```

of customer tips.

---

## Decision #090 — Tips Are 100% Pass-Through

The entire customer tip is allocated to the rider and is not recognized as Aura revenue.

---

## Decision #091 — Delivery Fee Is Customer-Facing

The customer pays the delivery fee directly as a clearly disclosed checkout charge.

---

## Decision #092 — Delivery Price Is Fixed at Confirmation

Once the customer confirms the order, the quoted delivery fee cannot be manually changed by the customer, merchant, rider, or normal operational staff.

---

## Decision #093 — No Rider Negotiation

Riders cannot negotiate or independently modify customer delivery prices.

---

## Decision #094 — POF Does Not Apply to Delivery Fees

Aura does not charge the merchant POF on the delivery fee.

---

## Decision #095 — No Hidden Delivery Charges

Every mandatory delivery charge must be displayed before order confirmation.

---

## Decision #096 — Delivery Pricing Is Algorithmic

Delivery fees are calculated using defined operational pricing rules rather than arbitrary manual pricing.

---

## Decision #097 — Delivery Revenue Is Ledger-Backed

Every delivery fee, Aura allocation, rider allocation, tip, refund, and adjustment must have an auditable financial record.

---

## Decision #098 — Tips Are Not Aura Revenue

Tips must remain completely separate from Aura's revenue calculations.

---

## Decision #099 — Delivery Must Stand on Its Own Economics

Aura must validate delivery profitability using the 11% platform allocation without relying on customer tips.

---

## Decision #100 — Predictability Is the Delivery Pricing Principle

Aura prioritizes transparent and predictable delivery pricing. **No surge pricing and no small-order penalties** apply (Phase 3 v2 TRA-009/TRA-010). Any future change requires a Phase 3 amendment.

---

# 46. Final Phase 3.2 Position

Aura's complete transaction monetization architecture is now:

```text
                         AURA TRANSACTIONS
                                │
                ┌───────────────┴───────────────┐
                │                               │
          MERCHANT ORDER                   DELIVERY
                │                               │
                ▼                               ▼
              MNS                         Delivery Fee
                │                               │
                ▼                               ▼
              POF 2.5–8.5% (ladder)          11%
                │                               │
                ▼                               ▼
              AURA                            AURA
                                                │
                                                │
                                               89%
                                                │
                                                ▼
                                              RIDER
                                                ▲
                                                │
                                           100% Tip
                                                │
                                             CUSTOMER
```

The resulting principle is:

```text
Merchant transaction
→ Aura earns POF

Delivery service
→ Aura earns 11% of delivery fee
→ Rider receives 89%

Customer tip
→ Rider receives 100%
→ Aura receives 0%
```

This creates an additional revenue stream while maintaining clear separation between:

```text
Merchant Economics
Customer Delivery Economics
Rider Earnings
Aura Revenue
Customer Tips
```

The delivery model is therefore designed to be simple for customers, predictable for riders, and auditable for Aura.
