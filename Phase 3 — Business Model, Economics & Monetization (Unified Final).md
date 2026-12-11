# Aura — Location-Based Commerce & Discovery Platform

## Phase 3 — Business Model, Economics & Monetization (Unified Final)

**Document Type:** Public-Facing Economic Specification
**Status:** Definitive — Authoritative Economic Model
**Companion Documents:** Phase 1 — Product Strategy & Technical Definition; Phase 2 — Problem Validation & Market Evidence; Phase 2.1 — Product Definition, Validation & Specification; Phase 4 — Validation Framework & Success Metrics; Phase 5 — Commercial & Product Rules; Phase 5.2 — Gap Resolution & Business Safety Amendment (Active Merchant Month definition, §4.2)
**Supersedes:** Phase 3 — Business Model & Economics (previous version); Phase 3.1 — Monetization Architecture & Revenue Sources; the economic direction of Phase 3.2 — Delivery Monetization & Rider Economics and Phase 3.3 — Strategic Differentiation & Radical Transparency is incorporated into §§13 and 7/24 of this unified document. The document *Aura Phase 3 — Economic Model Review & Revision* is the revision basis for §§2, 4, 5, 8, 17, 20–23, 25 and Appendices A–D.

> **Reading note on superseded terms.** References to a monetary referral commission, merchant referral match, platform match subsidy, referral bonuses, referrer subscriptions, and a financial Referral Ledger appear in this document **only as removal statements** (see the reading note, §6, Invariant 15, §28, Appendix D and Appendix E). They have no operative role anywhere in this model.

---

## 1. Executive Summary

Phase 3 defines the complete financial architecture of Aura: transaction economics, cashback funding, merchant obligations, all monetization layers, ledgers, settlement, and the economic guardrails that bind them together.

The model is designed around one primary objective:

> **Aura must generate positive transaction contribution before fixed operating costs, even when cashback is active.**

The commercial model uses:

- One **Platform One Fee (POF)**, category-scheduled, based on Merchant Net Sale (MNS). The POF for any transaction equals the category rate of the listed item × seller multiplier (§3).
- A controlled cashback calculation equal to **45% of POF**, applied to Cashback Eligible MNS (CEM).
- A **temporary Aura-funded launch period**: during a business merchant's first three *Active Merchant Months* (§4.2), Aura funds the base cashback from its POF allocation.
- **From the fourth Active Merchant Month onward, cashback is merchant-funded and disabled by default.** The merchant must explicitly enable it; when enabled, the merchant funds the base cashback and may optionally add a merchant-funded uplift (MUCM, §5). Merchant-funded cashback is an advertising and retention expenditure of the merchant, not a platform cost.
- **No cashback applies to individually listed items** sold by non-company sellers (§3.3). POF applies at the 0.70× individual multiplier; cashback, MUCM, and the launch funding period do not.
- **Tiered Cashback Eligible MNS (CEM) caps** that unlock higher ceilings only when the transaction size reaches defined milestones (§2.1).
- **Virtual card POS payments via a CBE-licensed card issuer partner** (Stage 2), enabling in-store POF and cashback at active Aura-signed business merchants (§17). There is no cashback at non-signed merchants and no cashback on individually listed items.
- Cashback calculation caps per transaction and per user per month.
- Additional revenue layers — merchant subscriptions, advertising, sponsored discovery, AI software, enterprise services, delivery, and social payments — that are **incremental** and not required for the core transaction to be viable (§§9–16).
- Licensed payment infrastructure for collection and settlement rather than Aura acting as a payment institution.
- Append-only financial ledgers with deterministic settlement and reversal logic (§20).

### 1.1 Core commercial principles

1. Aura earns primarily from POF.
2. VAT is not Aura revenue.
3. Gateway charges and card-issuer fees are pass-through costs and are never treated as Aura revenue.
4. The cashback calculation is a controlled percentage (45%) of POF, bounded by tiered CEM caps and the monthly user cap.
5. **During a business merchant's first three Active Merchant Months, Aura funds the base cashback as a temporary launch incentive.**
6. **From the fourth Active Merchant Month onward, Aura funds no cashback.** Cashback is disabled by default and becomes active only when the merchant explicitly enables it and funds it.
7. Merchant cashback participation (MUCM) is always optional, merchant-funded, and never a deduction from the base cashback the user would otherwise receive.
8. **Individually listed items carry no cashback of any kind and no launch funding period.**
9. No monetary referral commission, referral match, platform match subsidy, or referral-based bonus exists in this model. Referral attribution, where retained, is non-financial (§6).
10. Platform-funded incentives per transaction are capped at 50% of POF (Guardrail B), and platform transaction contribution must remain at or above the per-category floor (Guardrail A). Both bind simultaneously; the stricter applies (§8).
11. Merchant-funded cashback is excluded from platform-funded incentive calculations and from PTC.
12. Subscription, advertising, AI, delivery, enterprise, and social-payment revenues are additional layers. The core transaction must be viable on POF alone.
13. Virtual card POS payments are processed through a CBE-licensed card issuer; Aura does not issue cards directly.
14. POF and cashback at a POS terminal apply only when the merchant is an active Aura-signed **business** merchant at transaction time.

### 1.2 The fundamental commercial distinction

> **Aura funds initial customer acquisition during each business merchant's first three Active Merchant Months; merchants fund ongoing customer cashback thereafter, only when they explicitly choose to enable it as an advertising investment.**

---

## 2. Canonical Formula Model

### 2.1 Base Definitions

```
MNS = Merchant Net Sale

MNS = Gross Sale Price − Merchant-funded Discount

MNS excludes:
- VAT charged to the customer
- Gateway fees
- Aura fees
- Convenience fees
- Delivery fees (see §13)
- Other separately identified transaction charges
```

**Platform One Fee**

```
POF = MNS × effective_pof_rate

effective_pof_rate = category_rate × seller_multiplier
```

`category_rate` comes from the category ladder (§3.1). `seller_multiplier` is 1.00 for business merchants and 0.70 for verified individually listed items (§3.3).

**VAT on POF**

```
VAT = POF × applicable_VAT_rate
```

The Phase 3 base model uses 14% as the standard VAT assumption where applicable (§18).

**Cashback Eligible MNS (Tiered)**

CEM is the portion of MNS eligible for the cashback calculation. It is determined by a **tiered milestone cap**. Higher caps unlock only when the transaction reaches a defined size milestone. The milestone unlock is **step-based, not linear**: a transaction at EGP 999,999 uses the EGP 100,000 cap; a transaction at EGP 1,000,000 uses the EGP 1,000,000 cap.

```
CEM = IFS(
    MNS >= 10,000,000,  min(MNS, 10,000,000),
    MNS >= 1,000,000,   min(MNS, 1,000,000),
    TRUE,               min(MNS, 100,000)
)
```

| MNS Range | CEM Cap |
|---|---|
| MNS < EGP 1,000,000 | EGP 100,000 |
| EGP 1,000,000 ≤ MNS < EGP 10,000,000 | EGP 1,000,000 |
| MNS ≥ EGP 10,000,000 | EGP 10,000,000 |

CEM is a permanent calculation base and cap. It does **not** end after three months; what ends is Aura's funding responsibility for business merchants (§4).

**Base User Cashback (business merchants only)**

```
UCB_Gross = CEM × effective_pof_rate × 45%
```

For individually listed items (§3.3):

```
UCB_Gross = EGP 0
```

**Merchant User-Cashback Match (MUCM, business merchants only)**

```
MUCM = UCB_Gross × merchant_match_rate

merchant_match_rate ∈ {0%, 50%, 75%, 100%}
```

MUCM is an optional, merchant-funded contribution that **increases** the cashback received by the customer. It is never mandatory, and it is never deducted from base cashback. For individually listed items, MUCM = EGP 0 at every setting.

**Total Cashback**

```
UCB_Total = UCB_Gross + MUCM
```

**Credited Cashback (monthly allowance applied)**

The final credited amount is limited by the user's remaining monthly cashback allowance (EGP 20,000 per calendar month, §4.4). Base cashback takes priority over MUCM: if the allowance cannot cover both, MUCM is reduced first.

```
Base_Credited = min(UCB_Gross, remaining_monthly_allowance)
MUCM_Credited = min(MUCM, remaining_monthly_allowance − Base_Credited)
UCB_Final     = Base_Credited + MUCM_Credited
```

A merchant is charged only for cashback actually credited. Uncredited amounts (due to the monthly cap) create no liability for Aura or the merchant, and are not carried forward.

**Cashback Funding Responsibility**

| Period (business merchant) | Base UCB | MUCM |
|---|---|---|
| First three Active Merchant Months | Aura-funded | Merchant-funded, if opted in |
| From fourth Active Merchant Month | Merchant-funded, if cashback enabled | Merchant-funded, if opted in |
| From fourth Active Month, cashback disabled | EGP 0 | EGP 0 |
| Individually listed item (any period) | EGP 0 — no cashback | EGP 0 — no cashback |

```
During first three Active Merchant Months:
    Aura_Funded_UCB      = Base_Credited
    Merchant_Funded_UCB  = MUCM_Credited

From fourth Active Merchant Month (cashback enabled):
    Aura_Funded_UCB      = EGP 0
    Merchant_Funded_UCB  = Base_Credited + MUCM_Credited

From fourth Active Merchant Month (cashback disabled):
    Base_Credited = EGP 0   MUCM_Credited = EGP 0   UCB_Final = EGP 0
```

**Platform Transaction Contribution**

Merchant-funded cashback is excluded from Aura's costs. Before any other platform-funded incentives:

```
PTC = POF − Aura_Funded_UCB
```

After any other explicitly approved platform-funded incentives (currently none are defined in this model; the 5%-of-POF headroom between the 45% launch allocation and the 50% Guardrail B cap is reserved and unallocated — see §8.3):

```
PTC_Final = POF − Aura_Funded_UCB − Other_Platform_Funded_Incentives
```

**Virtual Card POS Transaction**

```
IF merchant is an active Aura-signed business merchant:
    → MNS, POF, CEM, UCB and MUCM are calculated exactly as in-app (§17)
ELSE IF merchant is Aura-signed but the item is individually listed:
    → POF applies at the 0.70× multiplier
    → No cashback (UCB_Gross = EGP 0, MUCM = EGP 0)
ELSE (merchant not Aura-signed):
    → Payment completes at normal card processing rates
    → No POF, no cashback, no Aura transaction contribution
```

### 2.2 Economic Guardrails

Aura maintains two binding platform guardrails, plus one merchant-facing disclosure guardrail (§7.2).

**Guardrail A — Minimum Platform Transaction Contribution**

```
PTC_Final ≥ category_floor_rate × MNS
```

`category_floor_rate` is defined per category in §3.1. For an individually listed item the floor scales by 0.70 (e.g. C11: 1.25% × 0.70 = 0.875% of MNS).

**Guardrail B — Maximum Platform-Funded Incentives**

```
Platform_Funded_Incentives ≤ 50% of POF
```

Platform-funded incentives include Aura-funded base UCB during the launch period and any other explicitly approved platform-funded incentives. Merchant-funded cashback (base UCB from month four, and MUCM) is **excluded**.

**Guardrail Priority Rule**

Both guardrails must be satisfied. If their application conflicts in an edge case, **the stricter constraint applies**. No merchant cashback configuration, promotional campaign, subscription, or any other platform mechanism may cause either guardrail to be violated.

### 2.3 Verification of Guardrail Compatibility

