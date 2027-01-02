# Phase 3 — Business Model, Economics & Monetization (Unified Final, PP-Integrated — Virtual Items Policy Edition)

**Document Type:** Public-Facing Economic Specification
**Status:** Definitive — Authoritative Economic Model
**Companion Documents:** Phase 1 — Product Strategy & Technical Definition; Phase 2 — Problem Validation & Market Evidence; Phase 2.1 — Product Definition, Validation & Specification; Phase 4 — Validation Framework & Success Metrics; Phase 5 — Commercial & Product Rules; Phase 5.2 — Business CX Operations FAQ (User–Merchant Promo Window, §4.2)
**Supersedes:** Phase 3 — Business Model & Economics (previous version); Phase 3.1 — Monetization Architecture & Revenue Sources; the economic direction of Phase 3.2 (Delivery) and Phase 3.3 (Strategic Differentiation) is incorporated into §§13 and 7/24. The *Aura Phase 3 — Economic Model Review & Revision* is the revision basis for §§2, 4, 5, 8, 17, 20–23, 25 and Appendices A–D. This Virtual Items Policy edition additionally supersedes the wallet/PP overflow drafts, the earlier Funded-PP withdrawal and class-preserving-gift model, the 5% social platform fee, the separate 2% PP withdrawal fee, and the referral-era sections in all companion documents listed in Appendix E.

> **Reading note on superseded terms.** References to a monetary referral commission, merchant referral match, platform match subsidy, referral bonuses, referrer subscriptions, and a financial Referral Ledger appear **only as removal statements** (§6, Invariant 14, §28, Appendices D/E). References to a 20,000 EGP cashback cap, a "wallet buffer," or a two-balance design appear **only as removal statements** (§4.4, §22, Invariant 9). References to withdrawable Funded PP, class-preserving gift credits, a 5% social platform fee, or a separate Aura withdrawal fee likewise appear **only as historical removal statements**. They have no operative role in this model.

> **Policy scope.** PP is a virtual item governed by the **Virtual Items Policy** in §2.7. PP has no cash value outside Aura, is non-transferable except through the designated gifting flow, and cannot be withdrawn directly. The only conversion path is a finalized virtual gift or donation that credits the recipient's separate **Payout Balance (EGP)** after the disclosed conversion commission (§§2.8, 14.4). Aura may change pricing, gift-to-payout conversion rates, features, and this policy prospectively as disclosed.

---

## 1. Executive Summary

Phase 3 defines the complete financial architecture of Aura: transaction economics, cashback funding, merchant obligations, **Platform Points (PP)** — the single stored spendable virtual-item unit — the separate **Payout Balance (EGP)** for converted gift proceeds, all monetization layers, ledgers, settlement, and the economic guardrails that bind them.

The model is designed around one primary objective:

> **Aura must generate positive transaction contribution before fixed operating costs, even when cashback is active.**

And around one trust principle:

> **No cap or program-limit forfeiture. Expiry, refund, fraud, and account closure apply only as disclosed.**

The commercial model uses:

- One **Platform One Fee (POF)**, category-scheduled, based on Merchant Net Sale (MNS). The POF for any transaction equals the category rate of the listed item × seller multiplier (§3).
- A controlled cashback calculation equal to **45% of POF**, applied to Cashback Eligible MNS (CEM) scaled to the card-funded share (CFEM).
- A **per-user, per-merchant Aura-funded Promo Window**: for each `(user_id, merchant_id)` pair, Aura funds the customer's base cashback during the three calendar months beginning with that pair's first qualifying completed transaction (§4.2). Every user therefore gets a full three-month window at each business merchant, independently of other merchants.
- **After a pair's Promo Window (month 4+), cashback is merchant-funded and disabled by default.** The merchant must explicitly enable it; when enabled, the merchant funds the base cashback and may optionally add a merchant-funded uplift (MUCM, §5). Merchant-funded cashback is an advertising and retention expenditure of the merchant, not a platform cost.
- **No cashback applies to individually listed items** sold by non-company sellers (§3.3). POF applies at the 0.70× individual multiplier; cashback, MUCM, and Promo funding do not.
- **Tiered Cashback Eligible MNS (CEM) caps** that unlock higher ceilings only when the transaction size reaches defined milestones (§2.1).
- **Virtual card POS payments via a CBE-licensed card issuer partner** (Stage 2), enabling in-store POF and cashback at active Aura-signed business merchants (§17). No cashback at non-signed merchants, no cashback on individually listed items.
- **Cashback is credited in Platform Points (PP), one spendable virtual-item unit: 1 PP = 1 EGP for internal pricing and accounting only.** PP is classified internally as **Promo PP** (Aura-funded launch cashback; 24-consecutive-month inactivity expiry), **Funded PP** (merchant-funded cashback only), or **Purchased PP** (user-bought PP; Stage 2 licensing-gated). All PP classes are spendable at PP-accepting merchants. PP has no monetary value outside the app, is a limited revocable license rather than property, and is never directly redeemable for cash.
- **Gifts are the only conversion path.** A finalized virtual gift or donation debits the sender's PP and credits the recipient's separate **Payout Balance (EGP)** after Aura's conversion commission (default 50%, all-in). Recipients withdraw at Stage 2 only after meeting the threshold, passing KYC/AML, and clearing origin-specific holds (§§2.8, 14.4). Received gifts never create PP.
- **No cashback is earned on PP-funded purchases.** Cashback is earned on card-funded spend only (§2.6, §22, Invariant 26). This closes the recycling loop.
- **No user-facing cashback cap.** A per-user **risk ceiling** (EGP 250,000/month, EGP 1,000,000/year of total accrual) replaces the retired 20,000 EGP cap and is framed as an anti-fraud control (§22), never as a cashback mechanic.
- **Two aggregate guardrails:** **Guardrail D** — Aura-funded launch cashback ≤ approved pilot budget (hard ceiling EGP 3M/month unless amended); **per-merchant Aura launch budget** — EGP 50,000/month per merchant across all customer Promo Windows (§8).
- **Purchased PP (Stage 2, licensing-gated):** users may buy PP through web or mobile app stores; in-app prices are higher to reflect store commissions up to 30%; purchases are subject to age eligibility (18+ or local majority; 19+ South Korea), spending limits, taxes, and FX disclosure. Unspent Purchased PP does not expire while the account is active and in good standing. Purchases are generally final except where law requires otherwise; store purchases are refunded by the store, web purchases through support, unspent only.
- **Social layer in PP:** chat minimum gifts, story gifts, and stream donations, all funded in PP, with 72-hour gift escrow, 50% gift-to-payout conversion commission, and no free-form P2P transfer. Social monetization ships on **Android and web**; iOS social is deferred pending an App Store Guideline 3.1.1 decision (§14, §27).
- **Payout withdrawal is OFF at MVP.** It is a Stage 2 licensed-remittance feature, KYC-gated and hold-gated. Architecture is fully specified now so Stage 2 is a flag flip, not a redesign (§14.4–14.6, §27). At MVP, gift conversion credits a non-withdrawable Payout Balance if legal confirms that accrual is permissible; otherwise gifting/conversion defers to Stage 2.
- Additional revenue layers — merchant subscriptions, advertising, sponsored discovery, AI software, enterprise services, delivery, gift-conversion commissions — that are **incremental** and not required for the core transaction to be viable (§§9–16).
- Licensed payment infrastructure for collection and settlement; Aura never custodies merchant funds. PP purchases, gift conversion, and payout withdrawals run through appropriately licensed payment/issuer/remittance partners, never Aura float (§19).
- Append-only financial ledgers with deterministic settlement and reversal logic, including the **PP Ledger** and **Payout Balance Ledger** (§20).

### 1.1 Core commercial principles

1. Aura earns primarily from POF.
2. VAT is not Aura revenue.
3. Gateway charges and card-issuer fees are pass-through costs and are never treated as Aura revenue.
4. The cashback calculation is a controlled percentage (45%) of POF, bounded by tiered CEM caps, per-transaction caps, and the per-user risk ceiling (§22). No user-facing monthly cashback cap exists.
5. **During each `(user, merchant)` pair's three-month Promo Window, Aura funds the base cashback as a temporary launch incentive.**
6. **After that pair's Promo Window (month 4+), Aura funds no cashback.** Cashback is disabled by default and becomes active only when the merchant explicitly enables it and funds it.
7. Merchant cashback participation (MUCM) is always optional, merchant-funded, and never a deduction from the base cashback the user would otherwise receive.
8. **Individually listed items carry no cashback of any kind and no Promo funding window.**
9. No monetary referral commission, referral match, platform match subsidy, or referral-based bonus exists in this model. Referral attribution, where retained, is non-financial (§6).
10. Platform-funded incentives per transaction are capped at 50% of POF (Guardrail B), and platform transaction contribution must remain at or above the per-category floor (Guardrail A). Both bind simultaneously; the stricter applies. **Guardrail D bounds aggregate Aura-funded launch cashback, and the per-merchant Aura budget bounds merchant-level exposure across all customer Promo Windows.**
11. Merchant-funded cashback is excluded from platform-funded incentive calculations and from PTC.
12. **All cashback is credited in PP.** Funding source determines class: Aura-funded = Promo PP; merchant-funded = Funded PP. Class is immutable within the PP wallet through spending and ledger corrections; it never converts into another PP class. Purchased PP is a separate class. A finalized gift converts PP into the recipient's Payout Balance, not into another PP class (§§2.6–2.8).
13. **No cashback is earned on PP-funded purchases** (card-funded only). This blocks the recycling loop.
14. **No cap or program-limit forfeiture; expiry, refund, fraud, and closure apply as disclosed.** A ceiling truncation on a single transaction means the excess is not generated (and not charged to the merchant); it is never owed and never carried forward. Promo PP expiry, refunds/chargebacks, fraud, and account deletion/ban/termination operate as disclosed in §§2.7, 14.4–14.6, and 21.
15. Virtual card POS payments are processed through a CBE-licensed card issuer; Aura does not issue cards directly.
16. POF and cashback at a POS terminal apply only when the merchant is an active Aura-signed **business** merchant at transaction time.
17. Subscription, advertising, AI, delivery, enterprise, and gift-conversion revenues are additional layers. The core transaction must be viable on POF alone.
18. **PP is a spend-only virtual item; PP never cashes out directly. Only a finalized gift conversion can create withdrawable value, in the recipient's separate Payout Balance, subject to commission, KYC, AML, and holds.**

### 1.2 The fundamental commercial distinctions

> **Aura funds initial customer acquisition for each user–merchant pair during that pair's three-month Promo Window; merchants fund ongoing customer cashback only after that window and only when they explicitly enable it as an advertising investment.**

> **Cashback is credited as PP. Promo PP (Aura-funded) and Funded PP (merchant-funded) are spendable virtual items, never cash. A finalized gift or donation converts sender PP into the recipient's separate Payout Balance (EGP) after the disclosed conversion commission (default 50%, all-in); that balance is withdrawable at Stage 2 after KYC/AML and holds. Purchased PP (Stage 2) is user-bought spendable PP and follows the same no-direct-cash-out rule.**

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
- Delivery fees (§13)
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

The CEM cap is a permanent calculation base and cap. It does **not** end after three months; what ends is Aura's funding responsibility for each `(user, merchant)` pair after that pair's three-month Promo Window (§4). The cap is **step-based, not linear**: an EGP 999,999 transaction uses the EGP 100,000 cap; an EGP 1,000,000 transaction uses the EGP 1,000,000 cap.

**Card-Funded Eligible MNS (CFEM) — new**

Cashback is earned on card-funded spend only (§2.6). For a transaction paid partly or wholly in PP:

```
CFEM = CEM × (card_funded_amount / MNS)
```

For fully card-funded transactions, CFEM = CEM. For fully PP-funded transactions, CFEM = 0. Partial payments scale proportionally. CEM is computed on MNS first, then scaled to the card-funded share.

**Base User Cashback (business merchants only)**

```
UCB_Gross = CFEM × effective_pof_rate × 45%
```

For individually listed items (§3.3), and for PP-funded portions of any transaction:

```
UCB_Gross = EGP 0
```

**Merchant User-Cashback Match (MUCM, business merchants only)**

```
MUCM = UCB_Gross × merchant_match_rate

merchant_match_rate ∈ {0%, 50%, 75%, 100%}
```

MUCM is an optional, merchant-funded contribution that **increases** the cashback received by the customer. It is never mandatory, and it is never deducted from base cashback. For individually listed items and PP-funded portions, MUCM = EGP 0 at every setting.

**Total Cashback**

```
UCB_Total = UCB_Gross + MUCM
```

**Risk-ceiling truncation (no cap or program-limit forfeiture)**

```
IF remaining_risk_ceiling >= UCB_Total:
    Base_Credited = UCB_Gross
    MUCM_Credited = MUCM
ELSE IF remaining_risk_ceiling >= UCB_Gross:
    Base_Credited = UCB_Gross
    MUCM_Credited = remaining_risk_ceiling − UCB_Gross
ELSE:
    Base_Credited = remaining_risk_ceiling
    MUCM_Credited = 0
    # Excess is not generated and not charged to the merchant.
    # It is not owed, not carried forward, and not a forfeiture.
    # Separate disclosed events (expiry, refund, fraud, closure) apply per §§2.7, 14.4–14.6, 21.

UCB_Final = Base_Credited + MUCM_Credited
```

The per-user risk ceiling (§22) is the only user-facing accrual limit. When it binds, the transaction is truncated as above; the UI states "monthly cashback limit reached; resumes on X" and future transactions pause. **No 20,000 EGP cap exists.** The ceiling never voids PP already credited.

**PP Allocation and Class Assignment**

```
PP_Credited = UCB_Final  (in piasters; 1 PP = 1 EGP internal pricing/accounting unit)

IF funding_source == AURA:
    class = PROMO_PP
ELSE IF funding_source == MERCHANT:
    class = FUNDED_PP
ELSE IF funding_source == USER:          # Stage 2 purchased PP sale
    class = PURCHASED_PP

# MUCM (merchant-funded) always yields FUNDED_PP.
# Base UCB inside a user–merchant Promo Window (Aura-funded) yields PROMO_PP.
# Base UCB after that pair's Promo Window (merchant-funded) yields FUNDED_PP.
# Purchased PP is created only by a user buying PP (Stage 2, licensing-gated).
# A finalized gift does NOT create recipient PP; it creates Payout Balance (EGP).
```

**Cashback Funding Responsibility**

| Period (business merchant, per user–merchant pair) | Base UCB | MUCM | Base class | MUCM class |
|---|---|---|---|---|
| Inside the pair's three-month Promo Window (Aura funding available) | Aura-funded, subject to Guardrail D and per-merchant Aura budget | Merchant-funded, if opted in | Promo PP | Funded PP |
| After the pair's Promo Window, merchant cashback enabled | Merchant-funded | Merchant-funded, if opted in | Funded PP | Funded PP |
| After the pair's Promo Window, merchant cashback disabled | EGP 0 | EGP 0 | — | — |
| Inside Promo Window, Aura funding paused by budget; merchant enabled cover | Merchant-funded (“cover mode”) | Merchant-funded, if opted in | Funded PP | Funded PP |
| Individually listed item (any period) | EGP 0 | EGP 0 | — | — |
| PP-funded portion of any transaction | EGP 0 | EGP 0 | — | — |

**Platform Transaction Contribution**

```
PTC = POF − Aura_Funded_UCB

# Aura_Funded_UCB is the Base_Credited portion with funding_source == AURA.
# MUCM, post-window merchant-funded base, and cover-mode base are excluded (merchant-funded).
# Truncation under the risk ceiling reduces Aura_Funded_UCB correspondingly
# (the excess is not generated, so Aura bears no cost on it).

PTC_Final = POF − Aura_Funded_UCB − Other_Platform_Funded_Incentives
```

**Virtual Card POS Transaction**

```
IF merchant is an active Aura-signed business merchant:
    → MNS, POF, CEM, CFEM, UCB and MUCM calculated exactly as in-app (§17)
ELSE IF merchant is Aura-signed but the item is individually listed:
    → POF applies at the 0.70× multiplier
    → No cashback (UCB_Gross = EGP 0, MUCM = EGP 0)
ELSE (merchant not Aura-signed):
    → Payment completes at normal card processing rates
    → No POF, no cashback, no Aura transaction contribution
```

### 2.2 Economic Guardrails

Aura maintains four binding platform guardrails, plus one merchant-facing disclosure guardrail (§7.2).

**Guardrail A — Minimum Platform Transaction Contribution**

```
PTC_Final ≥ category_floor_rate × MNS
```

`category_floor_rate` is defined per category in §3.1. For an individually listed item the floor scales by 0.70 (e.g. C11: 1.25% × 0.70 = 0.875% of MNS).

**Guardrail B — Maximum Platform-Funded Incentives per Transaction**

```
Platform_Funded_Incentives ≤ 50% of POF
```

Platform-funded incentives include Aura-funded Promo base UCB inside a pair's Promo Window and any other explicitly approved platform-funded incentives. Merchant-funded cashback (post-window base, cover-mode base, and MUCM) is **excluded**.

**Guardrail C — Merchant Total-Cost Disclosure**

A transparency guardrail (not a platform-economics cap): the merchant sees the total merchant cost as a percentage of MNS before activation or settlement (§7.2).

**Guardrail D — Aggregate Launch Subsidy Budget (new)**

```
Σ Aura_Funded_UCB per month ≤ Launch_Subsidy_Budget
```

`Launch_Subsidy_Budget` is a Phase 4 pilot parameter with a **hard ceiling of EGP 3,000,000/month** unless amended by Phase 3. When exhausted, Aura-funded Promo base cashback pauses for **new** transactions in Promo Windows (UI: "launch offer currently at capacity; resumes next month"). Merchant-funded cashback (post-window base and MUCM) continues uninterrupted. This is the aggregate brake; it is not a per-user control.

**Per-Merchant Aura Launch Budget**

```
Σ Aura_Funded_UCB per merchant per calendar month ≤ EGP 50,000
across all user–merchant Promo Windows at that merchant
```

This bounds merchant-level exposure to collusion and to a single high-volume merchant consuming the platform-wide budget. When a merchant reaches the cap, Aura-funded Promo cashback pauses for that merchant for the remainder of the calendar month across the affected customer Promo Windows; it resumes the next calendar month for any pair still inside its window. The merchant may enable “cover mode” (merchant-funded base) to continue offering cashback during the pause. The cap does not shorten any pair's three-month window and does not affect merchant-funded base after a pair's window.

**Guardrail Priority Rule**

A, B, and D must all be satisfied. If their application conflicts in an edge case, **the stricter constraint applies**. No merchant cashback configuration, promotional campaign, subscription, or any other platform mechanism may cause any guardrail to be violated. The per-merchant budget is a sub-bound of D, not a separate guardrail.

### 2.3 Verification of Guardrail Compatibility

The maximum standard Aura-funded allocation is the Promo Window base cashback: 45% of POF (worst case when CEM = MNS, i.e. MNS ≤ EGP 100,000; for larger MNS the CEM cap makes cashback a *smaller* percentage of actual POF, so the worst case is bounded by the ≤ EGP 100,000 case).

| Component | Pair's Promo Window (business) | After Promo Window (business, enabled) | Individually listed | PP-funded portion |
|---|---|---|---|---|
| Aura-funded UCB | 45.0000% of POF | 0% | 0% | 0% |
| Other platform-funded incentives | 0% (5% headroom reserved) | 0% | 0% | 0% |
| **Total platform-funded** | **45.0000%** | **0%** | **0%** | **0%** |
| PTC before other incentives | 55.0000% of POF | 100.0000% of POF | 100.0000% of (0.70×) POF | 100.0000% of POF |

Every category floor in §3.1 equals exactly 50% of its business POF rate (floor = POF ÷ 2), and the individual floor scales identically. Therefore:

- Inside the Promo Window: PTC = 55% of POF ≥ 50% floor ✓, and 45% ≤ 50% cap ✓
- After the Promo Window: PTC = 100% of POF ≥ 50% floor ✓, and 0% ≤ 50% cap ✓
- Individually listed: PTC = 100% of applicable POF ≥ scaled floor ✓
- PP-funded portion: PTC = 100% of POF ≥ 50% floor ✓, and 0% platform-funded ✓

Both per-transaction guardrails pass, with a 5%-of-POF margin while Aura funds Promo base cashback. Aggregate Guardrail D and the per-merchant Aura budget bound platform exposure across transactions. **Any future platform-funded incentive must be independently checked against A, B, and D before approval** and may not consume more than the reserved 5% headroom without a Phase 3 amendment.

### 2.4 Virtual Card POS Validation

Virtual card POS transactions at signed business merchants are economically identical to in-app transactions: same MNS, POF, CEM, CFEM, cashback calculation, pair-window funding logic, guardrails, and PP classes. The only additional cost is the card issuer fee charged by the CBE-licensed partner, treated as a **pass-through cost** (gateway-equivalent), recorded in the Payment Clearing sub-ledger, and excluded from PTC and guardrail calculations (§17).

### 2.5 Platform Points (PP) — Unit Definition

PP is a **virtual item** — a limited, revocable license to use a digital item inside Aura. It is not currency, e-money, a security, property, or a claim on any external cash balance.

| Attribute | Value |
|---|---|
| Unit | 1 PP = EGP 1 for internal pricing, display, and accounting only; no monetary value outside the app and no guaranteed external conversion |
| Storage | Integer piasters (`BIGINT`); integer PP for displays where appropriate |
| Arithmetic | Decimal; no floating point |
| Display | `EGP X.XX` equivalent inside the app (MVP); PP quantities may also be shown |
| Foreign display | Indicative at daily reference rate (display only; never a guaranteed conversion). No fixed peg to any non-EGP currency. |
| Classes | `PROMO_PP` (Aura-funded launch cashback), `FUNDED_PP` (merchant-funded cashback), `PURCHASED_PP` (user-bought PP; Stage 2, licensing-gated). Internal classes are not separate wallets; the user sees one spendable PP balance. |
| Visible balances | **PP balance** (spendable) and, after a gift conversion, a separate **Payout Balance (EGP)**. Payout Balance is not PP and is not spendable. |
| Issuance | PP: eligible cashback (Promo or Funded) or a user purchase (Purchased PP, Stage 2). Payout Balance (EGP): finalized gift/donation conversion only (§14.4). |
| Class immutability | A PP's class never changes to another PP class through spend, gift, donation, or correction. A gift converts PP to Payout Balance; it never credits PP to the recipient. |
| Promo PP expiry | **24 consecutive months of account inactivity**, with prior notice (§14.6). |
| Funded PP / Purchased PP expiry | **No time-based expiry while the account remains open and in good standing.** Unused Purchased PP does not expire while the account is active and in good standing. |
| Account closure forfeiture | On deletion (after the 30-day grace period), ban, or termination, remaining PP balances are forfeited without refund, subject to applicable mandatory law. Payout Balance treatment is in §2.8 and §14.4. |
| Payout Balance expiry | No time-based expiry while the account is open and in good standing; closure/termination, unclaimed-property law, and partner rules apply. |
| Breakage | Never planned revenue. Promo expiry is a liability reduction; forfeiture is recognized only when legally final, never forecast as revenue. |
| Cash-backed | Always. Promo/Funded PP by the PP Redemption Reserve or licensed partner; Purchased PP by the licensed issuer/prepaid structure; Payout Balance by the licensed remittance/safeguarding partner. No unfunded liability (§4.5). |

### 2.6 PP Allocation, Spending Order, and Class Rules

**Allocation.** Every cashback credit enters PP at the moment it is finalized (settlement-eligible state, §4.4). There is no intermediate wallet and no overflow. The credit lands as `PROMO_PP` or `FUNDED_PP` per §2.1's funding-source mapping. `PURCHASED_PP` arises only from a completed user purchase (Stage 2).

**Spending order.** When a user pays with PP, the system consumes **Promo PP first, then Funded PP, then Purchased PP**. This consumes the expiring class first, then preserves the refundable Purchased class longest. The UI does not surface the order; it surfaces the resulting spendable PP balance and, separately, any Payout Balance.

**Partial payment.** A transaction may be paid partly in PP and partly by card. The card-funded share determines CFEM and therefore cashback (§2.1). Example: EGP 400 ticket, EGP 250 PP + EGP 150 card → cashback computed on EGP 150 only. The merchant receives MNS in full; the POF is computed on MNS in full.

**No cashback on PP-funded purchases.** A purchase paid wholly or partly in PP earns cashback on the card-funded portion only. This applies to every channel (in-app, POS), every PP class, and every seller type. Rule: Invariant 26.

**Class immutability inside the PP wallet.** A Promo PP lot never becomes Funded PP or Purchased PP; a Funded PP lot never becomes Promo or Purchased; a Purchased PP lot never becomes Promo or Funded. Refund/correction reversals restore the exact original class and lot. This rule governs the PP wallet only.

**No PP-to-PP transfer.** PP is non-transferable except through the designated virtual gifting/donation flow. On finalization of a gift or donation, the sender's PP is debited and extinguished, and the recipient receives only a **Payout Balance (EGP)** at `gift_amount × (1 − conversion_commission_rate)`; no PP is credited to the recipient and no PP class is preserved. The only exception is a declined/timed-out gift or donation, which returns the exact original PP lots to the sender.

**One-way conversion.** Payout Balance cannot be converted back into PP, transferred to another user, spent at merchants, or used to fund gifts. It can only be withdrawn at Stage 2 to the verified recipient's own supported payout method after KYC/AML and holds.

**Prohibited transfers.** No free-form P2P transfer, resale, trading, or third-party purchase of PP. PP moves between users only as a gift or donation that converts to Payout Balance. Invariant 28.

**No property interest in third-party markets.** Any attempt to sell, trade, or buy PP outside Aura's designated flow is a terms violation and may result in balance revocation, freezing, or permanent ban.

### 2.7 Virtual Items Policy (PP and Payout Balance)

This policy governs how users buy, hold, use, gift, refund, and lose PP. It is the user-facing policy statement; the remaining sections define the operating and accounting rules.

**Ownership & No Cash Value**
- **Not real currency:** PP is a digital item with **no monetary value outside the app**. Users do not own PP as property; they receive a limited, revocable, non-transferable license to use it inside the platform.
- **No direct withdrawals:** PP cannot be exchanged back for real cash, transferred to a bank account, or used to pay for anything outside Aura's ecosystem.
- **No external ownership or resale:** PP is not a security, deposit, or e-money balance; no third-party resale or trading market is authorized.

**Purchasing & Pricing**
- **Eligibility:** users must be **18 years or older** (or the age of majority in their country; **19+ in South Korea**) to buy PP or send gifts. Age and, where required, identity verification apply.
- **Platform pricing differences:** buying through the **iOS App Store** or **Google Play** costs more than buying directly on the web because Apple and Google charge a commission (often up to 30%; smaller developers may qualify for lower rates). Web purchase prices avoid those store fees and therefore offer more value for the same amount. Store price tiers, applicable taxes, and local rules apply.
- **Spending limits:** daily or monthly purchase limits may apply depending on region, payment method, account age/history, and verification tier.
- **Taxes & FX fees:** displayed prices may exclude local taxes (such as VAT). Banks or card issuers may charge foreign-transaction or currency-conversion fees if billed in a different currency. Those third-party fees are disclosed as estimates where possible and are not Aura revenue.

**Transfers & Trading**
- **Non-transferable:** users cannot transfer, sell, trade, or gift PP directly to another user or account outside the designated gifting flow. There is no free-form wallet-to-wallet transfer.
- **No third-party sellers:** buying “discounted” PP from third-party websites, groups, or resellers violates the Terms. Accounts involved can have balances revoked, be frozen, or be permanently banned.
- **No PP gifts to self:** self-gifting, self-donation, gift rings, and collusive conversion are prohibited.

**Gifting & Payout Conversion (How Recipients Cash Out)**
- **One-way conversion:** the only way PP becomes withdrawable value is when sent as a virtual gift or donation to another eligible account. PP itself is never directly withdrawn.
- **Conversion & commission:** on finalization, the gift/donation converts into a **Payout Balance (EGP)** in the receiving account (TikTok Diamonds analogue). Aura takes a conversion commission, default **50% of the original value** (all-in), deducted before the recipient credit. Changing the commission rate applies prospectively to future conversions with notice; it does not change PP already spent or Payout Balance already credited.
- **Payout requirements:** recipients can withdraw via supported methods (such as PayPal or bank transfer) only after meeting the minimum threshold (EGP 100), passing identity verification/KYC and AML review, and clearing origin holds. The recipient must be 18+ (or local age of majority; 19+ in South Korea).
- **Processor fees:** payment processors and banks may apply their own withdrawal, receiving, or FX fees. Aura does not add a separate withdrawal fee; the 50% conversion commission is the only Aura conversion charge.
- **No spending or re-transfer of Payout Balance:** Payout Balance is not PP, cannot be spent at merchants, cannot fund gifts, and cannot be transferred to another user.

