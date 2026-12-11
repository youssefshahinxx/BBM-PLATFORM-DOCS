# Aura — Location-Based Commerce & Discovery Platform

## Phase 3 — Business Model & Economics

**Document Type:** Public-Facing Economic Specification
**Status:** Definitive — Authoritative Economic Model
**Companion Documents:** Phase 1 — Product Strategy & Technical Definition; Phase 2 — Problem Validation & Market Evidence; Phase 2.1 — Product Definition, Validation & Specification
**Chronology:** Follows Phase 2.1 — Product Definition, Validation & Specification

---

## 1. Executive Summary

Phase 3 defines the complete financial architecture of Aura.

The model is designed around one primary objective:

> **Aura must generate positive transaction contribution before fixed operating costs, even when cashback, referrals, onboarding subsidies, and performance incentives are active.**

The commercial model uses:

- One Platform One Fee (POF), category-scheduled, based on Merchant Net Sale (MNS). The POF for any transaction = the category rate of the listed item × seller multiplier (§3).
- A controlled cashback pool equal to **45% of POF**.
- Referral commission paid from the existing cashback pool rather than added on top of it.
- An optional merchant-funded referral match.
- A limited platform onboarding subsidy for the merchant match.
- **Tiered Cashback Eligible MNS (CEM) caps that unlock higher ceilings only when the transaction size reaches defined milestones.**
- **Virtual card POS payments via a CBE-licensed card issuer partner, enabling in-store cashback and POF application at Aura-signed merchants.**
- Cashback calculation caps per transaction and per user per month.
- A limited referral reward window.
- Explicitly capped platform-funded bonuses.
- No platform-funded merchant discounting that can reduce the transaction contribution below the economic floor.
- Licensed payment infrastructure for collection and settlement rather than Aura acting as a payment institution.
- Append-only financial ledgers with deterministic settlement and reversal logic.

### Core commercial principles

1. Aura earns primarily from POF.
2. VAT is not Aura revenue.
3. Gateway charges are pass-through costs and are never treated as Aura revenue.
4. The cashback pool is a controlled percentage of POF.
5. Referral commission is allocated from the cashback pool, not added to it.
6. Merchant referral matching is optional and merchant-funded.
7. Aura's onboarding subsidy is temporary and capped.
8. Cashback liability is bounded by **tiered transaction caps** and monthly limits.
9. Referral liability is bounded by customer, merchant, and time windows.
10. Platform-funded bonuses cannot push transaction contribution below the economic floor.
11. No transaction-level promotional rule may override the POF floor or economic guardrails.
12. Merchant and referrer subscription revenue is incremental revenue and is not required for the core transaction to be viable.
13. **Virtual card POS payments are processed through a CBE-licensed card issuer; Aura does not issue cards directly.**
14. **POF and cashback only apply when the merchant is an active Aura-signed merchant at the time of the POS transaction.**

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
- Other separately identified transaction charges
```

**Platform One Fee**

```
POF = MNS × effective_pof_rate
```

`effective_pof_rate = category_rate × seller_multiplier` — `category_rate` comes from the category ladder (§3.1); `seller_multiplier` is 1.00 for business entities (§3.3) and 0.70 for verified individually listed items.

**VAT**

```
VAT = POF × applicable_VAT_rate
```

The Phase 3 base model uses 14% as the standard VAT assumption where applicable.

**Cashback Eligible MNS (Tiered)**

The Cashback Eligible MNS (CEM) is determined by a **tiered milestone cap**. Higher caps unlock only when the transaction reaches a defined size milestone. This preserves the flat-cap protection on ordinary transactions while allowing very large transactions to contribute proportionally larger cashback.

```
CEM = IFS(
    MNS >= 10,000,000,  min(MNS, 10,000,000),
    MNS >= 1,000,000,   min(MNS, 1,000,000),
    TRUE,               min(MNS, 100,000)
)
```

Tier reference:

| MNS Range | CEM Cap | Cashback Pool Scaling |
|---|---|---|
| MNS < EGP 1,000,000 | EGP 100,000 | Flat-capped |
| EGP 1,000,000 ≤ MNS < EGP 10,000,000 | EGP 1,000,000 | Milestone unlock |
| MNS ≥ EGP 10,000,000 | EGP 10,000,000 | Milestone unlock |

The milestone unlock is **step-based, not linear**. A transaction at EGP 999,999 uses the EGP 100,000 cap; a transaction at EGP 1,000,000 uses the EGP 1,000,000 cap.

**Cashback Pool**

```
UCB_Gross = CEM × effective_pof_rate × 45%

UCB_Final = min(
    UCB_Gross,
    user's remaining monthly cashback allowance
)
```

**Referral Commission**

```
RC = UCB_Final × rc_rate
```

**User Cashback**

```
UCBIR = UCB_Final − RC
```

**Merchant Referral Match**

```
MRM = RC × merchant_match_rate
```

Merchant match rate may be: 0% (MVP default), 50%, 75%, or 100%.

**Platform Match Subsidy**

During a merchant's first three active months, and only when the merchant has opted into a match greater than 0%:

```
PMS = min(MRM × 25%, EGP 500)
```

From month four onward:

```
PMS = EGP 0
```

**Referrer Total Reward**

```
Referrer Total = RC + MRM
```

**Platform Transaction Contribution**

Before monthly bonuses:

```
PTC = POF − UCB_Final − PMS
```

After platform-funded bonuses:

```
PTC_Final =
    POF
    − UCB_Final
    − PMS
    − Performance Bonus
    − Crew Bonus
    − Crew Leader Bonus
```

**Virtual Card POS Transaction**

When a payment is made via the Aura virtual card at a POS terminal:

```
IF merchant is an active Aura-signed merchant:
    → MNS = POS transaction amount (excluding VAT, gateway fees, and separately identified charges)
    → POF applies
    → Cashback engine fires
    → UCB_Final is allocated
    → All guardrails apply

ELSE (merchant not Aura-signed):
    → Payment completes at normal card processing rate
    → No POF
    → No cashback
    → No Aura transaction contribution