The maximum standard Aura-funded allocation is the launch-period base cashback: 45% of POF (worst case when CEM = MNS, i.e. MNS ≤ EGP 100,000; for larger MNS the CEM cap makes cashback a *smaller* percentage of actual POF, so the worst case is bounded by the ≤ EGP 100,000 case).

| Component | Months 1–3 (business) | Month 4+ (business) | Individually listed |
|---|---|---|---|
| Aura-funded UCB | 45.0000% of POF | 0% | 0% |
| Other platform-funded incentives | 0% (5% headroom reserved) | 0% | 0% |
| **Total platform-funded** | **45.0000%** | **0%** | **0%** |
| PTC before other incentives | 55.0000% of POF | 100.0000% of POF | 100.0000% of (0.70×) POF |

Every category floor in §3.1 equals exactly 50% of its business POF rate (floor = POF ÷ 2), and the individual floor scales identically. Therefore:

- Months 1–3: PTC = 55% of POF ≥ 50% floor ✓, and 45% ≤ 50% cap ✓
- Month 4+: PTC = 100% of POF ≥ 50% floor ✓, and 0% ≤ 50% cap ✓
- Individually listed: PTC = 100% of applicable POF ≥ scaled floor ✓

Both guardrails pass in all periods, with a 5%-of-POF margin in the launch period. **Any future platform-funded incentive must be independently checked against both guardrails before approval** and may not consume more than that reserved headroom without a Phase 3 amendment.

### 2.4 Virtual Card POS Validation

Virtual card POS transactions at signed business merchants are economically identical to in-app transactions: same MNS definition, POF, CEM, cashback calculation, funding-period logic, and guardrails. The only additional cost is the card issuer fee charged by the CBE-licensed partner, treated as a **pass-through cost** (gateway-equivalent), recorded in the Payment Clearing sub-ledger, and excluded from PTC and guardrail calculations (§17).

---

## 3. Platform One Fee (POF)

### 3.1 Category Rate Ladder

POF is scheduled per category, assigned by the category of the listed item.

| ID | Category | POF (business) | Guardrail A floor (% of MNS) | Base cashback* (% of eligible MNS) |
|---|---|---|---|---|
| C1 | Food & Beverage / Cafés / Restaurants | **8.5%** | 4.25% | 3.825% |
| C2 | Beauty, Wellness & Personal Care | **8.5%** | 4.25% | 3.825% |
| C3 | Retail & General Merchandise | 8.0% | 4.00% | 3.60% |
| C4 | Home, Maintenance & Repair Services | 7.0% | 3.50% | 3.15% |
| C5 | Health, Education, Fitness & Professional Services | 7.0% | 3.50% | 3.15% |
| C6 | Events, Entertainment & Nightlife | 6.0% | 3.00% | 2.70% |
| C7 | Travel, Hotels & Packages | 6.0% | 3.00% | 2.70% |
| C8 | Electronics & High-Value Goods | 5.0% | 2.50% | 2.25% |
| C9 | Furniture & Home Appliances | 4.0% | 2.00% | 1.80% |
| C10 | Vehicles, Motorcycles & Auto Parts | 3.0% | 1.50% | 1.35% |
| C11 | Real Estate (Rental, Sale, Brokerage) | **2.5%** | 1.25% | 1.125% |

\* Base cashback (`UCB_Gross` as % of CEM) = category rate × 45%. Applies to business merchants only; see §3.3 for individually listed items. The customer's effective cashback as a percentage of the *full* MNS is lower whenever the CEM cap binds (MNS > EGP 100,000).

### 3.2 Rate Determination

- **Business:** `effective_pof_rate = category_rate × 1.00`. For products and listable services, the item's own category applies; services/bookings fall back to the merchant's primary category when no item category applies.
- **Individually listed item:** `effective_pof_rate = category_rate × 0.70` (§3.3).
- **Reclassification:** if an individual account registers as a business (tax ID / business registration), new transactions move from the 0.70 multiplier to 1.00 **prospectively only**. Past transactions are not re-computed, and no cashback is granted retrospectively for individually listed transactions (§3.3). The business launch clock (§4.2) starts from the merchant's first Active Merchant Month *as a verified business*.
- No effective POF may exceed 8.5% (C1/C2) or fall below the scaled C11 individual rate of 1.75%.
- Subscription plans do not change POF in any way. There is no subscription discount axis in the rate model (§9).

### 3.3 Individual (Non-Company) Seller Rules

| Attribute | Value |
|---|---|
| Definition | An item listed by a user with **no** commercial registration, business tax ID, or VAT registration on file (a normal user selling a private good) |
| `seller_multiplier` | 0.70 (business: 1.00) |
| Effective POF | `category_rate × 0.70` — e.g. vehicle at C10 → 3.0% × 0.70 = 2.1%; real estate at C11 → 2.5% × 0.70 = 1.75% |
| Guardrail A floor | The category floor scales to 0.70 × (e.g. C11 → 0.875%) |
| **Cashback** | **None. `UCB_Gross = EGP 0` and `MUCM = EGP 0` for every individually listed transaction, regardless of amount, category, or channel (in-app or POS)** |
| **Launch funding period** | **None. There is no three-Active-Month Aura-funded period for individual sellers** |
| Scope | Goods, vehicles, and real estate listings; not professional services (services imply a business) |
| Non-stackability | Cannot combine with any other rate modifier — subscription discounts and promo rates do not apply to individually listed items |
| Prohibited use | A business (tax ID / business registration) cannot use the individual classification to reduce fees or to obtain cashback-free treatment |
| Anti-abuse rules | Repeated listing of identical SKUs, commercial quantities, invoicing or wholesale terms, or otherwise business-like signals → manual review and prospective reclassification; monthly cap: **10 individually discounted transactions or EGP 25,000 discounted MNS per user per month**, after which the account is reviewed |

**Platform contribution for individually listed items:** because no cashback is funded, `PTC = POF` in full. Guardrail A holds at 1.75%/0.875%/… as tabulated in §2.3, and Guardrail B usage is 0%.

### 3.4 Retired Rules

The volume-tier schedule (11% / 10% / 9% / 8.5%), the 9.5% new-merchant welcome rate, and any subscription-based POF discount are **retired**. Subscriptions sell software value only (§9).

---

## 4. Cashback Engine & Funding Lifecycle

### 4.1 Cashback attributes (business merchants)

| Attribute | Value |
|---|---|
| Base cashback calculation | 45% of POF applied to CEM: `UCB_Gross = CEM × effective_pof_rate × 45%` |
| First three Active Merchant Months | Aura funds base cashback |
| First three Active Merchant Months, merchant match | Merchant-funded MUCM only, if opted in |
| From fourth Active Merchant Month | Merchant funds base cashback and optional MUCM, **only if cashback is enabled** |
| Default merchant match (MUCM) | 0% |
| Default cashback state after month three | **Disabled** |
| Monthly user cashback credit limit | EGP 20,000 per calendar month (total credited, all funding sources) |
| Minimum transaction for cashback | MNS ≥ EGP 150 (§23) |
| Expiry | No expiry during active use |
| Inactivity expiry | After 24 consecutive months of account inactivity, credits may expire with prior notice, subject to legal requirements |
| Payout form | In-app promotional credit |
| Cash withdrawal | Not available in MVP (requires an e-money licence and full CDD/AML infrastructure — future phase) |
| Transfer between users | Not available in MVP |

### 4.2 The Active Merchant Month clock (adopted from Phase 5.2 §3)

**Definition.** An *Active Merchant Month* is a calendar month during which the business merchant completes at least one qualifying transaction satisfying:

```
MNS ≥ EGP 150
AND Transaction reaches COMPLETED state
AND Transaction is not refunded
AND Transaction is not charged back
AND Transaction is not flagged as fraudulent
```

**Clock rules.**

1. The clock starts on the merchant's first Active Merchant Month *as a verified business* (individually listed transactions never start or advance the clock).
2. The clock counts only Active Merchant Months. Calendar months with no qualifying transaction do not advance it.
3. The clock runs for exactly three Active Merchant Months. Aura-funded base cashback applies during those three months; from the fourth Active Merchant Month, §4.3 applies.
4. The clock value used for any transaction is the merchant's **stored, historical** active-month count at transaction time — versioned and auditable — never recomputed from the current calendar date alone.
5. The clock does not reset if the merchant enables/disables cashback or MUCM, changes subscription plan, or is suspended and later reactivated (provided the suspension was not for fraud).
6. **Anti-reset:** the clock is keyed to the verified business identity (business/tax registration, payout account, and verified owner). Re-registering accounts, adding branches, or changing display names does not restart the clock for the same business. A fraud-proven attempt to reset the clock voids launch-period benefits for the affected transactions.
7. **Transition visibility:** the merchant dashboard must display the clock at all times, in the form `Active Merchant Month: n of 3` during the launch period. During the third Active Merchant Month the dashboard must prompt the merchant to pre-enable cashback for month four, showing a projected merchant cashback cost at its current category mix and MUCM setting. A transition notice is delivered no later than the start of the merchant's third Active Merchant Month; no merchant may be transitioned without prior in-dashboard disclosure.

### 4.3 Cashback funding lifecycle

**First three Active Merchant Months (launch period).**

```
UCB_Gross = CEM × effective_pof_rate × 45%
MUCM      = UCB_Gross × merchant_match_rate        (default merchant_match_rate = 0%)
Base_Credited / MUCM_Credited per §2.1 monthly-cap allocation
Aura_Funded_UCB     = Base_Credited
Merchant_Funded_UCB = MUCM_Credited
```

Aura funds the base cashback automatically for eligible transactions. The merchant may optionally add MUCM; participation is never mandatory and never reduces the customer's base cashback.

**From the fourth Active Merchant Month.**

```
IF merchant_cashback_enabled:
    UCB_Gross = CEM × effective_pof_rate × 45%
    MUCM      = UCB_Gross × merchant_match_rate
    Aura_Funded_UCB     = EGP 0
    Merchant_Funded_UCB = Base_Credited + MUCM_Credited
ELSE:
    UCB_Gross = EGP 0   MUCM = EGP 0   UCB_Final = EGP 0
```

The merchant must explicitly enable cashback. Enabling takes effect **prospectively from the next eligible transaction** after the setting's effective timestamp (§5.2); completed transactions are never repriced.

**Merchant cashback as an advertising mechanism.** After the launch period, merchant-funded cashback is an optional commercial instrument the merchant may use to attract new customers, encourage repeat purchases, differentiate from competitors, and improve retention. The merchant bears the full associated expenditure, recorded and disclosed per §7.

### 4.4 Cashback liability controls

1. **Tiered per-transaction CEM cap** (§2.1).
2. **Monthly user cap:** EGP 20,000 total credited cashback per user per calendar month, allocated base-first (§2.1). On a full reversal of a transaction **within the same calendar month**, the credited amount is restored to that month's allowance; reversals landing in a later month do not restore a closed month's allowance (settlement mechanics in §21).
3. **Settlement eligibility:** cashback is finalized only after the underlying transaction reaches the required settlement state (§19). No cashback is credited on failed, refunded-before-settlement, charged-back, or fraud-flagged transactions.

The monthly allowance applies to total credited cashback regardless of funding source (Aura or merchant).

---

## 5. Merchant User-Cashback Match (MUCM)

### 5.1 Merchant match configuration

MUCM is an optional merchant-funded contribution that increases the cashback received by customers.