**Refunds & Chargebacks**
- **Generally final:** all purchases are considered final and non-refundable, except where required by local law (e.g., statutory rights in the EU/UK if unused).
- **Where to request a refund:** for **Apple App Store** or **Google Play** purchases, users must request refunds directly through Apple or Google; Aura cannot refund app-store purchases itself. For **web purchases**, users submit a ticket through Aura support.
- **Unspent balance only:** refunds are rarely approved if the PP has already been spent, gifted, or converted. Where approved, refunds return to the original payment method, less any non-refundable third-party fees and FX differences.
- **Chargeback penalties:** if a user disputes a charge with their bank or card issuer (chargeback) instead of using official support, Aura may freeze balances, place the account in a negative balance, recover the debt, or permanently ban the account.
- **Store refund effect:** when a store approves a refund for Purchased PP, Aura reverses the corresponding unspent Purchased PP and adjusts the related reserve/partner records.

**Expiration & Account Termination**
- **No time-based expiry for Purchased PP (and Funded PP) while active:** unused Purchased PP does not expire while the account remains active and in good standing. Funded PP likewise has no time-based expiry while active.
- **Promo PP expiry:** Promo PP expires after **24 consecutive months of account inactivity**, with prior notice (in-app and/or email/SMS). Logging in or completing an eligible account action resets the inactivity clock before expiry.
- **Forfeiture on ban or deletion:** if a user deletes their account (after the 30-day cancellation/grace period where offered), or if Aura bans or terminates an account for violating guidelines or the Terms of Service, remaining PP balances are forfeited without refund, except where mandatory law requires otherwise.
- **Payout Balance on closure:** converted Payout Balance is a separate monetary obligation. On deletion or ban it is frozen and handled under the licensed remittance partner's rules and applicable law; forfeiture applies only to the extent legally permitted. Holds, KYC, and fraud review still apply.
- **No refund after forfeiture:** forfeiture on termination is not a refund event and does not reverse completed purchases or conversions.

**Policy Changes**
- Aura reserves the right to change pricing, adjust gift-to-payout conversion rates, add or remove features, and modify this Virtual Items Policy at any time. Changes apply prospectively with notice where required by law or the Terms; they do not retroactively change value already credited to Payout Balance or completed transactions.

### 2.8 Payout Balance (EGP) — Separate from PP

| Attribute | Value |
|---|---|
| Nature | A separate EGP monetary ledger balance representing converted, finalized gift/donation proceeds owed to the recipient, subject to KYC, AML, holds, and partner rules |
| Unit / storage | EGP; integer piasters (`BIGINT`); never displayed or treated as PP |
| Creation | Only by finalized gift/donation conversion (§14.4). Cannot be bought, transferred, gifted, or topped up |
| Conversion commission | `Conversion_Commission = Gift_Amount × conversion_commission_rate`, default 50% all-in, recognized on finalization; recipient credit = `Gift_Amount − Conversion_Commission` |
| Use | Withdrawal only, to the verified recipient's own supported PayPal/bank account at Stage 2; not spendable at merchants; not convertible back to PP |
| Transferability | None. No P2P transfer, gifting, or assignment |
| Minimum withdrawal | EGP 100 |
| Withdrawal availability | OFF at MVP; Stage 2 after KYC/AML and origin holds (§14.4). At MVP a converted balance may accrue if legal confirms that accrual is permissible; otherwise gifting/conversion defers to Stage 2 |
| Fees | No separate Aura withdrawal fee. The 50% conversion commission is all-in. Licensed payout partners may charge actual withdrawal/FX fees, disclosed before confirmation; those are pass-through, not Aura revenue |
| Holds | Origin-specific lots: Purchased-origin T+30 · Funded-origin T+21 · Promo-origin T+14; mixed-source gifts split proportionally and each lot matures under its origin hold; donations also carry a 7-day decline window |
| Negative balances | Chargeback reversal, fraud, or erroneous payout may create a negative Payout Balance or debt recoverable from future payouts/PP, subject to partner rules and law |
| Cash backing | Safeguarded with the licensed remittance/payout partner; Aura does not hold customer payout funds as operating float |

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

\* Base cashback (`UCB_Gross` as % of CFEM) = category rate × 45%. Applies to business merchants only; see §3.3 for individually listed items. The customer's effective cashback as a percentage of the *full* MNS is lower whenever the CEM cap or the PP-funded share binds.

### 3.2 Rate Determination

- **Business:** `effective_pof_rate = category_rate × 1.00`. For products and listable services, the item's own category applies; services/bookings fall back to the merchant's primary category when no item category applies.
- **Individually listed item:** `effective_pof_rate = category_rate × 0.70` (§3.3).
- **Reclassification:** if an individual account registers as a business (tax ID / business registration), new transactions move from the 0.70 multiplier to 1.00 **prospectively only**. Past transactions are not re-computed, and no cashback is granted retrospectively for individually listed transactions (§3.3). A buyer's Promo Window at that merchant is keyed to the verified merchant identity and runs from the pair's first qualifying completed transaction while the merchant is a verified business; it is never backdated across individual-seller transactions.
- No effective POF may exceed 8.5% (C1/C2) or fall below the scaled C11 individual rate of 1.75%.
- Subscription plans do not change POF in any way. There is no subscription discount axis in the rate model (§9).

### 3.3 Individual (Non-Company) Seller Rules