```

---

### 2.2 Economic Guardrails

Aura maintains **two binding guardrails** that must both be satisfied for any transaction.

**Guardrail A — Minimum Platform Transaction Contribution**

```
PTC_Final ≥ category_floor_rate × MNS
```

`category_floor_rate` is the per-category Guardrail A floor table defined in §3.1/§2.3 below (a business transaction's floor = its category row; an individually listed item's floor scales to 0.70 × the category floor).

**Guardrail B — Maximum Platform-Funded Incentives**

```
Platform-funded incentives per transaction ≤ 50% of POF
```

Platform-funded incentives include: Cashback pool (UCB), Platform Match Subsidy (PMS), Performance Bonus, Crew Bonus, Crew Leader Bonus.

**Guardrail Priority Rule**

When Guardrail A and Guardrail B would conflict in a specific edge case, **the stricter of the two applies**. No merchant pricing exception, referral configuration, bonus configuration, subscription discount, virtual card configuration, or promotional campaign may cause the model to violate either guardrail.

---

### 2.3 Verification of Guardrail Compatibility

At the highest platform-funded intensity (Champion rate, 100% merchant match opt-in, maximum bonuses):

| Component | % of POF |
|---|---|
| Cashback pool (UCB) | 45.0000% |
| Maximum Platform Match Subsidy | 1.6875% |
| Maximum combined bonus | 0.6075% |
| **Total platform-funded** | **47.2950%** |

47.295% is below the 50% cap. ✓

Per-category Guardrail A safety check (`PTC = POF × 0.5271` at maximum load):

| Category | POF (business) | Guardrail A floor | PTC at max load | Pass? |
|---|---|---|---|---|
| C1 Food & Beverage / Cafés / Restaurants | 8.5% | 4.25% | 4.4799% | ✓ |
| C2 Beauty, Wellness & Personal Care | 8.5% | 4.25% | 4.4799% | ✓ |
| C3 Retail & General Merchandise | 8.0% | 4.00% | 4.2168% | ✓ |
| C4 Home, Maintenance & Repair Services | 7.0% | 3.50% | 3.6897% | ✓ |
| C5 Health, Education, Fitness & Professional Services | 7.0% | 3.50% | 3.6897% | ✓ |
| C6 Events, Entertainment & Nightlife | 6.0% | 3.00% | 3.1623% | ✓ |
| C7 Travel, Hotels & Packages | 6.0% | 3.00% | 3.1623% | ✓ |
| C8 Electronics & High-Value Goods | 5.0% | 2.50% | 2.6355% | ✓ |
| C9 Furniture & Home Appliances | 4.0% | 2.00% | 2.1084% | ✓ |
| C10 Vehicles, Motorcycles & Auto Parts | 3.0% | 1.50% | 1.5813% | ✓ |
| C11 Real Estate (Rental, Sale, Brokerage) | 2.5% | 1.25% | 1.3177% | ✓ |

Individually listed items (×0.70 multiplier): C11 → floor 0.875%, PTC at 1.75% = 0.9223% ✓.

**Virtual card POS validation.** Virtual card POS transactions are economically identical to in-app transactions when the merchant is Aura-signed. The same MNS definition, POF calculation, cashback engine, and guardrails apply. The only additional cost is the card issuance and processing fee charged by the CBE-licensed card issuer, which is treated as a **pass-through cost** (recorded as a gateway-equivalent fee) and excluded from PTC and guardrail calculations.

---

### 2.4 Eligibility Rules

| Rule | Threshold |
|---|---|
| Minimum transaction for cashback | MNS ≥ EGP 150 |
| Maximum cashback-eligible MNS per transaction | Tiered: EGP 100,000 / EGP 1,000,000 / EGP 10,000,000 by milestone |
| Maximum cashback credit per user per month | EGP 20,000 |
| Minimum transaction for referral | MNS ≥ EGP 400 |
| Referral reward window | First 3 eligible purchases or 90 days, whichever comes first |
| Referrer eligibility | ≥ 1 personal qualifying purchase |
| Referral attribution | One active referrer per referred user per merchant |
| **Virtual card POS eligibility** | **Merchant must be an active Aura-signed merchant at time of transaction** |
| **Virtual card POS cashback** | **Same eligibility rules as in-app transactions** |

---

## 3. Platform One Fee (POF)

### 3.1 Category Rate Ladder

POF is scheduled per category, starting at the top (8.5%) and descending toward the base (2.5% for vehicles and real estate).

| ID | Category | POF | Guardrail A floor (% of MNS) | Cashback (45% of POF) |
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

### 3.2 Rate Determination

- **Business:** the transaction's POF = the category rate of the listed item (for products and listable services, the item's own category; services/bookings fall back to the merchant's primary category when no item category applies).
- **Reclassification rule:** if the account registers as a business (tax ID / business registration), new transactions move from the 0.70 multiplier to the 1.00 multiplier prospectively; past transactions are not re-computed.

### 3.3 Individual (Non-Company) Seller Rules

| Attribute | Value |
|---|---|
| Definition | An item listed by a user with **no** commercial registration, business tax ID, or VAT registration on file (a normal user selling a private good) |
| `seller_multiplier` | 0.70 (business: 1.00) |
| Effective POF | `category_rate × 0.70` — e.g., vehicle at C10 → 3.0% × 0.70 = 2.1%; real estate at C11 → 2.5% × 0.70 = 1.75% |
| Guardrail A floor | The category floor scales to 0.70 × (e.g., C11 → 0.875%) |
| Scope | Goods, vehicles, and real estate listings; not professional services (services imply a business) |
| Non-stackability | Cannot combine with any other rate modifier — subscription discounts and promo rates do not apply to individually listed items |
| Prohibited use | A business (tax ID / business registration) cannot use it to reduce fees |
| Anti-abuse rules | Repeated listing of identical SKUs, commercial quantities, invoicing or wholesale terms, or otherwise business-like signals → manual review; monthly cap: **10 individually discounted transactions or EGP 25,000 discounted MNS per user per month**, after which the account is reviewed |

### 3.4 Retired Rules

The volume-tier schedule (11% / 10% / 9% / 8.5%) and the 9.5% new-merchant welcome rate are **retired by Phase 3 v2**. Subscription plans no longer affect POF (see §4).

---

## 4. Merchant Subscription Plans (Summary)

Merchant subscriptions provide tools, analytics, support, automation, and commercial capabilities.

The subscription is **not required for transaction viability**.

| Plan | Monthly Fee | Key Position |
|---|---|---|
| Free | EGP 0 | Basic tools |
| Growth | EGP 2,500 | Additional tooling |
| Scale | EGP 7,500 | More analytics / support |
| Enterprise | Custom, minimum EGP 20,000 | Enterprise tools |

**Effective POF:** `effective_pof_rate = category_rate × seller_multiplier` (§3.1–§3.3). Subscriptions do **not** change POF; there is no subscription discount axis in the rate model.

---

## 5. Cashback Engine (UCB)

### 5.1 Cashback Pool

| Attribute | Value |
|---|---|
| Share of POF | **45%** |
| Per-category cashback at business rate | Table below (rate × 0.45) |
| Monthly user cashback credit limit | EGP 20,000 |
| Expiry | No expiry during active use |
| Inactivity expiry | After 24 consecutive months of account inactivity, credits may expire with prior notice |
| Payout form | In-app promotional credit |
| Cash withdrawal | Not available in MVP |
| Transfer between users | Not available in MVP |

**Per-category cashback table** (`UCB_Gross = CEM × effective_pof_rate × 45%`):

| Category | POF (business) | Cashback (`UCB_Gross`) |
|---|---|---|
| C1 | 8.5% | 3.825% of eligible MNS |
| C2 | 8.5% | 3.825% |
| C3 | 8.0% | 3.60% |
| C4 | 7.0% | 3.15% |
| C5 | 7.0% | 3.15% |
| C6 | 6.0% | 2.70% |
| C7 | 6.0% | 2.70% |
| C8 | 5.0% | 2.25% |
| C9 | 4.0% | 1.80% |
| C10 | 3.0% | 1.35% |
| C11 | 2.5% | 1.125% |

(Individually listed items receive 0.70 × these amounts, e.g., C11 → 0.7875% of eligible MNS.)

**Tiered CEM reference table** (per-transaction cashback cap for very large MNS):

| MNS Range | CEM Cap Applied | Purpose |
|---|---|---|
| MNS < EGP 1,000,000 | EGP 100,000 | Flat-capped |
| EGP 1,000,000 ≤ MNS < EGP 10,000,000 | EGP 1,000,000 | High-ticket cap |
| MNS ≥ EGP 10,000,000 | EGP 10,000,000 | Ultra-high-ticket cap |

### 5.2 Cashback Calculation

Example:

```
MNS = EGP 400
Category C3 (Retail & General Merchandise, 8.0%)

UCB = EGP 400 × 8.0% × 45%
    = EGP 14.40
```

The purchaser receives:

```
No referral:
EGP 14.40 cashback