| Merchant preference | `merchant_match_rate` | Meaning |
|---|---|---|
| Default / disabled | 0% | Merchant contributes no additional cashback |
| Optional | 50% | Merchant adds 50% of base UCB |
| Optional | 75% | Merchant adds 75% of base UCB |
| Optional | 100% | Merchant adds 100% of base UCB |

```
MUCM = UCB_Gross × merchant_match_rate
```

The merchant independently chooses and changes its rate through merchant configuration, subject to §5.2. MUCM is available to business merchants in both funding periods; for individually listed items MUCM is always EGP 0.

**Presentation rule (adopted from comparable merchant-funded cashback programmes).** Internally MUCM is defined as a percentage of base UCB. In every merchant-facing surface it must also be presented as (a) the resulting **total customer cashback as a percentage of MNS** and (b) a worked EGP example. Reference values at 100% MUCM: C1/C2 total 7.65% of eligible MNS; C3 total 7.20%; C11 total 2.25%. The formula remains single-source (#2.1) — presentation never changes calculation.

### 5.2 Configuration governance

- Match-rate and cashback-enabled settings are **versioned with effective timestamps**. Each transaction snapshots the configuration in force at transaction time; later changes apply prospectively only.
- A merchant may additionally set an optional **monthly cashback budget cap** (advertising-budget control). When the cap is reached in a calendar month, further cashback generation for that merchant pauses (customer-facing surfaces show no cashback offer for that merchant) until the next month or until the merchant raises the cap. The budget cap never reduces cashback on transactions already completed.
- MUCM may be run as a time-boxed campaign uplift (temporary higher `merchant_match_rate` with start/end timestamps), subject to the same versioning and budget controls.

---

## 6. Non-Financial Referral Attribution (monetary referral removed)

**Removed from this model, permanently:**

- Referral commission (any rate, any tier) and any deduction of commission from the customer's cashback
- Merchant-funded referral matching and any platform match subsidy
- Referrer subscription plans and any sale of referral tooling
- Performance, crew, and crew-leader bonuses calculated from referral commission
- Referral reward windows and monetary eligibility rules
- The financial Referral Ledger and all referral ledger entries

**What may remain:** a referral/invite code may be retained purely as **non-financial acquisition attribution** for marketing analytics (first-touch source measurement). It must not create any transaction-level liability, credit, or reward, and it lives in the analytics domain, not the financial ledger architecture. Any future non-monetary recognition (badges, discovery visibility) requires a separate phase decision and must not be convertible to monetary value.

Rationale recorded for the investment case: removing monetary referral eliminates a fraud surface (self-referral, collusion, account farming), removes a permanent acquisition liability, and keeps the growth loop funded by the two parties who benefit — Aura during launch, merchants thereafter.

---

## 7. Merchant Economics & Radical Transparency

### 7.1 What the merchant pays

**Business merchant, first three Active Merchant Months:**

```
Gross Sale − Merchant Discount = MNS
Total merchant cost = POF + VAT on POF + Gateway Fee + MUCM (if opted in)
(Aura funds base cashback separately; it is not a merchant charge)
```

**Business merchant, from fourth Active Merchant Month:**

```
Gross Sale − Merchant Discount = MNS
Total merchant cost = POF + VAT on POF + Gateway Fee
                    + Base UCB (if cashback enabled) + MUCM (if opted in)
```

**Individually listed item (any period):**

```
Total seller cost = POF (at 0.70×) + VAT on POF + Gateway Fee
(No cashback charge of any kind)
```

Merchant-funded cashback, when charged, is deducted at settlement (§19) and itemised on the merchant statement.

### 7.2 Guardrail C — Merchant total-cost disclosure

No merchant cashback configuration may be activated, and no transaction may settle, unless the merchant-facing breakdown shows the **total merchant cost as a percentage of MNS** for that transaction (POF + VAT-on-POF excluded from the % display but shown in EGP + gateway + merchant cashback), for the merchant's current settings. The per-category maxima at 100% MUCM are:

| Category | POF (% MNS) | Months 1–3, MUCM 100% | Month 4+, enabled, MUCM 0% | Month 4+, enabled, MUCM 100% |
|---|---|---|---|---|
| C1 / C2 | 8.5% | 12.325% | 12.325% | 16.150% |
| C3 | 8.0% | 11.600% | 11.600% | 15.200% |
| C4 / C5 | 7.0% | 10.150% | 10.150% | 13.300% |
| C6 / C7 | 6.0% | 8.700% | 8.700% | 11.400% |
| C8 | 5.0% | 7.250% | 7.250% | 9.500% |
| C9 | 4.0% | 5.800% | 5.800% | 7.600% |
| C10 | 3.0% | 4.350% | 4.350% | 5.700% |
| C11 | 2.5% | 3.625% | 3.625% | 4.750% |

(Percentages of MNS, before VAT on POF and gateway fee. Month-4+ MUCM-0% equals months 1–3 MUCM-100% in merchant cost because the merchant then funds the base that Aura previously funded.)

### 7.3 Radical transparency rules (incorporated from Phase 3.3)

- **TRA-001 Price Parity:** the displayed user price equals the merchant's in-store price for the same item, unless the merchant explicitly publishes a discounted activity price.
- **TRA-002 No Hidden Fees:** every user-facing charge is visible before payment authorization.
- **TRA-003 Delivery Fee Separation:** delivery fees are separate line items, never embedded in item prices (§13).
- **TRA-004 No Aura Markup on Delivery:** third-party rider fees are pass-through (§13).
- **TRA-005 Honest Delivery Expectation:** where a third-party (BBM) rider is used, the user is told before payment that times may exceed merchant-delivered orders.
- **TRA-006 Merchant Financial Breakdown:** every merchant transaction view shows MNS, POF, VAT, gateway fee, merchant-funded cashback (base UCB from month four, and MUCM, each as its own line), refunds, and net payout. During the launch period it additionally shows the Aura-funded base cashback as a memorandum line (EGP 0 merchant charge).
- **TRA-007 Sponsored Labeling:** sponsored placements are visibly labeled in all discovery surfaces (§10).
- **TRA-008 User Reward Visibility:** users see the cashback amount in EGP; Aura's internal percentages and funding source are not shown to the user.
- **TRA-009 No Surge Pricing:** no surge pricing on user-facing prices or delivery fees.
- **TRA-010 No Small-Order Penalties:** no small-order penalties on user-facing prices.

Transparency rules are enforced at the Commerce and Monetization layers of the Phase 5 precedence order (Regulatory & Legal > Financial Integrity > Risk & Abuse > Data & Privacy > Commerce > Monetization & Billing > Reward > Discovery/Engagement/Social > Advertising & Promotion > Meta-Rules).

---

## 8. Economic Guardrails — Consolidated Statement

1. **Guardrail A:** `PTC_Final ≥ category_floor_rate × MNS` for every transaction (§2.2, floors in §3.1, scaled 0.70× for individually listed items).
2. **Guardrail B:** platform-funded incentives ≤ 50% of POF per transaction. Current usage: 45% in the launch period, 0% thereafter and for individual listings.
3. **Guardrail C:** merchant total-cost disclosure (§7.2) — a transparency guardrail, not a platform-economics cap. A hard merchant-cost ceiling per category may be introduced by amendment only with a validation-phase decision (§27).
4. **Priority:** when A and B would conflict, the stricter applies.
5. **Reserved headroom:** the 5%-of-POF gap between the 45% launch allocation and the 50% cap is **unallocated reserve**. No platform-funded bonus, promotion, or subsidy may be introduced against it without amending this phase and re-running the §2.3 verification.

---

## 9. Merchant Subscriptions

Merchant subscriptions monetize software value (tooling, analytics, support, automation) rather than transaction fees. **The subscription is not required for transaction viability, and no subscription plan changes POF, cashback, MUCM, or any rate in §3.**

| Plan | Monthly fee | Position |
|---|---|---|
| Free | EGP 0 | Business profile, basic activities/catalog, core discovery (incl. map presence, §24), basic transactions, standard analytics, basic customer interactions. Acquisition layer. |
| Growth | EGP 2,500 | Free plus: enhanced analytics, advanced activity controls, promotional campaign tools, customer insights, advanced reporting, saved audience segments, campaign/mission tooling, priority support. |
| Scale | EGP 7,500 | Growth plus: advanced analytics and Business Performance Score insights, advanced segmentation and campaign tools, AI automation access (§11 add-ons still billed separately unless contract states otherwise), multi-staff roles, multi-location foundations, priority commercial support, higher marketing limits. Primary software tier for established merchants. |
| Enterprise | Custom, minimum EGP 20,000/month | §12: multi-location, SLA, custom integrations/API, advanced AI, dedicated onboarding and account support, one-time implementation fees may apply. |

Billing follows §16.4. Downgrade/upgrade changes entitlements prospectively from the next billing cycle; they never reprice completed transactions and never affect the Active Merchant Month clock (§4.2).

---

## 10. Merchant Marketing — Push, Banner, Sponsored Discovery

All advertising is merchant-funded, budget-capped, measurable, and labeled. Sponsored surfaces never alter organic ranking (§24).

### 10.1 Promotional Push

```
Campaign Cost = max(EGP 750, Delivered Notifications / 1,000 × EGP 75 × Targeting Multiplier)
Targeting Multiplier: Standard = 1.00 · High-Intent = 1.20 · Premium = 1.50
```

Billed on delivered inventory. Requires explicit merchant budget, targeting constraints, delivery limits, marketing-consent compliance, opt-out handling, and campaign-level reporting. Aura must not sell unrestricted access to the notification channel.

### 10.2 Banner / Display Advertising

```
Ad Cost = max(EGP 1,000, Billable Impressions / 1,000 × EGP 100 × Placement Multiplier)
Placement Multiplier: Standard = 1.00 · Premium = 1.25 · High-Intent = 1.50
```

Phase 5 frequency protections remain active; paid advertising must never overwhelm normal product use.

### 10.3 Sponsored Discovery

```
Base CPM = EGP 150 · Minimum campaign = EGP 1,500
Surfaces: Sponsored Map Pin · Sponsored Explore Card · Sponsored Search Placement · Sponsored Category Placement
```

Sponsored content **must be labeled, must be paid, must be measurable, and must not masquerade as organic**. Organic and sponsored ranking remain separate systems (§24.2). Sponsored Discovery monetizes Aura's core asset — local, map-based discovery — without introducing an unrelated ad surface.

---

## 11. AI Software Products

AI is a paid software layer. Aura does not provide unrestricted AI usage on any fixed-price plan.

| Product | Price | Included usage | Includes |
|---|---|---|---|
| AI Business Assistant (Core) | EGP 1,500/month | 2,000 AI sessions/month | Merchant-trained assistant (Arabic + English), product/service recommendations, hours/location/contact answers, merchant-defined tone and brand guardrails, conversation analytics, human-handoff notification |
| AI Sales & Booking | EGP 3,500/month | 5,000 AI sessions/month | Core plus booking workflows, lead qualification, order assistance, support workflows, follow-up automation, advanced analytics |
| AI Enterprise | From EGP 10,000/month, custom | Contract-defined | Usage-, location-, integration-, SLA- and support-based commercial commitments |

**Overage policy.** When the included usage limit is reached, AI functionality pauses and the merchant may upgrade. There is no uncontrolled postpaid overage except where an enterprise contract explicitly authorizes metered usage. Rationale: a fixed subscription with unlimited usage creates unbounded variable cost — a known SaaS failure mode this model avoids by design.

---

## 12. Enterprise Services

Enterprise contracts are custom and may combine recurring fees with one-time and usage-based components:

- Recurring platform fees (minimum target EGP 20,000/month for the Enterprise tier)
- Implementation fees (illustrative starting range EGP 5,000–25,000 per project; large integrations custom-quoted)
- Custom integrations and API access, data migration, custom dashboards and reporting
- Advanced/Enterprise AI (§11), dedicated onboarding, SLA, and dedicated account support

Enterprise pricing never alters the §3.1 category POF schedule or the §8 guardrails for ordinary transactions; any negotiated variation requires a written amendment referencing this phase.

---

## 13. Delivery Monetization & Rider Economics (incorporated from Phase 3.2)

Delivery is a **separate revenue layer** from merchant POF. The delivery fee is customer-paid; POF never applies to delivery fees, and delivery fees never enter MNS.

### 13.1 Split

```
Delivery Platform Revenue = Delivery Fee × 11%
Rider Delivery Earnings   = Delivery Fee × 89%
Rider Total Earnings      = Delivery Fee × 89% + 100% of Tip
Aura share of tip          = EGP 0 (tips are 100% pass-through, never Aura revenue)
```

Worked example: delivery fee EGP 100 → Aura EGP 11, rider EGP 89; with a EGP 20 tip the rider receives EGP 109 and Aura retains EGP 11.

### 13.2 Pricing and consumer rules

- The fee is calculated by Aura's delivery pricing engine from a base component, distance component, time/service component, and applicable operational adjustments, considering pickup/delivery locations, route distance and duration, delivery area, mode, operating hours, operational costs, and minimum delivery economics. Exact parameters are set per operating area and validated in the Phase 4 pilot; the customer always sees the final fee **before** confirming.
- **The displayed fee is locked at confirmation.** The customer cannot change it; there is **no rider–customer negotiation** (TRA-002/TRA-003).
- **No surge pricing and no small-order penalties** apply to delivery fees (TRA-009/TRA-010).
- Tips are presented separately at checkout, allocated 100% to the rider, and ledger-backed as a pass-through settlement entry — never classified as Aura revenue.
- Third-party rider fallback (BBM rider) is disclosed before payment (TRA-004/TRA-005): Aura does not mark up third-party rider fees, and expected times are stated honestly.
- Cancellations are handled by order state, never manually: before rider commitment, delivery revenue and rider earnings are normally EGP 0 (subject to the applicable cancellation policy); after rider commitment, any rider cancellation/compensation amount justified by the operational state is recorded separately from completed-delivery revenue; merchant-caused cancellation may trigger the applicable merchant-liability or rider-compensation rules. Failed deliveries (incorrect customer information, unavailability, refused/inaccessible delivery, or other documented causes) are recorded with failure reason, delivery state, rider time/effort, responsibility, and financial outcome — no party may invent additional charges. On refund of a delivery fee, the corresponding 11% Aura delivery revenue is reversed; on refund of a tip, the rider tip entry is reversed. The 11% share is recognized only on completed deliveries. Item-value refunds follow §21 and never include the delivery fee in MNS/POF recalculation.

### 13.3 Revenue registry additions

| Revenue source | Payer | Model | Status | Type |
|---|---|---|---|---|
| Delivery Platform Fee | Customer | 11% of Delivery Fee | Core (when delivery launches) | Transaction / Logistics |
| Rider Tip | Customer | 100% pass-through | Not Aura revenue | Rider compensation |

---

## 14. Social Payments — Chat Gifts & Streaming Donations

User-to-user payments settled from prepaid balances. These are small-pool, engagement-layer revenues; they must never be required for core transaction viability.

### 14.1 Chat as Payment (Gift model)

Chat price is set by the recipient's **verified follower count** (distinct verified follower accounts):

| Verified followers | Chat price |
|---|---|
| < 1,000 | EGP 0 (free) |
| 1,000 – 1,999 | EGP 5 |
| 2,000 – 3,999 | EGP 10 |
| 4,000 – 7,999 | EGP 15 |
| ≥ 8,000 | EGP 20 |

One fee per chat start (or first reply after conversation expiry). Price changes only when the verified count crosses a threshold. How fake/unverified followers are filtered for this count is an open product decision (§27) — the count used must be the verified count, never a user-claimed number.

Money flow: `Viewer prepaid balance → platform fee → recipient balance`, where `Platform Fee = Chat Price × plat_fee%`. **Proposed launch constant: plat_fee% = 5%** (flagged for launch decision, §27).

### 14.2 Streaming donations

Any user may start/schedule live streams on the map (Phase 8). Viewers donate user-chosen amounts (no fixed tiers) from prepaid balances: `Platform Fee = Donation × plat_fee%`, remainder to the streamer. **Proposed launch constant: plat_fee% = 5%** (§27).

### 14.3 Anti-abuse

Per-user daily rate caps on chats/donations, a minimum donation amount (launch parameter), and two-step consent on chat start (the user types the chat; the system confirms “Start chat with X?” before the paid effect is streamed/charged).

---

## 15. Deferred & Future Commercial Products

- **Missions:** mission *rewards* are merchant-funded promotions. Aura takes no share of the merchant's reward budget in MVP. Future monetization (Mission Suite subscription for templates/analytics/segmentation, or a campaign-management fee) is deferred until merchant willingness to pay is validated (Phase 4). Invariant: `Mission reward budget ≠ Aura revenue`.
- **Advanced merchant analytics:** monetized as progressive entitlements inside Growth/Scale/Enterprise (§9) — historical analytics, benchmarking, cohorts, attribution, retention analysis. Aura does not charge merely to display a score.
- **Aggregate benchmarking:** category/neighbourhood demand and trend products may be offered later, **only** in aggregate anonymized form after privacy/legal review. `Personal customer data ≠ commercial product` — identifiable personal data is never sold (§16.5).
- **Advanced APIs / integration services:** via Enterprise (§12) or deferred commercial products, each requiring its own validation and ledger definition before launch.

---

## 16. Revenue Architecture

### 16.1 Layers

```
LAYER 1 — TRANSACTION      POF (§3) · Delivery Platform Fee (§13)
LAYER 2 — RECURRING SOFTWARE  Merchant subscriptions (§9) · AI add-ons (§11)
LAYER 3 — MERCHANT MARKETING  Promotional Push · Banner Ads · Sponsored Discovery (§10)
LAYER 4 — ENTERPRISE       Enterprise contracts, implementation, integrations, SLA (§12)
LAYER 5 — SOCIAL PAYMENTS  Chat gifts · Streaming donations (§14)  [small pool]
LAYER 6 — FUTURE PRODUCTS  Mission Suite · Aggregate benchmarking · Advanced APIs (§15) [deferred]
```

### 16.2 Master revenue registry

| Revenue source | Customer | Model | Status | Type |
|---|---|---|---|---|
| Platform One Fee | Merchant | % of MNS (category ladder) | **Core** | Transaction |
| Merchant Growth / Scale | Merchant | Monthly subscription | **Core** | Recurring |
| Enterprise | Merchant | Custom (min EGP 20,000/mo) | **Core** | Recurring / Contract |
| Promotional Push | Merchant | CPM (EGP 75 base) | **Core** | Marketing |
| Banner / Time-Limit Ads | Merchant | CPM (EGP 100 base) | **Core** | Advertising |
| Sponsored Discovery | Merchant | CPM (EGP 150 base) | **Approved** | Advertising |
| AI Business Assistant | Merchant | Monthly add-on (EGP 1,500) | **Approved** | Software |
| AI Sales & Booking | Merchant | Monthly add-on (EGP 3,500) | **Approved** | Software |
| Enterprise AI | Enterprise merchant | Custom (from EGP 10,000/mo) | **Approved** | Software |
| Delivery Platform Fee | Customer | 11% of Delivery Fee | **Core (at delivery launch)** | Transaction / Logistics |
| Chat Gift platform fee | User | 5% (proposed) of chat price | **Approved / flag** | Social payment |
| Streaming Donation platform fee | User | 5% (proposed) of donation | **Approved / flag** | Social payment |
| Mission Campaign Suite | Merchant | Future fee/subscription | **Deferred** | Campaign software |
| Integration / API Services | Enterprise | Setup + contract | **Deferred / Enterprise** | Services |
| Aggregate Benchmarking | Merchant | Subscription / Enterprise | **Deferred** | Analytics |

### 16.3 Revenue formulae and attribution

```
Total Revenue =
    POF Revenue
  + Delivery Revenue
  + Merchant Subscription Revenue
  + Advertising Revenue (Push + Banner + Sponsored Discovery)
  + AI Revenue
  + Enterprise Revenue
  + Chat Gift Revenue
  + Stream Donation Revenue
  + Future Approved Revenue

POF Revenue      = Σ (MNS × effective_pof_rate)          over qualifying business/individual transactions
Delivery Revenue = Σ (Delivery Fee × 11%)                over completed deliveries (tips excluded)
MRR              = Merchant Subscription MRR + AI Subscription MRR + Enterprise Recurring MRR
Ad Revenue       = Push Revenue + Banner Revenue + Sponsored Discovery Revenue
```

VAT, gateway fees, card-issuer fees, rider tips, and merchant-funded cashback amounts are **never** Aura revenue. Every revenue event is attributed to **exactly one** commercial source above and maps to an auditable ledger entry (§20); double attribution is prohibited.

### 16.4 Billing and settlement of each layer

- **Subscriptions:** billing cycle → invoice/charge → entitlement → revenue ledger.
- **Advertising:** campaign budget → delivery → billable delivery → campaign ledger → revenue. Overspend is automatically blocked at budget.
- **AI:** plan → usage entitlement → usage meter → limit check (hard pause at limit, §11) → revenue/upgrade.
- **Enterprise:** contract → implementation → service period → billing → enterprise revenue.
- **Delivery:** locked fee at confirmation → completion → 11%/89% split + tip pass-through ledger entries (§13).
- **Social payments:** prepaid balance debit → platform-fee split → recipient credit (§14).

### 16.5 Revenue quality hierarchy and rejected sources

| Rank | Source | Strategic role |
|---|---|---|
| 1 | POF | Core marketplace revenue — the financial backbone |
| 2 | Merchant subscriptions | Core recurring software |
| 3 | AI add-ons | High-value recurring software |
| 4 | Advertising + Sponsored Discovery | Scalable merchant marketing; monetizes discovery, never organic rank |
| 5 | Delivery Platform Fee | Independent logistics layer |
| 6 | Enterprise | High-value account revenue |
| 7 | Chat gifts / Donations | Small-pool user-to-user monetization |
| 8 | Mission Suite / Benchmarking | Future, validation-gated |

**Explicitly rejected as revenue:** gateway markup (pass-through at provider cost); VAT collected (remitted, never revenue); cashback breakage (the model must work without users abandoning credits); sale of personal/identifiable data; unlimited AI usage on fixed-price plans; pay-to-win organic ranking; any hidden fee.

### 16.6 Launch sequencing

- **Stage 1 — Core monetization:** POF; Free/Growth/Scale merchant plans; Promotional Push; Banner Advertising; cashback with the §4 funding lifecycle.
- **Stage 2 — Software & discovery monetization:** AI Core and AI Sales/Booking; Sponsored Discovery; delivery layer (§13) at delivery launch; virtual card POS (§17).
- **Stage 3 — Enterprise:** Enterprise plans/AI, custom integrations, implementation services, SLA/premium support.
- **Stage 4 — Future products (each validation-gated):** Mission Suite/fees, API services, aggregate benchmarking, advanced merchant intelligence.

A proposed monetization feature may launch only when: a real customer will pay; the billing unit is measurable; variable delivery cost is understood; no uncontrolled platform liability is created; user trust, privacy, and organic ranking are not compromised; refund behaviour and ledger entries are defined; and revenue attribution is unambiguous.

---

## 17. Virtual Card POS Payments (Stage 2)

### 17.1 Overview

Users pay in-store with a virtual card issued through a **CBE-licensed card issuer partner**. At an active Aura-signed **business** merchant the full Aura economic engine fires (POF, cashback per the §4 funding lifecycle, guardrails). At a signed merchant for an **individually listed item**, POF applies at 0.70× and no cashback is generated. At a non-signed merchant the payment completes as a normal card transaction with no Aura economic involvement. Aura does not issue cards, custody user funds, or act as a payment institution.

### 17.2 Regulatory architecture

| Component | Requirement |
|---|---|
| Card issuance | By a CBE-licensed bank/issuer (e.g. NymCard, which received final CBE approval in May 2025 for card issuance in Egypt); Aura integrates via API only |
| Classification | **Semi-Open Prepaid Card** — POS/online use, no cash withdrawal |
| Tokenization | CBE Tokenization Regulations (approved 21 February 2023): card numbers are not stored on device or transmitted at POS |
| Acceptance | Meeza network or international rails (Visa/Mastercard); POS terminals eReceipt-compliant (§18) |

### 17.3 Conditional logic (complete)

```
Step 1: Virtual card payment initiated at POS terminal.
Step 2: Transaction data received from PSP/acquirer.
Step 3: Merchant signing + active status verified in Aura merchant registry.
Step 4: Item classification read (business listing vs individually listed item).

IF merchant is Aura-signed AND active AND item is a business listing:
    MNS = POS amount excluding VAT, gateway fees, delivery fees, and separately identified charges
    POF = MNS × effective_pof_rate
    CEM = tiered_cashback_eligible_mns(MNS)
    UCB_Gross = CEM × effective_pof_rate × 45%
    Snapshot merchant_active_month and merchant_cashback_enabled at transaction time
    IF merchant_active_month <= 3:
        Aura_Funded_UCB = Base_Credited
        MUCM = UCB_Gross × merchant_match_rate   (merchant-funded, if configured)
        Merchant_Funded_UCB = MUCM_Credited
    ELSE:
        IF merchant_cashback_enabled:
            Aura_Funded_UCB = 0
            Merchant_Funded_UCB = Base_Credited + MUCM_Credited
        ELSE:
            UCB_Gross = 0 · MUCM = 0 · UCB_Final = 0
ELSE IF merchant is Aura-signed AND active AND item is individually listed:
    POF = MNS × category_rate × 0.70
    UCB_Gross = 0 · MUCM = 0 · UCB_Final = 0     (no cashback for individual sellers)
ELSE (merchant not Aura-signed or inactive):
    No POF · No cashback · No Aura transaction contribution
    Card issuer fee recorded as pass-through only (§2.4)

All branches: monthly-cap allocation (§2.1), Guardrails A/B (§8), ledger entries (§20).
```

**Critical rule:** signing status, classification, active-month count, and cashback configuration are verified/snapshotted **at transaction time** via the PSP/acquirer feed and the Aura merchant registry (versioned configuration, §5.2). A previously signed but now inactive merchant triggers neither POF nor cashback.

### 17.4 Economic treatment

| Component | Treatment |
|---|---|
| MNS / POF / CEM | Identical to in-app (§2.1, §3) |
| Base UCB | Business listings only; Aura-funded months 1–3, merchant-funded thereafter if enabled |
| MUCM | Business listings only; optional merchant-funded uplift |
| Individually listed items | POF at 0.70×; cashback always EGP 0 |
| Card issuer fee | Pass-through cost; excluded from PTC and guardrails |
| Guardrails | A and B apply identically to in-app |

### 17.5 Anti-gaming controls (POS)

Real-time merchant registry verification (spoofing); velocity controls and pattern monitoring (transaction splitting, cashback cycling); device binding and biometric authentication (card sharing); PSP fraud controls and chargeback monitoring (terminal manipulation); funding-status verification against activation records and versioned configuration (funding manipulation).

### 17.6 MVP vs Stage 2

| Capability | MVP | Stage 2 |
|---|---|---|
| In-app cashback (business merchants) | ✓ | ✓ |
| Virtual card POS | Deferred | ✓ |
| CBE-licensed issuer integration + tokenization | — | Required |

---

## 18. VAT, ETA & Regulatory Alignment

### 18.1 Tax treatment table

| Component | Treatment |
|---|---|
| POF | A separate taxable supply of marketplace/brokerage services by Aura, taxed at 14% VAT on the POF fee (§18.2). For VAT-registered merchants the VAT on POF is recoverable as input tax (≈14/116 ≈ 12.1% of POF), so the net effective rate is ≈87.9% of the category rate |
| Cashback (Aura-funded) | Promotional in-app credit; no cash withdrawal in MVP. Final tax classification per §18.4 |
| Cashback (merchant-funded base + MUCM) | Merchant-funded promotional credit / advertising expenditure from month four; final Egyptian tax classification required before launch (§18.4) — the worked examples in this phase assume it is a post-sale promotional credit that does **not** reduce MNS or the VAT base of the underlying sale |
| Individually listed items | No cashback exists; no classification question arises |
| Subscriptions / AI / Advertising / Enterprise | VAT where legally applicable |
| Delivery fee | Provider/operator-specific treatment; Aura revenue is the 11% share (§13); tips are pass-through |
| Gateway & card-issuer fees | Pass-through at provider cost; provider-specific tax treatment |
| Data protection | PDPL 2020: consent capture, data-subject rights, retention, breach notification (§24.5) |
| Payment processing / settlement | Through appropriately licensed payment/acquiring partners; Aura assumes no custody of merchant funds without a licensed structure |

### 18.2 ETA position

The Egyptian Tax Authority (ETA) administers VAT and the mandatory electronic invoicing (B2B, since November 2020) and electronic receipt (B2C, phased from September 2025; registration threshold EGP 250,000 annual revenue) systems, via its eInvoicing/eReceipt SDK and APIs.

Aura's position rests on five points:

1. **No double taxation.** POF is a distinct taxable supply (Aura's marketplace/brokerage service). Aura never supplies the goods, so the merchant's VAT on the goods is untouched; each legally distinct supply is invoiced once, at the statutory 14% on the fee.
2. **Automatic collection at the statutory rate.** VAT on POF is collected and remitted through standard ETA filings (monthly; simplified regime under Law No. 6 of 2025 for turnover < EGP 20M — quarterly). ETA receives the full statutory amount on every Aura fee.
3. **Document-level transparency.** A transaction settles inside Aura only on an ETA-compliant document chain (receipt UUID + previousUUID chain, QR, acceptance tracking), so 100% of POF volume is visible to ETA with its VAT component. There is no off-system trail.
4. **Input-VAT benefit and formalization.** VAT-registered merchants recover the POF VAT as input tax (≈87.9% net effective rate). Aura pulls informal merchants into a digital fiscal trail, and the 0.70× individual-seller POF is available only on ETA-documented transactions — a formalization incentive aligned with ETA's objective.
5. **Prepaid-instrument traceability.** Stored-value balances, when held on the CBE-licensed prepaid instrument (§17.2), reconcile 1:1 with issuer and ETA records; no unlicensed float exists.

**Framing correction (retained from previous Phase 3):** ETA does not “approve” a fee schedule, and Aura cannot compel POF from merchants who don't use Aura. The acceptance case is correct VAT characterization, document-level transparency, integration into ETA rails, and formalization benefit — with a published, capped schedule and no hidden margin.

### 18.3 Commitments and prohibitions

**Aura must:** issue an ETA eInvoice for every Aura transaction (Aura is supplier of the marketplace service); declare category rate and multiplier on each document; invoice only at the published `category_rate × seller_multiplier`; file VAT per ETA obligations; reconcile ledgers to ETA filings; archive ETA documents ≥ 5 years; charge nothing beyond the published schedule plus documented pass-through costs; implement the CBE-licensed prepaid model for virtual-card balances; ensure POS acceptance at signed merchants.

**Aura must not:** add any charge not on the published schedule; make undeclared cash payouts of user balances; double-charge POS transactions that trigger POF; bypass POF for signed business merchants; drop or duplicate documents in the chain; apply a non-ETA-modelled VAT rate without legal confirmation.

### 18.4 Open regulatory items (pre-launch confirmation required)

1. Final tax classification of merchant-funded cashback (base UCB from month four + MUCM) and of Aura-funded launch cashback — promotional credit vs. discount vs. advertising — and its effect on the merchant's VAT base and ETA receipt content.
2. Whether Aura must register under ETA's electronic distribution platform regime.
3. Tax treatment of third-party advertising revenue (eInvoice-triggering supply vs. neutral expense).
4. Final legal structure for issuing POF + VAT invoices in Arabic per ETA language standards and PDPL.

These items affect classification and document content; they do not change any formula, rate, or guardrail in §§2–8.

---

## 19. Payments, Gateway, Settlement & Money Flow

Aura does not custody, store, or move merchant funds independently. Collection and settlement run through a licensed payment provider/acquirer (MVP integration target: Paymob). Aura records allocations and platform economics; merchant funds are never Aura-owned operating cash.

```
Customer → Licensed Payment Provider → Merchant Settlement
Virtual card POS: Customer (app) → Virtual Card (CBE-licensed issuer) → POS → PSP/Acquirer
                  → merchant settlement · card-issuer fee (pass-through) · Aura POF (signed business merchant only)
```

**Gateway treatment.** `Gateway Fee = actual provider fee recorded for the transaction` — passed through at cost without markup, stored as a separate ledger entry, reconciled against provider settlement data, and reversed/adjusted per the provider's actual refund policy. Card-issuer fees receive identical pass-through treatment (§17).

### 19.1 Transaction flow

```
1.  Customer initiates payment (in-app checkout or virtual card at POS).
2.  Licensed PSP processes payment; transaction becomes PAID.
3.  Merchant signing/active status and item classification verified (POS; registry snapshot §17.3).
4.  MNS calculated.  5. POF calculated (signed merchants).
6.  CEM tier selected.  7. Seller type determined (business vs individually listed).
8.  IF business listing:
        UCB_Gross and MUCM calculated; merchant_active_month and
        merchant_cashback_enabled snapshotted; funding responsibility per §4.3.
    ELSE (individually listed):
        UCB_Gross = 0 · MUCM = 0.
9.  Monthly cashback allowance applied (base-first allocation, §2.1).
10. Guardrails A/B enforced; Guardrail C disclosure rendered (§7.2).
11. Financial ledger entries created (§20) with funding-source metadata.
12. Transaction enters settlement eligibility (§19.3).
```

### 19.2 Settlement flow

```
Merchant Receivable (MNS)
− Platform Fee (POF) − VAT on POF − Gateway Fee
− Merchant-funded cashback: Base UCB (month 4+, if enabled) + MUCM (if applicable)
− Refunds / adjustments
= Settlement Reference (provider cycle)
```

During the launch period the Aura-funded base cashback is recorded as a platform expense, **not** as a merchant settlement deduction. If a merchant's settlement is insufficient to cover merchant-funded cashback, the shortfall becomes a negative merchant balance carried against future settlements (§21.1); the merchant's optional monthly budget cap (§5.2) bounds exposure in advance.

### 19.3 Settlement mechanics

| Attribute | Value |
|---|---|
| Standard hold | T+2 target, per provider settlement cycle |
| Release | Licensed PSP / bank settlement |
| Minimum merchant payout | EGP 500 where the provider supports this configuration |
| Merchant statement | Daily; CSV + PDF; itemised per §7.3 (TRA-006) |
| Dispute window | 14 days as commercial policy |
| Fraud hold | Extended as required |

### 19.4 State machines

```
Order:       CREATED → PAYMENT_PENDING → PAID → COMPLETED → SETTLED
             PAYMENT_PENDING → FAILED · PAID → REFUNDED · COMPLETED → CHARGEBACK · SETTLED → ADJUSTED
Transaction: PENDING → PAID → COMPLETED → SETTLED
Settlement:  HOLD → ELIGIBLE → RELEASED
Delivery:    (per §13) fee locked at confirmation → completion triggers the 11/89 split
```

Cashback is finalized only at COMPLETED/settlement-eligible states (§4.4).

---

## 20. Ledger Architecture, Precision & Double-Entry

Aura uses four logical financial ledgers. The Platform Ledger includes a **Payment Clearing sub-ledger**.

### 20.1 User Reward Ledger

Tracks cashback credits, spending, reversals, inactivity expirations, and fraud clawbacks — including cashback earned via virtual card POS at signed business merchants. Every credit carries funding-source metadata:

```
{ "cashback_type": "BASE_UCB | MUCM",
  "funding_source": "AURA | MERCHANT",
  "merchant_id": "UUID",
  "merchant_active_month": 1,          // business merchants only
  "merchant_match_rate": 0.50,
  "payment_channel": "IN_APP | VIRTUAL_CARD_POS",
  "reference_txn_id": "UUID" }
```

Entry types: `CASHBACK_CREDIT`, `CASHBACK_SPEND`, `CASHBACK_CLAWBACK`, `CASHBACK_EXPIRY`.

### 20.2 Merchant Ledger

Tracks MNS, POF, VAT, gateway fee, merchant-funded cashback liabilities, refunds, chargebacks, delivery settlements, and settlement references.

Entry types: `SALE`, `POF`, `VAT`, `GATEWAY_FEE`, `MERCHANT_BASE_UCB` (month 4+ base cashback liability), `MUCM`, `CARD_ISSUER_FEE` (pass-through recording where applicable), `REFUND`, `CHARGEBACK`, `SETTLEMENT`.

### 20.3 Platform Ledger (+ Payment Clearing sub-ledger)

Tracks POF revenue, Aura-funded launch cashback expense, subscription/AI/advertising/enterprise/delivery/social-payment revenues, and refund reserves.

Entry types: `POF_REVENUE`, `AURA_UCB_EXPENSE`, `PLAN_FEE_REVENUE`, `AI_REVENUE`, `AD_REVENUE`, `ENTERPRISE_REVENUE`, `DELIVERY_REVENUE`, `CHAT_GIFT_REVENUE`, `DONATION_REVENUE`, `REFUND_RESERVE`.

**Payment Clearing sub-ledger** (inside Platform Ledger): `SETTLEMENT_RECEIVED`, `CHARGEBACK_DEDUCTION`, `CLEARING_ADJUSTMENT`, `PROVIDER_FEE_RECHARGE`, `CARD_ISSUER_FEE_RECHARGE` — provider settlement, chargebacks, clearing adjustments, and fee recharges.

### 20.4 Tax Ledger

Tracks VAT collected, VAT payable, VAT adjustments, and tax-period references (`VAT` entries with `reporting_period`). Unchanged by the funding model except for the classification outcomes in §18.4.

### 20.5 Precision, rounding & currency

| Attribute | Value |
|---|---|
| Currency | EGP only (MVP) |
| Storage | Integer piasters (`BIGINT`) |
| Calculation | Decimal arithmetic; floating point never used for financial values |
| Rounding | Round-half-even at the final settlement step; no intermediate rounding |
| Display | `EGP 156.00` |

### 20.6 Double-entry rules

Every financial event generates balanced, **append-only** entries. Nothing is edited or deleted; corrections use reversing entries referencing the original entry. Every entry contains `entry_id`, `ledger`, `account`, `amount_piasters`, `currency`, `timestamp`, `reference_txn_id`, `entry_type`, and `metadata`. Financial events are idempotent — a duplicated payment webhook never duplicates a transaction, cashback credit, or revenue recognition.

---

## 21. Refunds, Reversals & Chargebacks

| Scenario | POF | VAT | Aura-funded base UCB | Merchant base UCB (mo. 4+) | MUCM | Gateway / issuer fee |
|---|---|---|---|---|---|---|
| Full pre-settlement refund | Reversed | Reversed | Reversed | Reversed | Reversed | Per provider rules |
| Full post-settlement refund | Debit / adjustment | Adjustment | Clawed back | Clawed back | Clawed back | Per provider rules |
| Partial refund | Proportional | Proportional | Proportional | Proportional | Proportional | Per provider rules |
| Chargeback | Reversed / adjusted | Adjusted | Clawed back | Clawed back | Clawed back | Per provider rules |

Delivery-fee refunds follow §13.2; tips remain refundable to the customer until rider completion.

### 21.1 Clawback rules

Cashback credits — whether Aura-funded or merchant-funded — are reversible against their original funding source (platform launch allocation, or the merchant's cashback/BASE_UCB/MUCM liability). If the applicable balance is insufficient, a negative balance is created against future eligible amounts, subject to contractual and settlement rules. Every reversal references the original financial event. Monthly-allowance restoration follows §4.4 (same-calendar-month full reversals only). No user may withdraw a cashback balance during MVP.

---

## 22. Anti-Fraud Economics

| Threat | Mitigation |
|---|---|
| Cashback funding manipulation | Merchant active-month status verified against stored activation/clock records (§4.2) |
| Cashback configuration manipulation | Versioned merchant configuration with effective timestamps; transaction-time snapshots (§5.2) |
| MUCM abuse | Match rate validated against permitted values {0%, 50%, 75%, 100%} |
| Cashback budget exhaustion | User monthly allowance (§4.4) and merchant budget cap (§5.2) |
| Cashback duplication | Idempotent, transaction-based credit generation |
| Cashback reversal abuse | Original-entry references; auditable reversal events (§21) |
| Launch-clock reset (sybil merchants) | Clock keyed to verified business identity; branches/re-registrations inherit it; fraud-proven resets void benefits (§4.2) |
| Individual-seller abuse | Business-like signals → review and prospective reclassification; 10-transaction / EGP 25,000 monthly discounted-MNS cap (§3.3) |
| Cashback farming / high-ticket abuse | Velocity controls; tiered CEM caps with milestone thresholds; settlement-eligibility gating |
| Milestone boundary gaming | Step-based (non-linear) CEM unlock; repeat-pattern monitoring |
| Fake merchants | Verified onboarding + bank/settlement verification |
| Refund abuse | Automatic cashback clawback (§21) |
| Account farming | Device, payment, identity, and behavioural controls |
| Gateway fraud | PSP fraud controls + required authentication |
| Merchant promotion abuse | Promotion budgets and Guardrails A/B/C |
| POS merchant spoofing / splitting / card sharing | Real-time registry verification; velocity controls; device binding + biometrics (§17.5) |

---

## 23. Eligibility Rules (consolidated)

| Rule | Threshold |
|---|---|
| Minimum transaction for cashback (business) | MNS ≥ EGP 150 |
| Maximum cashback-eligible MNS per transaction | Tiered: EGP 100,000 / EGP 1,000,000 / EGP 10,000,000 by MNS milestone (§2.1) |
| Maximum cashback credit per user per month | EGP 20,000 total credited (base-first allocation) |
| Cashback on individually listed items | **Never — EGP 0 in all periods and channels** |
| Aura-funded cashback | Business merchants, Active Merchant Months 1–3 only |
| Merchant cashback from month 4 | Business merchants only, explicit opt-in, disabled by default |
| MUCM options | 0% (default) / 50% / 75% / 100% of base UCB; business merchants only |
| Virtual card POS (POF + cashback) | Merchant active Aura-signed **business** merchant at transaction time; individually listed items: POF only, no cashback |

---

## 24. Discovery, Map Presence & Privacy Economics

The following product-economics rules from the previous Phase 3 are retained unchanged; they are included here so this unified document is self-contained. Full UX behaviour is specified in Phase 6/6.1/8.

### 24.1 Organic discovery ranking

Organic visibility of any person/content on the map is a function of **proximity** (distance from the viewer), **freshness** (time since creation, normalized to 7 days), **engagement** (likes, comments, shares, recency-weighted), and **recency** (most-recent first on ties):

```
popularity = w_d × proximity + w_f × freshness + w_e × engagement + w_r × recency
```

### 24.2 Anti-corruption guardrails

- **Listing floor:** organic visibility in any map zone is never reduced below a neutral baseline (at most ~10 people visible within a 50 m zone, nearest first). Paid boosts raise exposure without changing organic scores.
- **Boost exposure cap:** a single boosted content has a maximum display window (6 hours).
- **Verified display:** boosted/picked content carries an explicit “Ad”/“Featured” badge (TRA-007). Sponsored Discovery (§10.3) is a separate, labeled surface and never modifies organic rank.
- **Purchase model:** boosts are user-funded visibility upgrades, purchased as self-serve boost tickets under the social-layer product rules (Phase 8); boosts are not part of POF, cashback, or MUCM economics. Platform-picked Recommended content is disclosed as “picked by Aura” and is free of charge.
- **Fraud prevention:** duplicate views, bot accounts, and view-engagement farms are flagged by behavioural analysis.

### 24.3 No-scrolling contract

Every content unit is a person. There is no infinite content stream. While scrolling is on, the user may enter one person's content (tap or auto-advance), view it, and exit; on the tiredness popup the app **stops scrolling entirely** — the only way forward is a deliberate new destination (“See Next Person” or moving the map to a new point). An advisory health notice appears after a configured in-app time (e.g. 30–45 min); an automatic pause engages after a configured maximum (e.g. 2 hours), forcing move-mode until the user leaves. The cap is platform-enforced.

### 24.4 Map presence — the 24h-active rule

- An entity is on the map **iff** it has **active posts** (§24.5) **or** is **followed by the viewer** while having no active posts (follow-persistence). Unfollowing removes persistent presence.
- **24h-active rule (sole mechanism):** a post is active when created and becomes inactive after **24 hours**. No other presence mechanism exists; unlimited posting is allowed, and a user may re-post when prior posts expire.
- Only the location point, visibility state, and approximate time are shared for people — no names, contact info, or identity PII by default. Businesses show business data. Map search covers people (content/vibe), businesses (name/category), and offers (including cashback availability), with distances shown.

### 24.5 Live location, consent & deletion (PDPL)

- A shown location updates **only while the entity has the app open and visible**; otherwise the map shows the last point while active posts exist. Streaming resumes on reopen.
- Follow state is per-account and visible to the followed entity. Unfollow (“hide me from the map until I post again”) is a clear consent action.
- Every visibility change, post activation/expiry, and consent decision appends a privacy event (account, type, point, timestamp, consent action) queryable for regulatory audit.
- **Account deletion removes all streamed/last map points** (PDPL 2020).

---

## 25. Phase 3 Economic Invariants

These rules are non-negotiable platform safety constraints.

```
1.  POF = MNS × effective_pof_rate, where
    effective_pof_rate = category_rate × seller_multiplier (C1 8.5% … C11 2.5%;
    business multiplier 1.00, individual multiplier 0.70).

2.  Base UCB (business listings) = CEM × effective_pof_rate × 45%.
    For individually listed items, base UCB = EGP 0 always.

3.  MUCM = UCB_Gross × merchant_match_rate, merchant_match_rate ∈ {0%, 50%, 75%, 100%}.
    MUCM is optional and merchant-funded. For individually listed items, MUCM = EGP 0 always.

4.  UCB_Total = UCB_Gross + MUCM.
    UCB_Final = Base_Credited + MUCM_Credited under the §2.1 base-first
    monthly-allowance allocation; merchants/Aura are charged only credited amounts.

5.  During a business merchant's first three Active Merchant Months,
    Aura funds 100% of Base_Credited. The merchant optionally funds MUCM.

6.  From the fourth Active Merchant Month, Aura-funded cashback = EGP 0.
    Cashback is disabled by default; the merchant must explicitly enable it
    and then funds base UCB plus optional MUCM.

7.  Individually listed items have no launch period and no cashback
    in any period or channel.

8.  CEM (tiered: EGP 100,000 / EGP 1,000,000 / EGP 10,000,000 by MNS milestone)
    remains active permanently. The end of Aura's launch funding does not
    remove the CEM calculation or its caps.

9.  Total credited cashback per user cannot exceed EGP 20,000 per calendar month.
    On allowance insufficiency, base UCB is credited first; MUCM is reduced first.

10. No cashback below MNS EGP 150; no cashback before settlement eligibility.

11. Aura-funded (platform-funded) incentives ≤ 50% of POF (Guardrail B).
    Merchant-funded cashback is excluded from this calculation.

12. PTC_Final ≥ category_floor_rate × MNS (Guardrail A; floor scaled 0.70×
    for individually listed items). When Guardrails A and B conflict,
    the stricter applies.

13. Merchant total cost (Guardrail C) is disclosed as % of MNS before
    activation/settlement (§7.2).

14. Individual-seller POF uses the 0.70× multiplier prospectively only;
    reclassification to business never reprices past transactions and
    never grants retrospective cashback.

15. No monetary referral commission, merchant referral match, platform
    match subsidy, or referral-based bonus exists in this model.

16. All financial events are append-only, idempotent, and auditable (§20).

17. Gateway costs are not Aura revenue. VAT is not Aura revenue.
    Rider tips are not Aura revenue.

18. Virtual card POS transactions trigger POF (and, for business listings,
    cashback) only when the merchant is active and Aura-signed at
    transaction time. Card-issuer fees are pass-through costs, excluded
    from PTC and guardrails.

19. Subscription plans never change POF, cashback, or MUCM.
    AI usage is never unlimited on a fixed-price plan (§11).

20. Every revenue event maps to exactly one revenue source (§16.3)
    and to an auditable ledger entry.
```

---

## 26. Phase 1 Principles → Phase 3 Resolutions

| Phase 1 Principle | Phase 3 Resolution |
|---|---|
| Aura earns primarily from POF | Confirmed — POF = MNS × effective_pof_rate; category ladder C1 (8.5%) → C11 (2.5%); business 1.00 / individual 0.70 (§3) |
| Cashback is a marketplace mechanism, not the business model | Base cashback = 45% of POF on CEM, bounded by tiered caps and the monthly allowance (§§2, 4) |
| Cashback is governed centrally | Aura controls the formula, caps, and eligibility; the merchant controls only opt-in participation (enablement + MUCM rate) from month four (§§4–5) |
| Users see cashback in EGP | Confirmed (TRA-008); internal percentages and funding source are not shown to users |
| Cashback is in-app credit; no MVP withdrawal | Confirmed; withdrawal requires a future e-money licence (§4.1) |
| Cashback does not expire during active use | Confirmed; 24-month inactivity expiry with prior notice |
| Referral is controlled acquisition | **Superseded:** no monetary referral exists. Acquisition is funded by Aura's launch-period cashback, thereafter by merchant-funded cashback; non-financial attribution may remain for analytics (§6) |
| Merchant match is optional | Confirmed as MUCM at 0% / 50% / 75% / 100%, default 0%, merchant-funded (§5) |
| Temporary platform-funded cashback | Aura funds base UCB for a business merchant's first three Active Merchant Months (§4) |
| Permanent platform-funded cashback | **Removed.** From month four, Aura-funded cashback = EGP 0 |
| Merchant-funded cashback | The funding source from month four, subject to explicit merchant opt-in; disabled by default (§4.3) |
| Individually listed items | POF at 0.70×; **no cashback and no launch period** (§3.3) |
| Platform-funded incentives ≤ 50% of POF | Confirmed as Guardrail B, with 5%-of-POF reserved headroom (§8) |
| Transaction contribution floor | Confirmed as Guardrail A: PTC_Final ≥ per-category floor (§3.1) |
| Merchant cost transparency | Guardrail C: total merchant cost disclosed as % of MNS (§7.2, TRA-006) |
| Payment Clearing sub-ledger | Confirmed inside Platform Ledger (§20.3) |
| Compliance & Privacy is a first-class domain | PDPL consent/DSR/retention and map-privacy events (§§18, 24.5) |
| Financial events are append-only and idempotent | Confirmed (§20.6) |
| Integer-piaster storage, deterministic decimal arithmetic | Confirmed (§20.5) |
| Gateway fees are pass-through, not Aura revenue | Confirmed (§19) |
| VAT is not Aura revenue | Confirmed (§18) |
| Per-transaction cashback cap | Tiered CEM caps (100K / 1M / 10M) with step-based milestone unlock (§2.1) |
| In-store payment capability | Virtual card POS via CBE-licensed issuer (Stage 2); conditional on signed/active status and item classification (§17) |

---

## 27. Deferred Items & Open Decisions

| Item | Status / Deferred to |
|---|---|
| Virtual card POS implementation | Stage 2 (§17); architecture locked here |
| Virtual card / cashback cash withdrawal | Future phase + regulatory review (e-money licence, CDD/AML) |
| Mission Suite / campaign-management fees | Stage 4, validation-gated (§15) |
| Aggregate benchmarking products | Stage 4, privacy/legal review (§15) |
| Advanced ads marketplace, installment economics, international payments, multi-currency | Future phases |
| Hard per-category merchant-cost ceiling (beyond Guardrail C disclosure) | Validation-phase decision |
| Delivery pricing-engine parameters per operating area | Phase 4 pilot validation (§13.2) |
| Verified-follower filtering method for chat pricing (§14.1) | **Open — product decision at launch** |
| Chat-gift and donation platform fee (proposed 5%) | **Open — confirm at launch (§14)** |
| Minimum donation amount (§14.3) | **Open — launch parameter** |
| Final tax classification of merchant-funded and Aura-funded cashback (§18.4) | **Open — confirm before launch** |
| ETA electronic-distribution-platform registration (§18.4) | **Open — confirm at activation** |
| Volume-tier POF, welcome rate, subscription POF discounts | **Retired** (§3.4) |
| Monetary referral architecture | **Retired** (§6) |

---

## 28. Final Phase 3 Position

Aura's commercial model is based on a category-scheduled Platform One Fee, with a controlled cashback mechanism designed to support customer acquisition, merchant collaboration, and customer retention.

During each **business** merchant's first three Active Merchant Months, Aura automatically funds the customer's base cashback — 45% of the transaction's POF applied to Cashback Eligible MNS — while merchants may independently add optional merchant-funded uplift (MUCM at 0%, 50%, 75%, or 100%). This temporary launch arrangement finances customer incentives as part of platform launch, reducing the merchant's initial commitment and encouraging collaboration, under guardrails that keep at least 55% of every POF with the platform.

From the fourth Active Merchant Month, Aura's funding responsibility ends. Merchants may explicitly enable cashback as an optional advertising and retention instrument, funding both the base cashback and any MUCM themselves; the default state is disabled. The cashback calculation is identical in both periods — only the funding responsibility changes — and CEM remains permanently in force.

**Individually listed items stand outside the cashback system entirely:** POF applies at the 0.70× individual multiplier, no cashback is generated in any period or channel, and no launch funding period exists.

The monetary referral commission model, merchant referral match, platform match subsidy, and referral-based bonuses are permanently removed. The core transaction remains viable through POF alone, with subscription, advertising, AI, delivery, enterprise, and social-payment layers as independent, incremental revenue engines — each ledger-backed and separately attributable.

> **Aura funds initial customer acquisition; merchants fund ongoing customer cashback only when they choose to invest in it.**

---

## Appendix A — Formula Reference

```
TRANSACTION ECONOMICS
MNS = Gross Sale − Merchant Discount
effective_pof_rate = category_rate × seller_multiplier
    category_rate: C1 8.5% · C2 8.5% · C3 8.0% · C4 7.0% · C5 7.0% · C6 6.0% ·
                   C7 6.0% · C8 5.0% · C9 4.0% · C10 3.0% · C11 2.5%
    seller_multiplier: business 1.00 · individually listed item 0.70
POF = MNS × effective_pof_rate
VAT_on_POF = POF × 14% (where applicable)

CASHBACK ELIGIBLE MNS (tiered, business listings; permanent)
CEM = IFS(
    MNS >= 10,000,000,  min(MNS, 10,000,000),
    MNS >= 1,000,000,   min(MNS, 1,000,000),
    TRUE,               min(MNS, 100,000)
  )

BASE CASHBACK (business listings only; individually listed items: EGP 0)
UCB_Gross = CEM × effective_pof_rate × 45%

MERCHANT USER-CASHBACK MATCH (business listings only; individually listed: EGP 0)
MUCM = UCB_Gross × merchant_match_rate
merchant_match_rate ∈ {0%, 50%, 75%, 100%}

CREDITED CASHBACK (monthly allowance EGP 20,000; base credited first)
Base_Credited  = min(UCB_Gross, remaining_allowance)
MUCM_Credited  = min(MUCM, remaining_allowance − Base_Credited)
UCB_Total      = UCB_Gross + MUCM
UCB_Final      = Base_Credited + MUCM_Credited

FUNDING RESPONSIBILITY
Months 1–3 (business):      Aura_Funded_UCB = Base_Credited · Merchant = MUCM_Credited
Month 4+ enabled (business): Aura_Funded_UCB = 0 · Merchant = Base_Credited + MUCM_Credited
Month 4+ disabled / individual item: UCB_Gross = MUCM = UCB_Final = 0

PLATFORM TRANSACTION CONTRIBUTION
PTC       = POF − Aura_Funded_UCB
PTC_Final = PTC − Other_Platform_Funded_Incentives   (none defined; 5% headroom reserved)

GUARDRAILS
A: PTC_Final ≥ category_floor_rate × MNS        (floor = 50% of category POF; ×0.70 individual)
B: Platform_Funded_Incentives ≤ 50% of POF      (merchant-funded cashback excluded)
C: Merchant total cost disclosed as % of MNS before activation/settlement (§7.2)
Priority: stricter of A/B applies

DELIVERY (§13)
Delivery Platform Revenue = Delivery Fee × 11%
Rider Earnings = Delivery Fee × 89% + 100% of Tip

VIRTUAL CARD POS (§17)
IF signed + active + business listing: apply MNS/POF/CEM/UCB/MUCM + funding logic above
ELSE IF signed + active + individually listed: POF at 0.70×, cashback = 0
ELSE: no POF, no cashback; issuer fee pass-through only
```

---

## Appendix B — Ledger Schema Summary

### User Reward Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| user_id | UUID | User |
| entry_type | ENUM | CASHBACK_CREDIT, CASHBACK_SPEND, CASHBACK_CLAWBACK, CASHBACK_EXPIRY |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| metadata | JSONB | cashback_type (BASE_UCB/MUCM), funding_source (AURA/MERCHANT), merchant_id, merchant_active_month (business only), merchant_match_rate, payment_channel (IN_APP/VIRTUAL_CARD_POS) |
| created_at | TIMESTAMPTZ | Timestamp |

### Merchant Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| merchant_id | UUID | Merchant |
| entry_type | ENUM | SALE, POF, VAT, GATEWAY_FEE, MERCHANT_BASE_UCB, MUCM, CARD_ISSUER_FEE, REFUND, CHARGEBACK, SETTLEMENT |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| metadata | JSONB | Funding period, configuration version snapshot, payment_channel |
| created_at | TIMESTAMPTZ | Timestamp |

### Platform Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| entry_type | ENUM | POF_REVENUE, AURA_UCB_EXPENSE, PLAN_FEE_REVENUE, AI_REVENUE, AD_REVENUE, ENTERPRISE_REVENUE, DELIVERY_REVENUE, CHAT_GIFT_REVENUE, DONATION_REVENUE, REFUND_RESERVE |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| metadata | JSONB | Context |
| created_at | TIMESTAMPTZ | Timestamp |

### Payment Clearing Sub-Ledger (inside Platform Ledger)

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| entry_type | ENUM | SETTLEMENT_RECEIVED, CHARGEBACK_DEDUCTION, CLEARING_ADJUSTMENT, PROVIDER_FEE_RECHARGE, CARD_ISSUER_FEE_RECHARGE |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| provider_ref | TEXT | External provider reference |
| metadata | JSONB | Context |
| created_at | TIMESTAMPTZ | Timestamp |

### Tax Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| tax_type | ENUM | VAT |
| amount_piasters | BIGINT | Tax amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| reporting_period | DATE | Tax period |
| metadata | JSONB | Context |
| created_at | TIMESTAMPTZ | Timestamp |

---

## Appendix C — Worked Examples

Conventions: cashback share 45% of POF on CEM; VAT 14% of POF; gateway fee shown illustratively at EGP 8.00 on a EGP 400 transaction (pass-through; excluded from PTC/guardrails); amounts in EGP. Individual-seller examples illustrate §3.3 (no cashback).

### Example 1 — Business, launch period (month 2), no merchant match

MNS EGP 400, C3 Retail (8.0%), CEM = EGP 400.

| Line | Amount |
|---|---|
| MNS | 400.00 |
| POF (8.0%) | 32.00 |
| VAT (14% of POF) | 4.48 |
| Base UCB (45% of POF) | 14.40 |
| MUCM (0%) | 0.00 |
| **Customer cashback** | **14.40** |
| Aura-funded / Merchant-funded | 14.40 / 0.00 |
| **PTC** | **17.60** |
| Merchant total cost (POF+VAT+gateway) | 44.48 |

### Example 2 — Business, launch period, MUCM 100%

Same transaction; merchant_match_rate = 100%.

| Line | Amount |
|---|---|
| Base UCB / MUCM | 14.40 / 14.40 |
| **Customer cashback** | **28.80** |
| Aura-funded / Merchant-funded | 14.40 / 14.40 |
| **PTC** | **17.60** (MUCM does not reduce PTC) |
| Merchant total cost | 58.88 |

### Example 3 — Business, month 4+, cashback disabled (default)

| Line | Amount |
|---|---|
| POF | 32.00 |
| **Customer cashback** | **0.00** |
| **PTC** | **32.00** |
| Merchant total cost | 44.48 |

### Example 4 — Business, month 4+, cashback enabled, MUCM 0%

| Line | Amount |
|---|---|
| Base UCB (merchant-funded) | 14.40 |
| **Customer cashback** | **14.40** |
| **PTC** | **32.00** |
| Merchant total cost | 58.88 |

### Example 5 — Business, month 4+, cashback enabled, MUCM 100%

| Line | Amount |
|---|---|
| Base UCB + MUCM (merchant-funded) | 28.80 (= 90% of POF; Guardrail C: total merchant cost 73.28 incl. VAT+gateway, i.e. 15.20% of MNS before VAT/gateway) |
| **Customer cashback** | **28.80** |
| **PTC** | **32.00** |

### Example 6 — Individual seller, vehicle listing (C10, ×0.70) — no cashback

MNS EGP 400, category rate 3.0%, seller_multiplier 0.70 → effective rate 2.1%.

| Line | Amount |
|---|---|
| POF (400 × 2.1%) | 8.40 |
| VAT (14% of POF) | 1.18 |
| **Cashback (base + MUCM)** | **0.00 — individual sellers receive no cashback** |
| **PTC** (= POF) | **8.40** |
| Guardrail A check | Floor = 1.05% of MNS = EGP 4.20; PTC 8.40 ≥ 4.20 ✓ |

### Example 7 — Individual seller, real-estate listing (C11, ×0.70) — no cashback

MNS EGP 1,000,000, category rate 2.5% × 0.70 = 1.75%.

| Line | Amount |
|---|---|
| POF | 17,500.00 |
| VAT | 2,450.00 |
| **Cashback** | **0.00** |
| **PTC** | **17,500.00** |
| Guardrail A check | Floor = 0.875% of MNS = EGP 8,750.00; PTC ≥ floor ✓ |

### Example 8 — Virtual card POS, signed business merchant, launch period, MUCM 50%

MNS EGP 400, C3. Card-issuer fee EGP 2.00 illustrative (pass-through, excluded from PTC).

| Line | Amount |
|---|---|
| POF / VAT | 32.00 / 4.48 |
| Base UCB (Aura-funded) / MUCM (merchant-funded) | 14.40 / 7.20 |
| **Customer cashback** | **21.60** |
| **PTC** | **17.60** |

### Example 9 — Virtual card POS, non-signed merchant

POF EGP 0 · Cashback EGP 0 · PTC EGP 0. Payment settles as a normal card transaction; only the pass-through issuer-fee recording touches Aura ledgers.

### Example 10 — Monthly-cap truncation (month 4+, enabled, MUCM 100%)

User has EGP 19,980.00 credited this month → remaining allowance EGP 20.00. Transaction as in Example 5 (base EGP 14.40, MUCM EGP 14.40):

| Line | Amount |
|---|---|
| Base credited (priority) | 14.40 |
| MUCM credited (reduced first) | 5.60 |
| **Customer cashback (UCB_Final)** | **20.00** |
| Merchant charged | 20.00 (uncredited EGP 8.80 creates no liability) |

### Example 11 — High-ticket CEM cap (business, launch period)

MNS EGP 150,000, C1 (8.5%) → CEM capped at EGP 100,000.

| Line | Amount |
|---|---|
| POF (8.5% of full MNS) | 12,750.00 |
| UCB_Gross (45% of POF *on CEM* = 100,000 × 8.5% × 45%) | 3,825.00 |
| **PTC** | **8,925.00** (cashback is 30% of actual POF here — the §2.3 worst case remains MNS ≤ EGP 100,000) |

---

## Appendix D — Commercial Model Summary

```
PRIMARY PLATFORM REVENUE
1. Platform One Fee (category ladder C1 8.5% → C11 2.5%; individual items ×0.70)
2. Delivery Platform Fee (11% of delivery fee; tips excluded)
3. Merchant Subscriptions (Free / Growth EGP 2,500 / Scale EGP 7,500 / Enterprise 20,000+)
4. Advertising (Push EGP 75 CPM · Banner EGP 100 CPM · Sponsored Discovery EGP 150 CPM)
5. AI add-ons (EGP 1,500 / EGP 3,500 / Enterprise custom)
6. Enterprise Services (custom)
7. Social payments (chat gifts, streaming donations — platform fee, proposed 5%)

PRIMARY VARIABLE PLATFORM COSTS
1. Aura-funded base cashback — business merchants, first three Active Merchant Months only
2. Refund / chargeback losses · Fraud losses

MERCHANT-FUNDED COSTS
1. POF + VAT on POF + Gateway Fee
2. MUCM (any period, if opted in) · Base UCB (month 4+ only, if cashback enabled)
3. Virtual card issuer fee (pass-through, where applicable)
(Individual sellers: POF at 0.70× + VAT + gateway only — no cashback costs, ever.)

CORE FORMULA
Platform Contribution (PTC) = POF − Aura_Funded_UCB − Other_Platform_Funded_Incentives

ECONOMIC SAFETY RULES
1. PTC must remain ≥ per-category floor (Guardrail A); platform-funded ≤ 50% of POF (Guardrail B);
   stricter applies. Reserved headroom: 5% of POF, unallocated.
2. Merchant total cost disclosed as % of MNS (Guardrail C).
3. CEM tiered caps and EGP 20,000/month user cap bound all cashback.
4. No monetary referral commission, referral match, or platform match subsidy exists.
```

---

## Appendix E — Supersession & Downstream Impact Register

This unified Phase 3 is authoritative for all economics it covers. The following documents still contain the previous referral-era model and require amendment in their own next passes (not edited by this document):

| Document | Sections affected | Required amendment |
|---|---|---|
| Phase 1 — Product Strategy | §§8.3, 10 (referral architecture), ledger table, domain list, MVP scope | Replace monetary referral with §6 attribution; remove Referral Ledger; align reward-layer wording to §§4–5 |
| Phase 2 — Problem Validation | Positioning claims; hypotheses H8, H10 | Retire/replace H8/H10 (merchant cashback opt-in and MUCM adoption become the testable hypotheses — Phase 4 metrics) |
| Phase 2.1 — Product Definition | §5 referrals, §18 Referral Model, §19, Journey 5 | Remove referrer journeys/tiers; retain only non-financial attribution if kept |
| Phase 3.3 — Differentiation & Transparency | Comparison matrix, merchant pitch (§6.1), TRA-006, decision summaries | Replace MRM/subsidy/RC rows with MUCM + funding-source disclosure (this document §§7–8); correct default-match statements to 0% |
| Phase 4 / 4.1 — Validation & GTM | Success metrics, acquisition assumptions | Add metrics: month-4 cashback enable-rate, MUCM distribution, launch-period → month-4 retention; remove referral-earnings metrics |
| Phase 5 — Commercial Rules | BUS/FIN referral entries, subsidy entries | Retire referral/subsidy rules; insert §4 clock + funding-lifecycle rules (clock definition already in 5.2) |
| Phase 5.2 — Gap Resolution | G2 and later referral-validity sections | Retire monetary-attribution rules; **retain §3 Active Merchant Month definition** (adopted here) |
| Phase 6 / 6.1 — UX Specs | Referrer flows, merchant referral settings, any POF-discount displays | Replace with MUCM/cashback-enablement settings (§5), Guardrail C cost previews (§7.2), month-3 pre-enable prompt (§4.2) |
| Phase 8 — Social Layer | Reward/gift surfaces | Confirm chat/donation fees align with §14 constants once confirmed |

**Superseded within the economics suite:** Phase 3 (previous) §§6–9, Appendices B–C; Phase 3.1 §9 (referrer subscriptions) and all formulae/registry rows derived from it; Phase 3.2 §§31–32 referrer lines; Phase 3.3 MRM/subsidy statements. Where any other document conflicts with this unified Phase 3 on rates, cashback, funding, or revenue attribution, this document prevails until that document is amended.

---

**End of Phase 3 — Business Model, Economics & Monetization (Unified Final)**