| Attribute | Value |
|---|---|
| Definition | An item listed by a user with **no** commercial registration, business tax ID, or VAT registration on file |
| `seller_multiplier` | 0.70 (business: 1.00) |
| Effective POF | `category_rate × 0.70` — e.g. vehicle at C10 → 3.0% × 0.70 = 2.1%; real estate at C11 → 2.5% × 0.70 = 1.75% |
| Guardrail A floor | The category floor scales to 0.70 × (e.g. C11 → 0.875%) |
| **Cashback** | **None. `UCB_Gross = EGP 0` and `MUCM = EGP 0` for every individually listed transaction, regardless of amount, category, or channel (in-app or POS)** |
| **Promo Window** | **None. There is no three-month Aura-funded Promo Window for individual sellers** |
| Scope | Goods (**including general owned items such as phones and laptops**, Decision #214), vehicles, and real estate listings; not professional services (services imply a business) |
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
| Base cashback calculation | 45% of POF applied to CFEM: `UCB_Gross = CFEM × effective_pof_rate × 45%` |
| Credited form | Platform Points (PP), 1 PP = 1 EGP internal pricing/accounting unit |
| Class — Aura-funded base | `PROMO_PP` (inside each pair's Promo Window, while Aura funding is available) |
| Class — merchant-funded base | `FUNDED_PP` (after the pair's Promo Window if enabled; cover mode during an Aura budget pause) |
| Class — MUCM | `FUNDED_PP` (merchant-funded, any period, if opted in) |
| Promo Window | Tracked **per user, per merchant**: first three calendar months from the pair's first qualifying completed transaction (§4.2) |
| After the Promo Window | Merchant funds base cashback and optional MUCM **only if cashback is enabled**; default disabled |
| Default merchant match (MUCM) | 0% |
| Default cashback state after the Promo Window | **Disabled** |
| User-facing monthly cashback cap | **None** (retired; see §4.4 and §22) |
| Per-user risk ceiling | EGP 250,000/month, EGP 1,000,000/year total accrual (anti-fraud; §22) |
| Minimum transaction for cashback | MNS ≥ EGP 150 (§23) |
| Cashback on PP-funded purchases | **None** (card-funded only; §2.6, Invariant 26) |
| Expiry — Promo PP | 24 consecutive months of account inactivity, with prior notice (§14.6) |
| Expiry — Funded PP | No time-based expiry while the account is open and in good standing |
| Withdrawal | PP is never directly withdrawable. A finalized gift/donation credits a separate Payout Balance (EGP); Payout Balance withdrawal is **OFF at MVP**, Stage 2 after KYC/AML and holds (§14.4) |
| Transfer between users | Gifts and donations only (convert to recipient Payout Balance; no PP credit, no free-form P2P transfer) |

### 4.2 The User–Merchant Promo Window (per user, per merchant)

**Definition.** A **Promo Window** is a three-calendar-month Aura-funded window keyed to a specific `(user_id, merchant_id)` pair at a verified **business** merchant. It replaces the earlier merchant-wide Active Merchant Month funding clock.

**Start trigger.** The window starts at the timestamp of the pair's first qualifying completed transaction:

```
MNS ≥ EGP 150
AND Transaction reaches COMPLETED
AND Merchant is an active verified business merchant at transaction time
AND Transaction is not fraud-flagged
```

A later refund or chargeback of that first transaction does not reset or extend the window; cashback on the refunded transaction is clawed back under §21. A transaction refunded before completion never starts a window. A fraud-proven transaction does not start a valid window; if fraud is confirmed later, the window may be voided for affected benefit and PP clawed back.

**Duration and month index.**

```
promo_start_at = timestamp of first qualifying completed transaction
promo_end_at   = promo_start_at + 3 calendar months   (end-of-month clamp where applicable)
promo_month_index = 1, 2, or 3 while timestamp < promo_end_at
                    4+ at and after promo_end_at
```

The window is **calendar-time**, not “three active months.” It does not pause, stretch, or restart if the customer does not transact. This guarantees each user a full three-month window at each business merchant, subject only to the published Aura budget pauses in §2.2.

**Per-pair state record.**

| Field | Type | Meaning |
|---|---|---|
| user_id | UUID | Verified user identity (deduplicated across devices, payment instruments, and KYC) |
| merchant_id | UUID | Verified merchant/business identity |
| first_qualifying_txn_id | UUID | Transaction that started the window |
| promo_start_at | TIMESTAMPTZ | Start timestamp |
| promo_end_at | TIMESTAMPTZ | Start + 3 calendar months |
| status | ENUM | `ACTIVE`, `EXPIRED`, `VOIDED_FRAUD` |
| created_at / updated_at | TIMESTAMPTZ | Audit timestamps |

`(user_id, merchant_id)` is the primary key. The record is immutable except for the fraud-void state and audit append; snapshots are taken at transaction time.

**Clock rules.**

1. The window is keyed to the verified user identity and verified merchant identity (business/tax registration, payout account, and verified owner). Re-registering, adding branches, changing display names, changing devices, or opening new accounts does not restart the window for the same identities.
2. The clock starts at the pair's first qualifying completed transaction, not at user signup or merchant onboarding.
3. **Every pair has its own clock.** A user may be in month 2 with Merchant A (Aura-funded Promo PP) while already in month 5 with Merchant B (merchant-funded only if B has enabled cashback).
4. The window runs for three calendar months regardless of whether the pair transacts in months 2 or 3. The clock value used for any transaction is the stored, historical `promo_start_at`/`promo_end_at` snapshot at transaction time — versioned and auditable — never recomputed from the current calendar date alone.
5. After `promo_end_at`, Aura-funded base cashback for that pair is EGP 0. Base cashback and MUCM are then merchant-funded only if the merchant has enabled cashback (or cover mode applies during an Aura budget pause).
6. The window does not reset if the merchant enables/disables cashback or MUCM, changes subscription plan, or is suspended and later reactivated (provided the suspension was not for fraud).
7. **Anti-reset / fraud void:** fraud-proven attempts to reset a pair's window (new accounts, devices, or merchant identities) void Promo benefits for affected transactions and may claw back Promo PP; affected accounts may be frozen or banned (§22).
8. **Merchant enablement does not displace Aura.** While Aura Promo funding is available for a pair inside its window, Aura remains the base funder and the merchant may fund MUCM only. Merchant-funded base applies to that pair only after its window ends, or during an Aura budget pause as cover-mode funding.
9. **Budget pauses.** The per-merchant Aura budget (EGP 50,000/month across all customer Promo Windows) and Guardrail D can pause Aura Promo base for the remainder of a calendar month. A pair's window does not reset or extend; Aura funding resumes next month if the pair is still inside its window. The merchant may enable cover mode to fund base + MUCM during the pause.
10. **Transition visibility.** The merchant dashboard displays the number of customers currently inside Promo Windows, the number rolling off in the next 30 days, and Aura budget used/remaining. It prompts the merchant to pre-enable merchant-funded cashback no later than 30 days before the earliest customer window ends, with a projected merchant cost at its category mix and MUCM setting. The customer-facing app discloses that the three-calendar-month Aura cashback window applies per user–merchant pair and that post-window cashback depends on merchant enablement.

### 4.3 Cashback funding lifecycle

**Inside a pair's Promo Window.**

```
UCB_Gross = CFEM × effective_pof_rate × 45%
MUCM      = UCB_Gross × merchant_match_rate        (default merchant_match_rate = 0%)
Apply risk-ceiling truncation (§2.1) → Base_Credited, MUCM_Credited

IF Aura Promo funding is available for this transaction
   (window active, per-merchant Aura budget and Guardrail D not exhausted):
    Aura_Funded_UCB     = Base_Credited              → PROMO_PP
    Merchant_Funded_UCB = MUCM_Credited              → FUNDED_PP   (if any)
ELSE (Aura budget paused):
    IF merchant_cashback_enabled (cover mode):
        Aura_Funded_UCB     = EGP 0
        Merchant_Funded_UCB = Base_Credited + MUCM_Credited → FUNDED_PP
    ELSE:
        Aura_Funded_UCB     = EGP 0                  # base promo pauses; not generated
        Merchant_Funded_UCB = MUCM_Credited          → FUNDED_PP   # previously opted-in MUCM continues, subject to risk ceiling
```

When Aura funding is paused and cover mode is off, the base is not generated, not charged to Aura, and cannot be carried forward; the pair's window still runs on its original calendar. Any merchant MUCM already opted in is merchant-funded and continues, subject to the same risk ceiling and reserve rules.

**After the pair's Promo Window (month 4+).**

```
IF merchant_cashback_enabled:
    UCB_Gross = CFEM × effective_pof_rate × 45%
    MUCM      = UCB_Gross × merchant_match_rate
    Apply risk-ceiling truncation → Base_Credited, MUCM_Credited
    Aura_Funded_UCB     = EGP 0
    Merchant_Funded_UCB = Base_Credited + MUCM_Credited   → FUNDED_PP
ELSE:
    UCB_Gross = EGP 0   MUCM = EGP 0   UCB_Final = EGP 0
```

The merchant must explicitly enable cashback. Enabling takes effect **prospectively from the next eligible transaction** after the setting's effective timestamp (§5.2); completed transactions are never repriced. During a Promo Window, enabling cashback puts the merchant into cover mode for Aura-paused transactions and applies normally to pairs already past their windows; it does not displace Aura funding while Aura funding is available.

**Merchant cashback as an advertising mechanism.** After a pair's Promo Window, merchant-funded cashback is an optional commercial instrument the merchant may use to attract repeat customers, encourage repeat purchases, differentiate from competitors, and improve retention. The merchant bears the full associated expenditure, recorded and disclosed per §7. **The merchant is charged for every PP it funds at generation:** MUCM in any period; base + MUCM after the pair's window; base + MUCM in cover mode during an Aura pause. Aura-funded Promo base inside a normal window is an Aura expense.

**PP-funded purchases.** Any PP-funded portion of a transaction earns no cashback. The merchant receives MNS in full and pays POF in full, with zero cashback liability on that portion. This makes PP-funded sales the merchant's best-margin channel and is the correct pitch in §7.

### 4.4 Cashback liability controls

1. **Tiered per-transaction CEM cap** (§2.1).
2. **Per-user risk ceiling:** EGP 250,000/month and EGP 1,000,000/year of *total* cashback accrual (Promo + Funded). This replaces the retired 20,000 EGP cap. It is framed in §22 as an anti-fraud control, never as a cashback mechanic. **No user-facing monthly cashback cap exists.**
3. **Settlement eligibility:** cashback is finalized only after the underlying transaction reaches the required settlement state (§19). No cashback is credited on failed, refunded-before-settlement, charged-back, or fraud-flagged transactions.
4. **Program limits pause future generation; they do not void credited PP.** When the risk ceiling, Guardrail D, or the per-merchant Aura budget binds, *future* generation for the affected transaction or period pauses. A single-transaction truncation means the excess is not generated and not charged to the merchant; it is not owed and not carried forward. Disclosed expiry, refund/chargeback clawback, fraud action, and closure forfeiture operate under §§2.7, 14.4–14.6, and 21.
5. **No cashback on PP-funded purchases** (Invariant 26).
6. **Reserve funding.** Every credited PP is backed at generation: merchant-funded PP is deducted at source settlement into the PP Redemption Reserve; Aura-funded PP is expensed and funded into the reserve in the same period (§4.5). No reserve, no issuance.
7. **Monthly allowance restoration on full reversal within the same calendar month:** the credited PP is clawed back and the risk-ceiling headroom is restored. Reversals landing in a later month claw back the PP but do not restore a closed month's risk-ceiling headroom (settlement mechanics in §21).
8. **Window-keyed controls:** each credit snapshots the pair's `promo_start_at`/`promo_end_at`, `promo_month_index`, merchant cashback-enabled state, and Aura budget availability. Reclassification, re-registration, or device changes never merge or reset pair windows.

### 4.5 PP Accrual, Reserve, Payout Safeguarding, and Issuer Funding

PP is never an unfunded liability. Every PP credited is backed by cash or by a deduction at settlement; Payout Balance is held with a licensed payout partner.

**Merchant-funded PP (MUCM in any period; post-window base; cover-mode base + MUCM).**
- Deducted at source settlement into a segregated **PP Redemption Reserve** account held with the licensed payment/issuer partner.
- Recorded in the PP Ledger as `PP_RESERVE_DEPOSIT` with `funding_source = MERCHANT`.
- Removed from the merchant's settlement; the merchant's statement itemizes it as `MERCHANT_BASE_UCB` or `MUCM`.

**Aura-funded PP (Promo base inside a pair's window).**
- Expensed at generation.
- Transferred into the PP Redemption Reserve in the same accounting period.
- Recorded in the PP Ledger as `PP_RESERVE_DEPOSIT` with `funding_source = AURA`, and in the Platform Ledger as `AURA_UCB_EXPENSE`.

**Purchased PP (Stage 2, licensing-gated).**
- Sold through the web payment partner or Apple/Google in-app purchase. Store commission, payment fees, taxes, and FX are recorded in Payment Clearing / Tax Ledger; Aura receives net proceeds per the applicable store/partner statement.
- The outstanding purchased balance is held with the CBE-licensed issuer/prepaid partner as safeguarded value, not on Aura's operating balance sheet. Aura mirrors entitlements; the issuer/partner holds the float.
- Recorded in the PP Ledger as `PP_TOPUP` / `PP_ISSUER_MIRROR_DEPOSIT` with the issuer or store reference. Purchased PP is refundable only to the original payment method for unspent balance (§14.5, §21).

**Gift/donation conversion to Payout Balance.**
- On finalization, sender PP is extinguished with its reserve backing. The gross gift amount splits:
  - `Conversion_Commission = Gift_Amount × conversion_commission_rate` (default 50%) → Platform Ledger `GIFT_CONVERSION_COMMISSION_REVENUE` (VAT where applicable).
  - `Payout_Credit = Gift_Amount × (1 − conversion_commission_rate)` → recipient's Payout Balance, held with the licensed remittance/safeguarding partner.
- The reserve backing attributable to the Payout Credit is transferred to the safeguarded payout account; the commission portion releases to Aura's operating account as revenue. Ledger entries: `PP_GIFT_CONVERSION_DEBIT` / `PP_RESERVE_RELEASE` on the PP side; `PAYOUT_CREDIT_FROM_GIFT_FINAL` on the Payout Balance Ledger; commission revenue on the Platform Ledger (§§20.3, 20.8).
- No Payout Credit may be booked without matching reserve/safeguarding funds. Declined or timed-out gifts reverse the conversion and restore the sender's original PP lots.

**Payout withdrawal (Stage 2).**
- Payout Balance debit → hold check → KYC/AML check → licensed remittance/payout partner pays the recipient's verified PayPal or bank account.
- Recorded as `PAYOUT_WITHDRAWAL_RESERVED` then `PAYOUT_WITHDRAWAL_PAID` with the partner reference. Processor/bank fees and FX are pass-through, disclosed before confirmation; Aura adds no separate withdrawal fee.
- No Aura-held float; the licensed partner safeguards customer funds.

**Redemption (PP spend at merchant).**
- When PP is spent at a merchant, the corresponding reserve cash is released to Aura's operating account (as reimbursement of the PP liability extinguished) and recorded as `PP_RESERVE_RELEASE`; the merchant settlement then pays the merchant MNS minus POF/VAT/gateway (§19).

**Promo PP expiry / forfeiture.**
- When Promo PP expires after 24 consecutive months of account inactivity with prior notice, the PP liability is debited and reserve cash released; the effect is a liability reduction, not revenue.
- When PP is forfeited on legally final account closure/ban, the liability is extinguished only when final and in accordance with law; it is never forecast as revenue.

**No reserve, no issuance.** A transaction that would credit PP without a matching reserve deposit (or issuer mirror, for Purchased PP) is blocked. This is the control that makes the PP liability investor-defensible and is Invariant 29.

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
Class = FUNDED_PP (always)
```

The merchant independently chooses and changes its rate through merchant configuration, subject to §5.2. MUCM is available to business merchants both inside and after a pair's Promo Window, including cover mode; for individually listed items and PP-funded portions, MUCM is always EGP 0. A merchant opting into MUCM during a pair's Promo Window funds only MUCM while Aura Promo base is available; if Aura funding pauses and cover mode is off, the already opted-in MUCM may continue as merchant-funded cashback subject to the risk ceiling.

**Presentation rule.** Internally MUCM is defined as a percentage of base UCB. In every merchant-facing surface it must also be presented as (a) the resulting **total customer cashback as a percentage of MNS** and (b) a worked EGP example. Reference values at 100% MUCM: C1/C2 total 7.65% of eligible MNS; C3 total 7.20%; C11 total 2.25%. The formula remains single-source (§2.1) — presentation never changes calculation.

### 5.2 Configuration governance

- Match-rate and cashback-enabled settings are **versioned with effective timestamps**. Each transaction snapshots the configuration in force at transaction time; later changes apply prospectively only.
- A merchant may additionally set an optional **monthly cashback budget cap** (advertising-budget control). When the cap is reached in a calendar month, further cashback generation for that merchant pauses (customer-facing surfaces show no cashback offer for that merchant) until the next month or until the merchant raises the cap. The budget cap never reduces cashback on transactions already completed.
- MUCM may be run as a time-boxed campaign uplift (temporary higher `merchant_match_rate` with start/end timestamps), subject to the same versioning and budget controls.
- **Merchant charge depends on funding source, not on the Promo/Funded label.** The merchant is charged at generation for every PP it funds: MUCM in any period; base UCB + MUCM after the pair's Promo Window; and base UCB + MUCM in cover mode during an Aura budget pause. The merchant is not charged for Aura-funded Promo base or for PP-funded sale portions. The merchant's monthly budget cap bounds its own exposure.
- **Gift conversion.** Converting PP to a recipient's Payout Balance does not create a new merchant charge: the merchant (or Aura) already funded the PP's reserve at generation. Any clawback of merchant-funded PP after a merchant refund follows §21.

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

**Business merchant — transaction with a pair inside its Promo Window (Aura Promo funding available):**

```
Gross Sale − Merchant Discount = MNS
Total merchant cost = POF + VAT on POF + Gateway Fee + MUCM (if opted in)
(Aura funds base cashback separately as Promo PP; it is not a merchant charge)
(Merchant-funded MUCM is deposited into the PP Redemption Reserve at settlement)
```

**Business merchant — transaction with a pair inside its Promo Window during an Aura budget pause:**
- If the merchant has enabled cover mode: merchant cost includes Base UCB + MUCM (both Funded PP); POF + VAT + gateway as above.
- If cover mode is off: Aura base pauses and is not generated; any already opted-in MUCM continues as merchant-funded Funded PP.

**Business merchant — transaction with a pair after its Promo Window (month 4+):**

```
IF cashback enabled:
    Total merchant cost = POF + VAT on POF + Gateway Fee
                        + Base UCB + MUCM (if opted in)
    (Both base UCB and MUCM are deposited into the PP Redemption Reserve at settlement)
ELSE:
    Total merchant cost = POF + VAT on POF + Gateway Fee
```

**Individually listed item (any period):**

```
Total seller cost = POF (at 0.70×) + VAT on POF + Gateway Fee
(No cashback charge of any kind)
```

**PP-funded sale (any period, any seller, any class):**

```
Total merchant cost = POF + VAT on POF + Gateway Fee
(No cashback cost on the PP-funded portion — the merchant's best-margin channel)
```

Merchant-funded cashback, when charged, is deposited at settlement (§19) and itemized on the merchant statement. A recipient's gift conversion to Payout Balance does not add a merchant charge: the PP reserve was already funded at generation.

### 7.2 Guardrail C — Merchant total-cost disclosure

No merchant cashback configuration may be activated, and no transaction may settle, unless the merchant-facing breakdown shows the **total merchant cost as a percentage of MNS** for that transaction (POF + VAT-on-POF excluded from the % display but shown in EGP + gateway + merchant cashback), for the merchant's current settings. The per-category maxima at 100% MUCM are restated here for completeness:

| Category | POF (% MNS) | Inside Promo Window, MUCM 100% | After Promo Window, enabled, MUCM 0% | After Promo Window, enabled, MUCM 100% |
|---|---|---|---|---|
| C1 / C2 | 8.5% | 12.325% | 12.325% | 16.150% |
| C3 | 8.0% | 11.600% | 11.600% | 15.200% |
| C4 / C5 | 7.0% | 10.150% | 10.150% | 13.300% |
| C6 / C7 | 6.0% | 8.700% | 8.700% | 11.400% |
| C8 | 5.0% | 7.250% | 7.250% | 9.500% |
| C9 | 4.0% | 5.800% | 5.800% | 7.600% |
| C10 | 3.0% | 4.350% | 4.350% | 5.700% |
| C11 | 2.5% | 3.625% | 3.625% | 4.750% |

(Percentages of MNS, before VAT on POF and gateway fee. “After Promo Window, MUCM 0%” equals “Inside Promo Window, MUCM 100%” in merchant cost because the merchant then funds the base that Aura previously funded.)

The PP split (Promo vs Funded) is shown on the merchant statement as a memorandum line but is not a separate merchant cost axis — the merchant pays for MUCM inside a normal Promo Window, and for base + MUCM after the window or in cover mode.

### 7.3 Radical transparency rules (incorporated from Phase 3.3)

- **TRA-001 Price Parity:** the displayed user price equals the merchant's in-store price for the same item, unless the merchant explicitly publishes a discounted activity price.
- **TRA-002 No Hidden Fees:** every user-facing charge is visible before payment authorization, including the gift/donation conversion commission and any pass-through processor or FX fee at payout. There is no separate Aura withdrawal fee.
- **TRA-003 Delivery Fee Separation:** delivery fees are separate line items, never embedded in item prices (§13).
- **TRA-004 No Aura Markup on Delivery:** third-party rider fees are pass-through (§13).
- **TRA-005 Honest Delivery Expectation:** where a third-party (BBM) rider is used, the user is told before payment that times may exceed merchant-delivered orders.
- **TRA-006 Merchant Financial Breakdown:** every merchant transaction view shows MNS, POF, VAT, gateway fee, merchant-funded cashback (base UCB where merchant-funded, and MUCM, each as its own line), refunds, net payout, and the PP reserve deposit. Inside a pair's Promo Window, Aura-funded base cashback is shown as a memorandum line (EGP 0 merchant charge). The dashboard shows the pair-window mix in aggregate (customers inside Promo Windows, rolling off in 30 days, Aura budget used/remaining).
- **TRA-007 Sponsored Labeling:** sponsored placements are visibly labeled in all discovery surfaces (§10).
- **TRA-008 User Reward Visibility:** users see the PP amount in EGP; Aura's internal percentages and funding source are not shown to the user. Converted Payout Balance is shown separately in EGP and never labeled PP.
- **TRA-009 No Surge Pricing:** no surge pricing on user-facing prices or delivery fees.
- **TRA-010 No Small-Order Penalties:** no small-order penalties on user-facing prices.
- **TRA-011 PP and Payout Balance Disclosure:** the user-facing surface shows the spendable PP balance and, separately, the Payout Balance (EGP), explaining that PP is a non-cash virtual item, that only a finalized gift/donation converts PP to Payout Balance after the disclosed commission, and that Payout Balance is withdrawable at Stage 2 after threshold, KYC/AML, and holds.
- **TRA-012 PP Expiry and Forfeiture Disclosure:** the user-facing surface states that Promo PP expires after 24 consecutive months of account inactivity with prior notice; Funded PP and Purchased PP have no time-based expiry while the account is open and in good standing; deletion (after grace), ban, or termination forfeits remaining PP without refund, except where law requires otherwise; Payout Balance is handled under §14.4 and applicable law.
- **TRA-013 Gift Conversion Commission Disclosure:** before sending a gift or donation, the user sees the sender PP debit, the conversion commission (default 50%, all-in), and the net amount the recipient will receive in Payout Balance. A change in commission rate is disclosed prospectively.
- **TRA-014 Purchased PP Pricing, Tax, Age and FX Disclosure:** before a purchase, the user sees the PP quantity, total price including applicable taxes, the in-app vs web price difference attributable to store commissions (up to 30%), any estimated card FX fee, the 18+/19+ South Korea eligibility rule, spending limits, and the store/web refund path.
- **TRA-015 Payout Withdrawal Disclosure (Stage 2):** before a payout confirmation, the user sees the Payout Balance lot available, minimum EGP 100 withdrawal, KYC tier and remaining limit, any processor/FX fee or estimate, the net amount to be received, and the supported destination (PayPal or bank account in the recipient's verified name).

Transparency rules are enforced at the Commerce and Monetization layers of the Phase 5 precedence order (Regulatory & Legal > Financial Integrity > Risk & Abuse > Data & Privacy > Commerce > Monetization & Billing > Reward > Discovery/Engagement/Social > Advertising & Promotion > Meta-Rules).

---

## 8. Economic Guardrails — Consolidated Statement

1. **Guardrail A:** `PTC_Final ≥ category_floor_rate × MNS` for every transaction (§2.2, floors in §3.1, scaled 0.70× for individually listed items).
2. **Guardrail B:** platform-funded incentives ≤ 50% of POF per transaction. Current usage: 45% while Aura funds Promo base inside a pair's window, 0% after the window, 0% for individual listings, and 0% for PP-funded portions.
3. **Guardrail C:** merchant total-cost disclosure (§7.2) — a transparency guardrail, not a platform-economics cap. A hard merchant-cost ceiling per category may be introduced by amendment only with a validation-phase decision (§27).
4. **Guardrail D:** `Σ Aura_Funded_UCB per month ≤ Launch_Subsidy_Budget`, with a hard ceiling of EGP 3,000,000/month unless amended. When exhausted, Aura-funded Promo cashback pauses for new transactions inside affected Promo Windows; merchant-funded cashback and MUCM continue.
5. **Per-merchant Aura launch budget:** `Σ Aura_Funded_UCB per merchant per calendar month ≤ EGP 50,000` across all user–merchant Promo Windows at that merchant. A sub-bound of D. A merchant may enable cover mode during a pause.
6. **Priority:** when A, B, and D conflict, the stricter applies. The per-merchant budget is subordinate to D.
7. **Reserved headroom:** the 5%-of-POF gap between the 45% Promo allocation and the 50% cap is **unallocated reserve**. No platform-funded bonus, promotion, or subsidy may be introduced against it without amending this phase and re-running the §2.3 verification.
8. **Risk ceiling (§22):** per-user total accrual ≤ EGP 250,000/month and ≤ EGP 1,000,000/year. This is an anti-fraud control, not a guardrail on platform economics.
9. **Pair independence:** each user–merchant Promo Window is independent. A merchant's enablement of cashback never shortens Aura's funding while Aura funding is available for a pair, and never extends Aura's funding after the pair's window.

---

## 9. Merchant Subscriptions

Merchant subscriptions monetize software value (tooling, analytics, support, automation) rather than transaction fees. **The subscription is not required for transaction viability, and no subscription plan changes POF, cashback, MUCM, PP class, or any rate in §3.**

| Plan | Monthly fee | Position |
|---|---|---|
| Free | EGP 0 | Business profile, basic activities/catalog, core discovery (incl. map presence, §24), basic transactions, standard analytics, basic customer interactions. Acquisition layer. |
| Growth | EGP 2,500 | Free plus: enhanced analytics, advanced activity controls, promotional campaign tools, customer insights, advanced reporting, saved audience segments, campaign/mission tooling, priority support. |
| Scale | EGP 7,500 | Growth plus: advanced analytics and Business Performance Score insights, advanced segmentation and campaign tools, AI automation access (§11 add-ons still billed separately unless contract states otherwise), multi-staff roles, multi-location foundations, priority commercial support, higher marketing limits. Primary software tier for established merchants. |
| Enterprise | Custom, minimum EGP 20,000/month | §12: multi-location, SLA, custom integrations/API, advanced AI, dedicated onboarding and account support, one-time implementation fees may apply. |

Billing follows §16.4. Downgrade/upgrade changes entitlements prospectively from the next billing cycle; they never reprice completed transactions and never affect any User–Merchant Promo Window or cashback/funding setting (§4.2).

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
- Cancellations are handled by order state, never manually: before rider commitment, delivery revenue and rider earnings are normally EGP 0 (subject to the applicable cancellation policy); after rider commitment, any rider cancellation/compensation amount justified by the operational state is recorded separately from completed-delivery revenue; merchant-caused cancellation may trigger the applicable merchant-liability or rider-compensation rules. Failed deliveries are recorded with failure reason, delivery state, rider time/effort, responsibility, and financial outcome — no party may invent additional charges. On refund of a delivery fee, the corresponding 11% Aura delivery revenue is reversed; on refund of a tip, the rider tip entry is reversed. The 11% share is recognized only on completed deliveries. Item-value refunds follow §21 and never include the delivery fee in MNS/POF recalculation.

### 13.3 Revenue registry additions

| Revenue source | Payer | Model | Status | Type |
|---|---|---|---|---|
| Delivery Platform Fee | Customer | 11% of Delivery Fee | Core (when delivery launches) | Transaction / Logistics |
| Rider Tip | Customer | 100% pass-through | Not Aura revenue | Rider compensation |

---

## 14. Social Payments — Gifts, Chat, Streaming Donations, and Gift-to-Payout Conversion

User-to-user social payments are funded in PP. They are small-pool, engagement-layer features; the conversion commission is incremental revenue and must never be required for core transaction viability.

**One-way conversion.** A finalized gift or donation debits and extinguishes the sender's PP and credits the recipient's separate **Payout Balance (EGP)** after the conversion commission. No recipient ever receives PP from a gift or donation, and no PP class is preserved or transferred. A declined or timed-out gift/donation restores the sender's exact original PP lots.

**Default conversion commission:** `conversion_commission_rate = 50%` (all-in; “typically around 50%”). The rate is versioned and disclosed before send; changes apply prospectively. VAT on the commission follows §18.

Here is the revised **§14.1** with **permanent profile unlock** replacing “access session,” and with **re-gifting required after unfollow** defined.

---

## 14.1 Chat as Payment (Gift model; Gated Content Access)

### 14.1.1 Definitions

**Verified follower (locked definition):** a follower account that is KYC Tier 1+ verified, has an account age ≥ 90 days, and is not fraud-flagged. The count used is the verified count, never a user-claimed number. The mechanical filtering method is a Phase 6/8 build detail, not a Phase 3 economic decision.

**Gated Creator:** a user whose verified follower count is ≥ 1,000.

**Full Page Content:** the creator’s full gallery/profile content beyond the non-gated preview, including gallery items, posts, and media. The platform may define the limited preview surface as a build detail.

**Access Gift:** the minimum gift required to create a Profile Unlock for a Gated Creator. The Access Gift is both the content-unlock payment and the chat-opening gift. One Access Gift covers the Profile Unlock and opens chat by default; there is no second charge to open chat.

**Profile Unlock:** a permanent entitlement for a specific sender–creator pair, created by sending the applicable Access Gift. A Profile Unlock:
- unlocks Full Page Content for that sender;
- opens chat with that creator by default;
- permits the sender to follow the creator;
- persists across sessions, page reloads, and conversation expiry; and
- remains active until a revocation event in §14.1.3(6).

“Permanent” means no expiry by time or session; it does not survive the revocation events defined below.

**Platform Subscription:** a monthly subscription paid to the Platform, not to a creator. It is a platform product, not a PP gift, and does not create Payout Credit for any creator.

### 14.1.2 Tier table

Chat price is set by the recipient’s verified follower count.

| Verified followers | Minimum Access Gift | Full Page Content / chat access |
|---|---:|---|
| < 1,000 | PP 0 (free) | Ungated; chat free |
| 1,000 – 1,999 | PP 5 | Gated; Access Gift required unless Subscriber |
| 2,000 – 3,999 | PP 10 | Gated; Access Gift required unless Subscriber |
| 4,000 – 7,999 | PP 15 | Gated; Access Gift required unless Subscriber |
| ≥ 8,000 | PP 20 | Gated; Access Gift required unless Subscriber |

The tiers are minimums; the sender may send more. Tier changes only when the verified count crosses a threshold.

### 14.1.3 Enforcement for Gated Creators

For a Gated Creator:

1. **Full Page Content is locked** for non-Subscribers who do not hold an active Profile Unlock. The non-gated preview remains visible.
2. To open Full Page Content, follow the Gated Creator, or start/open chat, a non-Subscriber sender must send the applicable **Access Gift** at or above the tier minimum, unless the sender already holds an active Profile Unlock for that creator.
3. On successful debit at initiation, the Platform must:
   - create a **Profile Unlock** for that sender–creator pair;
   - unlock Full Page Content for that sender;
   - open the chat thread by default; and
   - permit the sender to follow the creator.
4. **One Access Gift per Profile Unlock.** The sender may send more than the minimum; the excess is a voluntary gift. While the Profile Unlock is active, no additional Access Gift is required for:
   - opening Full Page Content;
   - following the creator;
   - starting or reopening chat;
   - sending the first reply after conversation expiry; or
   - any new session or page reload.
5. A non-Subscriber cannot bypass the Access Gift by following first, opening the gallery first, or opening chat first.
6. **Revocation and re-gifting after unfollow.** A Profile Unlock is revoked immediately if:
   - the sender unfollows the Gated Creator;
   - the creator blocks the sender;
   - the sender’s or creator’s account is deleted or terminated;
   - the Platform is required to revoke access by law or ToS enforcement; or
   - the sender otherwise loses access to the creator’s profile.

   If the sender unfollows the Gated Creator, the Profile Unlock is revoked, Full Page Content re-locks, and chat initiation/access returns to the gated state. **Re-following alone does not restore the Profile Unlock.** To regain Full Page Content, follow, and chat access, the sender must send a **new Access Gift** at the then-current tier minimum. This applies even if the sender previously sent an Access Gift for that creator.
7. If the creator’s verified count falls below 1,000, the account becomes ungated prospectively; no Access Gift is required while ungated. If the creator later crosses back to ≥ 1,000, an existing unrevoked Profile Unlock remains active; a revoked Profile Unlock requires a new Access Gift.
8. Tier changes apply prospectively. No retroactive charge or refund applies.

### 14.1.4 Platform Subscription bypass

A user with an active **Platform Subscription** may open Full Page Content, follow Gated Creators, and initiate chat without paying the per-profile Access Gift, subject to creator blocks and legal restrictions.

The Platform Subscription:

- is paid to the Platform and is Platform revenue;
- is not a PP gift and does not create Payout Credit for creators;
- does not create a Profile Unlock;
- does not create a follower relationship and does not count as a verified follower;
- does not change any creator’s verified follower count or tier;
- does not cancel a creator’s right to receive Access Gifts from non-Subscribers;
- does not revoke an existing Profile Unlock; and
- ends at the end of the paid billing period on unsubscribe, after which the user reverts to the per-profile Access Gift model. If the user has no active Profile Unlock for a Gated Creator, the user must send an Access Gift to regain access.

If a Subscriber voluntarily sends a gift, normal gift and Payout Credit rules apply.

### 14.1.5 Content license and platform product right

By making Full Page Content available on the Platform, the creator grants the Platform a non-exclusive license to display that content to Subscribers as part of the Platform Subscription product. The Platform owns the software, subscription product, and the right to make user content available to Subscribers under this license. This subscription access right does not transfer ownership of the creator’s content.

### 14.1.6 Funding, age, and payout timing

Funding: the sender may pay any Access Gift from any PP class (Promo, Funded, or Purchased), consumed in the §2.6 spending order. The Platform Subscription fee is separate from PP and is not a gift.

Age: the sender must be 18+ (local age of majority; 19+ in South Korea) to send an Access Gift, start a gated chat, or hold a Platform Subscription.

Timing: the sender’s PP is debited at initiation; the recipient’s Payout Credit is recognized only when the Access Gift finalizes. Platform Subscription fees do not create Payout Credit.

---

**Key replacements made:** “access session” is removed everywhere; the Access Gift now creates one **Profile Unlock** that is permanent until revocation; chat opens by default with the unlock; conversation expiry does **not** require a new Access Gift while the Profile Unlock is active; and **unfollow is a revocation event**, so re-following alone does not restore access — a new Access Gift is required.

### 14.2 Streaming donations

Any eligible user may start/schedule live streams on the map (Phase 8). Viewers donate user-chosen amounts, minimum EGP 5, from any PP class (spending order applies). Sender age eligibility is 18+ / local majority.

**Conversion and decline window:**
- At donation, the sender's PP is debited and extinguished; Aura records a **provisional** conversion at the same 50% commission rate and credits the recipient's Payout Balance as `PENDING_DECLINE` for **7 days**. The provisional credit is not withdrawable.
- If the recipient declines within 7 days, the provisional conversion is reversed, the commission is reversed, and the full original PP lots are restored to the sender.
- If not declined, the conversion becomes final on day 7, the commission is recognized as revenue, and the origin hold clock begins. Donations therefore carry a 7-day decline window followed by the origin hold (Promo T+14, Funded T+21, Purchased T+30 from finality).

Donations have no 72-hour escrow; the Payout Balance entry is provisional and non-withdrawable during the decline window.

### 14.3 Story gifts and chat escrow

- **Gifts (story gifts, chat gifts):** 72-hour escrow. Sender PP debited to PP Escrow with original class lots → recipient accepts (or first reply) → release converts the full PP amount to the recipient's Payout Balance at the disclosed commission; sender PP is extinguished. Decline or timeout within 72 hours → full return of the exact original PP lots to the sender with no commission. This is the “no ghosting” protection.
- **Chat initiation:** the minimum chat gift is debited on chat start into escrow; release/conversion happens after the recipient's first reply or on the 72-hour escrow release, whichever comes first. If the recipient never replies within 72 hours, the full gift returns to the sender in the original PP class.
- **Donations:** no escrow; provisional conversion and 7-day decline per §14.2.
- **Conversion on release:** on release, `Conversion_Commission = Gift_Amount × conversion_commission_rate` becomes revenue, and `Payout_Credit = Gift_Amount − Conversion_Commission` is credited to the recipient's Payout Balance with origin-lot holds. The recipient cannot receive the PP itself.

### 14.4 Payout Balance Conversion, Withdrawal & Licensed Remittance (Stage 2)

**Withdrawal is OFF at MVP.** It is a Stage 2 feature requiring a licensed remittance/payout partner, KYC/AML, and holds. The architecture is fully specified now so Stage 2 is a flag flip, not a redesign. At MVP, finalized gifts/donations may credit a **non-withdrawable Payout Balance** only if legal confirms that accrual is permissible; otherwise social gifting/conversion itself defers to Stage 2.

**What can be withdrawn:** **Payout Balance (EGP) only.** PP of any class is spend-only and can never be withdrawn directly. Payout Balance is not PP, cannot be spent at merchants, cannot fund gifts, cannot be transferred to another user, and cannot be converted back to PP.

**Where withdrawal runs:** through a **CBE-licensed remittance/payment services partner** supporting payout to the recipient's own verified PayPal account or Egyptian bank account. This is a separate rail from the virtual card POS issuer (NymCard semi-open prepaid is POS-only, §17.2); the card product does not provide cash withdrawal. Funds are safeguarded with the licensed partner; Aura never holds customer payout funds as operating float.

**Eligibility and age:** recipient must be 18+ (or local age of majority; 19+ in South Korea) and pass KYC/AML. Purchased PP buyers must meet the same age rule. Age/identity verification is a hard gate for purchase, gifting, and payout.

**KYC tiers (Stage 2):**

| Tier | Requirement | Withdrawal limit |
|---|---|---|
| None | No KYC | EGP 0 (cannot withdraw) |
| Tier 1 | Standard KYC: national ID, liveness/selfie match, sanctions/PEP/adverse-media screen | ≤ EGP 10,000/month |
| Tier 2 | Enhanced KYC: proof of address, source of funds/wealth, enhanced review | Higher, per partner/legal limits |

**Minimum withdrawal:** EGP 100. Minimum conversion is not separately gated; small gifts accumulate in Payout Balance. Supported payout methods: PayPal and bank transfer (country/method availability per partner).

**Fees:** **No separate Aura withdrawal fee.** The 50% conversion commission is all-in. Licensed payout partners/processors may charge actual withdrawal, receiving, or FX fees; these are disclosed before confirmation (TRA-015) and are pass-through, not Aura revenue. Aura does not set or retain FX spreads.

**Origin-specific holds (lots):** Payout Credits are tracked by origin lot. The hold clock starts at conversion finality (gift escrow release; donation day 7), and withdrawal only uses matured, KYC-cleared lots.

| Origin of PP used for the gift/donation | Hold after finality | Rationale |
|---|---|---|
| Purchased PP | T+30 | Card/store chargeback exposure |
| Funded PP (merchant-funded) | T+21 | Settlement + 14-day dispute window + buffer |
| Promo PP (Aura-funded) | T+14 | Fraud/funding-lot buffer |
| Mixed-source gift/donation | Proportional split by original lot | Each lot carries its own origin hold; lots mature separately |
| Donation (all origins) | 7-day decline window, then origin hold | Recipient decline right |

Example: a PP 100 gift funded 60 Promo + 40 Funded converts to a PP 50 gross payout credit: PP 30 from the Promo lot (T+14) and PP 20 from the Funded lot (T+21), after the 50% commission of PP 50. The recipient may withdraw each matured lot once other gates pass.

**Purchased PP refund rule:** Purchased PP is refundable only to the original payment method for **unspent, ungifted** balance, never to a third party. Once spent, gifted, or converted, it is generally non-refundable except where mandatory law requires. This closes the buy→gift→withdraw laundering path.

**Post-withdrawal refund/chargeback/fraud:** negative PP balance and/or negative Payout Balance, clawback against future accrual/payout, debt recovery, freezing, and account ban per §21 and partner rules. If a payout was already made, the partner and Aura may recover from future payouts or take lawful collection action.

**AML / remittance program (full design, Stage 2 gate).**
- **Obliged entity allocation:** Aura is responsible for program-level AML/CFT compliance as the obliged entity where confirmed by legal opinion — customer due diligence, KYC/age verification, sanctions/PEP/adverse-media screening, transaction monitoring, risk scoring, SAR/STR filing with the Egyptian Money Laundering and Terrorist Financing Combating Unit (EMLCU), record-keeping (≥5 years), MLRO, training, independent audit, and complaints handling. The licensed issuer/remittance/PSP partner remains responsible for its own licensed AML obligations and safeguards customer funds; the contract explicitly allocates obligations. Both sets of obligations apply; legal opinion confirming the allocation and licensing perimeter is a Stage 2 gate (§18.4 item 6, §27).
- **CDD/EDD:** collect name, date of birth, nationality, national ID, address, contact, and verified payout account; verify identity and beneficial ownership where applicable; screen against sanctions/PEP/adverse media; enhanced due diligence and source-of-funds for high-risk, high-value, or Tier 2 cases; periodic refresh and ongoing monitoring.
- **Transaction monitoring:** rules and scenarios for structuring, rapid gift/donation conversion, self-dealing and gift rings, mismatch between sender and recipient, abnormal velocity, chargeback/refund abuse, account takeover, multiple accounts/devices, and geographic/sanctions risk. Alerts are investigated; suspicious activity is escalated and reported; accounts can be frozen pending review.
- **Payout controls:** destination must be the recipient's own verified account (name match); no third-party payout; supported countries/methods only; per-tier and per-partner velocity limits; sanctions screening at payout; failed/rejected payouts return to Payout Balance; no cash, crypto, or unlicensed channels; FX and processor fees disclosed before confirmation.
- **Recordkeeping and reporting:** retain KYC, monitoring, payout, and SAR/STR records for at least five years (or longer if required); reconcile Payout Balance liabilities 1:1 with safeguarded partner funds; report as required by CBE/EMLCU/ETA; handle law-enforcement requests per law and PDPL.
- **Dormancy/escheatment:** unclaimed Payout Balance and dormant accounts are handled under partner rules and Egyptian unclaimed-property/escheatment law; not treated as Aura revenue.
- **Stage 2 launch gates:** executed licensed partner agreements; legal opinion on remittance/payout perimeter, Aura obliged-entity allocation, and storing/accruing Payout Balance at MVP; CBE/partner approvals; live KYC/AML/sanctions tooling; tested payout/hold/negative-balance controls; independent AML audit before go-live.

### 14.5 Purchased PP — Purchases, Pricing, Staging, Limits & Refunds

**Status:** Purchased PP purchases are **OFF at MVP (Stage 2, licensing-gated)**. They require the licensed issuer/prepaid structure plus app-store and web payment integration, legal/tax confirmation, and the AML/age controls in §14.4. The full consumer policy is in §2.7 and applies when enabled.

**What it is:** a user buys PP through the iOS App Store, Google Play, or Aura web checkout. Purchased PP is the `PURCHASED_PP` class: spendable everywhere PP is accepted, giftable, non-withdrawable directly, non-transferable except via gifting, and non-expiring on a time basis while the account is open and in good standing.

**Store pricing difference.** Web checkout avoids app-store commissions, so the same PP package costs less on the web. The in-app price grosses up the web base price for the store commission:
```
Web_Price_pre_tax          = P0
In_App_Price_pre_tax      = P0 ÷ (1 − store_commission_rate)
In_App_Price_rounded      = round up to the store's available price tier
```
Example (before taxes): P0 = EGP 100 for 100 PP.
- Store commission 30%: EGP 100 ÷ 0.70 = EGP 142.86 before tax; user receives 100 PP.
- Store commission 15% (e.g., eligible small-business rate): EGP 100 ÷ 0.85 = EGP 117.65 before tax; user receives 100 PP.
- Web card payment: EGP 100 plus applicable tax; Aura bears/discloses payment-processing cost.
Actual store tiers round to the nearest allowed price point, and taxes are added according to store rules; the displayed price includes applicable taxes before confirmation. Aura does not control Apple/Google commission rates.

**Eligibility:** 18+ (or local age of majority; 19+ in South Korea) and successful age/identity verification for purchase; spending limits apply by region, payment method, account history, and KYC tier. Aura may impose daily/monthly purchase limits and purchased-balance limits, and may lower them for risk.

**Taxes & FX:** displayed prices may exclude local taxes (VAT applies per §18.4); the store or web checkout displays the total tax before payment. If the payment currency differs from the card currency, the bank/card issuer may apply FX/fees; Aura discloses estimated FX where possible and does not receive that fee. Store receipts are issued by the store; web receipts by Aura/PSP per ETA requirements.

**Where and how refunds work:**
- **Apple App Store / Google Play:** users request refunds directly from Apple/Google; Aura cannot refund app-store purchases. The store decides under its policy. An approved store refund is notified to Aura; Aura reverses the corresponding **unspent** Purchased PP and adjusts payment/reserve records. Store commission treatment follows the store's refund rules.
- **Web purchases:** user submits a support ticket. Refunds are to the original payment method only, for unspent balance, generally within the statutory/consumer window; spent, gifted, or converted PP is generally non-refundable except where mandatory law requires. FX differences and non-refundable payment fees may reduce the refund.
- **Spent/gifted balance:** purchases are generally final once PP is spent, gifted, or converted; Aura may deny a refund except where local law requires otherwise. Store/statutory cooling-off rights for digital content apply only as required and disclosed at purchase.
- **Chargebacks:** a user who disputes a legitimate charge directly with the bank/issuer (rather than the store/support) may have PP and Payout balances frozen, the account placed in negative balance, recovery pursued, and the account banned. Fraudulent chargebacks are treated as fraud.
- **No cash-out of Purchased PP:** buying PP and gifting it does not create a direct withdrawal right; conversion only through the designated gift flow, with commission, KYC, holds, and AML controls.

**Accounting and reserve:** Purchased PP is backed 1:1 by safeguarded funds at the licensed issuer/partner (or store/PSP settlement), not Aura operating float. Aura records the purchase as `PP_TOPUP`/`PP_ISSUER_MIRROR_DEPOSIT` (§4.5, §20). Store commissions, taxes, gateway fees, and refunds are recorded in Payment Clearing/Tax Ledger. Purchased PP is not a deposit, bears no interest, and has no external cash value.

### 14.6 Expiry, Deletion, Ban, Termination & Forfeiture

**Promo PP — 24-month inactivity expiry.**
- **Trigger:** Promo PP expires after **24 consecutive months of account inactivity**. Inactivity means no successful sign-in and no successful account activity (PP spend, gift/donation send, or completed transaction) for 24 months. Signing in or completing eligible account activity before the deadline resets the inactivity clock for all Promo PP.
- **Notice:** Aura gives at least **30 days' prior notice** (in-app and email/SMS where available) before expiry, stating the amount and expiry date, and confirms in-app at expiry. Expiry is applied lot-by-lot to all Promo PP held at expiry.
- **Accounting:** expiry debits Promo PP and releases the corresponding reserve; it is a liability reduction, not revenue. It is not a refund or a cash payout.
- **Funded PP and Purchased PP:** no time-based expiry while the account remains open and in good standing. Mere account inactivity does not forfeit them; only closure/termination below does.

**Voluntary account deletion.**
- A user may request deletion; a **30-day grace period** applies before deletion becomes effective, during which the user can cancel and the account remains subject to normal rules (no new gifting/conversion abuse; Aura may restrict high-risk activity).
- At effective deletion, all remaining PP balances (Promo, Funded, Purchased) are **forfeited without refund**, except where mandatory law requires otherwise. Deletion does not convert PP to cash.
- Matured Payout Balance may be withdrawn during the grace period if Stage 2 withdrawal is live and the account is not frozen. After effective deletion, unpaid Payout Balance is handled under §14.4/partner rules, applicable law, and escheatment; forfeiture applies only to the extent legally permitted. Aura may require completion of KYC before paying.

**Ban / termination.**
- On ban or termination for violation of the Terms or guidelines, remaining PP balances are forfeited without refund, effective on termination, except where mandatory law requires otherwise. Fraud, chargeback, or abuse findings may also claw back prior credits and create negative balances/debt.
- Payout Balance on ban/termination is frozen pending review; it is released or paid only after KYC/AML, fraud clearance, and legal review, or forfeited only to the extent permitted by law and the licensed partner's rules. A ban does not automatically erase a lawful payout obligation already accrued, but Aura may offset proven fraud/chargeback losses.

**No other forfeiture.** No program cap, risk-ceiling truncation, or budget pause voids already-credited PP. The only forfeiture/expiry events are the Promo inactivity expiry, refund/chargeback/fraud clawbacks, and deletion/ban/termination described here, plus legally required escheatment or court/regulator action.

### 14.7 Anti-Abuse, Fraud & Monitoring (social layer and conversion)

- Block self-gift, self-chat, self-donation, and gift/donation rings using account-graph, device, payment-instrument, payout-account, bank-account, IP, and KYC-identity link analysis.
- Velocity caps: gross received gifts/donations ≤ EGP 50,000/day and ≤ EGP 500,000/month across all senders, per recipient; per-send and per-sender limits; payout limits by KYC tier and partner rule. Caps are measured on gross gift value before commission.
- Fake-follower tier gaming detection: verified-follower definition (§14.1) plus anomaly detection on tier-crossing patterns and purchased/bot followers.
- Account-takeover controls before any gift, chat, donation, purchase, or payout: device binding, step-up authentication/biometrics for high-value actions, change-of-destination cooling period, and manual review triggers.
- No free-form P2P transfer; gifts and donations only, through escrow/provisional conversion; recipient never receives PP.
- Class immutability inside the PP wallet enforced at the ledger layer (Promo/Funded/Purchased never become another PP class); gift conversion credits only Payout Balance.
- Promo PP self-dealing: Promo-funded gifts receive no exception — same 50% commission, KYC, T+14 hold, velocity caps, ring detection, and clawback. Collusive conversion is treated as fraud and may result in forfeiture/ban.
- Purchased PP / card abuse: purchase velocity, card/store mismatch checks, chargeback-ratio monitoring, refund-to-original-method enforcement, rejection of third-party payers, and detection of buy→gift→payout laundering.
- AML/CFT monitoring and sanctions screening per §14.4; suspicious activity escalated to the MLRO/SAR process; freeze powers; record retention.
- Third-party resale/trading: detection of off-platform resale offers and coordinated transfers; balance revocation, freeze, or ban.
- Anti-farming: multi-account, device-farm, emulator, and synthetic-identity detection; promo window identity dedupe; clawback of fraudulently obtained Promo/Funded PP.

---

## 15. Deferred & Future Commercial Products

- **Missions:** mission *rewards* are merchant-funded promotions. Aura takes no share of the merchant's reward budget in MVP. Future monetization (Mission Suite subscription for templates/analytics/segmentation, or a campaign-management fee) is deferred until merchant willingness to pay is validated (Phase 4). Invariant: `Mission reward budget ≠ Aura revenue`.
- **Advanced merchant analytics:** monetized as progressive entitlements inside Growth/Scale/Enterprise (§9).
- **Aggregate benchmarking:** category/neighbourhood demand and trend products may be offered later, **only** in aggregate anonymized form after privacy/legal review. `Personal customer data ≠ commercial product`.
- **Advanced APIs / integration services:** via Enterprise (§12) or deferred commercial products, each requiring its own validation and ledger definition before launch.

---

## 16. Revenue Architecture

### 16.1 Layers

```
LAYER 1 — TRANSACTION      POF (§3) · Delivery Platform Fee (§13)
LAYER 2 — RECURRING SOFTWARE  Merchant subscriptions (§9) · AI add-ons (§11)
LAYER 3 — MERCHANT MARKETING  Promotional Push · Banner Ads · Sponsored Discovery (§10)
LAYER 4 — ENTERPRISE       Enterprise contracts, implementation, integrations, SLA (§12)
LAYER 5 — SOCIAL PAYMENTS  Gift/donation conversion commission (§14)  [Android/web; iOS decision-gated]
LAYER 5b — PP COMMERCE (Stage 2)  Purchased PP issuance · Payout Balance withdrawal (§14.4–14.5)
                                  [customer funds safeguarded, not Aura gross revenue; only commission is revenue]
LAYER 5c — ACCESS & PER-USE (Decision #214)  Consumer Platform Subscription · per-use feature fees · sponsored-game organizer fees · job-posting fees (§16.7)
                                  [usage access only; never changes POF, cashback, MUCM, PP class, or any Promo Window]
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
| Gift / Donation Conversion Commission | User | 50% default all-in on gross gift/donation at finalization | **Approved (Android/web)** | Social payment / Service |
| Consumer Platform Subscription | User | Monthly subscription (price parameter TBD; §14.1.4 + §16.7) | **Approved design; amounts TBD** | Access / Recurring |
| Per-Use Feature Fees | User | One-time fee per excess game creation / hosted event / Date meetup (parameters TBD) | **Approved design; amounts TBD** | Access / Transaction |
| Sponsored Games (organizer premium) | Business / Org | Trial → tier upgrade or per-use organizer fee; prizes sponsor-funded (§16.7) | **Approved design** | Access / Marketing |
| Business Job-Posting Fee | Business | Fixed fee per successful hire (parameter TBD) | **Approved design; amount TBD** | Access / Transaction |
| Person-Task Escrow Commission | User (poster) | % parameter TBD on released EGP bid; bid principal is not revenue | **Approved design; rate TBD** | Access / Transaction |
| Mission Campaign Suite | Merchant | Future fee/subscription | **Deferred** | Campaign software |
| Integration / API Services | Enterprise | Setup + contract | **Deferred / Enterprise** | Services |
| Aggregate Benchmarking | Merchant | Subscription / Enterprise | **Deferred** | Analytics |

**Retired registry rows:** the separate Chat Gift, Story Gift, and Streaming Donation 5% platform fees and the separate 2% PP Withdrawal Fee are removed. There is one all-in conversion commission and no separate Aura withdrawal fee.

**Purchased PP is not a revenue row at issuance.** Cash received for Purchased PP is a customer/prepaid balance (safeguarded with the licensed issuer/partner or held under the store/PSP settlement arrangement) until spent at a merchant (where POF applies) or converted through a gift (where the conversion commission is recognized). The PP purchase principal is never Aura revenue; store commissions, payment fees, taxes, and refunds are recorded separately.

### 16.3 Revenue formulae and attribution

```
Total Revenue =
    POF Revenue
  + Delivery Revenue
  + Merchant Subscription Revenue
  + Advertising Revenue (Push + Banner + Sponsored Discovery)
  + AI Revenue
  + Enterprise Revenue
  + Gift Conversion Commission Revenue
  + Access & Per-Use Revenue (§16.7: consumer subscriptions + per-use fees + organizer/job fees + task commissions)
  + Future Approved Revenue

POF Revenue          = Σ (MNS × effective_pof_rate)        over qualifying transactions
Delivery Revenue     = Σ (Delivery Fee × 11%)              over completed deliveries (tips excluded)
MRR                  = Merchant Subscription MRR + AI Subscription MRR + Enterprise Recurring MRR
Ad Revenue           = Push Revenue + Banner Revenue + Sponsored Discovery Revenue
Gift Conversion Commission Revenue
                     = Σ (Finalized Gross Gift_or_Donation Amount × conversion_commission_rate)
                       # default rate 50%; recognized only on gift release or donation finality
                       # declined/timed-out gifts and declined donations reverse with no revenue
Access & Per-Use Revenue (§16.7)
                     = Consumer Subscription Revenue (per active billing period)
                     + Σ per-use fees consumed (game creation / event hosting / Date meetup)
                     + Σ sponsored-game organizer fees + Σ business job-posting fees
                     + Σ (released task bids × task commission rate)   # bid principal excluded
                       # access fees are not MNS: no POF, no cashback, no Promo Window interaction
```

VAT, gateway fees, card-issuer fees, payout-partner/processor fees, rider tips, merchant-funded cashback amounts, PP reserve deposits, Purchased PP principal, and Payout Balance principal are **never** Aura revenue. Every revenue event is attributed to **exactly one** commercial source above and maps to an auditable ledger entry (§20); double attribution is prohibited.

### 16.4 Billing and settlement of each layer

- **Subscriptions:** billing cycle → invoice/charge → entitlement → revenue ledger.
- **Advertising:** campaign budget → delivery → billable delivery → campaign ledger → revenue. Overspend is automatically blocked at budget.
- **AI:** plan → usage entitlement → usage meter → limit check (hard pause at limit, §11) → revenue/upgrade.
- **Enterprise:** contract → implementation → service period → billing → enterprise revenue.
- **Delivery:** locked fee at confirmation → completion → 11%/89% split + tip pass-through ledger entries (§13).
- **Gifts:** sender PP debit → PP Escrow (original lots) → accept/release → conversion split: commission revenue + Payout Balance credit (recipient) → reserve/payout safeguarding adjustment; decline/timeout reverses escrow to sender PP (§14.3, §4.5).
- **Donations:** sender PP debit → provisional Payout Balance credit (`PENDING_DECLINE`, 7 days) → finality (commission revenue recognized; origin hold starts) or decline (full reversal to sender PP) (§14.2).
- **Purchased PP (Stage 2):** purchase confirmed by store/web PSP → `PP_TOPUP` / `PP_ISSUER_MIRROR_DEPOSIT` → issuer safeguards funds → no revenue at issuance; POF on merchant redemption or conversion commission on gift.
- **Payout withdrawal (Stage 2):** Payout Balance debit → hold check → KYC/AML check → licensed remittance partner pays verified destination → pass-through processor fee → `PAYOUT_WITHDRAWAL`. No separate Aura fee revenue (§14.4, §19).

### 16.5 Revenue quality hierarchy and rejected sources

| Rank | Source | Strategic role |
|---|---|---|
| 1 | POF | Core marketplace revenue — the financial backbone |
| 2 | Merchant subscriptions | Core recurring software |
| 3 | AI add-ons | High-value recurring software |
| 4 | Advertising + Sponsored Discovery | Scalable merchant marketing; monetizes discovery, never organic rank |
| 5 | Delivery Platform Fee | Independent logistics layer |
| 6 | Enterprise | High-value account revenue |
| 7 | Gift / donation conversion commission | Small-pool user-to-user monetization (all-in 50%) |
| 8 | Mission Suite / Benchmarking | Future, validation-gated |

**Explicitly rejected as revenue:** gateway markup; VAT collected; cashback breakage; **PP/Payout breakage, including Promo PP expiry and deletion/ban forfeiture (never planned revenue; liability reduction or legally final extinguishment only, never a forecast)**; PP purchase principal; Payout Balance principal; pass-through payout/processor/FX fees; sale of personal/identifiable data; unlimited AI usage on fixed-price plans; pay-to-win organic ranking; any hidden fee.

### 16.6 Launch sequencing

- **Stage 1 — Core monetization:** POF; Free/Growth/Scale merchant plans; Promotional Push; Banner Advertising; cashback with the §4 funding lifecycle (per-user-per-merchant Promo Windows + post-window merchant-funded option); PP accrual (Promo + Funded); PP spend everywhere; **social gifts/chat/donations on Android and web**, converting to non-withdrawable Payout Balance at 50% commission if legal confirms accrual is permissible (otherwise gifting/conversion defers to Stage 2); **no Purchased PP; no Payout withdrawal/cash-out.** Expansion surfaces (Decision #214) join Stage 1 only as their Phase 5.1 rules land: Random discovery, Group Events, and C2C Sell/Buy in the MVP band; consumer access entitlements (free limits, Platform Subscription, per-use fees) charge only once the corresponding feature ships.
- **Stage 2 — Software, discovery, PP commerce and payout:** AI Core and AI Sales/Booking; Sponsored Discovery; delivery layer (§13) at delivery launch; virtual card POS (§17); **Purchased PP (web and app stores, with store-commission pricing, age/KYC, limits, store/web refunds); Payout Balance withdrawal via licensed remittance partner (KYC Tier 1/2, holds, pass-through processor fees, no Aura withdrawal fee); iOS social (pending App Store 3.1.1 decision).** Decision #214 Stage-2-gated items: Play (regular games follow the events infrastructure; **user-vs-user money/PP wagering stays OFF pending written legal opinion**), supervised Date (legal/safety sign-off), and iOS money surfaces for games/jobs if applicable.
- **Stage 3 — Enterprise:** Enterprise plans/AI, custom integrations, implementation services, SLA/premium support.
- **Stage 4 — Future products (each validation-gated):** Mission Suite/fees, API services, aggregate benchmarking, advanced merchant intelligence.

**Stage 2 licensing gates:** Purchased PP and Payout withdrawal launch only after partner agreements, legal opinion on the remittance/payout perimeter and Aura's obliged-entity allocation, CBE/partner approvals where required, and tested KYC/AML/sanctions, hold, and negative-balance controls. Purchased PP and Payout Balance are interest-free, non-transferable customer balances, not Aura revenue.

### 16.7 Core Monetization Principle — Access Subscriptions, Per-Use Fees, Sponsored Games, and Jobs (Decision #214, January 2, 2027)

#### 16.7.1 Principle

Every core consumer feature carries a **free usage limit**. Once a user reaches that limit for a feature, the user chooses exactly two options:

1. **Subscribe** to the Platform Subscription for expanded/unlimited access across all features; or
2. **Pay a one-time per-use fee** for that specific feature/action, without subscribing.

Businesses follow the symmetric rule on designated premium features: a **limited-time trial**, then either **upgrade the subscription tier** or **pay a per-use fee** to continue. No feature may silently auto-convert a user from free to paid, and no access charge is ever hidden (all amounts disclosed before commitment, §7.3 / Guardrail C pattern).

All monetary amounts in this section (subscription price, per-use fees, organizer fees, job fees, commission rate) are **versioned Phase 3 parameters**, stored as integer piasters where monetary. Amounts marked **TBD** are set by Phase 4 validation and a Phase 3 amendment before the corresponding feature charges anyone; the structures, payers, recognition points, and guardrails below are locked now. Rate changes apply **prospectively only**.

#### 16.7.2 Entitlement accounting rules (all access revenue)

- **Counters are server-side.** Free allowances are counted by the server per canonical user (never client-reported), in the server calendar (`Africa/Cairo` for daily/monthly windows, per `TPR-007` pattern): game creations per day, hosted group events per month, initiated Date meetups per month. A counter increments atomically with the action it gates, under an idempotency key, so retries and double-taps cannot double-charge or double-count.
- **Access fees are not MNS.** Subscriptions and per-use access fees never enter POF, cashback eligibility (CEM/CFEM), MUCM, Promo Windows, PP class accounting, or Guardrail computations, and they earn **no cashback**. They are Platform Ledger revenue recognized at consumption: a per-use fee on successful creation/hosting/confirmation of the gated action; a subscription fee per billing period. An unconsumed per-use fee (action failed server-side before the gated event) is refunded in full.
- **Sponsored exemption is server-verified**, never a client flag: a game is sponsored only if its creator is a verified business/organization/platform **and** its prize pool is sponsor-funded and recorded. Entry to a sponsored game is always free, consumes no allowance, and is blocked by no limit.
- **Limits count creations/hosting/initiation — never participation.** Joining a regular game or a group event is always free and unlimited for the joiner.
- **Limit evasion is fraud.** Splitting one person's activity across duplicate accounts to multiply free allowances is treated under §22 / duplicate-account risk rules (no auto-merge; risk-state linkage), and may void allowances obtained that way. Allowances themselves are not property and have no cash value.

#### 16.7.3 Consumer Platform Subscription

The Platform Subscription defined in §14.1.4 is the subscription in this principle. One monthly subscription (price parameter `CONSUMER_SUBSCRIPTION_PRICE`, TBD in EGP; store-vs-web pricing follows the §14.5 store-commission gross-up principle where sold through app stores) unlocks expanded/unlimited access across all §16.7 features for its active billing period.

Locked interactions with §14.1:

- Subscription is Platform revenue, is **not** a PP gift, creates **no Payout Credit** for any creator, creates **no Profile Unlock**, creates **no follower relationship**, and does not count toward any verified-follower tier (§14.1.4).
- Subscription never changes POF, cashback, MUCM, PP class/lots, Promo Windows, conversion commission, or ranking. It buys **usage access only**.
- A subscriber who voluntarily sends a gift still follows normal gift/conversion rules (§14).
- The subscription ends at the end of the paid period on unsubscribe; §14.1.4 reversion (per-profile Access Gift model) and this section's per-use/free-limit model then apply.
- **Age:** §14.1.6 currently requires the subscription holder to be 18+ (local majority; 19+ South Korea). That rule continues to govern holding the Platform Subscription. Features with their own age gates (Date, wagering) remain 18+ regardless of subscription; the general-account minimum age stays an open item (§27) and must not be inferred from this section.

#### 16.7.4 Play economics

| Element | Economics |
|---|---|
| **Regular games (user-created)** | Creator allowance: **2 game creations/day free** (Africa/Cairo calendar day). Further creations require an active Platform Subscription entitlement or the one-time `GAME_CREATION_FEE` (parameter TBD). **Participation is free and unlimited**; joiners pay nothing regardless of their own creation usage. No entry stakes, no prize pool from players, **no money challenges by normal users**. Regular-game rewards are social only (followers/badges/unlocks, §16.7.8). |
| **Sponsored games** | Creator must be a business, organization, certified club/venue, or the platform. Entry is **always free** and outside every limit. Prizes are **sponsor-funded and recorded as a sponsor prize obligation** before the game opens: coupons (redeemed under normal commerce rules), medals/physical prizes (fulfilled by the sponsor), or money prizes (disbursed under §19/partner rules; tax classification per §18.4 — money prizes are **never issued as PP** and never create PP lots). Sponsored-game *creation* is a business premium feature: free trial, then tier entitlement or `SPONSORED_GAME_ORGANIZER_FEE` per-use (parameters TBD), recognized when the sponsored game is published. |
| **Sponsor funding a user game** | **Prohibited.** A prize-funded game whose creator is a normal user is not a sponsored game and may not be labeled or badged as one. |
| **Wagering** | User-vs-user money/PP stakes (including winner-takes-all PP pools) are **Stage 2, fail-closed OFF** (`ERR_STAGE_NOT_LIVE`) pending a written legal opinion on wagering/gaming regulation. No escrow may open for stakes while OFF. |

#### 16.7.5 Group Events and Date economics

| Element | Economics |
|---|---|
| **Group Events** | Hosting allowance: **2 hosted events/month free**. Further hosting requires subscription entitlement or `EVENT_HOST_FEE` (one-time, parameter TBD), recognized when the event is published. Joining/attending is free. A cancelled-before-start hosted event refunds an unconsumed fee (Phase 5.1 rules). |
| **Date** | Initiation allowance: **2 initiated meetups/month free** for verified 18+ users; further meetups require subscription entitlement or `DATE_MEETUP_FEE` (one-time, parameter TBD), charged to the **initiating** participant and recognized when the supervised meetup is confirmed (trusted contact accepted). The other participant pays no Date fee. Date is legal/safety-gated (§27): the fee model changes nothing about the 18+ and trusted-contact requirements in Phase 8 §8.13. |

Fees in both rows are access revenue to the Platform Ledger. They are not gifts, create no Payout Credit, and are never split with hosts/participants.

#### 16.7.6 C2C Sell/Buy economics

Person-to-person sale of owned items extends the individual-seller model (§3.3) from its current goods/vehicles/real-estate scope to general owned goods: POF at the **0.70× individual multiplier**, **cashback always EGP 0, no Promo Window, no MUCM**. ⚠️ *Scope amendment required:* §3.3 currently scopes individual sellers to goods/vehicles/real estate and states "services imply a business." Extending listings to general goods (phones, laptops, etc.) keeps that services carve-out; any broader change requires amending §3.3 itself. Buying from merchants is unchanged commerce (business rate, cashback lifecycle). Listing itself is free; only completed transactions through Aura bear POF. Delivery/pickup charges, if any, follow §13 or are disclosed seller costs — never hidden.

#### 16.7.7 Hire / Get Hired economics

| Element | Economics |
|---|---|
| **Person tasks** | The poster sets a bid in **EGP** (money rails, never PP). The full bid is **escrowed** at acceptance; the bid principal is **not Aura revenue**. On confirmed completion, the worker is paid the bid minus `JOB_TASK_COMMISSION_RATE` (percentage parameter TBD, versioned, disclosed before posting/acceptance); the commission is recognized at release. Decline/cancellation before acceptance returns the escrow untouched; disputes follow Phase 5.1 escrow rules. No cashback is earned on bids or commissions. |
| **Business jobs** | Posting is free; the business pays a fixed `JOB_POSTING_FEE_PER_HIRE` (parameter TBD, configured/accepted in the console) **per successful hire** — defined as a hire the business confirms in-console (Phase 5.1 owns the exact trigger and any short-window rescission refund). Recognized at that confirmation. Applicants always apply free; no applicant-side fee may be introduced around this model. |
| **Interaction with other layers** | Job/task amounts are not MNS and bear no POF. Worker payouts on completed person-tasks settle through the payment provider (and, where the worker withdraws value, the Stage-2 licensed payout rails of §14.4 — never as PP). |

#### 16.7.8 Follower unlocks (non-financial)

Verified-follower milestones (definition locked in §14.1.1) may unlock **non-financial** capabilities and badges (e.g. hosting/streaming eligibility thresholds owned by Phase 8/6). Unlocks never pay PP, Payout Balance, money, or conversion credit; followers are **never bought, sold, or rented**, and purchased/subscription access does not count as following (§14.1.4).

#### 16.7.9 Business premium trials

Designated premium business features — including sponsored-game creation and job posting — follow: free plan → **limited-time trial** of the premium feature → continued use requires the entitled tier (Growth/Scale/Enterprise per §9) or a per-use fee. Trials are time-boxed, shown with an expiry date in the console, and never auto-convert to paid without explicit business confirmation (no silent post-trial charges). Merchant subscription independence (§9: subscriptions never change POF/cashback/MUCM/Promo Window) is unchanged.

#### 16.7.10 Staging

Random, Group Events, and C2C join the MVP band as their Phase 5.1 rules land (§16.6). Play (regular + sponsored, non-wagering) follows the events infrastructure. Date and wagering are fail-closed until their legal gates pass. No `FND`-stage schema or slice may charge access fees before its feature ships.

---

## 17. Virtual Card POS Payments (Stage 2)

### 17.1 Overview

Users pay in-store with a virtual card issued through a **CBE-licensed card issuer partner**. At an active Aura-signed **business** merchant the full Aura economic engine fires (POF, cashback per the §4 funding lifecycle, PP class assignment, guardrails). At a signed merchant for an **individually listed item**, POF applies at 0.70× and no cashback is generated. At a non-signed merchant the payment completes as a normal card transaction with no Aura economic involvement. Aura does not issue cards, custody user funds, or hold customer balances; issuance, acquiring, and settlement are performed by licensed partners (card issuance by the CBE-licensed issuer; Payout Balance safeguarding by the licensed remittance/payout partner).

### 17.2 Regulatory architecture

| Component | Requirement |
|---|---|
| Card issuance | By a CBE-licensed bank/issuer (e.g. NymCard, which received final CBE approval in May 2025 for card issuance in Egypt); Aura integrates via API only |
| Classification | **Semi-Open Prepaid Card** — POS/online use, no cash withdrawal. It is not the PP Payout Balance rail; recipient payouts run separately through a licensed remittance partner (§14.4) |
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
    CFEM = CEM × (card_funded_amount / MNS)     # 1.0 for fully card-funded POS
    UCB_Gross = CFEM × effective_pof_rate × 45%
    Snapshot the pair's promo_start_at / promo_end_at (user_id, merchant_id),
    merchant_cashback_enabled, and Aura budget availability at transaction time
    IF txn_timestamp < promo_end_at:                 # inside this pair's Promo Window
        IF Aura budget not exhausted (per-merchant cap and Guardrail D):
            Aura_Funded_UCB     = Base_Credited   → PROMO_PP
            Merchant_Funded_UCB = MUCM_Credited   → FUNDED_PP
        ELSE:                                        # Aura pause
            IF merchant_cashback_enabled (cover mode):
                Aura_Funded_UCB = 0
                Merchant_Funded_UCB = Base_Credited + MUCM_Credited → FUNDED_PP
            ELSE:
                Aura_Funded_UCB = 0
                Merchant_Funded_UCB = MUCM_Credited (continues) → FUNDED_PP
    ELSE:                                            # after pair's Promo Window
        IF merchant_cashback_enabled:
            Aura_Funded_UCB = 0
            (Base_Credited + MUCM_Credited) → FUNDED_PP
        ELSE:
            UCB_Gross = 0 · MUCM = 0 · UCB_Final = 0
ELSE IF merchant is Aura-signed AND active AND item is individually listed:
    POF = MNS × category_rate × 0.70
    UCB_Gross = 0 · MUCM = 0 · UCB_Final = 0     (no cashback for individual sellers)
ELSE (merchant not Aura-signed or inactive):
    No POF · No cashback · No Aura transaction contribution
    Card issuer fee recorded as pass-through only (§2.4)

All branches: risk-ceiling truncation (§2.1), Guardrails A/B/D (§8),
PP reserve deposit (§4.5), ledger entries (§20).
```

**Critical rule:** signing status, classification, the pair's stored `promo_start_at`/`promo_end_at`, merchant cashback configuration, and Aura budget availability are verified/snapshotted **at transaction time** via the PSP/acquirer feed and the Aura merchant registry (versioned configuration, §5.2). A previously signed but now inactive merchant triggers neither POF nor cashback. Each buyer–merchant pair has its own Promo Window; the POS transaction looks up that pair, not a merchant-wide month count.

### 17.4 Economic treatment

| Component | Treatment |
|---|---|
| MNS / POF / CEM / CFEM | Identical to in-app (§2.1, §3) |
| Base UCB | Business listings only; Aura-funded inside the pair's Promo Window (Promo PP); merchant-funded after that window or in cover mode if enabled (Funded PP) |
| MUCM | Business listings only; optional merchant-funded uplift (Funded PP) |
| Individually listed items | POF at 0.70×; cashback always EGP 0 |
| PP-funded portion of POS | Not applicable at POS (POS is card-funded); in-app partial payment rules apply in-app only |
| Card issuer fee | Pass-through cost; excluded from PTC and guardrails |
| Guardrails | A, B, D apply identically to in-app, including per-merchant Aura cap across all customer Promo Windows |
| Payout Balance | Not created by POS; only by gift/donation conversion (§14.4) |

### 17.5 Anti-gaming controls (POS)

Real-time merchant registry verification (spoofing); velocity controls and pattern monitoring (transaction splitting, cashback cycling); device binding and biometric authentication (card sharing); PSP fraud controls and chargeback monitoring (terminal manipulation); funding-status verification against pair Promo Window records, merchant configuration snapshots, and Aura budget state (funding manipulation).

### 17.6 MVP vs Stage 2

| Capability | MVP | Stage 2 |
|---|---|---|
| In-app cashback (business merchants) → PP | ✓ | ✓ |
| PP spend in-app | ✓ | ✓ |
| Social gifts / chat / donations (Android/web) → Payout Balance conversion | ✓ (accrual only if legal confirms; withdrawal OFF) | ✓ |
| Virtual card POS | Deferred | ✓ (CBE-licensed issuer; POS-only, no cash withdrawal) |
| Purchased PP (web / app stores) | Deferred | ✓ (licensing-gated; store-commission pricing) |
| Payout Balance withdrawal | Deferred | ✓ (licensed remittance partner; KYC Tier 1/2; holds; processor fees; no Aura withdrawal fee) |
| iOS social | Deferred | Decision-gated (§27) |
| CBE-licensed POS issuer integration + tokenization | — | Required |
| Licensed remittance/payout partner + AML program | — | Required for withdrawal |

---

## 18. VAT, ETA & Regulatory Alignment

### 18.1 Tax treatment table

| Component | Treatment |
|---|---|
| POF | A separate taxable supply of marketplace/brokerage services by Aura, taxed at 14% VAT on the POF fee (§18.2). For VAT-registered merchants the VAT on POF is recoverable as input tax (≈14/116 ≈ 12.1% of POF), so the net effective rate is ≈87.9% of the category rate |
| Cashback (Aura-funded) → Promo PP | Promotional virtual item (limited, revocable, non-cash license); no direct cash withdrawal. Final tax classification per §18.4 |
| Cashback (merchant-funded: post-window base, cover-mode base, MUCM) → Funded PP | Merchant-funded advertising/promotional virtual item. Final Egyptian tax classification required before launch (§18.4) — worked examples assume a post-sale promotional credit that does **not** reduce MNS or the VAT base of the underlying sale |
| Purchased PP (Stage 2) | Customer purchase of a virtual item / prepaid spendable balance safeguarded with the licensed issuer/partner. Purchase principal is not Aura revenue; VAT on load vs redemption, store commissions, and receipt treatment are open items (§18.4) |
| Gift/donation conversion commission (default 50%, all-in) | Aura service revenue recognized only at conversion finalization (gift escrow release; donation day 7); VAT where legally applicable and classification to be confirmed (§18.4). Declines/timeouts reverse with no revenue |
| Payout Balance (EGP) | Customer monetary balance held with the licensed remittance/payout partner; principal is never Aura revenue. Partner/processor/FX fees are pass-through and disclosed; no separate Aura withdrawal fee |
| Individually listed items | No cashback and no Promo Window exist; no cashback classification question arises |
| Subscriptions / AI / Advertising / Enterprise | VAT where legally applicable |
| Delivery fee | Provider/operator-specific treatment; Aura revenue is the 11% share (§13); tips are pass-through |
| Gateway, card-issuer & store fees | Pass-through at provider cost; provider/store-specific tax and receipt treatment; excluded from Aura revenue |
| Promo PP inactivity expiry | Liability reduction, not revenue; tax treatment to be confirmed (§18.4) |
| Deletion/ban/termination forfeiture | Liability extinguished only when legally final; never planned revenue; treatment to be confirmed (§18.4) |
| Data protection | PDPL 2020: consent capture, data-subject rights, retention, breach notification, age/identity verification data (§24.5) |
| Payment processing / settlement | Through appropriately licensed payment/acquiring partners; Aura assumes no custody of merchant funds without a licensed structure. Purchased PP is safeguarded with the licensed issuer/prepaid partner; Payout Balance is safeguarded with the licensed remittance/payout partner; Aura never holds customer balances as operating float |

### 18.2 ETA position

The Egyptian Tax Authority (ETA) administers VAT and the mandatory electronic invoicing (B2B, since November 2020) and electronic receipt (B2C, phased from September 2025; registration threshold EGP 250,000 annual revenue) systems, via its eInvoicing/eReceipt SDK and APIs.

Aura's position rests on five points:

1. **No double taxation.** POF is a distinct taxable supply (Aura's marketplace/brokerage service). Aura never supplies the goods, so the merchant's VAT on the goods is untouched; each legally distinct supply is invoiced once, at the statutory 14% on the fee.
2. **Automatic collection at the statutory rate.** VAT on POF is collected and remitted through standard ETA filings (monthly; simplified regime under Law No. 6 of 2025 for turnover < EGP 20M — quarterly). ETA receives the full statutory amount on every Aura fee.
3. **Document-level transparency.** A transaction settles inside Aura only on an ETA-compliant document chain (receipt UUID + previousUUID chain, QR, acceptance tracking), so 100% of POF volume is visible to ETA with its VAT component. There is no off-system trail.
4. **Input-VAT benefit and formalization.** VAT-registered merchants recover the POF VAT as input tax (≈87.9% net effective rate). Aura pulls informal merchants into a digital fiscal trail, and the 0.70× individual-seller POF is available only on ETA-documented transactions — a formalization incentive aligned with ETA's objective.
5. **Virtual-item and payout traceability.** Purchased PP (Stage 2) is issued through the CBE-licensed issuer/prepaid partner and safeguarded 1:1; gift/donation conversions and their 50% all-in commission are recorded on the PP and Payout Balance ledgers; Payout Balance withdrawals run through the licensed remittance/payout partner; all partner, store, commission, and pass-through fee events reconcile to ETA records. No unlicensed float exists.

**Framing correction (retained):** ETA does not "approve" a fee schedule, and Aura cannot compel POF from merchants who don't use Aura. The acceptance case is correct VAT characterization, document-level transparency, integration into ETA rails, and formalization benefit — with a published, capped schedule and no hidden margin.

### 18.3 Commitments and prohibitions

**Aura must:** issue an ETA eInvoice for every Aura transaction (Aura is supplier of the marketplace service); declare category rate and multiplier on each document; invoice only at the published `category_rate × seller_multiplier`; file VAT per ETA obligations; reconcile ledgers to ETA filings; archive ETA documents ≥ 5 years; charge nothing beyond the published schedule plus documented pass-through costs; implement the licensed issuer/prepaid model for Stage-2 Purchased PP and the licensed remittance/payout partner model for Payout Balance withdrawal; ensure POS acceptance at signed merchants; document gift/donation conversion commission, store transactions, and pass-through payout/processor fees per ETA requirements.

**Aura must not:** add any charge not on the published schedule; make undeclared cash payouts of PP; double-charge POS transactions that trigger POF; bypass POF for signed business merchants; drop or duplicate documents in the chain; apply a non-ETA-modelled VAT rate without legal confirmation; issue PP outside the reserve/issuer model (§4.5); treat Purchased PP principal, Payout Balance principal, or pass-through fees as revenue.

### 18.4 Open regulatory items (pre-launch confirmation required)

1. Final tax classification of merchant-funded cashback (post-window base, cover-mode base, MUCM → Funded PP) and of Aura-funded launch cashback (Promo PP) — promotional virtual item vs. discount vs. advertising — and its effect on the merchant's VAT base and ETA receipt content.
2. Whether Aura must register under ETA's electronic distribution platform regime.
3. Tax treatment of third-party advertising revenue (eInvoice-triggering supply vs. neutral expense).
4. Final legal structure for issuing POF + VAT invoices in Arabic per ETA language standards and PDPL.
5. **PP, gift-conversion and payout tax items:** VAT and receipt treatment of the 50% all-in gift/donation conversion commission (including whether VAT applies to the gross or net commission); VAT on Purchased PP (load vs. redemption), store-commission receipts, and App Store/Google Play tax handling; recipient-income reporting/tax on Payout Balance credits and withdrawals; VAT/withholding on partner/processor fees; tax treatment of Promo PP inactivity expiry and legally final forfeiture (liability reduction, never revenue).
6. **Licensing, AML and forfeiture confirmation (Stage 2 gate):** legal opinion confirming (a) obliged-entity allocation between Aura (program-level CDD/KYC, screening, monitoring, SAR/STR, records) and the licensed issuer/remittance partner (its own licensed obligations), (b) the remittance/payout perimeter for Payout Balance withdrawal, (c) whether accruing/crediting a **non-withdrawable Payout Balance at MVP** is permissible (if not, gifting/conversion defers to Stage 2), (d) enforceability of deletion/ban/termination forfeiture of PP and limits on Payout Balance forfeiture, and (e) enforceability of 18+ (19+ South Korea) purchase/gifting age controls.
7. **App store pricing and anti-steering confirmation:** per-store rules on listing Purchased PP at higher in-app prices to reflect store commissions up to 30%, web-checkout steering, and iOS social Guideline 3.1.1.

These items affect classification and document content; they do not change any formula, rate, or guardrail in §§2–8.

---

## 19. Payments, Gateway, Settlement & Money Flow

Aura does not custody, store, or move customer or merchant funds independently. Collection and settlement run through a licensed payment provider/acquirer (MVP integration target: Paymob). Aura records allocations and platform economics; merchant funds are never Aura-owned operating cash. Purchased PP (Stage 2) is issued and safeguarded through the CBE-licensed issuer/prepaid partner or the applicable app-store/web settlement arrangement. Payout Balance is safeguarded with the licensed remittance/payout partner. Aura never holds PP purchase principal or Payout Balance principal as operating float.

```
Customer (card) → Licensed Payment Provider → Merchant Settlement
Customer (PP) → PP Redemption Reserve release → Merchant Settlement (net of POF/VAT/gateway)
Virtual card POS: Customer (app) → Virtual Card (CBE-licensed issuer) → POS → PSP/Acquirer
                  → merchant settlement · card-issuer fee (pass-through) · Aura POF (signed business merchant only)
Purchased PP (Stage 2): User → App Store / Google Play / Web PSP → licensed issuer/prepaid partner
                        (safeguards balance) · Aura mirrors entitlement (PP_TOPUP / PP_ISSUER_MIRROR_DEPOSIT)
Gift/donation conversion: Sender PP debit (extinguished) → 50% commission to Aura (revenue)
                          → net Payout Balance credited in recipient's name, held with licensed remittance partner
Payout withdrawal (Stage 2): Recipient Payout Balance → KYC/AML + hold checks → licensed remittance partner
                          → recipient's verified PayPal/bank account · partner/processor/FX fees pass-through
```

**Gateway treatment.** `Gateway Fee = actual provider fee recorded for the transaction` — passed through at cost without markup, stored as a separate ledger entry, reconciled against provider settlement data, and reversed/adjusted per the provider's actual refund policy. Card-issuer fees receive identical pass-through treatment (§17). App-store commissions (up to 30%, or lower eligible rates) are deducted by Apple/Google from in-app Purchased PP proceeds and are never Aura revenue; web prices avoid them (§14.5).

### 19.1 Transaction flow

```
1.  Customer initiates payment (in-app checkout, PP payment, or virtual card at POS).
2.  Licensed PSP/issuer processes payment; transaction becomes PAID.
3.  Merchant signing/active status and item classification verified (POS; registry snapshot §17.3).
4.  MNS calculated.
5.  POF calculated (signed merchants).
6.  CEM tier selected. CFEM computed from the card-funded share (PP-funded share earns no cashback).
7.  Seller type determined (business vs individually listed).
8.  IF business listing:
        UCB_Gross and MUCM calculated; the pair's promo_start_at/promo_end_at,
        promo_month_index, merchant_cashback_enabled, and Aura budget availability
        snapshotted at transaction time; funding responsibility per §4.3.
        Risk-ceiling truncation applied; per-merchant Aura budget (across all customer
        Promo Windows) and Guardrail D applied.
    ELSE IF individually listed:
        UCB_Gross = 0 · MUCM = 0.
9.  PP class assigned:
        Aura-funded base → PROMO_PP · merchant-funded base/MUCM/cover → FUNDED_PP.
        (PURCHASED_PP arises only from a Stage-2 user purchase, not from a sale.)
10. Guardrails A/B/D enforced; Guardrail C disclosure rendered (§7.2).
11. PP reserve deposit recorded for every credited PP (§4.5).
12. Financial ledger entries created (§20) with funding-source, class, and lot metadata.
13. Transaction enters settlement eligibility (§19.3).
```

### 19.2 Settlement flow

```
Merchant Receivable (MNS)
− Platform Fee (POF) − VAT on POF − Gateway Fee
− Merchant-funded cashback:
      MUCM (any period, if opted in)
    + Base UCB (after the pair's Promo Window if cashback enabled; or cover mode during an Aura pause)
− Refunds / adjustments
= Settlement Reference (provider cycle)

PP reserve deposit = merchant-funded cashback amount (into PP Redemption Reserve)
                     + Aura-funded Promo base funded separately by Aura (not a merchant deduction)
```

Inside each `(user, merchant)` pair's Promo Window, Aura-funded base cashback is recorded as a platform expense and funded into the PP Redemption Reserve, **not** as a merchant settlement deduction. After the window (or in cover mode), merchant-funded base and MUCM are deducted into the reserve. If a merchant's settlement is insufficient to cover merchant-funded cashback, the shortfall becomes a negative merchant balance carried against future settlements (§21.1); the merchant's optional monthly budget cap (§5.2) bounds exposure in advance.

### 19.3 Settlement mechanics

| Attribute | Value |
|---|---|
| Standard hold | T+2 target, per provider settlement cycle |
| Release | Licensed PSP / bank settlement |
| Minimum merchant payout | EGP 500 where the provider supports this configuration |
| Merchant statement | Daily; CSV + PDF; itemised per §7.3 (TRA-006), including the PP reserve deposit line and pair-window memorandum |
| Dispute window | 14 days as commercial policy |
| Fraud hold | Extended as required |
| Purchased PP (Stage 2) | Store/PSP purchase proceeds reconciled to issuer safeguarding records; principal not revenue |
| Payout Balance (Stage 2) | Partner-held; withdrawal status reconciled 1:1 to partner payout reports; commission revenue recognized at conversion |

### 19.4 State machines

```
Order:        CREATED → PAYMENT_PENDING → PAID → COMPLETED → SETTLED
              PAYMENT_PENDING → FAILED · PAID → REFUNDED · COMPLETED → CHARGEBACK · SETTLED → ADJUSTED
Transaction:  PENDING → PAID → COMPLETED → SETTLED
Settlement:   HOLD → ELIGIBLE → RELEASED
Delivery:     fee locked at confirmation → completion triggers the 11/89 split
Promo Window: NOT_STARTED → ACTIVE (starts at first qualifying completed txn of the pair)
              ACTIVE → EXPIRED (at promo_end_at = promo_start_at + 3 calendar months)
              ACTIVE → VOIDED_FRAUD (fraud-proven; benefits clawed back)

PP (per class lot, user side):
              ACCRUED → CREDITED → SPENDABLE
              SPENDABLE → SPENT (Promo → Funded → Purchased order)
              SPENDABLE → GIFT_IN_ESCROW → GIFT_CONVERTED (PP extinguished) | GIFT_RETURNED (exact lots restored)
              SPENDABLE → DONATION_PROVISIONAL (PP extinguished) → DONATION_FINAL | DONATION_DECLINED (exact lots restored)
              SPENDABLE → CLAWED_BACK → NEGATIVE_PP_BALANCE (if insufficient; offset against future credits)
              PROMO_PP → PROMO_EXPIRED (24-month inactivity, with prior notice)
              ALL CLASSES → FORFEITED (deletion after 30-day grace / ban / termination; legally permitted)

Purchased PP (Stage 2):
              PURCHASE_PENDING → PURCHASED (issuer-safeguarded) → SPENT | GIFT_CONVERTED | DONATION_FINAL
              PURCHASED → REFUND_PENDING → REFUNDED (unspent only; original payment method; store or web path)
              PURCHASED → CHARGEBACK_REVERSED (negative PP balance if already spent/gifted/converted)

Gift/Donation:
              GIFT_INITIATED → ESCROW (72h) → ACCEPTED/RELEASED → CONVERTED; DECLINED/TIMEOUT → RETURNED
              DONATION_INITIATED → PROVISIONAL (7-day decline) → FINAL (day 7) | DECLINED (returned)

Payout Balance (EGP, per origin lot):
              PROVISIONAL_PENDING_DECLINE (donations, 7 days) → HELD (origin hold) → AVAILABLE
              GIFT: HELD (origin hold from finality) → AVAILABLE
              AVAILABLE → WITHDRAWAL_PENDING → WITHDRAWN | WITHDRAWAL_FAILED (returned to AVAILABLE)
              HELD/AVAILABLE → FROZEN (KYC/AML/fraud/closure review) → RELEASED | FORFEITED (only if legally permitted)
              ANY → NEGATIVE_PAYOUT_BALANCE (reversal/chargeback after conversion or payout)
```

Cashback is finalized only at COMPLETED/settlement-eligible states (§4.4).

---

## 20. Ledger Architecture, Precision & Double-Entry

Aura uses six logical financial ledgers: User Reward, Merchant, Platform (with Payment Clearing sub-ledger), Tax, PP, and the new **Payout Balance Ledger**. The PP Ledger is the authoritative store of PP balances and classes; the Payout Balance Ledger is the authoritative store of converted EGP entitlements and origin lots. Purchased PP principal and Payout Balance principal are customer funds held with licensed partners, mirrored in Aura's ledgers and reconciled 1:1 — never Aura revenue.

### 20.1 User Reward Ledger (cashback events; PP entries mirror to §20.5)

Tracks cashback credits, spending, reversals, inactivity expirations, and fraud clawbacks — including cashback earned via virtual card POS at signed business merchants. Every credit carries funding-source, class, and pair-window metadata:

```
{ "cashback_type": "BASE_UCB | MUCM",
  "funding_source": "AURA | MERCHANT",
  "pp_class": "PROMO_PP | FUNDED_PP",
  "merchant_id": "UUID",
  "promo_start_at": "TIMESTAMPTZ",     // pair's stored window start
  "promo_end_at": "TIMESTAMPTZ",       // pair's stored window end
  "promo_month_index": 1,              // 1–3 inside window; 4+ after
  "merchant_match_rate": 0.50,
  "merchant_cashback_enabled": true,   // snapshot at txn time
  "aura_budget_status": "AVAILABLE | PAUSED",  // snapshot; cover mode flag if paused
  "card_funded_share": 0.375,          // CFEM / CEM; 1.0 for fully card-funded
  "payment_channel": "IN_APP | VIRTUAL_CARD_POS",
  "reference_txn_id": "UUID" }
```

Entry types: `CASHBACK_CREDIT`, `CASHBACK_SPEND`, `CASHBACK_CLAWBACK`, `CASHBACK_EXPIRY`, `CASHBACK_FORFEITURE`. (The PP Ledger in §20.5 is the authoritative store of PP balances; this ledger records the economic cashback event that produced the PP entry.)

### 20.2 Merchant Ledger

Tracks MNS, POF, VAT, gateway fee, merchant-funded cashback liabilities, the PP reserve deposit, refunds, chargebacks, delivery settlements, and settlement references.

Entry types: `SALE`, `POF`, `VAT`, `GATEWAY_FEE`, `MERCHANT_BASE_UCB` (merchant-funded base after the pair's Promo Window, or cover mode during an Aura pause), `MUCM`, `PP_RESERVE_DEPOSIT` (merchant-funded portion into PP Redemption Reserve), `CARD_ISSUER_FEE`, `REFUND`, `CHARGEBACK`, `SETTLEMENT`.

### 20.3 Platform Ledger (+ Payment Clearing sub-ledger)

Tracks POF revenue, Aura-funded Promo base cashback expense, subscription/AI/advertising/enterprise/delivery revenues, gift/donation conversion commission revenue, pass-through fee recharges, and refund reserves. It does not recognize Purchased PP principal, Payout Balance principal, pass-through partner/store fees, or VAT as revenue.

Entry types: `POF_REVENUE`, `AURA_UCB_EXPENSE`, `PLAN_FEE_REVENUE`, `AI_REVENUE`, `AD_REVENUE`, `ENTERPRISE_REVENUE`, `DELIVERY_REVENUE`, `GIFT_CONVERSION_COMMISSION_REVENUE`, `PARTNER_FEE_PASSTHROUGH`, `REFUND_RESERVE`, `PP_PURCHASE_CLEARING`, `STORE_COMMISSION_EXPENSE`, `FORFEITURE_LIABILITY_EXTINGUISHMENT` (only when legally final; memorandum).

**Payment Clearing sub-ledger** (inside Platform Ledger): `SETTLEMENT_RECEIVED`, `CHARGEBACK_DEDUCTION`, `CLEARING_ADJUSTMENT`, `PROVIDER_FEE_RECHARGE`, `CARD_ISSUER_FEE_RECHARGE`, `PP_PURCHASE_PROCEEDS`, `PP_ISSUER_FUNDING_TRANSFER`, `STORE_COMMISSION_DEDUCTION`, `PAYOUT_PARTNER_FEE_PASSTHROUGH` — provider/store settlement, chargebacks, clearing adjustments, issuer funding transfers, and pass-through fee recharges.

### 20.4 Tax Ledger

Tracks VAT collected, VAT payable, VAT adjustments, and tax-period references (`VAT` entries with `reporting_period`). Extended for virtual-item, conversion-commission, store-commission, and payout-related tax items (§18.4 items 5–7).

### 20.5 PP Ledger (authoritative store of PP balances and classes)

The authoritative store of PP balances, class, lot lineage, and escrow state. PP is a virtual item — no cash value outside the app; entries never create Payout Balance or external withdrawable value.

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| user_id | UUID | PP holder (or platform sub-account) |
| entry_type | ENUM | `PP_ACCRUAL`, `PP_GIFT_ESCROW_DEBIT`, `PP_GIFT_RETURN`, `PP_GIFT_CONVERSION_DEBIT`, `PP_DONATION_PROVISIONAL_DEBIT`, `PP_DONATION_RETURN`, `PP_DONATION_CONVERSION_FINAL_DEBIT`, `PP_SPEND`, `PP_CLAWBACK`, `PP_PROMO_EXPIRY`, `PP_FORFEITURE`, `PP_TOPUP`, `PP_PURCHASE_REFUND_REVERSAL`, `PP_NEGATIVE_BALANCE_ADJUSTMENT`, `PP_RESERVE_DEPOSIT`, `PP_RESERVE_RELEASE`, `PP_ISSUER_MIRROR_DEPOSIT`, `PP_ISSUER_MIRROR_RELEASE` |
| pp_class | ENUM | `PROMO_PP`, `FUNDED_PP`, `PURCHASED_PP` (single class per entry; immutable) |
| amount_piasters | BIGINT | Signed amount; 1 PP = EGP 1 internal pricing/accounting only |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Originating transaction, gift, donation, or purchase reference |
| funding_source | ENUM | `AURA`, `MERCHANT`, `USER`, `ISSUER` |
| origin_lot_id | UUID | Lot lineage carried through spend/gift/donation/clawback; enables exact-lot returns and proportional origin splits |
| metadata | JSONB | Escrow state, gift/donation context, reserve reference, issuer/store reference, forfeiture/expiry notice reference |
| created_at | TIMESTAMPTZ | Timestamp |

**Sub-accounts.** The PP Ledger maintains per-user sub-accounts per class (`PROMO_PP`, `FUNDED_PP`, `PURCHASED_PP`), a platform-level **PP Redemption Reserve** account, a platform-level **PP Issuer Mirror** account (Stage 2), and a **PP Escrow** account for gifts in flight. Each entry posts balanced debits/credits across these sub-accounts (double-entry).

**Class immutability enforcement.** The ledger rejects any entry that would move value from one PP class sub-account to another class sub-account (Promo ↔ Funded ↔ Purchased). This enforces Invariant 23. Gift/donation conversion debits PP and extinguishes it; it never credits recipient PP of any class. A decline/timeout posts exact-lot restoration to the sender's original class sub-account.

**Liability backing.** Cashback PP credits (`PROMO_PP`/`FUNDED_PP`) require a matching `PP_RESERVE_DEPOSIT` (Aura or merchant). `PURCHASED_PP` requires a matching `PP_ISSUER_MIRROR_DEPOSIT` from the licensed issuer/store settlement. No reserve or issuer backing, no issuance (Invariant 29).

### 20.6 Precision, rounding & currency

| Attribute | Value |
|---|---|
| Currency | EGP only (MVP) |
| Storage | Integer piasters (`BIGINT`) |
| Calculation | Decimal arithmetic; floating point never used for financial values |
| Rounding | Round-half-even at the final settlement step; no intermediate rounding |
| Display | `EGP 156.00` |
| Foreign display | Indicative at daily reference rate; never a stored conversion |

### 20.7 Double-entry rules

Every financial event generates balanced, **append-only** entries. Nothing is edited or deleted; corrections use reversing entries referencing the original entry. Every entry contains `entry_id`, `ledger`, `account`, `amount_piasters`, `currency`, `timestamp`, `reference_txn_id`, `entry_type`, and `metadata`. Financial events are idempotent — a duplicated payment or store webhook never duplicates a transaction, cashback credit, PP entry, conversion commission, or revenue recognition.

### 20.8 Payout Balance Ledger (EGP — separate from PP)

The authoritative store of converted, finalized gift/donation proceeds owed to recipients. Balances are EGP monetary obligations mirrored 1:1 against funds safeguarded with the licensed remittance/payout partner. Payout Balance is not PP, is non-spendable, non-transferable, cannot be gifted or converted back to PP, and can only be withdrawn (Stage 2, OFF at MVP) to the recipient's verified own PayPal/bank account after minimum threshold, KYC/AML, and origin holds.

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| user_id | UUID | Recipient |
| entry_type | ENUM | `PAYOUT_CREDIT_FROM_GIFT_FINAL`, `PAYOUT_CREDIT_FROM_DONATION_PROVISIONAL`, `PAYOUT_DONATION_DECLINED_REVERSAL`, `PAYOUT_HOLD_MATURED`, `PAYOUT_WITHDRAWAL_RESERVED`, `PAYOUT_WITHDRAWAL_PAID`, `PAYOUT_WITHDRAWAL_FAILED_RETURN`, `PAYOUT_FROZEN`, `PAYOUT_UNFROZEN`, `PAYOUT_CHARGEBACK_REVERSAL`, `PAYOUT_NEGATIVE_ADJUSTMENT`, `PAYOUT_FORFEITURE`, `PAYOUT_ESCHEAT_TRANSFER` |
| origin_class | ENUM | `PROMO_PP`, `FUNDED_PP`, `PURCHASED_PP`, `MIXED` (with lot split in metadata) |
| origin_lot_id | UUID | Gift/donation conversion lot; mixed-source gifts create proportional sub-lots by origin |
| gross_gift_amount_piasters | BIGINT | Gross PP value extinguished at conversion (= EGP at 1:1 internal accounting) |
| commission_rate | NUMERIC(5,4) | Default 0.5000 (50% all-in; versioned/prospective) |
| commission_amount_piasters | BIGINT | `gross × commission_rate`; recognized as revenue only on finalization |
| payout_credit_piasters | BIGINT | `gross − commission`; credit to recipient Payout Balance |
| currency | CHAR(3) | EGP |
| status | ENUM | `PROVISIONAL_PENDING_DECLINE`, `HELD`, `AVAILABLE`, `WITHDRAWAL_PENDING`, `WITHDRAWN`, `FROZEN`, `FORFEITED`, `NEGATIVE` |
| decline_window_ends_at | TIMESTAMPTZ | Donations: 7 days from provisional credit; null for gifts |
| hold_until | TIMESTAMPTZ | Origin hold from finality: Purchased T+30 · Funded T+21 · Promo T+14; mixed lots mature separately |
| partner_ref | TEXT | Licensed remittance/payout partner transaction or safeguarding reference |
| reference_txn_id | UUID | Originating gift/donation and PP conversion reference |
| metadata | JSONB | Origin split, KYC tier at payout, destination type (PayPal/bank), pass-through fee estimate, freeze/forfeiture/legal basis, notice reference |
| created_at | TIMESTAMPTZ | Timestamp |

**Sub-accounts.** Per-user Payout Balance sub-accounts per origin lot; a platform **Payout Partner Safeguarded mirror** account; and a **Payout Clearing** control account. On finalization: `Payout Partner Safeguarded +gross` (funded from PP reserve release), `Payout Clearing −gross` split into `Conversion Commission Revenue (Aura) +commission` and `Recipient Payout Balance +payout_credit`. Withdrawal reserves the recipient lot and posts `PAYOUT_WITHDRAWAL_PAID` against the partner mirror when paid. A negative Payout Balance is recorded only where lawful and recoverable under partner rules; it blocks further payouts and offsets future credits.

### 20.9 User–Merchant Promo Window Data (operational state & snapshots)

Each `(user_id, merchant_id)` pair has one stored Promo Window record (§4.2), and every cashback transaction snapshots the pair's state at transaction time. This record is the authoritative source for Aura's funding responsibility; there is no merchant-wide active-month counter.

| Column | Type | Description |
|---|---|---|
| user_id | UUID | Verified user identity (PK part 1) |
| merchant_id | UUID | Verified business merchant identity (PK part 2) |
| first_qualifying_txn_id | UUID | Transaction that started the window |
| promo_start_at | TIMESTAMPTZ | First qualifying completed transaction timestamp |
| promo_end_at | TIMESTAMPTZ | `promo_start_at + 3 calendar months` (end-of-month clamp) |
| status | ENUM | `ACTIVE`, `EXPIRED`, `VOIDED_FRAUD` |
| created_at / updated_at | TIMESTAMPTZ | Audit timestamps; immutable except fraud void + audit append |

Every transaction's funding decision snapshots `promo_start_at`, `promo_end_at`, `promo_month_index` (1–3 inside; 4+ after), `merchant_cashback_enabled`, and `aura_budget_status` (available/paused, including per-merchant cap or Guardrail D). Refunds/chargebacks do not reset or extend the window; a refunded-before-completion transaction never starts one; fraud-proven resets void benefits and claw back Promo PP (§21, §22).

---

## 21. Refunds, Reversals & Chargebacks

| Scenario | POF | VAT | Aura-funded Promo PP | Merchant-funded Funded PP (post-window/cover base + MUCM) | Purchased PP | Payout Balance / conversion commission | Gateway / issuer / store fee |
|---|---|---|---|---|---|---|---|
| Full pre-settlement refund | Reversed | Reversed | Reversed (lot restored/clawed back) | Reversed | n/a | n/a | Per provider rules |
| Full post-settlement refund | Debit / adjustment | Adjustment | Clawed back (original lot) | Clawed back (original lot) | n/a | If already converted: reverse credit + commission; negative balance if withdrawn | Per provider rules |
| Partial refund | Proportional | Proportional | Proportional clawback | Proportional clawback | n/a | Proportional reversal of converted amount/commission | Per provider rules |
| Chargeback | Reversed / adjusted | Adjusted | Clawed back | Clawed back | n/a | Reverse credit + commission; negative Payout Balance if already paid out | Per provider rules |
| Purchased PP refund (store-approved) — unspent | n/a | Adjustment per store | n/a | n/a | Reverse unspent `PURCHASED_PP`; adjust issuer mirror | n/a | Store commission per store rules |
| Purchased PP refund (web-approved) — unspent | n/a | Adjustment per tax rules | n/a | n/a | Reverse unspent `PURCHASED_PP`; adjust issuer/PSP | n/a | Non-refundable PSP fees/FX may reduce refund |
| Gift/donation decline or timeout | n/a | n/a | Exact original lots restored to sender | Exact original lots restored to sender | Exact original lots restored to sender | Provisional Payout Credit and commission reversed; no revenue | n/a |
| Purchased PP chargeback after spend/gift | n/a | Adjustment | n/a | Clawback if linked | Negative `PURCHASED_PP` / clawback; ban possible | Freeze/reverse Payout Balance; negative balance; recovery | Per provider/store rules |

Delivery-fee refunds follow §13.2; tips remain refundable to the customer until rider completion. Gift declines/timeouts follow §14.3; donation declines follow §14.2. Purchased PP refunds follow §14.5 (unspent only; store purchases via Apple/Google; web via support; original payment method only).

### 21.1 Clawback rules

Cashback credits — whether Aura-funded (Promo PP) or merchant-funded (Funded PP) — are reversible against their original funding source, class, and lot. The PP Ledger reverses the exact class sub-account that received the credit. If the applicable PP balance is insufficient (already spent or converted), a **negative PP balance** is created against future eligible credits/accrual, and lawful debt recovery applies per partner/issuer rules. Every reversal references the original financial event.

**Conversion clawback (gift/donation).** If a sender's PP credit is later clawed back (refund, chargeback, fraud), and the PP was already converted to a recipient's Payout Balance, the conversion is reversed: the recipient's Payout Balance is debited by the payout credit, and Aura reverses the related conversion commission. If the recipient already withdrew the funds, a **negative Payout Balance** (or lawful receivable) is recorded; further payouts are blocked, future conversions offset, and the licensed partner's recovery process applies. A freeze may be applied pending KYC/AML/fraud review.

**Chargeback on Purchased PP.** If a user buys Purchased PP (Stage 2) and then spends, gifts, or converts it, a subsequent bank chargeback creates a negative `PURCHASED_PP` balance (or negative Payout Balance/freeze if converted), may freeze all PP/Payout balances, and may result in a permanent ban. Refunds of Purchased PP are allowed only for unspent balance to the original payment method; spent/gifted/converted balance is generally non-refundable except where mandatory law requires otherwise.

**Monthly risk-ceiling headroom restoration.** A full reversal *within the same calendar month* restores that month's risk-ceiling headroom; reversals landing in a later month do not restore a closed month's allowance. PP is never directly withdrawn; only Payout Balance withdrawal exists (Stage 2, OFF at MVP).

**No user-facing 20K cap restoration** — the 20K cap is retired; the risk ceiling (§22) is the only user-facing limit. **No cap or program-limit forfeiture:** truncation of a new accrual means the excess is not generated; it never erases previously credited PP except through disclosed expiry, refund/chargeback, fraud action, or closure forfeiture (§§2.7, 14.6).

---

## 22. Anti-Fraud Economics

| Threat | Mitigation |
|---|---|
| Cashback funding manipulation | Pair's stored `promo_start_at`/`promo_end_at`, status, and merchant cashback-enabled state verified at transaction time (§4.2); no merchant-wide clock |
| Cashback configuration manipulation | Versioned merchant configuration with effective timestamps; transaction-time snapshots (§5.2) |
| MUCM abuse | Match rate validated against permitted values {0%, 50%, 75%, 100%} |
| Risk-ceiling evasion | Per-user ceiling EGP 250,000/month, EGP 1,000,000/year; device, payment, identity, and behavioural controls; multi-account detection |
| Cashback duplication | Idempotent, transaction-based credit generation |
| Cashback reversal abuse | Original-entry references; auditable reversal events (§21); pair window never resets on refund |
| Promo Window reset (sybil users/merchants) | Window keyed to verified user identity and verified merchant/business identity; re-registration, branches, new devices, new accounts do not restart the pair's window; fraud-proven resets void benefits and claw back Promo PP (§4.2) |
| Merchant Aura-budget collusion | Per-merchant Aura budget EGP 50,000/month across all customer Promo Windows; collusion-pattern monitoring; Guardrail D aggregate cap; cover-mode switch requires merchant funding |
| Aura budget drain | Guardrail D: aggregate Aura-funded Promo base ≤ approved pilot budget (hard EGP 3M/month). When exhausted, Aura Promo base pauses for affected transactions; merchant-funded cashback and previously opted-in MUCM continue |
| Individual-seller abuse | Business-like signals → review and prospective reclassification; 10-transaction / EGP 25,000 monthly discounted-MNS cap (§3.3); no Promo Window or cashback ever |
| Cashback farming / high-ticket abuse | Velocity controls; tiered CEM caps; settlement-eligibility gating |
| Milestone boundary gaming | Step-based (non-linear) CEM unlock; repeat-pattern monitoring |
| **PP recycling loop** | **No cashback on PP-funded purchases** (Invariant 26); card-funded share determines CFEM |
| **PP class conversion / laundering** | Class immutability enforced at ledger layer (Invariant 23); gifts/donations extinguish sender PP into Payout Balance (EGP), never recipient PP; no PP-to-PP transfer |
| **Self-gift / self-donation / gift rings** | Blocked at platform layer; account-graph, device, payment-instrument, payout-account, IP, and KYC-identity link analysis; velocity caps; ring detection; collusive conversion treated as fraud |
| **Fake-follower tier gaming** | Verified-follower definition (KYC Tier 1+, age ≥ 90 days, not fraud-flagged); anomaly detection on tier-crossing patterns and bot/purchased followers |
| **Gift/donation velocity abuse** | Gross received gifts/donations ≤ EGP 50,000/day and ≤ EGP 500,000/month per recipient across all senders; per-send/per-sender limits; KYC-tier payout limits |
| **Buy→gift→payout laundering (Stage 2)** | Purchased PP refundable only to original payment method for unspent balance; 50% conversion commission; T+30 origin hold; recipient KYC/AML; source-of-funds review; age 18+; card/store mismatch checks; refund-to-original-method enforcement |
| **Purchased PP / app-store refund abuse** | Purchase velocity and spending limits; Apple/Google refund decisions reconciled before reversing unspent PP only; store chargeback and refund-ratio monitoring; ban for repeated abuse |
| **Account takeover before gift/conversion/payout** | Device binding, biometrics/step-up auth on high-value gifts, change-of-destination cooling period, manual review |
| **Post-conversion/payout reversal** | Negative Payout Balance and/or negative PP balance; clawback against future credits/payouts; freeze; debt recovery; partner rules; ban |
| **Payout destination mismatch** | Payout only to recipient's own KYC-verified PayPal/bank account in the recipient's verified name; sanctions/PEP/adverse-media screening; no third-party payout |
| **Underage purchase/gifting** | Age gate 18+ (local majority; 19+ South Korea) with verification before purchase or sending gifts/donations; parental/regulatory compliance |
| **Third-party resale / trading** | Detection of off-platform PP resale/trade offers and coordinated transfers; balance revocation, freeze, or permanent ban |
| Fake merchants | Verified onboarding + bank/settlement verification |
| Refund abuse | Automatic PP clawback (§21); pair window not reset |
| Account farming | Device, payment, identity, and behavioural controls; promo identity dedupe |
| Gateway/POS fraud | PSP fraud controls; real-time registry verification; velocity controls; card-sharing detection via device binding/biometrics (§17.5) |
| Merchant promotion abuse | Promotion budgets and Guardrails A/B/C/D; per-merchant Aura cap |

**The per-user risk ceiling (EGP 250,000/month, EGP 1,000,000/year).** This replaces the retired 20K cap. It is framed here — as an anti-fraud control — not in §4 as a cashback mechanic. With the tiered CEM cap at EGP 10,000,000 and fully card-funded spend: an EGP 10,000,000 C3 transaction at 8.0% generates potential cashback of EGP 10,000,000 × 8.0% × 45% = EGP 360,000, which is truncated at full headroom to the EGP 250,000 monthly ceiling; an EGP 10,000,000 C11 transaction at 2.5% generates EGP 112,500, below the ceiling. The ceiling therefore binds only at very high category-1/2/3 volume (or an attack); it never affects ordinary users. It bounds an attack at EGP 1,000,000/year per verified identity.

---

## 23. Eligibility Rules (consolidated)

| Rule | Threshold |
|---|---|
| Minimum transaction for cashback (business) | MNS ≥ EGP 150 |
| Maximum cashback-eligible MNS per transaction | Tiered: EGP 100,000 / EGP 1,000,000 / EGP 10,000,000 by MNS milestone (§2.1) |
| Cashback on PP-funded purchases | **None — card-funded share only** (Invariant 26) |
| Per-user risk ceiling (total accrual) | EGP 250,000/month, EGP 1,000,000/year (§22) |
| **User-facing monthly cashback cap** | **None — retired** |
| Cashback on individually listed items | **Never — EGP 0 in all periods and channels; no Promo Window** |
| Aura-funded Promo base (Promo PP) | Business merchants; inside each `(user, merchant)` pair's three-calendar-month Promo Window only; subject to Guardrail D and the EGP 50,000/month per-merchant Aura cap across all customer Promo Windows |
| Merchant-funded base after the Promo Window (Funded PP) | Business merchants only; explicit opt-in; disabled by default; cover-mode funding during an Aura budget pause |
| MUCM options | 0% (default) / 50% / 75% / 100% of base UCB; business merchants only; Funded PP; continues when already opted in even during an Aura pause |
| PP — spendable | Everywhere PP is accepted (any channel, any seller); spending order Promo → Funded → Purchased |
| PP — giftable | All PP classes; sender 18+ (19+ South Korea); 72h escrow; recipient receives Payout Balance (EGP), never PP |
| PP — donation | All PP classes; sender 18+ (19+ South Korea); min EGP 5; 7-day decline window; recipient receives Payout Balance (EGP), never PP |
| PP — direct withdrawal | **Never. PP of any class cannot be withdrawn directly.** |
| Payout Balance — withdrawal | **Stage 2 only (OFF at MVP)**; separate EGP balance; min EGP 100; KYC/AML-gated; origin holds; recipient 18+ (19+ South Korea); licensed remittance partner; no separate Aura withdrawal fee |
| Gift/donation conversion commission | **Default 50% all-in** (typically around 50%) of gross gift/donation at finalization; disclosed; prospective changes only |
| PP top-ups / Purchased PP | **Stage 2 only**; licensing-gated; 18+ (19+ South Korea); spending limits; web vs App Store/Google Play pricing reflects store commission up to 30%; unspent refunds only to original payment method |
| Promo PP expiry | 24 consecutive months of account inactivity, with prior notice (≥30 days) |
| Funded PP / Purchased PP expiry | No time-based expiry while account open and in good standing |
| Closure forfeiture | Deletion after 30-day grace; ban; termination — remaining PP forfeited without refund except where mandatory law requires otherwise; Payout Balance frozen and handled under partner rules/law |
| Virtual card POS (POF + cashback) | Merchant active Aura-signed **business** merchant at transaction time; individually listed items: POF only, no cashback; POS-only, no cash withdrawal |
| Chat minimum gift | Verified-follower tiers (<1K free; 1K→PP 5; 2K→PP 10; 4K→PP 15; ≥8K→PP 20) |
| Minimum donation | EGP 5 |
| Game creation allowance (regular games) | **2 creations/day free** (Africa/Cairo calendar day, creator-side only); then Platform Subscription entitlement or `GAME_CREATION_FEE` (TBD). Participation always free; **no normal-user money challenges** (§16.7.4) |
| Sponsored games | **Business/org/platform creators only**; entry always free, never counts toward limits; sponsor-funded prizes recorded before open; organizer premium = trial → tier or per-use fee (§16.7.4) |
| Group Event hosting | **2 hosted/month free**; then subscription or `EVENT_HOST_FEE` (TBD). Joining free (§16.7.5) |
| Date meetups | **18+ verified only**; trusted-contact supervision required; **2 initiated/month free**, then subscription or `DATE_MEETUP_FEE` (TBD, initiator-paid); legal/safety-gated (§16.7.5) |
| Consumer Platform Subscription | Monthly platform product (§14.1.4): expanded feature access + gated-content bypass; **usage only** — no Profile Unlock, no follower/Payout Credit, no POF/cashback effect; holder 18+ per §14.1.6 (§16.7.3) |
| C2C individual-seller scope | General owned goods (existing §3.3 services carve-out stands); ×0.70 POF, cashback always EGP 0 (§16.7.6) |
| Person-task bids | EGP escrowed bid (never PP); `JOB_TASK_COMMISSION_RATE` TBD on released bid; bid principal is not revenue (§16.7.7) |
| Business job fee | Fixed fee **per successful hire**, console-configured (amount TBD); applicants always free (§16.7.7) |
| Social platform fee | **Retired — replaced by the all-in conversion commission (default 50%)** |
| Age eligibility | 18+ or local age of majority (19+ South Korea) to buy PP or send gifts/donations; KYC/identity verification for payout |
| Third-party resale/trading of PP | Prohibited; may result in revocation, freeze, or ban |

---

## 24. Discovery, Map Presence & Privacy Economics

Retained unchanged from the previous Phase 3; included here so this unified document is self-contained. Full UX behaviour is specified in Phase 6/6.1/8.

### 24.1 Organic discovery ranking

Organic visibility of any person/content on the map is a function of **proximity**, **freshness** (normalized to 7 days), **engagement** (recency-weighted), and **recency** (most-recent first on ties):

```
popularity = w_d × proximity + w_f × freshness + w_e × engagement + w_r × recency
```

### 24.2 Anti-corruption guardrails

- **Listing floor:** organic visibility in any map zone is never reduced below a neutral baseline (at most ~10 people visible within a 50 m zone, nearest first). Paid boosts raise exposure without changing organic scores.
- **Boost exposure cap:** a single boosted content has a maximum display window (6 hours).
- **Verified display:** boosted/picked content carries an explicit "Ad"/"Featured" badge (TRA-007). Sponsored Discovery (§10.3) is a separate, labeled surface and never modifies organic rank.
- **Purchase model:** boosts are user-funded visibility upgrades, purchased as self-serve boost tickets under the social-layer product rules (Phase 8); boosts are not part of POF, cashback, PP class, or MUCM economics. Platform-picked Recommended content is disclosed as "picked by Aura" and is free of charge.
- **Fraud prevention:** duplicate views, bot accounts, and view-engagement farms are flagged by behavioural analysis.

### 24.3 No-scrolling contract

Every content unit is a person. There is no infinite content stream. While scrolling is on, the user may enter one person's content, view it, and exit; on the tiredness popup the app **stops scrolling entirely** — the only way forward is a deliberate new destination. An advisory health notice appears after a configured in-app time (e.g. 30–45 min); an automatic pause engages after a configured maximum (e.g. 2 hours), forcing move-mode until the user leaves. The cap is platform-enforced.

### 24.4 Map presence — the 24h-active rule

- An entity is on the map **iff** it has **active posts** **or** is **followed by the viewer** while having no active posts (follow-persistence). Unfollowing removes persistent presence.
- **24h-active rule (sole mechanism):** a post is active when created and becomes inactive after **24 hours**. No other presence mechanism exists; unlimited posting is allowed, and a user may re-post when prior posts expire.
- Only the location point, visibility state, and approximate time are shared for people — no names, contact info, or identity PII by default. Businesses show business data. Map search covers people, businesses, and offers (including cashback availability), with distances shown.

### 24.5 Live location, consent & deletion (PDPL)

- A shown location updates **only while the entity has the app open and visible**; otherwise the map shows the last point while active posts exist. Streaming resumes on reopen.
- Follow state is per-account and visible to the followed entity. Unfollow is a clear consent action.
- Every visibility change, post activation/expiry, and consent decision appends a privacy event (account, type, point, timestamp, consent action) queryable for regulatory audit.
- **Account deletion removes all streamed/last map points** (PDPL 2020).

---

## 25. Phase 3 Economic Invariants

These rules are non-negotiable platform safety constraints.

```
1.  POF = MNS × effective_pof_rate, where
    effective_pof_rate = category_rate × seller_multiplier (C1 8.5% … C11 2.5%;
    business multiplier 1.00, individual multiplier 0.70).

2.  Base UCB (business listings) = CFEM × effective_pof_rate × 45%.
    For individually listed items and PP-funded portions, base UCB = EGP 0 always.

3.  MUCM = UCB_Gross × merchant_match_rate, merchant_match_rate ∈ {0%, 50%, 75%, 100%}.
    MUCM is optional and merchant-funded (FUNDED_PP). For individually listed items
    and PP-funded portions, MUCM = EGP 0 always.

4.  UCB_Total = UCB_Gross + MUCM.
    UCB_Final = Base_Credited + MUCM_Credited under the risk-ceiling truncation (§2.1);
    no 20K cap exists; truncation means the excess is not generated and not charged
    to the merchant; it is not owed and not carried forward.

5.  Each (user_id, merchant_id) pair has a three-calendar-month Promo Window starting
    at the pair's first qualifying completed transaction (MNS ≥ EGP 150, verified
    business merchant, not fraud-flagged). Inside that window, Aura funds
    100% of Base_Credited as PROMO_PP, subject to Guardrail D and the EGP 50,000/month
    per-merchant Aura cap across all customer Promo Windows. The merchant optionally
    funds MUCM as FUNDED_PP.

6.  After the pair's Promo Window, Aura-funded cashback = EGP 0. Cashback is disabled
    by default; the merchant must explicitly enable it and then funds base UCB plus
    optional MUCM, both FUNDED_PP. During an Aura budget pause inside the window, the
    merchant may enable cover mode to fund base + MUCM; already opted-in MUCM
    continues as merchant-funded even if cover is off.

7.  Individually listed items have no Promo Window and no cashback in any period
    or channel.

8.  CEM (tiered: EGP 100,000 / EGP 1,000,000 / EGP 10,000,000 by MNS milestone)
    remains active permanently. The end of a pair's Aura Promo Window does not
    remove the CEM calculation or its caps.

9.  No user-facing monthly cashback cap exists. A per-user risk ceiling of
    EGP 250,000/month and EGP 1,000,000/year (total accrual) bounds exposure as an
    anti-fraud control. No cashback below MNS EGP 150; no cashback before
    settlement eligibility; no cashback on PP-funded portions.

10. Aura-funded (platform-funded) incentives ≤ 50% of POF (Guardrail B).
    Merchant-funded cashback is excluded from this calculation.
    Guardrail D: Σ Aura_Funded_UCB per month ≤ Launch_Subsidy_Budget
    (hard ceiling EGP 3,000,000/month unless amended).
    Per-merchant Aura budget: Σ Aura_Funded_UCB per merchant per calendar month
    ≤ EGP 50,000 across all customer Promo Windows; sub-bound of D.

11. PTC_Final ≥ category_floor_rate × MNS (Guardrail A; floor scaled 0.70×
    for individually listed items). When A, B, and D conflict, the stricter applies.

12. Merchant total cost (Guardrail C) is disclosed as % of MNS before
    activation/settlement (§7.2).

13. Individual-seller POF uses the 0.70× multiplier prospectively only;
    reclassification to business never reprices past transactions and
    never grants retrospective cashback. A buyer's Promo Window at a merchant is
    keyed to verified merchant identity and never backdated across individual-seller
    transactions.

14. No monetary referral commission, merchant referral match, platform
    match subsidy, or referral-based bonus exists in this model.

15. All financial events are append-only, idempotent, and auditable (§20).

16. Gateway costs, card-issuer fees, app-store commissions, pass-through
    processor/payout fees, VAT, rider tips, PP reserve deposits, Purchased PP
    principal, and Payout Balance principal are not Aura revenue.

17. Virtual card POS transactions trigger POF (and, for business listings,
    cashback) only when the merchant is active and Aura-signed at
    transaction time. Card-issuer fees are pass-through costs, excluded
    from PTC and guardrails. The virtual card is POS-only and does not
    provide PP withdrawal.

18. Subscription plans never change POF, cashback, MUCM, PP class, or a
    pair's Promo Window. AI usage is never unlimited on a fixed-price plan (§11).

19. Every revenue event maps to exactly one revenue source (§16.3)
    and to an auditable ledger entry.

20. PP is a virtual item: a limited, revocable license to use a digital item
    inside Aura, not currency, e-money, a security, or property, with no
    monetary value outside the app. 1 PP = 1 EGP for internal pricing, display,
    and accounting only; stored in piasters; no external FX peg. The user holds
    one spendable PP balance split into internal classes PROMO_PP, FUNDED_PP,
    and PURCHASED_PP; there is no second spendable/withdrawable PP wallet.

21. No cap or program-limit forfeiture; expiry, refund, fraud, and closure
    apply only as disclosed. A risk-ceiling truncation means the excess is not
    generated and not charged to the merchant; it never voids previously credited PP.

22. PP is never directly withdrawable. The only conversion path is a finalized
    virtual gift or donation: sender PP is debited/extinguished and the recipient
    receives a credit to the separate Payout Balance (EGP) in the recipient's name,
    never PP. Declined or timed-out gifts/donations restore the exact original
    PP class lots to the sender.

23. PP class is immutable inside the PP wallet: PROMO_PP, FUNDED_PP, and
    PURCHASED_PP never convert into one another through spend, gift, donation,
    correction, or reversal. Gift/donation conversion extinguishes PP into
    Payout Balance; it is not a transfer of PP between users.

24. PP spending order: PROMO_PP first, then FUNDED_PP, then PURCHASED_PP.
    FUNDED_PP and PURCHASED_PP have no time-based expiry while the account is
    open and in good standing. PROMO_PP expires after 24 consecutive months of
    account inactivity, with at least 30 days' prior notice; eligible activity
    before expiry resets the inactivity clock.

25. Payout Balance is a separate EGP monetary ledger, not PP and not a deposit,
    created only by finalized gift/donation conversion; it is not spendable at
    merchants, transferable, giftable, convertible back to PP, or purchasable.
    Withdrawal is OFF at MVP and Stage 2 only; minimum EGP 100; KYC/AML-gated;
    origin holds apply (Purchased T+30, Funded T+21, Promo T+14 from finality;
    donations carry a 7-day decline window followed by the origin hold; mixed
    sources split proportionally by origin); payouts go only to the recipient's
    own verified PayPal/bank account through a licensed remittance partner.

26. No cashback on PP-funded purchases; cashback is earned on card-funded spend only.

27. Gifts and donations may be funded from any PP class. Aura's conversion
    commission is an all-in default 50% of the gross gift/donation amount
    (typically around 50%), disclosed before sending and changed only
    prospectively; recipient Payout Credit = gross × (1 − commission rate).
    There is no separate 5% social platform fee and no separate Aura withdrawal fee;
    licensed partner/processor/FX fees are pass-through and disclosed.

28. No free-form P2P transfer, resale, trading, or third-party purchase of PP;
    transfers occur only as gifts/donations through the designated escrow or
    provisional-conversion flow. Users must be 18+ (local age of majority; 19+ in
    South Korea) to buy PP or send gifts/donations; age verification applies.

29. PP is always cash-backed: cashback PP by the PP Redemption Reserve
    (Aura- or merchant-funded at generation); PURCHASED_PP by the licensed
    issuer/prepaid partner or store/PSP settlement; Payout Balance by the
    licensed remittance/payout partner. Aura never holds customer balances as
    operating float. No backing, no issuance.

30. Per-user total cashback accrual ≤ EGP 250,000/month and ≤ EGP 1,000,000/year.

31. Aura-funded Promo base ≤ Guardrail D budget and ≤ EGP 50,000/month per merchant
    across all customer Promo Windows; merchant-funded cashback excluded from D.

32. Breakage is never planned revenue. Promo PP expiry is a liability reduction;
    deletion/ban/termination forfeiture extinguishes PP liability only when
    legally final; Funded PP and unspent Purchased PP have no time-based expiry.

33. Purchased PP is Stage 2, licensing-gated. Price: web P0; in-app
    In_App_Price_pre_tax = P0 ÷ (1 − store_commission_rate), rounded to the
    store's available tier, plus applicable tax; spending limits, tax, and FX
    disclosed; purchases are generally final except where law requires otherwise;
    refunds only for unspent balance to the original payment method (App Store/
    Google Play refunds via the store; web via Aura support); spent, gifted, or
    converted PP is generally non-refundable; a bank chargeback may freeze balances,
    create a negative balance, and ban the account.

34. Account closure/forfeiture: voluntary deletion has a 30-day grace period;
    at effective deletion, remaining PP (all classes) is forfeited without refund
    except where mandatory law requires otherwise. Ban or termination forfeits
    remaining PP. Payout Balance is frozen and handled under the licensed partner's
    rules and applicable law, with forfeiture only to the extent legally permitted.
    No other forfeiture exists.

35. AML/CFT: Aura owns program-level obligations where confirmed (CDD/KYC,
    sanctions/PEP/adverse-media screening, transaction monitoring, SAR/STR filing,
    ≥5-year records, MLRO, training, audit); licensed issuer/remittance partners
    perform their own licensed obligations and safeguard funds. A legal opinion
    confirming obliged-entity allocation, remittance perimeter, MVP Payout Balance
    accrual permissibility, and forfeiture enforceability is a Stage 2 gate.
```

---

## 26. Phase 1 Principles → Phase 3 Resolutions

| Phase 1 Principle | Phase 3 Resolution |
|---|---|
| Aura earns primarily from POF | Confirmed — POF = MNS × effective_pof_rate; C1 8.5% → C11 2.5%; business 1.00 / individual 0.70 (§3) |
| Cashback is a marketplace mechanism | Base cashback = 45% of POF on CFEM, bounded by tiered CEM caps and the per-user risk ceiling (§§2, 4, 22) |
| Cashback is governed centrally | Aura controls the formula, caps, eligibility, and Aura-funded Promo base inside each pair's Promo Window; the merchant controls only post-window opt-in participation and MUCM (§§4–5) |
| Users see cashback in EGP | Confirmed (TRA-008); PP is displayed at 1 PP = 1 EGP internal equivalent; internal percentages and funding source are not shown; Payout Balance is shown separately in EGP and never as PP |
| Cashback is in-app credit; no MVP withdrawal | **Superseded:** cashback is credited as PP (virtual item, no cash value outside the app). PP is never directly withdrawable. A finalized gift/donation converts sender PP into the recipient's separate Payout Balance (EGP) after the 50% all-in commission. Payout Balance withdrawal is OFF at MVP and Stage 2 only via a licensed remittance partner after threshold, KYC/AML, and holds; at MVP conversion accrues a non-withdrawable Payout Balance only if legal confirms accrual is permissible, otherwise gifting/conversion defers to Stage 2 (§14) |
| Cashback does not expire during active use | Confirmed for Funded PP and Purchased PP; Promo PP has 24-month inactivity expiry with prior notice; deletion/ban/termination forfeiture applies as disclosed (§14.6) |
| Referral is controlled acquisition | **Superseded:** no monetary referral commission/match/subsidy; non-financial attribution only (§6) |
| Merchant match is optional | Confirmed as MUCM at 0% / 50% / 75% / 100%, default 0%, merchant-funded, Funded PP (§5) |
| Temporary platform-funded cashback | Aura funds base UCB as Promo PP inside each `(user, merchant)` pair's three-calendar-month Promo Window, subject to Guardrail D and the EGP 50,000/month per-merchant Aura cap (§4.2–4.3) |
| Permanent platform-funded cashback | **Removed.** After the pair's Promo Window, Aura-funded cashback = EGP 0 |
| Merchant-funded cashback | After the pair's Promo Window, explicit opt-in, disabled by default, Funded PP; cover mode during an Aura budget pause (§4.3) |
| Individually listed items | POF at 0.70×; **no cashback and no Promo Window** (§3.3) |
| Platform-funded incentives ≤ 50% of POF | Confirmed as Guardrail B, with 5%-of-POF reserved headroom (§8) |
| Transaction contribution floor | Confirmed as Guardrail A (§3.1) |
| Merchant cost transparency | Guardrail C (§7.2, TRA-006) |
| Payment Clearing sub-ledger | Confirmed inside Platform Ledger (§20.3) |
| Compliance & Privacy is a first-class domain | PDPL consent/DSR/retention, age gates, KYC/AML, and map-privacy events (§§14.4, 18, 24.5) |
| Financial events are append-only and idempotent | Confirmed (§20.7) |
| Integer-piaster storage, deterministic decimal arithmetic | Confirmed (§20.6) |
| Gateway fees are pass-through, not Aura revenue | Confirmed (§19) |
| VAT is not Aura revenue | Confirmed (§18) |
| Per-transaction cashback cap | Tiered CEM caps with step-based milestone unlock (§2.1); CFEM scales by card-funded share |
| In-store payment capability | Virtual card POS via CBE-licensed issuer (Stage 2), POS-only; conditional on signed/active status and item classification (§17) |
| Virtual Items Policy | **Added:** PP is a limited revocable license, non-transferable except designated gifting, no direct cash-out, no third-party resale/trading; 18+ (19+ South Korea) to buy or gift; Purchased PP store pricing reflects store commissions (§§2.7, 14.5) |
| Payout Balance | **Added:** separate EGP balance from finalized gift/donation conversion only; 50% all-in commission; non-spendable/non-transferable; Stage 2 withdrawal only, min EGP 100, KYC/AML and origin holds; partner fees pass-through (§§2.8, 14.4) |
| Two aggregate budgets | Guardrail D (EGP 3M/month aggregate hard ceiling) and per-merchant Aura budget (EGP 50,000/month across customer Promo Windows) (§2.2, §8) |

---

## 27. Deferred Items & Open Decisions

| Item | Status / Deferred to |
|---|---|
| **Payout Balance withdrawal (cash-out)** | **Stage 2, OFF at MVP** — licensed remittance/payout partner, KYC/AML-gated, hold-gated, min EGP 100, no separate Aura withdrawal fee; recipient 18+ (19+ South Korea); pass-through partner/FX fees disclosed (§14.4). Architecture locked now. |
| **MVP Payout Balance accrual** | **Conditional** — at MVP, finalized gifts/donations may accrue a non-withdrawable Payout Balance only if legal confirms accrual is permissible; otherwise social gifting/conversion defers to Stage 2 (§14.4, §18.4 item 6) |
| **Purchased PP (formerly top-ups)** | **Stage 2** — licensing-gated; web and App Store/Google Play; 18+ (19+ South Korea); spending limits; in-app price grossed up for store commission up to 30%; unspent refunds only to original payment method via store (Apple/Google) or web support (§14.5) |
| **iOS social monetization** | **Deferred — decision required** on App Store Guideline 3.1.1 (IAP at 15–30% vs. web/Android external payment). Social ships Android/web at launch. |
| **AML allocation / remittance perimeter** | **Decision locked; legal opinion required as Stage 2 gate** — Aura program-level obliged entity where confirmed; licensed issuer/remittance partners own their licensed obligations and safeguard funds (§14.4, §18.4 item 6) |
| Virtual card POS implementation | Stage 2 (§17); POS-only, no cash withdrawal; architecture locked here |
| Mission Suite / campaign-management fees | Stage 4, validation-gated (§15) |
| Aggregate benchmarking products | Stage 4, privacy/legal review (§15) |
| Advanced ads marketplace, installment economics, international payments, multi-currency | Future phases |
| Hard per-category merchant-cost ceiling (beyond Guardrail C disclosure) | Validation-phase decision |
| Delivery pricing-engine parameters per operating area | Phase 4 pilot validation (§13.2) |
| Launch subsidy budget (Guardrail D parameter) | Phase 4 pilot parameter; hard ceiling EGP 3,000,000/month unless amended |
| Per-merchant Aura launch budget | **EGP 50,000/month across all customer Promo Windows — locked** |
| Verified-follower filtering method (mechanical) | Phase 6/8 build detail; definition locked (§14.1) |
| Minimum donation amount | **EGP 5 — locked** |
| Gift/donation conversion commission | **50% default all-in (typically around 50%) — locked; prospective changes with notice** (§2.7, §14) |
| Social platform fee / separate withdrawal fee | **Retired** — no 5% social platform fee and no 2% Aura withdrawal fee; 50% conversion commission all-in, partner/processor fees pass-through |
| Payout origin holds | **Purchased T+30 · Funded T+21 · Promo T+14 from conversion finality; donations 7-day decline window then origin hold; mixed-source proportional — locked (Stage 2)** |
| KYC tiers | **No-KYC = EGP 0 · Tier 1 ≤ EGP 10,000/month · Tier 2 higher per partner/legal — locked (Stage 2)** |
| Gift escrow timeout | **72 hours — locked** |
| Donation decline window | **7 days — locked** |
| Promo PP expiry | **24-month consecutive inactivity, ≥30 days' notice — locked** |
| Funded / Purchased PP expiry | **No time-based expiry while account open and in good standing — locked** |
| Spending order | **Promo → Funded → Purchased — locked** |
| Age eligibility | **18+ (local majority; 19+ South Korea) to buy PP or send gifts/donations — locked** |
| Purchased PP pricing formula | **Web P0; in-app P0 ÷ (1 − store_commission_rate), rounded to store tier, before tax — locked** |
| Deletion grace period | **30 days — locked** |
| Final tax classification of cashback PP, Purchased PP, gift/donation conversion commission, store commissions, recipient income, promo expiry, forfeiture | **Open — confirm before respective launch** (§18.4) |
| ETA electronic-distribution-platform registration | **Open — confirm at activation** (§18.4) |
| Store pricing / anti-steering / iOS social (Guideline 3.1.1) | **Open — confirm with Apple/Google before Stage 2** (§18.4 item 7) |
| Volume-tier POF, welcome rate, subscription POF discounts | **Retired** (§3.4) |
| Monetary referral architecture | **Retired** (§6) |
| 20,000 EGP user-facing cashback cap | **Retired** (§4.4) |
| Two-balance wallet/PP overflow design | **Retired** (§2.5) |
| Merchant-wide Active Merchant Month clock | **Superseded by per-user, per-merchant Promo Window** (§4.2) |
| Withdrawable Funded PP / class-preserving gifts / 5% social fee / 2% withdrawal fee | **Superseded by Virtual Items Policy** (§§2.7–2.8, 14) |
| Core Monetization amounts (Decision #214) | **Parameters TBD — Phase 4 validation → Phase 3 amendment before charging:** `CONSUMER_SUBSCRIPTION_PRICE`, `GAME_CREATION_FEE`, `EVENT_HOST_FEE`, `DATE_MEETUP_FEE`, `SPONSORED_GAME_ORGANIZER_FEE`, `JOB_POSTING_FEE_PER_HIRE`, `JOB_TASK_COMMISSION_RATE`, business premium trial durations. Structures locked in §16.7; prospective versions only |
| Game wagering (user-vs-user money/PP stakes) | **Stage 2, OFF pending written legal opinion.** Normal users can never create sponsored games or money challenges; sponsored prizes are organizer-funded only (§16.7.4) |
| Supervised Date launch | **Legal/safety-gated** — 18+ verification, trusted-contact supervision, event-window location, reporting flows must be legally signed off before any Date fee is charged (§16.7.5, Phase 8 §8.13) |
| Voice streaming in games (provider, recording/moderation duties) | **Open** — provider and moderation/recording obligations decided in Phase 7.1 architecture + Phase 5.1 batch; no voice recording by default |
| Tax classification of access/subscription fees, task commissions, job fees, game prizes | **Open — confirm before respective launch** (§18.4 pattern) |

---

## 28. Final Phase 3 Position

Aura's commercial model is based on a category-scheduled Platform One Fee, with a controlled cashback mechanism designed to support customer acquisition, merchant collaboration, and customer retention. **All cashback is credited in Platform Points (PP), a virtual item governed by the Virtual Items Policy (§2.7): 1 PP = 1 EGP for internal pricing and accounting only, no monetary value outside the app, no direct cash-out.**

For each **`(user, merchant)` pair**, Aura automatically funds the customer's base cashback — 45% of the transaction's POF applied to CFEM — for **three calendar months from the pair's first qualifying completed transaction** (the pair's Promo Window). Aura-funded base is credited as **Promo PP**. Independently, the merchant may add optional merchant-funded uplift (MUCM at 0%, 50%, 75%, or 100%) credited as **Funded PP**. Aura funding is subject to Guardrail D (hard EGP 3,000,000/month ceiling) and a **per-merchant Aura budget of EGP 50,000/month across all that merchant's customer Promo Windows**; each pair's window runs independently and does not pause or stretch.

After a pair's Promo Window, Aura's funding responsibility ends. Cashback is **disabled by default**; the merchant must explicitly enable it and then funds both base cashback and any MUCM itself (Funded PP). During an Aura budget pause, a merchant may enable cover mode to fund base + MUCM; previously opted-in MUCM continues even if cover is off. The cashback formula is identical in all periods — only the funding responsibility and PP class change — and CEM remains permanently in force.

**Individually listed items stand outside the cashback system entirely:** POF applies at the 0.70× individual multiplier, no cashback is generated in any period or channel, and no Promo Window exists.

**PP is a spendable virtual item, non-transferable except through designated gifting.** Promo PP (Aura-funded), Funded PP (merchant-funded), and Purchased PP (user-bought, Stage 2 licensing-gated) all spend at PP-accepting merchants; spending order is Promo → Funded → Purchased. Within the PP wallet, class is immutable. **No cashback is earned on PP-funded purchases** — cashback is earned on card-funded spend only, closing the recycling loop. Promo PP expires after 24 consecutive months of account inactivity with prior notice; Funded PP and unspent Purchased PP do not expire on a time basis while the account is open and in good standing.

**Gift/donation conversion is the only path to withdrawable value — and it never creates recipient PP.** On finalization (after 72-hour gift escrow; donation day 7 after a 7-day decline window), sender PP is extinguished and the recipient receives a separate **Payout Balance (EGP)** after Aura's all-in conversion commission (default **50%**, typically around 50%). Payout Balance cannot be spent, transferred, gifted, converted back to PP, or bought; it is withdrawable **only at Stage 2**, after the EGP 100 minimum, KYC/AML, and origin-specific holds (Purchased T+30, Funded T+21, Promo T+14; mixed gifts split proportionally; donations add a 7-day decline window), through a licensed remittance/payout partner to the recipient's own verified PayPal/bank account. There is **no separate 5% social platform fee and no separate Aura withdrawal fee**; partner/processor/FX fees are disclosed pass-through costs. Purchased PP (Stage 2) is sold via web and app stores, with in-app prices grossed up for store commissions up to 30% (`P0 ÷ (1 − rate)`); it is 18+ (19+ South Korea), subject to spending limits, generally final, and refundable only for unspent balance to the original payment method (store refunds via Apple/Google; web via support).

**The 20,000 EGP user-facing cashback cap is retired.** A per-user risk ceiling (EGP 250,000/month, EGP 1,000,000/year of total accrual) bounds exposure as an anti-fraud control. **No cap or program-limit forfeiture** — truncation on a single transaction means the excess is not generated and not charged to the merchant; PP is not voided except through disclosed Promo inactivity expiry, refund/chargeback/fraud clawback, and deletion (after 30-day grace)/ban/termination forfeiture, except where mandatory law requires otherwise. Payout Balance on closure is frozen and handled under the licensed partner's rules and applicable law. Users must be 18+ (local age of majority; 19+ in South Korea) to buy PP or send gifts/donations.

**Withdrawal is OFF at MVP.** At MVP the loop is: launch cashback → Promo/Funded PP → spend at merchants, or send gifts/donations that convert to a non-withdrawable Payout Balance only if legal confirms MVP accrual is permissible (otherwise social conversion defers to Stage 2). Stage 2 turns on the licensed remittance rail, KYC/AML-gated withdrawal, and Purchased PP commerce.

**Access monetization (Decision #214, §16.7) sits beside — never inside — the transaction engine:** every core feature carries a free usage limit (2 game creations/day, 2 hosted events/month, 2 initiated Date meetups/month), after which the consumer subscribes to the Platform Subscription or pays a one-time per-use fee, and businesses trial premium features before upgrading or paying per-use. Sponsored games are free to enter forever and never consume limits; participation in regular games and events is always free; access fees earn no cashback, bear no POF, and do not touch Promo Windows or PP classes. User-vs-user wagering and Date remain fail-closed behind legal gates.

The monetary referral commission model, merchant referral match, platform match subsidy, and referral-based bonuses are permanently removed. The core transaction remains viable through POF alone, with subscription, advertising, AI, delivery, enterprise, and gift/donation conversion commission revenues as independent, incremental, ledger-backed layers.

> **Aura funds initial customer acquisition inside each user–merchant pair's three-month Promo Window; merchants fund ongoing cashback only when they choose to invest in it. PP is a virtual item with no cash value outside the app — no direct withdrawal, no cap forfeiture; only a finalized gift or donation converts PP into a recipient's separate Payout Balance after the disclosed commission, with withdrawal at Stage 2 after KYC/AML and holds. Expiry, refund, fraud, and closure apply as disclosed.**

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

CARD-FUNDED ELIGIBLE MNS (card-funded only)
CFEM = CEM × (card_funded_amount / MNS)        # 1.0 fully card-funded; 0 fully PP-funded

BASE CASHBACK (business listings only; individually listed and PP-funded: EGP 0)
UCB_Gross = CFEM × effective_pof_rate × 45%

MERCHANT USER-CASHBACK MATCH (business listings only; individually listed and PP-funded: EGP 0)
MUCM = UCB_Gross × merchant_match_rate
merchant_match_rate ∈ {0%, 50%, 75%, 100%}

CREDITED CASHBACK (risk-ceiling truncation; excess not generated)
IF remaining_risk_ceiling >= UCB_Gross + MUCM:
    Base_Credited = UCB_Gross;  MUCM_Credited = MUCM
ELIF remaining_risk_ceiling >= UCB_Gross:
    Base_Credited = UCB_Gross;  MUCM_Credited = remaining_risk_ceiling − UCB_Gross
ELSE:
    Base_Credited = remaining_risk_ceiling;  MUCM_Credited = 0
    # excess not generated, not charged, not carried forward, not a forfeiture
UCB_Final = Base_Credited + MUCM_Credited

PP CLASS ASSIGNMENT
funding_source AURA     → PROMO_PP   (cashback inside pair's Promo Window)
funding_source MERCHANT → FUNDED_PP  (post-window base, cover-mode base, MUCM)
funding_source USER     → PURCHASED_PP (Stage-2 purchase only)

PROMO WINDOW (per verified user_id, merchant_id pair)
promo_start_at = first qualifying completed txn (MNS ≥ 150, verified business, not fraud)
promo_end_at   = promo_start_at + 3 calendar months
promo_month_index = 1..3 while t < promo_end_at; 4+ after
Refunds/first-txn reversal do not reset or extend; fraud voids benefits.

FUNDING RESPONSIBILITY (business listings only)
Inside pair's Promo Window, Aura budget available:
    Aura_Funded_UCB = Base_Credited (PROMO_PP)
    Merchant_Funded_UCB = MUCM_Credited (FUNDED_PP)
Inside pair's Promo Window, Aura budget paused:
    cover mode ON:  Aura_Funded_UCB = 0
                    Merchant_Funded_UCB = Base_Credited + MUCM_Credited (FUNDED_PP)
    cover mode OFF: Aura_Funded_UCB = 0
                    Merchant_Funded_UCB = MUCM_Credited (continues; FUNDED_PP)
After pair's Promo Window:
    cashback enabled:   Aura_Funded_UCB = 0
                        Merchant_Funded_UCB = Base_Credited + MUCM_Credited (FUNDED_PP)
    cashback disabled:  UCB_Final = 0
Individually listed item / PP-funded portion: UCB_Gross = MUCM = UCB_Final = 0

PLATFORM TRANSACTION CONTRIBUTION
PTC       = POF − Aura_Funded_UCB
PTC_Final = PTC − Other_Platform_Funded_Incentives   (none defined; 5% headroom reserved)

GUARDRAILS
A: PTC_Final ≥ category_floor_rate × MNS        (floor = 50% of category POF; ×0.70 individual)
B: Platform_Funded_Incentives ≤ 50% of POF      (merchant-funded cashback excluded)
C: Merchant total cost disclosed as % of MNS before activation/settlement (§7.2)
D: Σ Aura_Funded_UCB per month ≤ Launch_Subsidy_Budget (hard ceiling EGP 3,000,000/month)
Per-merchant Aura budget: Σ Aura_Funded_UCB per merchant per calendar month
    ≤ EGP 50,000 across all customer Promo Windows
Priority: stricter of A/B/D applies; per-merchant budget is subordinate to D

RISK CEILING (anti-fraud; §22)
Per-user total accrual ≤ EGP 250,000/month and ≤ EGP 1,000,000/year
No user-facing monthly cashback cap exists.

PP — SPEND, GIFT, DONATION, CONVERSION
1 PP = 1 EGP internal pricing/accounting only; virtual item; no external cash value
Spending order: PROMO_PP → FUNDED_PP → PURCHASED_PP
Class immutable inside PP wallet

Gift:       any PP class; sender 18+ (19+ South Korea); 72h escrow
            accepted/released: sender PP extinguished; recipient Payout Balance (EGP)
            commission = gross × conversion_commission_rate (default 50% all-in)
            payout_credit = gross − commission
            declined/timeout: exact original PP lots restored; no commission
Donation:   any PP class; sender 18+ (19+ South Korea); min EGP 5
            provisional for 7-day decline (non-withdrawable); declined → exact PP restored
            day 7 final: commission recognized; origin hold starts
Payout Balance: separate EGP; not spendable/giftable/transferable/convertible to PP; not purchasable
Withdrawal: OFF at MVP; Stage 2 only via licensed remittance partner; min EGP 100
            KYC/AML-gated; recipient 18+ (19+ South Korea); no separate Aura withdrawal fee
            partner/processor/FX fees pass-through + disclosed
Holds from conversion finality (per origin lot):
            PURCHASED_PP T+30 · FUNDED_PP T+21 · PROMO_PP T+14
            Donation: 7-day decline window, then origin hold
            Mixed-source gift: proportional split by origin; each lot matures separately
Promo PP expiry: 24 consecutive months account inactivity; ≥30 days' notice
Funded PP / Purchased PP: no time-based expiry while account open and in good standing
Forfeiture: voluntary deletion (30-day grace), ban, termination — PP forfeited without refund
            except where mandatory law requires otherwise; Payout Balance frozen / partner-law
Purchased PP (Stage 2):
            Web_Price_pre_tax = P0
            In_App_Price_pre_tax = P0 ÷ (1 − store_commission_rate)
            rounded up to store tier + applicable tax; commission up to 30%
            18+ (19+ South Korea); spending limits; taxes/FX disclosed
            unspent only refund to original payment method (store via Apple/Google; web via support)
            spent/gifted/converted generally non-refundable except mandatory law
Chargeback: freeze balances, negative PP/Payout Balance, recovery, ban

DELIVERY (§13)
Delivery Platform Revenue = Delivery Fee × 11%
Rider Earnings = Delivery Fee × 89% + 100% of Tip

VIRTUAL CARD POS (§17)
IF signed + active + business listing: apply MNS/POF/CEM/CFEM/UCB/MUCM + pair-window
    funding logic + PP class; POS-only, no cash withdrawal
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
| entry_type | ENUM | CASHBACK_CREDIT, CASHBACK_SPEND, CASHBACK_CLAWBACK, CASHBACK_EXPIRY, CASHBACK_FORFEITURE |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| metadata | JSONB | cashback_type (BASE_UCB/MUCM), funding_source (AURA/MERCHANT), pp_class (PROMO_PP/FUNDED_PP), merchant_id, promo_start_at, promo_end_at, promo_month_index (1–3 / 4+), merchant_match_rate, merchant_cashback_enabled, aura_budget_status, card_funded_share, payment_channel (IN_APP/VIRTUAL_CARD_POS) |
| created_at | TIMESTAMPTZ | Timestamp |

### Merchant Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| merchant_id | UUID | Merchant |
| entry_type | ENUM | SALE, POF, VAT, GATEWAY_FEE, MERCHANT_BASE_UCB, MUCM, PP_RESERVE_DEPOSIT, CARD_ISSUER_FEE, REFUND, CHARGEBACK, SETTLEMENT |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| metadata | JSONB | Pair-window snapshot, funding-source (Aura/merchant/cover), configuration version, payment_channel, reserve reference |
| created_at | TIMESTAMPTZ | Timestamp |

### Platform Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| entry_type | ENUM | POF_REVENUE, AURA_UCB_EXPENSE, PLAN_FEE_REVENUE, AI_REVENUE, AD_REVENUE, ENTERPRISE_REVENUE, DELIVERY_REVENUE, GIFT_CONVERSION_COMMISSION_REVENUE, PARTNER_FEE_PASSTHROUGH, REFUND_RESERVE, PP_PURCHASE_CLEARING, STORE_COMMISSION_EXPENSE, FORFEITURE_LIABILITY_EXTINGUISHMENT (memorandum; legally final only) |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction/gift/purchase reference |
| metadata | JSONB | Context, commission rate, partner/store reference |
| created_at | TIMESTAMPTZ | Timestamp |

### Payment Clearing Sub-Ledger (inside Platform Ledger)

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| entry_type | ENUM | SETTLEMENT_RECEIVED, CHARGEBACK_DEDUCTION, CLEARING_ADJUSTMENT, PROVIDER_FEE_RECHARGE, CARD_ISSUER_FEE_RECHARGE, PP_PURCHASE_PROCEEDS, PP_ISSUER_FUNDING_TRANSFER, STORE_COMMISSION_DEDUCTION, PAYOUT_PARTNER_FEE_PASSTHROUGH |
| amount_piasters | BIGINT | Signed amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction reference |
| provider_ref | TEXT | External provider/store/partner reference |
| metadata | JSONB | Context |
| created_at | TIMESTAMPTZ | Timestamp |

### PP Ledger (authoritative store of PP balances and class)

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| user_id | UUID | PP holder (or platform account for reserve/escrow/issuer-mirror sub-accounts) |
| entry_type | ENUM | PP_ACCRUAL, PP_GIFT_ESCROW_DEBIT, PP_GIFT_RETURN, PP_GIFT_CONVERSION_DEBIT, PP_DONATION_PROVISIONAL_DEBIT, PP_DONATION_RETURN, PP_DONATION_CONVERSION_FINAL_DEBIT, PP_SPEND, PP_CLAWBACK, PP_PROMO_EXPIRY, PP_FORFEITURE, PP_TOPUP, PP_PURCHASE_REFUND_REVERSAL, PP_NEGATIVE_BALANCE_ADJUSTMENT, PP_RESERVE_DEPOSIT, PP_RESERVE_RELEASE, PP_ISSUER_MIRROR_DEPOSIT, PP_ISSUER_MIRROR_RELEASE |
| pp_class | ENUM | PROMO_PP, FUNDED_PP, PURCHASED_PP (single class per entry; immutable) |
| amount_piasters | BIGINT | Signed amount (1 PP = 1 EGP internal accounting only) |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Originating transaction, gift, donation, or purchase reference |
| funding_source | ENUM | AURA, MERCHANT, USER, ISSUER |
| origin_lot_id | UUID | Lot lineage for exact-lot returns and proportional origin splits |
| metadata | JSONB | Escrow state, gift/donation context, issuer/store reference, reserve reference, notice/forfeiture basis |
| created_at | TIMESTAMPTZ | Timestamp |

Sub-accounts: per-user `PROMO_PP`, `FUNDED_PP`, `PURCHASED_PP`; platform `PP_REDEMPTION_RESERVE`, `PP_ISSUER_MIRROR`, `PP_ESCROW`. Balanced double-entry. Class-immutability enforcement at the ledger layer. No reserve/issuer backing, no issuance.

### Payout Balance Ledger (EGP — separate from PP)

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| user_id | UUID | Recipient |
| entry_type | ENUM | PAYOUT_CREDIT_FROM_GIFT_FINAL, PAYOUT_CREDIT_FROM_DONATION_PROVISIONAL, PAYOUT_DONATION_DECLINED_REVERSAL, PAYOUT_HOLD_MATURED, PAYOUT_WITHDRAWAL_RESERVED, PAYOUT_WITHDRAWAL_PAID, PAYOUT_WITHDRAWAL_FAILED_RETURN, PAYOUT_CHARGEBACK_REVERSAL, PAYOUT_FROZEN, PAYOUT_UNFROZEN, PAYOUT_NEGATIVE_ADJUSTMENT, PAYOUT_FORFEITURE, PAYOUT_ESCHEAT_TRANSFER |
| origin_class | ENUM | PROMO_PP, FUNDED_PP, PURCHASED_PP, MIXED |
| origin_lot_id | UUID | Conversion lot; mixed-source gifts create proportional sub-lots |
| gross_gift_amount_piasters | BIGINT | Gross PP value extinguished at conversion |
| commission_rate | NUMERIC(5,4) | Default 0.5000 (all-in; versioned/prospective) |
| commission_amount_piasters | BIGINT | Revenue only on finalization |
| payout_credit_piasters | BIGINT | gross − commission |
| currency | CHAR(3) | EGP |
| status | ENUM | PROVISIONAL_PENDING_DECLINE, HELD, AVAILABLE, WITHDRAWAL_PENDING, WITHDRAWN, FROZEN, FORFEITED, NEGATIVE |
| decline_window_ends_at | TIMESTAMPTZ | Donations: 7 days; null for gifts |
| hold_until | TIMESTAMPTZ | Origin hold from finality: Purchased T+30 / Funded T+21 / Promo T+14 |
| partner_ref | TEXT | Licensed remittance/payout partner reference |
| reference_txn_id | UUID | Originating gift/donation and PP conversion reference |
| metadata | JSONB | Origin split, KYC tier at payout, destination (PayPal/bank), pass-through fee estimate, freeze/forfeiture/legal basis |
| created_at | TIMESTAMPTZ | Timestamp |

Sub-accounts: per-user origin lots; platform `PAYOUT_PARTNER_SAFEGUARDED` mirror and `PAYOUT_CLEARING` control account. Reconciliation 1:1 to licensed partner records; negative balances only where lawful/recoverable.

### User–Merchant Promo Window State

| Column | Type | Description |
|---|---|---|
| user_id | UUID | Verified user (PK part 1) |
| merchant_id | UUID | Verified business merchant (PK part 2) |
| first_qualifying_txn_id | UUID | Transaction starting the window |
| promo_start_at | TIMESTAMPTZ | First qualifying completed transaction |
| promo_end_at | TIMESTAMPTZ | +3 calendar months (end-of-month clamp) |
| status | ENUM | ACTIVE, EXPIRED, VOIDED_FRAUD |
| created_at / updated_at | TIMESTAMPTZ | Audit timestamps; immutable except fraud void |

### Tax Ledger

| Column | Type | Description |
|---|---|---|
| entry_id | UUID | Primary key |
| tax_type | ENUM | VAT |
| amount_piasters | BIGINT | Tax amount |
| currency | CHAR(3) | EGP |
| reference_txn_id | UUID | Transaction/gift/purchase reference |
| reporting_period | DATE | Tax period |
| metadata | JSONB | Context (tax base, store/partner reference, classification) |
| created_at | TIMESTAMPTZ | Timestamp |

---

## Appendix C — Worked Examples

Conventions: cashback share 45% of POF on CFEM; VAT 14% of POF; gateway fee shown illustratively at EGP 8.00 on a EGP 400 transaction (pass-through; excluded from PTC/guardrails); amounts in EGP. Individual-seller examples illustrate §3.3 (no cashback). PP class shown per funding source. 1 PP = 1 EGP for internal pricing and accounting only; PP is a virtual item with no cash value outside the app. Each `(user_id, merchant_id)` pair has its own three-calendar-month Promo Window (§4.2).

### Example 1 — Business, inside pair's Promo Window (month 2), no merchant match, fully card-funded

MNS EGP 400, C3 Retail (8.0%), CEM = EGP 400, CFEM = EGP 400.

| Line | Amount |
|---|---|
| MNS | 400.00 |
| POF (8.0%) | 32.00 |
| VAT (14% of POF) | 4.48 |
| Gateway fee (illustrative, pass-through) | 8.00 |
| Base UCB (45% of POF) | 14.40 → **PROMO_PP 14.40** |
| MUCM (0%) | 0.00 |
| **Customer cashback** | **PROMO_PP 14.40** |
| Aura-funded / Merchant-funded | 14.40 / 0.00 |
| **PTC** | **17.60** |
| PP reserve deposit (Aura-funded) | 14.40 into PP Redemption Reserve |
| Merchant total cost (POF+VAT+gateway) | 44.48 |

### Example 2 — Business, inside pair's Promo Window, MUCM 100%, fully card-funded

Same transaction; merchant_match_rate = 100%.

| Line | Amount |
|---|---|
| Base UCB → PROMO_PP | 14.40 |
| MUCM → FUNDED_PP | 14.40 |
| **Customer cashback** | **PROMO_PP 14.40 + FUNDED_PP 14.40 = 28.80** |
| Aura-funded / Merchant-funded | 14.40 / 14.40 |
| **PTC** | **17.60** (MUCM does not reduce PTC) |
| PP reserve deposit | 14.40 (Aura) + 14.40 (Merchant) |
| Merchant total cost | 58.88 |

### Example 3 — Business, after pair's Promo Window, cashback disabled (default)

| Line | Amount |
|---|---|
| POF | 32.00 |
| VAT | 4.48 |
| Gateway fee | 8.00 |
| **Customer cashback** | **0.00** |
| Aura-funded / Merchant-funded | 0.00 / 0.00 |
| **PTC** | **32.00** |
| Merchant total cost | 44.48 |

### Example 4 — Business, after pair's Promo Window, cashback enabled, MUCM 0%

| Line | Amount |
|---|---|
| Base UCB → FUNDED_PP | 14.40 |
| **Customer cashback** | **FUNDED_PP 14.40** |
| Aura-funded / Merchant-funded | 0.00 / 14.40 |
| **PTC** | **32.00** |
| PP reserve deposit (Merchant) | 14.40 |
| Merchant total cost (POF+VAT+gateway+cashback) | 58.88 |

### Example 5 — Business, after pair's Promo Window, cashback enabled, MUCM 100%

| Line | Amount |
|---|---|
| Base UCB + MUCM → FUNDED_PP | 28.80 |
| **Customer cashback** | **FUNDED_PP 28.80** |
| Aura-funded / Merchant-funded | 0.00 / 28.80 |
| **PTC** | **32.00** |
| PP reserve deposit (Merchant) | 28.80 |
| Merchant cost ex-VAT/gateway: POF + cashback = 32.00 + 28.80 = 60.80 | 15.20% of MNS |
| Merchant total cost incl. VAT + gateway | 73.28 |

### Example 6 — Individual seller, vehicle listing (C10, ×0.70) — no Promo Window, no cashback

MNS EGP 400, category rate 3.0%, seller_multiplier 0.70 → effective rate 2.1%.

| Line | Amount |
|---|---|
| POF (400 × 2.1%) | 8.40 |
| VAT (14% of POF) | 1.18 |
| **Cashback (base + MUCM)** | **0.00 — individually listed items receive no cashback and have no Promo Window** |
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

### Example 8 — Virtual card POS, signed business merchant, inside pair's Promo Window, MUCM 50%

MNS EGP 400, C3. Card-issuer fee EGP 2.00 illustrative (pass-through, excluded from PTC). POS is fully card-funded.

| Line | Amount |
|---|---|
| POF / VAT | 32.00 / 4.48 |
| Base UCB (Aura-funded) → PROMO_PP | 14.40 |
| MUCM (merchant-funded, 50% of base) → FUNDED_PP | 7.20 |
| **Customer cashback** | **PROMO_PP 14.40 + FUNDED_PP 7.20 = 21.60** |
| **PTC** | **17.60** |
| PP reserve deposit | 14.40 (Aura) + 7.20 (Merchant) |
| Merchant total cost (POF+VAT+gateway+MUCM) | 51.68 |

### Example 9 — Virtual card POS, non-signed merchant

POF EGP 0 · Cashback EGP 0 · PTC EGP 0. Payment settles as a normal card transaction; only the pass-through issuer-fee recording touches Aura ledgers.

### Example 10 — Risk-ceiling truncation (after Promo Window, enabled, MUCM 100%)

User has EGP 249,980.00 accrued this month → remaining risk ceiling EGP 20.00. Transaction as in Example 5 (base EGP 14.40, MUCM EGP 14.40; total EGP 28.80):

| Line | Amount |
|---|---|
| Base credited (priority) → FUNDED_PP | 14.40 |
| MUCM credited (reduced first) → FUNDED_PP | 5.60 |
| **Customer cashback (UCB_Final)** | **FUNDED_PP 20.00** |
| Excess not generated | 8.80 (not owed, not carried forward, not charged to merchant) |
| Merchant charged (PP reserve deposit) | 20.00 |
| UI state | "Monthly cashback limit reached; resumes on 1 [next month]" |

(No 20K cap exists. The 250K risk ceiling is the only limit and it binds only an attack or a genuine whale.)

### Example 11 — High-ticket CEM cap (business, inside Promo Window, fully card-funded)

MNS EGP 150,000, C1 (8.5%) → CEM capped at EGP 100,000, CFEM = EGP 100,000.

| Line | Amount |
|---|---|
| POF (8.5% of full MNS) | 12,750.00 |
| UCB_Gross (45% of POF on CEM = 100,000 × 8.5% × 45%) → PROMO_PP | 3,825.00 |
| **PTC** | **8,925.00** (cashback is 30% of actual POF here — the §2.3 worst case remains MNS ≤ EGP 100,000) |
| Guardrail A check (floor 4.25% × 150,000) | 6,375.00; PTC 8,925.00 ≥ 6,375.00 ✓ |

### Example 12 — PP spend (fully PP-funded purchase) earns no cashback

User spends PP 400 at a C3 business merchant (after window, cashback enabled, MUCM 100%).

| Line | Amount |
|---|---|
| MNS | 400.00 |
| Payment | PP 400 (spending order: Promo first, then Funded, then Purchased) |
| POF (8.0%) | 32.00 |
| VAT | 4.48 |
| **Customer cashback** | **0.00 — cashback earned on card-funded share only (Invariant 26)** |
| **PTC** | **32.00** |
| Merchant cost | POF + VAT + gateway only (no cashback cost on the PP-funded portion) |
| PP reserve release | 400.00 from PP Redemption Reserve (liability extinguished; funds merchant settlement/operating account per §19) |

### Example 13 — Partial payment: PP + card

MNS EGP 400, PP 250 + card 150.

| Line | Amount |
|---|---|
| CFEM = CEM × (150/400) | 400 × 0.375 = 150.00 |
| POF (8.0%) | 32.00 |
| Base UCB = 150 × 8.0% × 45% | 5.40 |
| **Customer cashback (inside pair's Promo Window)** | **PROMO_PP 5.40** |
| **Customer cashback (after window, cashback enabled)** | **FUNDED_PP 5.40** |
| **Customer cashback (after window, cashback disabled)** | **0.00** |
| **PTC** | **32.00 − 5.40 = 26.60** if Aura-funded; **32.00** otherwise |
| Merchant cost | POF + VAT + gateway + merchant-funded cashback on the card share only (if applicable) |

### Example 14 — Gift, escrow accept → Payout Balance (no recipient PP)

User A sends a story gift of PP 50 funded from Funded PP to creator B. Sender's Funded PP is debited into PP Escrow. Creator accepts within 72 hours.

| Line | Amount |
|---|---|
| Sender debit → PP Escrow | FUNDED_PP −50.00 |
| On accept: sender PP extinguished | FUNDED_PP 50.00 removed (escrow cleared) |
| Conversion commission (50% all-in) | 25.00 (Aura revenue on finalization; VAT where applicable) |
| Recipient credit | **Payout Balance (EGP) +25.00** — never PP |
| Origin hold | Funded origin → T+21 from finality |
| Withdrawability | Stage 2 only, after hold, KYC/AML, and EGP 100 minimum; Payout Balance is not spendable, giftable, or transferable |

### Example 15 — Gift, escrow decline/timeout (exact-lot return)

Same as Example 14 but creator declines (or 72-hour timeout elapses).

| Line | Amount |
|---|---|
| Sender debit → PP Escrow | FUNDED_PP −50.00 |
| Escrow returns on decline/timeout | FUNDED_PP +50.00 restored to sender's exact original lot |
| Platform/conversion commission | 0.00 (commission only on finalized conversion) |
| Recipient Payout Balance | 0.00 (no credit) |
| PP Escrow | +50.00 then −50.00 |

### Example 16 — Donation (Promo PP 100): 7-day decline window, then origin hold

Viewer donates PP 100 funded from Promo PP during a stream. Sender's Promo PP is debited/extinguished at donation; conversion is provisional for 7 days.

| Line | Amount |
|---|---|
| Sender debit (Promo PP extinguished) | PROMO_PP −100.00 |
| Provisional Payout Balance credit (non-withdrawable) | EGP +50.00 (commission 50% provisional) |
| If recipient declines within 7 days | Provisional credit +50.00 reversed; commission reversed; full PROMO_PP 100.00 restored to sender's exact lot |
| If not declined — day 7 finality | Conversion final; commission 50.00 recognized as revenue (VAT where applicable) |
| Origin hold from day 7 | Promo origin → T+14 → earliest available on day 21 (if Stage 2 live and KYC passed) |
| Day 21 onward (Stage 2) | Payout Balance EGP 50.00 available for withdrawal subject to KYC/AML and min EGP 100 per withdrawal |

### Example 17 — Mixed-source gift (Promo PP 60 + Funded PP 40), proportional lots

User sends a story gift of PP 100 funded PP 60 Promo + PP 40 Funded; accepted within 72h.

| Line | Amount |
|---|---|
| Sender PP extinguished | PROMO_PP −60.00 · FUNDED_PP −40.00 |
| Gross gift value | 100.00 |
| Conversion commission (50% all-in) | 50.00 revenue (VAT where applicable) |
| Recipient Payout Balance credit | EGP 50.00, split proportionally by origin |
| Promo-origin sub-lot | EGP 30.00 (60% of 50.00) → T+14 hold |
| Funded-origin sub-lot | EGP 20.00 (40% of 50.00) → T+21 hold |
| Withdrawal | Only matured sub-lots are withdrawable at Stage 2 (after KYC/AML and minimum EGP 100) |

### Example 18 — Payout withdrawal (Stage 2), no separate Aura withdrawal fee

Recipient has Payout Balance EGP 250.00 from matured Funded-origin gift conversion credits (originally EGP 500.00 gross gifts, EGP 250.00 commission already recognized). KYC Tier 1 (≤ EGP 10,000/month). Requests EGP 200.00 to the recipient's own verified PayPal/bank account.

| Line | Amount |
|---|---|
| Payout Balance before | EGP 250.00 (all matured) |
| Withdrawal requested | EGP 200.00 (≥ EGP 100 minimum ✓) |
| Aura withdrawal fee | EGP 0.00 — no separate Aura withdrawal fee |
| Illustrative processor/bank fee (pass-through, disclosed before confirmation) | EGP 5.00 |
| Net received by recipient | EGP 195.00 |
| Payout Balance after | EGP 50.00 |
| Aura revenue on withdrawal | EGP 0.00 (the 50% conversion commission was recognized at conversion) |
| Partner records | `PAYOUT_WITHDRAWAL_RESERVED` EGP 200 → `PAYOUT_WITHDRAWAL_PAID` EGP 200; partner pays EGP 195 net of pass-through fee |

### Example 19 — Purchased PP store vs web pricing (Stage 2)

100 PP package; web price before tax P0 = EGP 100.00.

| Channel | Pre-tax price | Formula | Note |
|---|---|---|---|
| Web checkout | EGP 100.00 | P0 | Avoids app-store commission; tax added at checkout |
| iOS App Store / Google Play — 30% commission | EGP 142.86 | 100 ÷ (1 − 0.30) = 100 ÷ 0.70 = 142.857… | Rounded to store's available price tier; tax added per store rules |
| App store — 15% eligible rate (illustrative) | EGP 117.65 | 100 ÷ (1 − 0.15) = 100 ÷ 0.85 = 117.647… | Rounded to store tier; tax added per store rules |

User receives 100 `PURCHASED_PP` in every channel. Store commission is deducted by Apple/Google and is never Aura revenue. Purchased PP requires 18+ (19+ South Korea), spending limits, and tax/FX disclosure. Accounting: `PP_TOPUP` / `PP_ISSUER_MIRROR_DEPOSIT` (or store/PSP settlement) for 100 PP principal; safeguarded with licensed issuer/prepaid partner.

### Example 20 — Purchased PP refund (unspent only; store vs web)

User buys 100 Purchased PP, spends 30 at a merchant, and has 70 unspent.

| Scenario | Result |
|---|---|
| App Store / Google Play approves refund under store policy | 70 unspent `PURCHASED_PP` reversed (`PP_PURCHASE_REFUND_REVERSAL`); issuer mirror reduced; store handles refund to original payment method; the 30 spent PP is not refunded; store commission per store rules |
| Web purchase refund approved by Aura support | 70 unspent `PURCHASED_PP` reversed; refund returned to original payment method only, less non-refundable PSP fees/FX; tax adjusted per §18; the 30 spent PP is not refunded |
| 100 PP already spent, gifted, or converted | Generally non-refundable; support denies except where mandatory local law requires otherwise; store policy governs app-store purchase |
| Chargeback filed with bank instead of support/store | Balances may be frozen; negative `PURCHASED_PP` balance if spent/gifted; recovery and possible ban |

### Example 21 — Chargeback after gift conversion and payout → negative balances

Sender earned Funded PP 50 from a card-funded purchase at a business merchant (merchant-funded cashback) and gifted it. Recipient accepted; conversion credited Payout Balance EGP 25.00 (50% commission 25.00); T+21 hold matured; recipient withdrew EGP 25.00 at Stage 2. Underlying purchase is later charged back.

| Line | Amount |
|---|---|
| PP clawback against sender's original FUNDED_PP lot | −50.00 (insufficient balance → negative FUNDED_PP −50.00) |
| Conversion reversal | Recipient Payout Balance −25.00; commission revenue reversed −25.00 |
| Since EGP 25.00 already paid out | Negative Payout Balance −25.00 (or lawful receivable); partner recovery process; future payouts blocked/offset |
| Reserve | Corresponding PP Redemption Reserve adjusted |
| Fraud action | Freeze and possible ban; debt recovery per partner/issuer agreement |

### Example 22 — Promo PP 24-month inactivity expiry

User holds Promo PP 80, Funded PP 50, and Purchased PP 20 (Stage 2) and has not signed in or completed eligible account activity for 24 consecutive months.

| Line | Amount |
|---|---|
| Notice before expiry | ≥30 days prior (in-app + email/SMS where available); states EGP 80 Promo PP and expiry date |
| At expiry | PROMO_PP −80.00 (`PP_PROMO_EXPIRY`); reserve release 80.00; liability reduction, **not revenue** |
| Funded PP and Purchased PP | Unchanged: 50 and 20 remain (no time-based expiry while account open and in good standing) |
| Sign-in/activity before expiry | Resets the inactivity clock for Promo PP; no expiry occurs |

### Example 23 — Voluntary deletion / ban forfeiture and Payout Balance treatment

User requests deletion while holding Promo PP 20, Funded PP 30, Purchased PP 10 (Stage 2), and unpaid Payout Balance EGP 40.00.

| Stage | Treatment |
|---|---|
| Grace period (30 days) | Account remains active for normal rules; user may cancel deletion; matured Payout Balance may be withdrawn at Stage 2 if account not frozen |
| Effective deletion | Remaining PP 60 forfeited without refund (`PP_FORFEITURE`); liability extinguished only when legally final; not planned revenue |
| Unpaid Payout Balance EGP 40 | Frozen; handled under licensed partner rules and applicable law/escheatment; forfeiture only to the extent legally permitted; user may complete KYC if required |
| Ban / termination variant | Remaining PP forfeited immediately without refund except where mandatory law requires otherwise; Payout Balance frozen pending KYC/AML/fraud/legal review; forfeiture only as legally permitted |

### Example 24 — Cover mode and MUCM continuity during an Aura budget pause

Pair is still inside its Promo Window, but the merchant has reached the EGP 50,000/month Aura budget cap (or Guardrail D is exhausted). MNS EGP 400, C3 8.0%, base UCB would be 14.40.

| Sub-case | Aura-funded | Merchant-funded | Class | PTC | Merchant cost |
|---|---|---|---|---|---|
| (a) Merchant cashback enabled (cover mode), MUCM 100% | 0.00 | base 14.40 + MUCM 14.40 = 28.80 | FUNDED_PP | 32.00 | 73.28 |
| (b) Merchant cashback not enabled, but MUCM 100% previously opted in | 0.00 | MUCM 14.40 only (base not generated) | FUNDED_PP | 32.00 | 58.88 |
| (c) Aura budget resumes next month while pair still inside window | base resumes as PROMO_PP | MUCM per opt-in | PROMO_PP + FUNDED_PP | 17.60 | 58.88 |

The pair's window does not pause, stretch, or reset; Aura funding resumes only if the pair is still inside its original three calendar months.

### Example 25 — Per-user, per-merchant Promo Window independence

User U completes a first qualifying transaction with Merchant A on Jan 10 (window Jan 10 → Apr 10) and with Merchant B on Mar 5 (window Mar 5 → Jun 5).

| Date / event | Merchant A pair | Merchant B pair |
|---|---|---|
| Mar 20 | Inside window (month 3): Aura funds base as PROMO_PP | Inside window (month 1): Aura funds base as PROMO_PP |
| Apr 20 | After window (month 4+): Aura = 0; merchant A funds base only if enabled (FUNDED_PP) | Inside window (month 2): Aura funds base as PROMO_PP |
| Refund of A's first transaction | Clawback of that transaction's PP; window is **not** reset or extended | n/a |
| New device/account/re-registration by U | Same verified user + merchant A pair; window does not restart | Same pair; no restart |
| Fraud-proven reset attempt | Window VOIDED_FRAUD; Promo benefits clawed back; account action per §22 | Same |

### Example 26 — No cashback on PP-funded purchase (recycling closed)

User earns Funded PP 50 from a card-funded purchase, then spends the PP 50 at a merchant (MNS EGP 50, C3 8.0%).

| Step | Amount |
|---|---|
| Original card-funded purchase | POF 32.00; Funded PP +14.40 or +28.80 depending on MUCM |
| PP-funded purchase (next transaction) | MNS EGP 50; card-funded share 0 → CFEM 0; POF EGP 4.00; cashback EGP 0.00; PTC EGP 4.00 |
| Recycling loop | **Closed** — no new PP generated on PP-funded spend |

---

## Appendix D — Commercial Model Summary

```
PRIMARY PLATFORM REVENUE
1. Platform One Fee (category ladder C1 8.5% → C11 2.5%; individual items ×0.70)
2. Delivery Platform Fee (11% of delivery fee; tips excluded)
3. Merchant Subscriptions (Free / Growth EGP 2,500 / Scale EGP 7,500 / Enterprise EGP 20,000+)
4. Advertising (Push EGP 75 CPM · Banner EGP 100 CPM · Sponsored Discovery EGP 150 CPM)
5. AI add-ons (EGP 1,500 / EGP 3,500 / Enterprise custom)
6. Enterprise Services (custom)
7. Gift/donation conversion commission (default 50% all-in; typically around 50%)
   [No separate 5% social platform fee; no separate 2% or other Aura withdrawal fee.]
   [Purchased PP principal, Payout Balance principal, VAT, store commissions, and
    pass-through partner/processor fees are never Aura revenue.]

PRIMARY VARIABLE PLATFORM COSTS
1. Aura-funded Promo base cashback (PROMO_PP) — business merchants, inside each
   (user, merchant) pair's three-calendar-month Promo Window only; subject to
   Guardrail D (hard EGP 3M/month) and per-merchant Aura cap (EGP 50K/month across
   all customer Promo Windows)
2. Refund / chargeback losses · Fraud losses · Pass-through partner/processor fees
   (recharged or passed through; never revenue)

MERCHANT-FUNDED COSTS
1. POF + VAT on POF + Gateway Fee
2. MUCM (any period, if opted in, FUNDED_PP; continues if already opted in during an Aura pause)
3. Base UCB after the pair's Promo Window if cashback enabled, or cover-mode base
   during an Aura budget pause (FUNDED_PP)
4. PP reserve deposit (deposited at settlement; the merchant's cash outlay)
5. Virtual card issuer fee (pass-through, where applicable)
(Individual sellers: POF at 0.70× + VAT + gateway only — no cashback costs, ever,
 and no Promo Window.
 PP-funded sales: no cashback cost on the PP-funded portion.)

PP & PAYOUT BALANCE LIABILITY
1. Every credited PP is cash-backed: cashback PP (PROMO_PP/FUNDED_PP) by the PP
   Redemption Reserve; PURCHASED_PP by the licensed issuer/prepaid partner or
   store/PSP settlement; Payout Balance (EGP) by the licensed remittance/payout partner.
2. Promo PP: spendable; 24-month inactivity expiry with ≥30 days' notice; never withdrawable.
3. Funded PP: spendable; no time-based expiry while account open and in good standing;
   never directly withdrawable; only converts via finalized gift/donation to Payout Balance.
4. Purchased PP (Stage 2): spendable; no time-based expiry; refundable only if unspent
   to original payment method; never directly withdrawable.
5. Payout Balance: separate EGP; created only by finalized gift/donation conversion
   (default 50% commission, all-in); non-spendable/non-transferable/not convertible
   to PP; withdrawal Stage 2 only (OFF at MVP), min EGP 100, KYC/AML and origin holds
   (Purchased T+30 · Funded T+21 · Promo T+14; donations 7-day decline then origin hold;
   mixed proportional); partner/processor fees pass-through/disclosed.
6. Closure: deletion (30-day grace), ban, termination → PP forfeited without refund
   except where mandatory law requires otherwise; Payout Balance frozen/handled under
   partner rules and law; forfeiture only where legally permitted.
7. No reserve/issuer backing, no issuance (Invariant 29).

CORE FORMULA
Platform Contribution (PTC) = POF − Aura_Funded_UCB − Other_Platform_Funded_Incentives
CFEM = CEM × (card_funded_amount / MNS)   # cashback on card-funded spend only
Conversion_Commission = Gift_Amount × conversion_commission_rate (default 50%)
Payout_Credit = Gift_Amount − Conversion_Commission

ECONOMIC SAFETY RULES
1. PTC must remain ≥ per-category floor (Guardrail A); platform-funded ≤ 50% of POF
   (Guardrail B); stricter applies. Reserved headroom: 5% of POF, unallocated.
2. Guardrail D: Σ Aura_Funded_UCB per month ≤ Launch_Subsidy_Budget (hard EGP 3M/month).
   Per-merchant Aura budget: ≤ EGP 50,000/month across all customer Promo Windows
   (subordinate to D).
3. Merchant total cost disclosed as % of MNS (Guardrail C).
4. CEM tiered caps + per-user risk ceiling (EGP 250K/month, EGP 1M/year) bound all cashback.
   No user-facing 20K cap exists; no user-facing monthly cashback cap exists.
5. No monetary referral commission, referral match, or platform match subsidy exists.
6. No cashback on PP-funded purchases; no cap or program-limit forfeiture; no unfunded PP.
7. PP class immutable inside PP wallet; no direct PP withdrawal; gifts/donations convert
   to recipient Payout Balance only; 18+ (19+ South Korea) to buy PP or send gifts.
8. Promo Window runs per verified (user, merchant) pair for three calendar months from
   first qualifying completed transaction; never resets/stretches; merchant-wide clock retired.
```

---

## Appendix E — Supersession & Downstream Impact Register

This unified Phase 3 is authoritative for all economics it covers. The following documents still contain the previous (pre-PP, referral-era, or pre-Virtual-Items-Policy) model and require amendment in their own passes; until amended, this document prevails on rates, cashback, funding windows, PP and Payout Balance rules, revenue attribution, and withdrawal timing.

| Document | Sections affected | Required amendment |
|---|---|---|
| Phase 1 — Product Strategy | §§8.3, 10 (referral architecture), ledger table, domain list, MVP scope, cashback/withdrawal statements | Replace monetary referral with §6 attribution; remove Referral Ledger; align reward layers to Virtual Items Policy (§§2.7–2.8); align MVP scope to "PP spend/gifting only; no direct withdrawal; Payout withdrawal Stage 2; Purchased PP Stage 2" |
| Phase 2 — Problem Validation | Positioning claims; hypotheses H8, H10 | Retire/replace H8/H10 (merchant cashback opt-in and MUCM adoption become testable hypotheses — Phase 4 metrics); add PP creator-spend, gift-conversion, and Payout Balance hypotheses |
| Phase 2.1 — Product Definition | §5 referrals, §18 Referral Model, §19, Journey 5, wallet/PP statements | Remove referrer journeys/tiers; retain non-financial attribution only; align PP virtual-item unit, three classes, gift-to-Payout conversion, and age/store-price rules |
| Phase 3.3 — Strategic Differentiation & Radical Transparency | Comparison matrix, merchant pitch (§6.1), TRA-006, TRA-008, decision summaries, delivery pass-through claims | Replace MRM/subsidy/20K rows with MUCM, per-user-per-merchant Promo Window, Virtual Items Policy, 50% conversion commission; correct delivery split to 11% Aura / 89% rider with 100% pass-through tips; remove stale transparency claims |
| Phase 4 / 4.1 — Validation & GTM | Success metrics, acquisition assumptions, launch subsidy parameter, research instruments, GTM playbooks | Add metrics: pair-window coverage, month-4 post-window cashback enable rate, MUCM distribution, PP accrual/spend/gift rates, conversion-commission revenue, Payout Balance origin mix, hold/withdrawal funnel, Guardrail D and per-merchant budget consumption; remove referral-earnings metrics; set Launch_Subsidy_Budget within EGP 3M/month hard ceiling; turn into executable validation and GTM playbooks |
| Phase 5 — Commercial & Product Rules | BUS/FIN referral entries, subsidy entries, wallet/PP entries, cap/closure rules | Retire referral/subsidy and 20K-cap rules; insert pair Promo Window + funding lifecycle + cover mode + risk ceiling + Guardrail D + per-merchant Aura budget + Virtual Items Policy + Payout Balance rules; align individual seller exclusion |
| Phase 5.2 — Business CX Operations FAQ (formerly Gap Resolution & Business Safety Amendment) | Complete — rebuilt from this edition (v2.0) | Keep synchronized when Phase 3 changes; previously covered old Active Merchant Month, referral-validity, and 20K-cap rules (now dispositioned in its §18). Covers pair Promo Windows, cover mode, budgets, PP classes, spending order, gifting/donations, 50% commission, Payout Balance, holds, KYC/AML, expiry/forfeiture, age/store pricing, chargebacks, escalation, scripts |
| Phase 5.1 — Technical Product Rules | PP/Payout ledger, window state, holds, states, fraud events, APIs | Add `promo_window` per (user, merchant), PP three-class ledger, Payout Balance origin-lot ledger, new entry types, state machines, hold timers, negative balance, store purchase/refund integration, age/KYC gates, error codes/events |
| Phase 6 — User Experience (UX) | Referrer flows, wallet/PP displays, social surfaces, withdrawal screens | Consumer UI: one PP balance (internal classes hidden) + separate Payout Balance (EGP); Virtual Items Policy disclosures (TRA-011 to TRA-015); gifting/donation conversion preview (50% commission, net Payout Credit); 18+ gate; store-vs-web price display; Spending order hidden; no 20K cap UI; Promo expiry/forfeiture notices; Payout withdrawal Stage 2 with holds/KYC/fees; referral removal |
| Phase 6.1 — Business Experience (UX) | Active Merchant Month clock, referral settings, cashback config, statements | Merchant UI: per-customer Promo Window dashboard (customers in window, rolling off in 30 days, Aura budget used/remaining EGP 50K/month), month-3/30-day pre-enable prompt, cover-mode toggle during Aura pause, cost simulator at category mix/MUCM, PP memorandum lines, Payout conversion does not charge merchant; referral removal; subscription never changes POF/window/cashback |
| Phase 7.1 / 7.2 / 7.3 — Financial | `prepaid_accounts`, "no e-money withdrawal MVP" | Add PP Ledger (3 classes, reserve, issuer mirror, escrow), Payout Balance Ledger (origin lots, holds, partner mirror), Promo Window state table; Stage 2 Purchased PP via store/web; Payout withdrawal via licensed remittance partner; no Aura withdrawal fee; pass-through partner fees |
| Phase 8 — Social Layer | Reward/gift surfaces, chat pricing, donations, gifts | Align with §14: PP-denominated; any class; 72h gift escrow; 7-day donation decline; conversion commission default 50% all-in; recipient Payout Balance (not PP); 18+ sender; verified-follower tiers; velocity caps; iOS decision-gated |
| Reasons & Decisions | Decision #071 (20K cap), #072 (e-money licence for withdrawal), prior referral/PP/withdrawal decisions | **Supersede #071:** 20K cap retired; risk ceiling EGP 250K/month, EGP 1M/year as anti-fraud control; guardrail D + per-merchant Aura budget. **Update #072:** Payout withdrawal remains Stage 2, now via licensed remittance/payout partner on Payout Balance only; PP never directly withdrawable. Log new decisions: Virtual Items Policy, 50% conversion commission all-in, retirement of 5% social fee and 2% withdrawal fee, per-user-per-merchant Promo Window, merchant funding defaults/cover mode, Payout Balance separation, age 18+/19+, Purchased PP store pricing/staging, deletion/ban forfeiture, legal-opinion gates |
| Phase 3.1 — Monetization Architecture | §9 referrer subscriptions and derived registry rows | Retire referrer architecture; align revenue registry to §16.2 (gift conversion commission replaces 5% fee; no withdrawal fee) |
| Decision #214 expansion (Jan 2, 2027) — downstream | Phase 1 §3/§28 loop, Phase 2.1 actors/domains/journeys, Phase 8 §§8.10–8.16 (done); Phase 5/5.1/5.2, Phase 6/6.1, Phase 7.1/7.2 (in progress by batch) | Economics locked in §16.7: free limits (2 game creations/day, 2 hosted events/month, 2 Date meetups/month), Platform Subscription usage-only (§14.1.4), per-use fees = TBD parameters, sponsored-only prizes, wagering + Date legal-gated. §3.3 individual-seller scope extended to general owned goods (services carve-out stands) — amend §3.3 text in the same pass where it lists scope |
| Phase 3.2 — Delivery Monetization | §§31–32 referrer lines | Retire referrer lines; retain delivery 11%/89% split and tips pass-through (§13) |
| Phase 3 (previous) | §§6–9, Appendices B–C | Superseded by this document |

**Superseded within the economics suite:** Phase 3 (previous) §§6–9 and Appendices B–C; Phase 3.1 §9 and derived registry/formula rows; Phase 3.2 §§31–32 referrer lines; Phase 3.3 MRM/subsidy/20K-cap statements; the wallet/PP overflow drafts; the 20,000 EGP user-facing cashback cap; the two-balance wallet design; the merchant-wide Active Merchant Month clock; the withdrawable Funded PP model; the class-preserving gift model; the 5% social platform fee; the separate 2% PP withdrawal fee; and the old top-up-only PP model. Where any other document conflicts with this unified Phase 3, this document prevails until that document is amended.

> **Downstream propagation program:** Parts 2–7 align Phase 5.2 (as Business CX Operations FAQ), Phase 5, Phase 5.1, Phase 6, Phase 6.1, Phase 3.3, Phase 4, Phase 4.1, Reasons & Decisions, and supporting Phase 1/3.1/3.2 references to this edition.

---

**End of Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition)**