With referral:
UCBIR = UCB − RC
```

### 5.3 Cashback Liability Controls

Cashback is bounded using three controls:

**Tiered per-transaction cap.** Only the portion of MNS up to the applicable CEM tier is eligible for cashback calculation.

**Monthly user cap.** A user cannot accrue more than EGP 20,000 of cashback in one calendar month.

**Settlement eligibility.** Cashback is only finalized after the underlying transaction reaches the required settlement state.

---

## 6. Referral Engine

### 6.1 Referral Tier Structure

MVP uses a **single global referrer tier** at the Starter rate.

| Tier | RC Rate of UCB | Qualification | Availability |
|---|---|---|---|
| **Starter** | **5%** | Default | MVP |
| **Active** | **10%** | ≥ 10 successful referrals in trailing 12 months | Stage 2 |
| **Champion** | **15%** | ≥ 25 successful referrals in trailing 12 months | Stage 2 |

### 6.2 Referral Economics (Starter RC, 5% of UCB)

| Category | UCB (% MNS) | Starter RC (5% of UCB, % MNS) |
|---|---|---|
| C1 / C2 | 3.825% | 0.19125% |
| C3 | 3.60% | 0.180% |
| C4 / C5 | 3.15% | 0.1575% |
| C6 / C7 | 2.70% | 0.135% |
| C8 | 2.25% | 0.1125% |
| C9 | 1.80% | 0.090% |
| C10 | 1.35% | 0.0675% |
| C11 | 1.125% | 0.05625% |

The RC is taken from the existing cashback pool. Therefore: `UCB + Referral Commission ≠ Additional Cost`

### 6.3 Referral Attribution Window

A referral remains monetizable for: **First 3 eligible purchases OR 90 days from first qualifying purchase**, whichever occurs first. This applies to both in-app and virtual card POS transactions at Aura-signed merchants.

### 6.4 Successful Referral Definition

A successful referral requires: valid referral attribution, new or previously unqualified user, MNS ≥ EGP 400, completed transaction, no refund, no chargeback, no fraud flag.

---

## 7. Merchant Referral Match

### 7.1 Merchant Match

| Merchant Match | Meaning |
|---|---|
| **0% (MVP Default)** | Merchant contributes nothing to the referrer |
| **50%** | Merchant contributes 50% of RC |
| **75%** | Merchant contributes 75% of RC |
| **100%** | Merchant contributes 100% of RC |

### 7.2 Platform Onboarding Subsidy

During the first three active months of a merchant, and **only when the merchant has opted into a match greater than 0%**:

```
Platform Match Subsidy = min(MRM × 25%, EGP 500)
```

From month four onward: `Platform Match Subsidy = EGP 0`

### 7.3 Merchant Referral Promotions

Stage 2 (Champion tier) may receive merchant-funded referral promotions. Maximum additional RC-equivalent bonus: +5 percentage points of UCB. Maximum Champion effective referral rate: 20% of UCB. Promotion must be fully merchant-funded and cannot cause either guardrail to be violated.

---

## 8. Referrer Subscription Plans (Summary)

| Plan | Monthly Fee | Rewardable Referred Users / Month | Key Position |
|---|---|---|---|
| Free | EGP 0 | 25 | Core referral access |
| Pro | EGP 500 | 100 | Analytics + higher limits |
| Advanced | EGP 1,500 | 300 | Advanced analytics + campaigns |
| Elite | EGP 4,000 | 1,000 | Professional referral operations |
| Business | Custom, from EGP 10,000 | Custom | Teams / commercial accounts |

**Critical rule:** Subscription plans do not increase UCB, RC rate, merchant match, platform subsidy, or cashback amount. The referrer tier determines the RC rate.

---

## 9. Monthly Performance Bonus

### 9.1 Bonus Structure

| Monthly Referral GMV | Bonus Rate of RC |
|---|---|
| < EGP 100,000 | 0% |
| EGP 100,000 – 499,999 | +1% |
| EGP 500,000 – 1,999,999 | +2% |
| EGP 2,000,000 – 9,999,999 | +4% |
| ≥ EGP 10,000,000 | +6% |

The highest performance bonus is limited to **6% of RC**.

### 9.2 Funding

Performance bonuses are: 100% platform-funded, calculated only on eligible RC, reduced automatically for refunded or charged-back transactions, paid after month-end reconciliation, and not calculated on fraudulent or disputed volume.

### 9.3 Bonus Safety Rule

Performance bonuses may not cause `PTC_Final < category_floor_rate × MNS` or `Platform-funded incentives > 50% of POF`. If the calculated bonus would violate either guardrail, the bonus is reduced to the maximum amount permitted.

---

## 10. Virtual Card POS Payments

### 10.1 Overview

Aura's virtual card POS payment capability allows users to make in-store payments using a virtual card issued through a **CBE-licensed card issuer partner**. When the merchant is an active Aura-signed merchant, the transaction triggers the full Aura economic engine: POF applies, cashback fires, and all guardrails are enforced. When the merchant is not Aura-signed, the payment completes at normal card processing rates with **no POF, no cashback, and no platform transaction contribution**.

### 10.2 Money Flow

```
Customer (Aura App)
        ↓
Virtual Card (issued by CBE-licensed partner)
        ↓
POS Terminal at Merchant
        ↓
PSP / Acquirer
        ├── Merchant settlement
        ├── Card issuer fee (pass-through, recorded as gateway-equivalent)
        └── Aura platform fee (only if merchant is Aura-signed)
```

### 10.3 Regulatory Architecture

| Component | Requirement |
|---|---|
| **Card issuance** | Must be performed by a CBE-licensed bank or card issuer. NymCard received final CBE approval in May 2025 to commercialize card issuance in Egypt, enabling banks, fintechs, and telcos to issue virtual cards instantly  |
| **Card classification** | **Semi-Open Prepaid Card** — usable at POS terminals, no cash withdrawal, can be used at any company or establishment without specification  |
| **Tokenization** | Must comply with CBE Tokenization Regulations (approved 21 February 2023). Tokenization allows registering payment cards on smart devices and making contactless payments at POS terminals  |
| **POS acceptance** | The card must be accepted on the Meeza network or international rails (Visa/Mastercard). CBE requires acquirer banks to activate NFC on all POS terminals  |
| **Aura's role** | Aura does not issue cards, does not custody user funds, and does not act as a payment institution. Aura integrates with the licensed issuer's API for card creation and management  |

### 10.4 Conditional Cashback and POF Logic

The economic engine applies the following decision logic at the time of a POS transaction:

```
Step 1: Virtual card payment is initiated at POS terminal
Step 2: Transaction data is received from the PSP/acquirer
Step 3: System checks merchant signing status in Aura merchant registry

IF merchant is Aura-signed AND active:
    → MNS = POS transaction amount (excluding VAT, gateway fees, and separately identified charges)
    → POF = MNS × effective_pof_rate
    → CEM tier is selected based on MNS
    → UCB_Gross = CEM × effective_pof_rate × 45%
    → UCB_Final = min(UCB_Gross, remaining monthly cashback allowance)
    → RC and MRM calculated per standard rules
    → All guardrails enforced
    → User receives UCBIR cashback
    → Merchant is charged POF

ELSE (merchant not Aura-signed):
    → Payment completes at normal card processing rate
    → No POF
    → No cashback
    → No platform transaction contribution
    → No Aura economic entry (except pass-through gateway fee recording)
```

**Critical rule:** The merchant signing status is verified **at the time of transaction** via the PSP/acquirer data feed and the Aura merchant registry. A merchant that was previously signed but is no longer active does not trigger POF or cashback.

### 10.5 Economic Treatment

| Component | Treatment in Virtual Card POS |
|---|---|
| **MNS** | Same definition as in-app: POS transaction amount excluding VAT, gateway fees, and separately identified charges |
| **POF** | Same category-based rates (§3.1) and seller multiplier (§3.3) as in-app transactions |
| **Cashback (UCB)** | Same engine, same tiered CEM caps, same 45% of POF |
| **Referral Commission (RC)** | Same engine, same attribution window |
| **Merchant Referral Match (MRM)** | Same opt-in rates (0% / 50% / 75% / 100%) |
| **Platform Match Subsidy (PMS)** | Same rules (first 3 months, 25% of MRM, EGP 500 cap) |
| **Card issuer fee** | Pass-through cost, recorded as gateway-equivalent, excluded from PTC and guardrails |
| **Guardrails** | Guardrail A and Guardrail B apply identically to in-app transactions |

### 10.6 Anti-Gaming Controls

| Threat | Mitigation |
|---|---|
| **Merchant spoofing** | Real-time merchant registry verification via PSP/acquirer data feed |
| **Transaction splitting** | Velocity controls; transaction pattern monitoring |
| **False merchant claims** | Merchant must be active and verified in Aura registry |
| **Card sharing** | Device binding and biometric authentication for card use |
| **Cashback cycling** | Monthly cashback cap (EGP 20,000); velocity controls |
| **POS terminal manipulation** | PSP fraud controls; chargeback monitoring |

### 10.7 Technical Integration

The virtual card POS capability requires integration with:

1. **CBE-licensed card issuer** (e.g., NymCard) — for card creation, tokenization, and lifecycle management via API .
2. **PSP/acquirer** — for transaction data feed, merchant identification, and real-time signing status verification.
3. **Aura merchant registry** — authoritative source of merchant signing status, POF category + `seller_multiplier`, and economic configuration.
4. **Aura cashback engine** — fires conditionally based on merchant signing status.

### 10.8 MVP vs. Stage 2 Positioning

| Capability | MVP | Stage 2 |
|---|---|---|
| In-app cashback | ✓ | ✓ |
| Virtual card POS | Deferred | ✓ |
| Card issuance partner | NymCard or equivalent | NymCard or equivalent |
| Merchant registry verification | Required | Required |
| Tokenization | Required | Required |

---

## 11. Merchant Economics Guardrails

The merchant sees:

```
Gross Sale
− Merchant Discount
= MNS

POF
VAT
Gateway Fee
Merchant Referral Match (if enabled)
= Total Merchant Cost
```

### 11.1 Platform Protection

| Control | Maximum / Minimum |
|---|---|
| POF rate | Category ladder (§3.1); highest 8.5%, base 2.5% (C11); floors per-category |
| Guardrail A | `PTC_Final ≥ category_floor_rate × MNS` — per-category table (§2.3) |
| Cashback share | 45% of POF |
| Cashback eligible MNS / transaction | **Tiered: EGP 100,000 / EGP 1,000,000 / EGP 10,000,000 by MNS milestone** |
| User cashback / month | EGP 20,000 |
| Platform referral subsidy | 25% of MRM |
| Platform referral subsidy / transaction | EGP 500 |
| Performance bonus | 6% of RC |
| Crew bonus | 2% of RC |
| Crew leader bonus | 1% of RC |
| Combined bonus ceiling | 9% of RC |
| Referral reward window | 3 transactions / 90 days |
| Platform transaction contribution floor | Per-category floor table (§2.3); scales 0.70× under individual discount |
| Platform-funded incentive cap | 50% of POF |

---

## 12. VAT Treatment

| Component | Treatment |
|---|---|
| POF | Tax treatment determined under applicable Egyptian VAT rules; the service fee (named separately on the ETA-compliant document) is taxed at 14% on POF. For VAT-registered merchants the POF VAT is recoverable as input tax (≈14/116 ≈ 12.1%), so the net effective rate is ≈ 87.9% of the category rate |
| VAT assumption in model | 14% |
| Cashback | Subject to final tax classification |
| RC | Subject to final tax / accounting treatment |
| Merchant Match | Subject to final tax / accounting treatment |
| Referrer Subscription | VAT where legally applicable |
| Merchant Subscription | VAT where legally applicable |
| Gateway Charges | Provider-specific tax treatment |
| **Virtual Card Issuer Fee** | **Provider-specific tax treatment; pass-through** |
| Tax remittance | According to applicable Egyptian filing obligations |

---

## 13. Payment Gateway Treatment

Aura does not build gateway economics around a fixed payment-provider percentage. The system records the actual contractual fee returned by the payment provider.

```
Gateway Fee = Actual provider fee recorded for the transaction
```

For virtual card POS transactions, the **card issuer fee** is treated as a gateway-equivalent pass-through cost and is recorded separately. It is not counted as Aura revenue and is excluded from PTC and guardrail calculations.

Gateway charges are: passed through without Aura markup, reconciled against provider settlement data, stored as a separate ledger entry, and reversed or adjusted according to the provider's actual refund policy.

---

## 14. Payment & Settlement Architecture

Aura does not assume that it can independently custody, store, or move merchant funds. The MVP uses an appropriately licensed payment / acquiring / settlement partner.

**Money-flow principle**

```
Customer
    ↓
Licensed Payment Provider
    ↓
Merchant Settlement
```

For virtual card POS:

```
Customer (Aura App)
    ↓
Virtual Card (issued by CBE-licensed partner)
    ↓
POS Terminal → PSP / Acquirer
        ├── Merchant settlement
        ├── Card issuer fee
        └── Aura platform fee (if merchant is Aura-signed)
```

Aura records the financial allocation and platform economics but does not treat merchant funds as Aura-owned operating cash.

---

## 15. Precision, Rounding & Currency

| Attribute | Value |
|---|---|
| Currency | EGP |
| Storage precision | Integer piasters |
| Database | `BIGINT` piaster amounts |
| Monetary calculations | Decimal arithmetic |
| Floating point | Never used for financial calculations |
| Rounding | Round-half-even at final settlement step |
| Intermediate rounding | None |
| User display | `EGP 156.00` |
| Ledger storage | Piasters |

---

## 16. Ledger Architecture

Aura uses five logical financial ledgers. The Platform Ledger includes a **Payment Clearing sub-ledger** for provider settlement, chargebacks, and reconciliation.

### 16.1 User Reward Ledger

Tracks cashback credits, cashback spending, reversals, inactivity expirations, and fraud clawbacks. **Includes cashback earned via virtual card POS transactions.**

### 16.2 Merchant Ledger

Tracks MNS, POF, VAT, gateway fee, merchant referral match, refunds, chargebacks, and settlement references. **Includes virtual card POS transactions at Aura-signed merchants.**

### 16.3 Platform Ledger

Tracks POF revenue, cashback allocation, platform match subsidy, performance bonus expense, crew bonus expense, subscription revenue, advertising revenue, refund reserve.

**Payment Clearing sub-ledger (inside Platform Ledger):** Tracks provider settlement received, chargeback deductions, clearing adjustments, and provider fee recharges. **Includes virtual card issuer fee recharges.**

### 16.4 Referral Ledger

Tracks RC credits, merchant match credits, performance bonuses, crew bonuses, overage / plan-limit adjustments, and clawbacks.

### 16.5 Tax Ledger

Tracks VAT collected, VAT payable, VAT adjustments, and tax-period references.

---

## 17. Double-Entry Rules

Every financial event must generate balanced accounting entries.

Rules:

- Entries are append-only.
- No financial entry is edited or deleted.
- Corrections use reversing entries.
- Every reversal references the original entry.
- Every entry contains: `entry_id`, `ledger`, `account`, `amount_piasters`, `currency`, `timestamp`, `reference_txn_id`, `entry_type`, `metadata`.

---

## 18. Money Flow

### 18.1 Transaction

```
1. Customer initiates payment (in-app or via virtual card at POS)
2. Licensed PSP processes payment
3. Transaction becomes PAID
4. Merchant signing status is verified (for virtual card POS)
5. MNS is calculated
6. POF is calculated (if merchant is Aura-signed)
7. Cashback Eligible MNS (CEM) is selected by tier
8. Cashback pool is calculated
9. Referral allocation is calculated where applicable
10. Merchant Match is calculated where applicable
11. Platform subsidy is calculated where applicable
12. Financial ledger entries are created
13. Transaction enters settlement eligibility
```

### 18.2 Settlement

```
Merchant Receivable
Platform Fee
VAT
Merchant Referral Match
Gateway Fee
Virtual Card Issuer Fee (if applicable)
Refund / Adjustment
Settlement Reference
```

---

## 19. State Machines

### Order

```
CREATED → PAYMENT_PENDING → PAID → COMPLETED → SETTLED
```

Alternative paths:

```
PAYMENT_PENDING → FAILED
PAID → REFUNDED
COMPLETED → CHARGEBACK
SETTLED → ADJUSTED
```

### Transaction

```
PENDING → PAID → COMPLETED → SETTLED
```

### Settlement

```
HOLD → ELIGIBLE → RELEASED
```

---

## 20. Settlement Mechanics

| Attribute | Value |
|---|---|
| Standard hold | T+2 target |
| Release | Provider settlement cycle |
| Payout method | Licensed PSP / bank settlement |
| Minimum merchant payout | EGP 500 where provider supports this configuration |
| Merchant statement | Daily |
| Statement format | CSV + PDF |
| Dispute window | 14 days as commercial policy |
| Fraud hold | Extended as required |

---

## 21. Refunds, Reversals & Chargebacks

| Scenario | POF | VAT | UCB | RC | MRM | Platform Subsidy | Bonuses | Gateway | Card Issuer Fee |
|---|---|---|---|---|---|---|---|---|---|
| Full pre-settlement refund | Reversed | Reversed | Reversed | Reversed | Reversed | Reversed | Reversed | Provider rules | Provider rules |
| Full post-settlement refund | Debit / adjustment | Adjustment | Debit | Debit | Debit | Adjustment | Recalculated | Provider rules | Provider rules |
| Partial refund | Proportional | Proportional | Proportional | Proportional | Proportional | Proportional | Recalculated | Provider rules | Provider rules |
| Chargeback | Reversed / adjusted | Adjusted | Clawed back | Clawed back | Clawed back | Reversed | Recalculated | Provider rules | Provider rules |

### 21.1 Clawback Rules

Cashback, RC, merchant match, platform subsidy, and bonuses are all reversible. If the applicable balance is insufficient, a negative balance is created that offsets future eligible earnings. No user can withdraw a referral balance during MVP.

---

## 22. Anti-Fraud Economics

| Threat | Mitigation |
|---|---|
| Self-referral | Payment / device / account matching |
| Duplicate referral | One attribution per referred user per merchant |
| Cashback farming | Transaction and velocity controls |
| High-ticket abuse | **Tiered CEM caps with milestone unlock thresholds** |
| Referral farming | First 3 eligible transactions / 90-day window |
| Refund abuse | Automatic reward clawback |
| Fake merchants | Verified onboarding + bank / settlement verification |
| Gateway fraud | PSP fraud controls + required authentication |
| Referral collusion | Graph analysis + manual review |
| Crew gaming | Distinct verified users and anti-circular logic |
| Bonus farming | Bonuses based only on net eligible GMV |
| Account farming | Device, payment, identity, and behavioral controls |
| Merchant promotion abuse | Promotion budgets and economic guardrails |
| Milestone boundary gaming | **Step-based tier unlock (non-linear); velocity and repeat-pattern monitoring** |
| **Virtual card merchant spoofing** | **Real-time merchant registry verification via PSP/acquirer data feed** |
| **Virtual card transaction splitting** | **Velocity controls; transaction pattern monitoring** |
| **Virtual card sharing** | **Device binding and biometric authentication** |

---

## 23. Paid Feature Pricing (Summary)

### 23.1 Promotional Push Campaigns

```
Campaign Cost = max(EGP 750, Delivered Notifications / 1,000 × EGP 75 × Targeting Multiplier)
```

Targeting multiplier: Standard = 1.00, High-intent = 1.20, Premium = 1.50.

### 23.2 Banner / Display Ads

```
Ad Cost = max(EGP 1,000, Billable Impressions / 1,000 × EGP 100 × Quality Multiplier)
```

Quality multiplier: Standard = 1.00, Premium placement = 1.25, High-intent placement = 1.50.

---

## 24. Merchant Subscriptions (Cross-Reference)

See Section 4.

---

## 25. Referrer Subscriptions (Cross-Reference)

See Section 8.

---

## 26. Enterprise (Cross-Reference)

Enterprise pricing is custom. Full enterprise architecture is defined in Phase 3.1.

---

## 27. Regulatory Alignment

### 27.1 Existing Regulatory Position

| Area | Phase 3 Position |
|---|---|
| VAT | 14% used as standard-model assumption where applicable |
| Payment processing | Use appropriately licensed payment infrastructure |
| Merchant settlement | Through payment / acquiring partner |
| Aura custody of merchant funds | Not assumed in MVP |
| Cashback | Promotional in-app credit; no cash withdrawal in MVP |
| Referrer rewards | In-app account credit in MVP |
| **Virtual card issuance** | **Through CBE-licensed card issuer partner (NymCard or equivalent); Aura does not issue cards directly** |
| **Virtual card classification** | **Semi-Open Prepaid Card — POS only, no cash withdrawal** |
| **Tokenization** | **CBE Tokenization Regulations (2023) compliance required** |
| Data protection (PDPL 2020) | Consent capture, data subject rights, retention, breach notification enforced |
| Tax treatment | Final confirmation required before launch |
| Payment licensing | Final legal structure required before production |

### 27.2 ETA — Mandate, Scope, Integration Requirements

The **Egyptian Tax Authority (Egyptian Tax Authority, مصلحة الضرائب المصرية)** is the government body responsible for tax collection, VAT administration, and oversight of the mandatory electronic invoicing and electronic receipt systems. ETA:

- Issued **Resolution No. 281 of 2025** implementing B2C e-receipt obligations (required from 15 September 2025) and **Decision No. 361 of 2025** (first wave of phase 9, required from 15 November 2025).
- Lowered the e-receipt registration threshold to **EGP 250,000 annual revenue** (compliance by 31 March 2026); the Electronic Invoice System for B2B has been mandatory since November 2020 (Ministerial Decision No. 323 of 2022).
- Provides the **ETA eInvoicing / eReceipt SDK and APIs** (`sdk.invoicing.eta.gov.eg`) used by ERP and POS systems: JSON/XML formats, e-signatures, GS1/EGS product coding, electronic receipt UUID chains (SHA-256 UUID + `previousUUID`), QR codes on printed receipts, and ETA acceptance/rejection status tracking.
- Requires acquirer banks to activate NFC on POS terminals that accept Aura-issued virtual cards (POS acceptance), and merchant-onboarding requirement: POS terminals must be eReceipt-compliant.
- Offers a **simplified tax regime** under Law No. 6 of 2025 for qualifying accounts with annual turnover < EGP 20M — quarterly VAT filings.

**Integration requirements for Aura:**

1. Aura issues an **ETA eInvoice for the POF service fee** — Aura is the supplier of the marketplace/brokerage service. The merchant's own invoice (on the goods) remains the merchant's document.
2. Receipt chain per ETA: `receipt.id = SHA-256(...)`, `receipt.previousUUID = prior receipt ID from same POS`, QR codes generated on the receipt, national ID required for receipts > EGP 150,000, 5-year archival, and adjusting receipts for refunds.
3. Aura submits every ETA document via the ETA web services, tracks acceptance/rejection, and retries on transient errors; all documents archived.
4. Aura reconciles ledger entries to ETA filing obligations on the ETA-compliant document chain.
5. No ETA document may reference a document outside the ETA-compliant flow, and Aura charges only the published `category_rate × seller_multiplier` — there is no hidden extra margin on the fee.

### 27.3 Why the ETA Accepts Aura's POF

1. **No duplication of tax.** POF is a *separate taxable supply* — a supply of marketplace/brokerage services taxed at 14% VAT on the POF fee itself. Aura never becomes the supplier of the goods, so the merchant's VAT on the goods is untouched. Each legally distinct supply (goods; service fee) is invoiced once.
2. **Automatic tax collection at the statutory percentage.** The VAT on POF is collected and remitted through the standard ETA filing process (monthly VAT returns; simplified regime under Law 6 of 2025 for accounts with annual turnover < EGP 20M — quarterly filings). ETA receives every Aura POF tax automatically at the normal percentage — not at an Aura-chosen rate.
3. **Full document-level transparency.** A transaction only settles inside Aura if the ETA-compliant document completed, so ETA's dataset contains 100% of Aura's POF volumes with per-transaction receipt IDs and VAT components. There is no off-system trail — the document chain is the data ETA sees.
4. **Predictability.** The POF schedule is public: category-capped (8.5% max), non-stacking, with a published floor per category. No "platform tax on top" exists.
5. **Input VAT credit.** VAT-registered merchants recover the VAT on POF as input tax (≈14/116 ≈ 12.1% of POF), so the net effective rate is ≈87.9% of the category rate — the fee is not a pure tax for VAT-registered merchants.
6. **Formalization contribution.** Aura pulls informal merchants and private sellers into a digital fiscal trail — directly aligned with ETA's stated objective (bringing informal activity into the formal economy). The 0.70× discount to individuals is a formalization incentive; it is only available when the transaction is ETA-documented.
7. **Prepaid-instrument traceability.** Accumulated user balances sit on a CBE-licensed prepaid instrument (Semi-Open Prepaid Card) rather than an off-ledger wallet, so all movement is reconcilable with ETA filings and the licensed issuer's records. (When a CBE-licensed issuer partner is integrated — see §10.3.)

**Framing correction.** ETA does not "approve" a fee schedule, and Aura cannot compel POF from merchants who don't use Aura. The acceptance case rests on: (a) correct VAT characterization (POF is a service fee, taxed at 14%), (b) document-level transparency, (c) integration into ETA rails, (d) formalization benefit. The published, capped, disclosed schedule is the fair-competition answer.

### 27.4 Prepaid Card / Stored-Value Requirement

When the app accumulates a stored-value balance that is used to purchase through Aura, the balance must be held on:

- A **CBE-licensed prepaid instrument** (e.g., NymCard Semi-Open Prepaid Card), **or**
- A **licensed payment/PSP account with a verified pays-to-balance source** (Aura pays money into the account to fund it).
- **No user funds exist in an unlicensed float or off-ledger account.**
- Refunds go to the same instrument; ledger entries reconcile 1:1 with issuer/ETA records.
- **If a CBE-licensed issuer partner is integrated (see §10.3): user balances sit on the issuer's prepaid cards only.**

### 27.5 Commitments and Prohibitions

**Commitments (Aura must):**

1. Issue an ETA eInvoice for every Aura transaction (Aura is the supplier of the marketplace/brokerage service).
2. Declare the category rate and multiplier on each ETA document.
3. Invoice at the published rate; never declare a different rate to ETA.
4. File VAT per ETA obligations.
5. Reconcile Aura's financial ledgers with ETA filings.
6. Keep all ETA-compliant documents for ≥ 5 years.
7. Charge nothing beyond the published `category_rate × seller_multiplier` (plus documented pass-through costs).
8. Implement the Prepaid Card / Stored-Value model per §27.4 (virtual card through CBE-licensed partner, §10.3).
9. Process virtual-card POS via a CBE-licensed issuer.
10. Ensure acceptance of the virtual card on POS terminals at Aura-signed merchants (POS acceptance activated by CBE per §10.3).

**Prohibitions (Aura must NOT):**

1. Add any charge not on the published schedule.
2. Make cash payouts of user balances without declaration and ETA reconciliation.
3. Charge non-POF fees on virtual card POS for transactions that trigger POF (double-charging is a violation; if charging, the same charge appears in the ETA document — the user pays once).
4. Bypass POF for Aura-signed merchants at virtual card POS.
5. Drop events (e.g., double-invoice) — every ETA document has one full chain entry.
6. Charge POF to consumers with a VAT rate different from the ETA-modeled rate without legal confirmation.

### 27.6 Open Regulatory Items

1. Whether Aura is required to register under ETA's simplified/electronic distribution platform regime (resolve during activation).
2. Final tax classification of cashback credits, referral rewards, and performance bonuses (pure platform service fees vs. merchant credits vs. advertising).
3. Classification of third-party advertising: should trigger ETA e-invoices, or is a tax-neutral expense (final confirmation required).
4. Final legal structure to produce POF + VAT invoices in Arabic, per EGA/ETA language standards and PDPL.

---

## 28. Phase 3 Economic Invariants

These rules are considered **non-negotiable platform safety constraints**.

```
1.  POF = `category_rate × seller_multiplier` (§3.1–§3.3). The highest
    category rate is 8.5% (C1 / C2) and the lowest effective rate is
    1.75% (C11 × 0.70 for individually listed items).

2.  Cashback cannot exceed 45% of POF.

3.  Cashback eligible MNS is tiered and cannot exceed:
    - EGP 100,000 for MNS < EGP 1,000,000
    - EGP 1,000,000 for EGP 1,000,000 ≤ MNS < EGP 10,000,000
    - EGP 10,000,000 for MNS ≥ EGP 10,000,000

4.  A user cannot accrue more than EGP 20,000 cashback per month.

5.  Referral monetary rewards cannot continue indefinitely from one acquisition.

6.  Referral rewards are limited to the first 3 eligible purchases or 90 days.

7.  Platform-funded referral subsidy is limited to 25% of merchant match
    and EGP 500 per transaction.

8.  Performance + crew bonuses cannot exceed 9% of RC.

9.  Platform-funded promotional mechanisms cannot reduce PTC_Final
    below the per-category floor (`category_floor_rate × MNS`, §2.3).

10. Platform-funded incentives per transaction cannot exceed 50% of POF.

11. When Guardrail 9 and Guardrail 10 would conflict, the stricter
    constraint applies.

12. Gateway costs are not counted as Aura revenue.

13. VAT is not counted as Aura revenue.

14. Merchant subscription discounts cannot bypass the POF floor.

15. Referrer subscriptions cannot increase RC percentages.

16. Merchant promotional incentives must be merchant-funded.

17. Aura does not assume payment custody without an appropriate
    licensed structure.

18. All financial events are append-only and auditable.

19. Virtual card POS transactions only trigger POF and cashback
    when the merchant is an active Aura-signed merchant.

20. Virtual card issuer fees are pass-through costs and are not
    counted as Aura revenue.
```

---

## 29. Phase 1 Principles → Phase 3 Resolutions

| Phase 1 Principle | Phase 3 Resolution |
|---|---|
| Aura earns primarily from POF | POF = MNS × effective_pof_rate; category ladder C1 (8.5%) → C11 (2.5%); business multiplier 1.00 / individual 0.70 (§3) |
| Cashback is a marketplace mechanism, not the business model | Cashback pool = 45% of POF, bounded by tiered CEM caps and monthly caps |
| Rewards are governed centrally by Aura | Cashback rate, referral rate, and merchant match options are platform-defined |
| Users see cashback as an EGP amount | Cashback presented in EGP; merchants see full breakdown |
| Cashback is in-app credit; no MVP withdrawal | Confirmed |
| Cashback does not expire during active use | Confirmed; inactivity expiry after 24 months with prior notice |
| Referral is controlled acquisition | RC from cashback pool + optional merchant match |
| Referral window is limited | First 3 eligible purchases or 90 days |
| Single global referrer tier in MVP | Starter (5% of UCB) is the only MVP tier |
| Merchant match is optional, default 0% | Confirmed; merchant opts into 50% / 75% / 100% |
| Platform-funded incentives ≤ 50% of POF | Confirmed as Guardrail B |
| Transaction contribution floor | Confirmed as Guardrail A: PTC_Final ≥ per-category floor table (§2.3) |
| Payment Clearing sub-ledger | Confirmed inside Platform Ledger |
| Compliance & Privacy is a first-class domain | PDPL, consent, DSR, ECA rules integrated |
| Financial events are append-only and idempotent | Confirmed |
| Integer piaster storage, deterministic decimal arithmetic | Confirmed |
| Gateway fees are pass-through, not Aura revenue | Confirmed |
| VAT is not Aura revenue | Confirmed |
| Per-transaction cashback cap | **Tiered CEM caps (100K / 1M / 10M) with milestone unlock** |
| **In-store payment capability** | **Virtual card POS via CBE-licensed issuer; conditional on merchant signing status** |

---

## 30. Deferred Items

| Item | Deferred To |
|---|---|
| Full subscription architecture and entitlements | Phase 3.1 |
| Full advertising and sponsored-discovery architecture | Phase 3.1 |
| Full enterprise contract architecture | Phase 3.1 |
| Crew system | Stage 2 (Post-MVP) |
| Active and Champion referral tiers | Stage 2 (Post-MVP) |
| Streaks | Post-MVP |
| Missions | Post-MVP |
| Merchant value / incrementality testing | Dedicated economics validation phase |
| Virtual card cash withdrawal | Future phase + regulatory review (requires E-money license) |
| Advanced ads marketplace | Post-MVP |
| Installment economics | Future finance integration phase |
| International payments | Future phase |
| Multi-currency | Future phase |
| Advanced merchant revenue-share structures | Future phase |
| Volume-tier POF system (11% / 10% / 9% / 8.5%) | **Retired** — replaced by category ladder (Phase 3 v2) |
| 9.5% new-merchant welcome rate | **Retired** — replaced by category ladder (Phase 3 v2) |
| Map pins (social discovery feed) | Phase 3.1 |
| User content boosts | Phase 3.1 |
| Referral repeat multiplier (1.2× / 1.4×) | Phase 3.1 |
| Recommended Picks | Phase 3.3 |
| Social-layer UX specs | Phase 6 / 6.1 |

---

## 31. Virality & Engagement Controls

### 31.1 Discovery Ranking (Organic)

Organic visibility of any person/content on the map = a function of:

- **Proximity** — distance from the user's current position (primary signal).
- **Freshness** — time since creation (normalized to the last 7 days).
- **Engagement** — likes, comments, shares, and recency of interactions.
- **Recency** — most-recent first on ties.

### 31.2 Anti-Corruption Guardrails

- **Listing floor:** the organic visibility of every entity in a map zone is never reduced below a neutral baseline (e.g., at most ~10 people visible within a 50 m zone, nearest first).
- **Boost exposure cap:** a single boosted content has a maximum display window (e.g., 6 hours).
- **Verified display:** boosted/picked content carries an explicit "Ad"/"Featured" badge.
- **Purchase model:** boosts are user-funded (Appendix H); platform-picked content is disclosed.
- **Fraud prevention:** duplicate views, bot accounts, and view-engagement farms flagged by behavioral analysis.

### 31.3 Recommended Picks

Platform-picked entities are surfaced as a disclosed "Recommended Picks" section (platform choice, free of charge). Picks are labeled "picked by Aura".

---

## 32. No-Scrolling Contract

- Every content unit is a person. There is no infinite content stream.
- While scrolling is on, the user may enter one person's content (tap or auto-advance), view it, and exit. On the tiredness popup the app **stops scrolling entirely** — the only way forward is a deliberate new destination (tap "See Next Person" or move the map to a new point and tap a person there).
- Adjacent design: users can bypass a person's card by moving the map to a new point (a different person).
- Health timer: an advisory notice appears after a configured time-in-app (e.g., 30–45 min); an automatic pause engages after a configured max (e.g., 2 hours), forcing move-mode until the user leaves; the hard cap is platform-enforced.

---

## 33. Map Presence & the 24h-Active Rule

### 33.1 Map Presence Rules

- An entity is on the map **iff** it has:
  (a) **active posts** (defined in §33.2 — 24-hour-active posts), **or**
  (b) it is **followed** by the viewer **and** has no active posts — followed-but-quiet people keep persistent map presence.
- Unfollowing removes persistent presence (§33.7).

### 33.2 The 24h-Active Rule (Sole Mechanism)

- A post is marked **active** on the map when created; it becomes **inactive** after **24 hours**.
- The map shows only active posts (and follow-persistent people). **No other presence mechanism exists** — the 7-day TTL from the earlier draft is canceled entirely (see §30 / Appendix I — visibility events; account deletion removes all points).
- While active, the map shows the content; the user can re-post when active posts expire (unlimited posting allowed).

### 33.3 Live Location Updates

- An entity's shown location on the map updates **only while it has the app open and visible**: while the entity walks around with the app open, the map point streams with them.
- If the entity is not currently using the app, the location does not update — the map shows the last point it had (while active posts exist).
- When the app is reopened and posts are active, streaming resumes.

### 33.4 What Is Shared

Only: location point + visibility state + approximate time. **No names, contact info, or other identity PII** is shown for people by default (only vibes/badges); businesses show business data.

### 33.5 Map Search

Search covers: people (by content/vibe), businesses (by name/category), and offers (cashback/promotions). Distances are shown in search results.

### 33.6 Consent UX

- Follow state is per-account and visible to the entity (followed people are on the map).
- Unfollow ("hide me from the map until I post again") is a clear consent action.
- Account deletion removes all map points.

### 33.7 Account Deletion

Account deletion removes all streamed/last points (per PDPL 2020).

---

## Appendix A — Formula Reference

```
MNS = Gross Sale − Merchant Discount

effective_pof_rate = category_rate × seller_multiplier

Category rates (business, §3.1):
C1 8.5% (F&B/Café) · C2 8.5% (Beauty/Wellness) · C3 8.0% (Retail) ·
C4 7.0% (Home/Repair) · C5 7.0% (Health/Education/Services) · C6 6.0% (Events) ·
C7 6.0% (Travel) · C8 5.0% (Electronics) · C9 4.0% (Furniture) ·
C10 3.0% (Vehicles) · C11 2.5% (Real Estate)

Individual (non-company) multiplier: 0.70 on the category rate (§3.3).

POF = MNS × effective_pof_rate

Cashback Eligible MNS (Tiered)
    = IFS(
        MNS >= 10,000,000,  min(MNS, 10,000,000),
        MNS >= 1,000,000,   min(MNS, 1,000,000),
        TRUE,               min(MNS, 100,000)
      )

UCB_Gross = Cashback Eligible MNS × effective_pof_rate × 45%

UCB_Final = min(UCB_Gross, remaining monthly cashback allowance)

RC = UCB_Final × rc_rate

UCBIR = UCB_Final − RC

MRM = RC × merchant_match_rate

Platform Match Subsidy
    = min(MRM × 25%, EGP 500) during first 3 active merchant months,
      only when merchant match > 0%
    = EGP 0 from month 4 onward

Referrer Total = RC + MRM

PTC = POF − UCB_Final − Platform Match Subsidy

PTC_Final = PTC − Performance Bonus − Crew Bonus − Crew Leader Bonus

Guardrail A = PTC_Final ≥ category_floor_rate × MNS (per-category table, §2.3 / §3.1)

Guardrail B = (UCB_Final + PMS + Bonuses) ≤ 50% of POF

Guardrail Priority = the stricter constraint applies in any edge case

Referral monetary window = first 3 eligible purchases OR 90 days,
                           whichever occurs first

Virtual Card POS:
    IF merchant is Aura-signed AND active:
        → Apply MNS, POF, CEM, UCB, RC, MRM, PMS as above
    ELSE:
        → No POF, no cashback, no platform transaction contribution
        → Card issuer fee recorded as pass-through
```

---

## Appendix B — Referral Tier Reference

| Tier | RC of UCB | Qualification | Availability |
|---|---|---|---|
| Starter | 5% | Default | MVP |
| Active | 10% | 10 successful referrals / trailing 12 months | Stage 2 |
| Champion | 15% | 25 successful referrals / trailing 12 months | Stage 2 |

---

## Appendix C — Bonus Reference

| Bonus | Maximum |
|---|---|
| Performance | 6% of RC |
| Crew | 2% of RC |
| Crew Leader | 1% of RC |
| Combined | 9% of RC |

---

## Appendix D — Ledger Schema

### User Reward Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| user_id | UUID | User |
| entry_type | ENUM | CASHBACK_CREDIT, CASHBACK_SPEND, CLAWBACK, EXPIRY |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| metadata | JSONB | Context (includes payment_channel: IN_APP / VIRTUAL_CARD_POS) |
| created_at | TIMESTAMPTZ | Timestamp |

### Merchant Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| merchant_id | UUID | Merchant |
| entry_type | ENUM | SALE, POF, VAT, GATEWAY_FEE, MRM, REFUND, SETTLEMENT |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| metadata | JSONB | Context (includes payment_channel: IN_APP / VIRTUAL_CARD_POS) |
| created_at | TIMESTAMPTZ | Timestamp |

### Platform Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| entry_type | ENUM | POF_REVENUE, UCB_ALLOCATION, PLATFORM_MATCH_SUBSIDY, MONTHLY_BONUS_EXPENSE, CREW_BONUS_EXPENSE, PLAN_FEE_REVENUE, AD_REVENUE, REFUND_RESERVE |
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

### Referral Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| referrer_id | UUID | Referrer |
| referred_id | UUID | Referred user |
| merchant_id | UUID | Merchant |
| entry_type | ENUM | RC_CREDIT, MRM_CREDIT, MONTHLY_BONUS_CREDIT, CREW_BONUS_CREDIT, CREW_LEADER_BONUS, CLAWBACK |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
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

## Appendix E — Worked Examples

All examples use: Cashback share = 45%, Starter RC = 5% (MVP default), Champion RC = 15% (Stage 2 illustration), Illustrative card gateway fee = 2.75%. Category rates per §3.1.

### Example 1 — Standard Transaction, No Referral (In-App)

**MNS = EGP 400**, category C3 (Retail & General Merchandise, 8.0%) → CEM = EGP 400.

| Line | Value |
|---|---|
| MNS | EGP 400.00 |
| POF (8.0%) | EGP 32.00 |
| VAT (14% of POF) | EGP 4.48 |
| UCB | EGP 14.40 |
| User cashback | **EGP 14.40** |
| Platform transaction contribution | **EGP 17.60** |
| Gateway fee | EGP 8.00 |
| Merchant total cost | EGP 46.48 |
| Merchant net payout | **EGP 353.52** |

### Example 2 — Virtual Card POS at Aura-Signed Merchant, No Referral

**MNS = EGP 400**, category C3, merchant is Aura-signed.

| Line | Value |
|---|---|
| MNS | EGP 400.00 |
| POF (8.0%) | EGP 32.00 |
| VAT (14% of POF) | EGP 4.48 |
| UCB | EGP 14.40 |
| User cashback | **EGP 14.40** |
| Platform transaction contribution | **EGP 17.60** |
| Gateway fee | EGP 8.00 |
| Card issuer fee (illustrative) | EGP 2.00 |
| Merchant total cost | EGP 46.48 |
| Merchant net payout | **EGP 353.52** |

The card issuer fee is a pass-through cost and does not affect PTC or guardrail calculations.

### Example 3 — Virtual Card POS at Non-Aura Merchant (Category Rate N/A — No Aura Engine)

**MNS = EGP 400** → Merchant is NOT Aura-signed.**

| Line | Value |
|---|---|
| POF | **EGP 0.00** |
| Cashback | **EGP 0.00** |
| Platform transaction contribution | **EGP 0.00** |
| Card issuer fee (illustrative) | EGP 2.00 |
| Merchant net payout | EGP 400.00 (standard card processing applies) |

No Aura economic entry is created except the pass-through card issuer fee recording.

### Example 4 — High-Ticket Transaction, No Referral

**MNS = EGP 1,000,000**, category C1 (Food & Beverage, 8.5%) → CEM = EGP 1,000,000.

| Line | Value |
|---|---|
| POF (8.5%) | EGP 85,000.00 |
| VAT | EGP 11,900.00 |
| UCB | EGP 38,250.00 |
| User cashback | **EGP 38,250.00** |
| Platform transaction contribution | **EGP 46,750.00** |
| Gateway fee | EGP 25,000.00 |
| Merchant net payout | **EGP 928,250.00** |

### Example 5 — Lowest Category Safety Check (C11 — Real Estate, 2.5%)

**MNS = EGP 100,000**, category C11.

Assume: Champion RC = 15%, Merchant Match = 100%, Months 1–3.

| Line | Value |
|---|---|
| POF | EGP 2,500 |
| UCB | EGP 1,125 |
| RC (15% of UCB) | EGP 168.75 |
| Platform subsidy | EGP 42.1875 |
| Platform contribution before bonuses | EGP 1,317.625 |
| Platform-funded bonuses (max combined 0.6075% of POF) | EGP 15.1875 |
| Platform transaction contribution | **EGP 1,317.625** |

As a percentage of MNS: `1.317625%` — above the per-category floor of 1.25% (C11). Platform-funded incentives total 47.295% of POF — below the 50% cap.

### Example 6 — Virtual Card POS with Champion Referral and 100% Match

**MNS = EGP 400**, category C3, merchant is Aura-signed, months 1–3.

| Line | Value |
|---|---|
| POF | EGP 32.00 |
| VAT | EGP 4.48 |
| UCB pool | EGP 14.40 |
| RC (15% of UCB) | EGP 2.16 |
| Purchaser cashback | EGP 12.24 |
| MRM (100% of RC) | EGP 2.16 |
| Platform subsidy (25% MRM) | EGP 0.54 |
| Referrer total | **EGP 2.70** |
| Platform transaction contribution | **EGP 17.06** |
| Gateway fee | EGP 8.00 |
| Card issuer fee (illustrative) | EGP 2.00 |
| Merchant net payout | **EGP 353.52** |

### Example 7 — Individual Seller — Vehicle Listing

**MNS = EGP 400**, category C10 (Vehicles, 3.0%), individually listed (non-company). `seller_multiplier = 0.70`.

| Line | Value |
|---|---|
| POF (3.0% × 0.70) | EGP 8.40 |
| VAT (14% of POF) | EGP 1.176 |
| UCB | EGP 3.78 |
| User cashback | **EGP 3.78** |
| Platform transaction contribution | **EGP 4.62** |

Guardrail check: floor = 1.50% × 0.70 = 1.05% of MNS; PTC = 4.62/400 = 1.155% ≥ 1.05% ✓.

### Example 8 — Individual Seller — Real-Estate Listing

**MNS = EGP 1,000,000**, category C11 (Real Estate, 2.5%), individually listed. `seller_multiplier = 0.70`.

| Line | Value |
|---|---|
| POF (2.5% × 0.70) | EGP 17,500.00 |
| VAT (14% of POF) | EGP 2,450.00 |
| UCB | EGP 7,875.00 |
| User cashback | **EGP 7,875.00** |
| Platform transaction contribution | **EGP 9,625.00** |

Guardrail check: floor = 1.25% × 0.70 = 0.875% of MNS; PTC = 9,625/1,000,000 = 0.9625% ≥ 0.875% ✓.

---

## Appendix F — Commercial Model Summary

```
PRIMARY PLATFORM REVENUE

1. Platform One Fee (category-scheduled: C1 8.5% → C11 2.5%, individual variant 0.70×)
2. Merchant Subscriptions (tooling/analytics — no POF impact)
3. Referrer Subscriptions
4. Advertising / Promotional Campaigns (map pins, app push/display ads)
5. Enterprise Services


PRIMARY VARIABLE PLATFORM COSTS

1. Cashback Pool
2. Platform Referral Match Subsidy
3. Performance Bonuses
4. Refund / Chargeback losses
5. Fraud losses


MERCHANT-FUNDED COSTS

1. POF
2. VAT
3. Gateway fee
4. Merchant Referral Match (opt-in)
5. Virtual Card Issuer Fee (pass-through)


CORE ECONOMIC FORMULA

Platform Contribution
=
POF
− Cashback
− Platform Referral Subsidy
− Platform-funded Bonuses


ECONOMIC SAFETY RULES

1. Platform Contribution After Variable Incentives
   must remain at or above the per-category floor (§2.3).

2. Platform-funded incentives per transaction
   must remain at or below 50% of POF.

3. When (1) and (2) conflict, the stricter rule applies.

4. Cashback Eligible MNS is tiered:
   - EGP 100,000 for MNS < EGP 1,000,000
   - EGP 1,000,000 for EGP 1,000,000 ≤ MNS < EGP 10,000,000
   - EGP 10,000,000 for MNS ≥ EGP 10,000,000
   Milestone unlock is step-based, not linear.

5. Virtual card POS transactions only trigger POF and cashback
   when the merchant is an active Aura-signed merchant.

6. Virtual card issuer fees are pass-through costs and are not
   counted as Aura revenue.
```

---

## Appendix G — Virality & Engagement Formulas

### G.1 Popularity Score (organic, §31.1)

```
popularity = w_d × proximity + w_f × freshness + w_e × engagement + w_r × recency
```

- `proximity` = distance(user, entity)
- `freshness` = time since creation (7-day normalization)
- `engagement` = likes + 2×comments + 3×shares (recency-weighted)
- `recency` = time since last interaction

### G.2 Visibility Ceiling (organic)

An entity is visible in at most ~10 people per zone; nearest-first. Boosts raise the ceiling without changing scores.

### G.3 Engagement Capture

All viewer/renderer interactions on the map increment entity engagement metrics: viewing ≥1 s, tapping, entering content.

---

## Appendix H — User Content Boost Mechanics

Boost = platform-controlled visibility upgrade of a person's content on the map (user-funded, decided in Phase 3.1).

- **Purchase (Phase 3.1):** self-serve boost tickets, money-based.
- **Effect:** boosted content visible more prominently; one active boost per content at a time; max display window per boost (6 h).
- **Display:** boosted → entity shows the "Ad" badge on the pin.
- **Anti-abuse:** boosts not for platform-owned content; abuse reported via map flag.

---

## Appendix I — Map Privacy Accounting

### I.1 Privacy Events

```
PRIVACY_EVENT = {
    event_id, account_id,
    type ∈ {VISIBILITY_CHANGE, ACTIVE_EXPIRY},
    point: {lat, lon, point_type ∈ {LIVE, LAST}},
    timestamp,
    consent_action ∈ {OPT_IN, OPT_OUT, AUTO}
}
```

Every visibility change, post activation/expiry event, and consent decision appends a PRIVACY_EVENT.

### I.2 Visibility Query

```
visible_points(account) = {
    live:  current published points (accounts with VISIBILITY_ON and active posts),
    last:  last known point while app-closed (accounts with active posts, §33.3)
}
```

### I.3 Privacy Escapes

Accounts can request "delete all map points" (a `DELETE` action); the account is flagged off-map.

### I.4 Audit

All privacy events queryable via the admin console for regulatory review (PDPL 2020).

---

The core transaction must work on its own — no volume-tier system,
no welcome rate, no subscription discount, and no referral volume is
required for the basic transaction to be viable. Subscriptions and
advertising are additional revenue layers.

---

## Final Phase 3 Position

Aura's transaction model is intentionally designed so that the platform does **not** depend on merchant subscriptions, referrer subscriptions, advertising revenue, referral volume, high-ticket transactions, or future monetization features to make the basic transaction economically viable.

The core transaction must work on its own.

Subscriptions, advertising, enterprise features, and future commercial products are therefore treated as **additional revenue layers**, rather than subsidies required to make the marketplace economics function.

The **virtual card POS capability** extends Aura's economic engine into physical retail without altering the underlying transaction economics. When the merchant is Aura-signed, the same MNS, POF, CEM, cashback, referral, and guardrail logic applies as in-app transactions. When the merchant is not signed, the payment completes as a normal card transaction with no Aura economic involvement. The card issuer fee is a pass-through cost, not Aura revenue. This preserves the integrity of both economic guardrails while unlocking the full in-store commerce opportunity.

---

**End of Phase 3 — Business Model & Economics**
