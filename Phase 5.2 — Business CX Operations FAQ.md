# Aura — Phase 5.2: Business CX Operations FAQ

**Date:** December 19, 2026
**Document Status:** Locked Operational Specification — Version 2.0
**Supersedes:** Phase 5.2 — Gap Resolution & Business Safety Amendment (v1, September 23, 2026). All v1 gap resolutions are dispositioned in §18.
**Authoritative Economics:** Phase 3 — Business Model, Economics & Monetization (Unified Final), Virtual Items Policy Edition
**Audience:** Customer Experience (CX), Merchant Success, Trust & Safety, Finance Operations, Partnerships, Compliance
**Companion Documents:** Phase 3 (authoritative); Phase 5 — Commercial & Product Rules; Phase 5.1 — Technical Product Rules; Phase 6 — User Experience; Phase 6.1 — Business Experience; Phase 4 — Validation Framework; Phase 4.1 — Go-to-Market Strategy

---

## 1. How to Use This FAQ

This document converts the authoritative Phase 3 economic model into answer-ready operational guidance. It is the single source CX, Merchant Success, Trust & Safety, and Finance Operations use when answering questions about cashback, Promo Windows, funding, Platform Points (PP), gifting, donations, Payout Balance, Purchased PP, refunds, forfeiture, age rules, and store pricing.

### 1.1 Precedence and change control

```text
Regulatory & Legal requirements
    > Phase 3 — Business Model, Economics & Monetization (Unified Final)
        > this FAQ
            > local team scripts and macros
```

- If this FAQ conflicts with Phase 3, **Phase 3 prevails** and the CX team must open a documentation correction.
- CX may explain rules and apply standard operational actions. CX may **not** invent, waive, or negotiate economic policy (commission rates, holds, expiry, refunds, age/KYC gates, forfeiture).
- Legal and regulatory open items (§15) are **not** promises. Where a topic is not yet confirmed, use the approved response in §16 and escalate as directed in §17.
- This FAQ is versioned. When Phase 3 changes (for example, a prospective change to the conversion commission rate), update this document in the same change cycle and bump the version.

### 1.2 Roles and escalation ladder

| Level | Owns | Examples |
|---|---|---|
| Tier 1 CX | Explain disclosed policy; standard account actions; approved scripts | "How do Promo Windows work?", "Why can't I withdraw PP?", "Where do I request an App Store refund?" |
| Merchant Success | Merchant configuration guidance; transition planning; cost projection | Enabling cashback after a pair's Promo Window, MUCM options, cover mode, monthly budget cap |
| Trust & Safety / Risk | Fraud, abuse rings, chargebacks, negative balances, freezes, forfeiture decisions | Self-gifting, gift rings, chargeback after conversion, account takeover, ban/termination |
| Finance Operations | Ledger postings, reserve, statements, reconciliation questions, partner payouts | PP reserve deposit lines, conversion commission revenue, failed payouts, negative balance accounting |
| Compliance / MLRO | KYC/AML, sanctions/PEP, SAR/STR, PDPL, legal opinion items | Tier escalation, source of funds, suspicious activity reports, law-enforcement requests |
| Legal | Terms, forfeiture enforceability, regulatory perimeter, store policy disputes | Deletion/ban forfeiture questions, App Store anti-steering, remittance perimeter |
| Partnerships | Licensed issuer, remittance/payout partner, app stores | Partner fee schedules, payout rails, store refund notifications |

### 1.3 Five golden rules for every response

1. **PP is never cash.** Never describe PP as a wallet, bank balance, e-money, deposit, or withdrawable money. It is a virtual item — a limited, revocable license to use a digital item inside Aura, with no monetary value outside the app.
2. **Only a finalized gift or donation creates withdrawable value, and never as PP.** Sender PP is extinguished; the recipient's separate Payout Balance (EGP) is credited after the disclosed conversion commission. Payout Balance withdrawal is OFF at MVP and Stage 2 only.
3. **Do not promise what is not live.** Withdrawal, Purchased PP purchases, and virtual card POS are Stage 2. MVP Payout Balance accrual is conditional on legal confirmation. Do not tell a user they can withdraw "soon" or on a specific date.
4. **Never quote an undisclosed cost.** The only Aura charges on gifts/donations are the 50% all-in conversion commission (typically around 50%). There is no separate 5% social platform fee and no separate Aura withdrawal fee. Licensed partner, processor, bank, and store fees are third-party pass-through costs disclosed before confirmation.
5. **No cap or program-limit forfeiture.** A risk-ceiling truncation means the excess cashback is not generated; it never erases already-credited PP. Only disclosed events remove credited PP: Promo inactivity expiry, refund/chargeback/fraud clawback, and deletion/ban/termination forfeiture (except where mandatory law requires otherwise).

### 1.4 What changed from v1 (quick orientation)

| v1 topic | Status in v2 |
|---|---|
| Active Merchant Month clock | **Retired.** Replaced by the per-user, per-merchant three-calendar-month Promo Window (Phase 3 §4.2) |
| Monetary referral commission / link validity / attribution / match subsidy / bonuses | **Retired permanently.** Non-financial attribution only (Phase 3 §6) |
| 20,000 EGP user-facing monthly cashback cap | **Retired.** Per-user anti-fraud risk ceiling EGP 250,000/month, EGP 1,000,000/year; tiered CEM caps; no user-facing monthly cap |
| Default merchant match 50% of RC | **Superseded.** MUCM options 0% (default) / 50% / 75% / 100% of base UCB; merchant-funded Funded PP (Phase 3 §5) |
| Funded PP withdrawable at Stage 2 | **Superseded.** PP is never directly withdrawable. Only finalized gift/donation conversion to recipient Payout Balance, withdrawn at Stage 2 |
| Gifts preserve PP class to recipient | **Superseded.** Gifts/donations extinguish sender PP and credit recipient Payout Balance (EGP) only |
| 5% social platform fee; 2% withdrawal fee (min EGP 10, max EGP 100) | **Retired.** 50% all-in conversion commission; no separate Aura withdrawal fee; partner fees pass-through |
| Withdrawal holds T+30/T+21/T+14/T+7 per event type | **Replaced by origin holds** from conversion finality: Purchased T+30, Funded T+21, Promo T+14; mixed sources split proportionally; donations add a 7-day decline window first |
| Gap resolutions G1–G13 | Dispositioned in §18.1; retained items live in this FAQ and Phase 3 |

---

## 2. Facts at a Glance

### 2.1 Approved numbers

| Topic | Value |
|---|---|
| Platform One Fee (POF) | Category ladder C1 8.5%, C2 8.5%, C3 8.0%, C4 7.0%, C5 7.0%, C6 6.0%, C7 6.0%, C8 5.0%, C9 4.0%, C10 3.0%, C11 2.5% |
| Seller multiplier | Business 1.00; individually listed item 0.70 (no cashback, no Promo Window) |
| VAT on POF | 14% statutory; VAT-registered merchants recover input VAT (≈12.1% of POF; net ≈87.9% of category rate) |
| Cashback formula | `UCB_Gross = CFEM × effective_pof_rate × 45%`; `CFEM = CEM × (card_funded_amount ÷ MNS)` |
| Cashback eligibility | MNS ≥ EGP 150; completed, business merchant; card-funded share only; no cashback on PP-funded share or individually listed items |
| CEM (tiered eligible MNS cap) | Up to EGP 100,000 / EGP 1,000,000 / EGP 10,000,000 depending on MNS milestone |
| Promo Window | Per verified `(user_id, merchant_id)` pair; starts at first qualifying completed transaction; ends exactly 3 calendar months later; does not pause, stretch, or reset |
| Funding inside a pair's Promo Window | Aura funds base cashback as Promo PP (subject to Aura budgets); merchant may add MUCM as Funded PP |
| Funding after a pair's Promo Window | Aura funds EGP 0. Cashback disabled by default; if merchant enables it, merchant funds base + MUCM as Funded PP |
| Cover mode | During an Aura budget pause inside a pair's window, merchant may enable cover mode to fund base + MUCM as Funded PP; previously opted-in MUCM continues even if cover is off |
| MUCM options | 0% (default) / 50% / 75% / 100% of base UCB; business merchants only; Funded PP |
| Per-merchant Aura budget | EGP 50,000 per calendar month across all that merchant's customer Promo Windows |
| Guardrail D | Aggregate Aura-funded Promo base ≤ EGP 3,000,000 per calendar month (hard ceiling unless amended) |
| Per-user risk ceiling | EGP 250,000/month and EGP 1,000,000/year total cashback accrual (anti-fraud) |
| User-facing monthly cashback cap | **None** (20,000 EGP cap retired) |
| PP internal classes | `PROMO_PP` (Aura-funded), `FUNDED_PP` (merchant-funded), `PURCHASED_PP` (user-bought, Stage 2) |
| PP spending order | Promo PP → Funded PP → Purchased PP (not surfaced as separate classes; users see one spendable PP balance) |
| PP expiry | Promo PP: 24 consecutive months of account inactivity, ≥30 days' prior notice. Funded PP and Purchased PP: no time-based expiry while account open and in good standing |
| Gift/donation conversion commission | Default 50% all-in ("typically around 50%"), versioned, prospective, disclosed before send |
| Gift escrow | 72 hours; release on recipient acceptance/reply or 72-hour release; decline/timeout returns exact original PP lots |
| Donation | Minimum EGP 5; 7-day recipient decline window; provisional conversion; day 7 finalization then origin hold |
| Chat gift minimums | By verified followers: <1,000 free; 1,000–1,999 PP 5; 2,000–3,999 PP 10; 4,000–7,999 PP 15; ≥8,000 PP 20 |
| Verified follower definition | KYC Tier 1+ verified, account age ≥ 90 days, not fraud-flagged |
| Gift/donation receive velocity caps | Gross received ≤ EGP 50,000/day and ≤ EGP 500,000/month per recipient across all senders |
| Payout Balance | Separate EGP balance; created only by finalized gift/donation conversion; non-spendable, non-transferable, non-giftable, not convertible to PP |
| Payout withdrawal | OFF at MVP; Stage 2 only via licensed remittance/payout partner; minimum EGP 100; own verified PayPal/bank only |
| Payout origin holds (from finality) | Purchased PP T+30 · Funded PP T+21 · Promo PP T+14; mixed-source gifts split proportionally; donations add the 7-day decline window before the origin hold |
| KYC tiers (Stage 2 withdrawal) | No KYC = EGP 0; Tier 1 (standard KYC) ≤ EGP 10,000/month; Tier 2 (enhanced) higher per partner/legal |
| Age | 18+ (or local age of majority; 19+ in South Korea) to buy PP or send gifts/donations |
| Purchased PP in-app pricing | `In_App_Price_pre_tax = P0 ÷ (1 − store_commission_rate)`; rounded to store price tier; tax added per store rules |
| Purchased PP status | Stage 2, licensing-gated (OFF at MVP) |
| Delivery split | 11% Aura / 89% rider; tips 100% pass-through to rider |
| Referral | No monetary referral, match, subsidy, or bonus; non-financial attribution only |

### 2.2 Say this / not this

| Concept | Say this | Not this |
|---|---|---|
| PP | "Platform Points are a virtual item you can spend in the app." | "wallet balance", "cash", "bank balance", "e-money", "withdraw your PP" |
| Promo Window | "Aura funds base cashback for your first three calendar months with each new merchant, starting from your first qualifying purchase there." | "the merchant's launch period", "active merchant month", "Aura funds for three active months" |
| After the window | "After that three-month period, cashback at that merchant depends on the merchant enabling and funding it." | "Aura always funds cashback for three months", "cashback ends forever" |
| Promo expiry | "Unused Promo Points expire after 24 consecutive months of account inactivity, with at least 30 days' notice." | "points never expire", "all Points expire" |
| Funded/Purchased expiry | "Merchant-funded and purchased Points do not expire on a time basis while your account stays open and in good standing." | "Points expire after 24 months" |
| Gift conversion | "When your gift is accepted, the Points are converted and the recipient receives a separate Payout Balance in EGP after the 50% conversion commission." | "the recipient receives your PP", "recipient's PP is preserved" |
| Recipient receives | "Payout Balance (EGP)" | "PP", "Diamonds", "wallet cash" |
| Commission | "Aura's all-in conversion commission is 50% of the gift value; no other Aura fee applies." | "5% social fee", "2% withdrawal fee", "platform fee plus conversion fee" |
| Payout withdrawal | "Withdrawal of a Payout Balance is not available at MVP; it is a Stage 2 feature through a licensed payout partner, subject to KYC and holds." | "cash out soon", "withdraw after 14/21/30 days" for PP, "withdrawal launches at MVP" |
| Refund | "Purchased Points refunds are for unspent balance only; App Store/Google Play refunds are handled by the store; web refunds go through Aura support." | "full refund after you spent/gifted it", "Aura can refund your App Store purchase" |
| Cap | "There is no monthly user cashback cap; a per-user anti-fraud ceiling and tiered transaction caps apply." | "your 20,000 EGP cap", "capped at 20K" |
| Cap truncation | "Cashback above the limit for that transaction was not generated." | "your cashback was voided" |
| Sponsored game | "This game is run by the business/organization and its prizes are funded by the sponsor — entry is free." | "user-created sponsored game", "pay to enter a sponsored game" |
| Date supervision | "A trusted person you choose must accept in the app and can see your live location only during the meetup." | "Aura tracks you during dates", "your date can see your location" |

### 2.3 Availability by stage

| Feature | MVP | Stage 2 | Notes |
|---|---|---|---|
| Cashback in PP at business merchants | Live | Live | Aura Promo base inside pair window; merchant-funded base/MUCM per Phase 3 §§4–5 |
| Promo PP accumulation & spend | Live | Live | Promo expires after 24 consecutive months inactivity |
| Funded PP accumulation & spend | Live | Live | No time-based expiry while open/good standing |
| Gifts/donations | Live / conditional | Live | MVP conversion accrues a **non-withdrawable** Payout Balance only if legal confirms accrual is permissible; otherwise social gifting/conversion defers to Stage 2 |
| Payout Balance withdrawal | **OFF** | Live, licensed partner | KYC/AML, holds, minimum EGP 100, own verified PayPal/bank |
| Purchased PP | **OFF** | Live, licensing-gated | App Store/Google Play/web; age 18+ (19+ KR); spending limits; store pricing |
| Virtual card POS | **OFF** | Live, CBE-licensed issuer | POS-only, no cash withdrawal; POF/cashback by merchant/item status |
| Referral | Disabled | Disabled | Non-financial attribution only, permanently |
| Reality-expansion features (Decision #214) | Staged | Wagering + iOS money surfaces gated | Random, Group Events, C2C Sell/Buy: MVP band as Phase 5.1 §14A rules ship; Play (regular + sponsored, non-wagering): after events infrastructure; Date: **OFF until 18+/trusted-contact legal safety sign-off**; user-vs-user wagering: **OFF pending written legal opinion** |
| Consumer subscription / per-use fees | Live per feature | Live | Usage access only; never changes POF/cashback/Promo Window; sponsored-game entry always free |

---

## 3. Platform Points (PP) and the Virtual Items Policy

**Q3.1 What are Platform Points?**
Platform Points (PP) are Aura's virtual item used to reward and spend within the app. 1 PP = EGP 1 for internal pricing, display, and accounting only. PP has no monetary value outside Aura, is not currency, e-money, a security, or property, and cannot be withdrawn directly. PP is a limited, revocable license to use a digital item inside the platform.

**Q3.2 Why does my balance show one number when there are classes?**
Users see a single spendable PP balance. Internally every PP is tagged with its funding class — `PROMO_PP` (Aura-funded), `FUNDED_PP` (merchant-funded), or `PURCHASED_PP` (bought by the user, Stage 2). These are not separate wallets and are not shown as separate balances. The difference matters for expiry, reversal, and refund handling only.

**Q3.3 In what order are my PP spent?**
The system consumes **Promo PP first, then Funded PP, then Purchased PP**. The UI does not surface the order; it shows the resulting spendable PP balance and, separately after a gift conversion, any Payout Balance. Example: a user with 100 Promo PP, 50 Funded PP, and 20 Purchased PP who pays 120 PP will spend 100 Promo + 20 Funded, leaving 30 Funded + 20 Purchased.

**Q3.4 Can I withdraw PP?**
No. PP of any class is never directly withdrawable. The only path by which PP becomes withdrawable value is a finalized gift or donation to another eligible account: the sender's PP is debited and extinguished, and the recipient's separate Payout Balance (EGP) is credited after the disclosed conversion commission. Payout Balance withdrawal itself is Stage 2 and OFF at MVP.

**Q3.5 Can I send PP to a friend or another account?**
No free-form transfer exists. PP moves between users only through the designated gifting flow (story/chat gifts with 72-hour escrow) or streaming donations (7-day decline window). In both cases the recipient receives Payout Balance, never PP. The recipient cannot spend or re-gift that Payout Balance.

**Q3.6 Can I sell, trade, or buy PP from someone else?**
No. PP is non-transferable except through designated gifting. Third-party resale, trading, off-platform "discounted PP", and coordinated transfers violate the Terms. Balances may be revoked, accounts frozen, or accounts permanently banned.

**Q3.7 Does PP expire?**
- **Promo PP:** expires after 24 consecutive months of account inactivity, with at least 30 days' prior notice (in-app and email/SMS where available). Inactivity means no successful sign-in and no successful account activity (PP spend, gift/donation send, or completed transaction) for 24 months. Signing in or completing eligible account activity resets the inactivity clock before expiry.
- **Funded PP:** no time-based expiry while the account remains open and in good standing.
- **Purchased PP:** no time-based expiry while the account remains open and in good standing.

**Q3.8 What happens to my PP if I delete my account?**
A voluntary deletion has a 30-day grace period, during which you may cancel the deletion and the account remains under normal rules. At effective deletion, remaining PP (all classes) is forfeited without refund, except where mandatory law requires otherwise. See §10.

**Q3.9 What happens if my account is banned or terminated?**
Remaining PP balances are forfeited without refund effective on termination, except where mandatory law requires otherwise. Fraud, chargeback, or abuse findings may also claw back prior credits and create negative balances or debt.

**Q3.10 Is my PP backed by real money?**
Every credited PP is cash-backed: cashback PP by the PP Redemption Reserve, Purchased PP by the licensed issuer/prepaid partner or store/PSP settlement, and Payout Balance by the licensed remittance/payout partner. Aura never holds customer balances as operating float. You still cannot withdraw PP directly; backing is an accounting and safeguarding requirement, not a redemption right.

**Q3.11 Does PP earn interest or a return?**
No. PP is a virtual item, not a deposit or investment, and carries no cash value outside the app.

**Q3.12 Can I earn cashback when I pay with PP?**
No. Cashback is earned on the **card-funded share** of a purchase only. A purchase paid wholly or partly in PP earns cashback only on the card-paid portion. Example: a EGP 400 purchase paid with EGP 250 PP + EGP 150 card computes cashback on EGP 150 only.

**Q3.13 Can I buy PP?**
Not at MVP. Purchased PP is a Stage 2 feature, licensing-gated, available via the iOS App Store, Google Play, or Aura web checkout when enabled, subject to age (18+ / local majority; 19+ South Korea), verification, and spending limits. See §8.

**Q3.14 Who can use gifts and donations?**
Senders must be 18 years or older (or the local age of majority; 19+ in South Korea). Age and, where required, identity verification apply.

**Q3.15 Why was my cashback rounded or displayed as EGP?**
PP is stored in integer piasters and displayed at 1 PP = EGP 1 for internal pricing/accounting. Rounding is deterministic and never creates extra value. Free-form floating point is not used.

---

## 4. Earning Cashback — the Promo Window, Budgets, and Limits

**Q4.1 How much cashback do I earn?**
For eligible business purchases, base cashback is 45% of the POF on the eligible card-funded amount: `UCB_Gross = CFEM × effective_pof_rate × 45%`, where `CFEM = CEM × (card_funded_amount ÷ MNS)`. The merchant may add MUCM (optional) on top. POF depends on the item's category (C1 8.5% down to C11 2.5%). Your app shows cashback in EGP equivalent; internal percentages and funding source are not shown.

**Q4.2 What is the Promo Window?**
Each verified **(user, merchant) pair** has its own three-calendar-month Promo Window. It starts at the pair's first qualifying completed transaction and ends exactly three calendar months later (`promo_start_at + 3 calendar months`, with end-of-month clamping where applicable). Inside the window, Aura funds 100% of the base cashback as Promo PP, subject to the per-merchant Aura budget (EGP 50,000/month across all that merchant's customer windows) and Guardrail D (EGP 3,000,000/month aggregate). The merchant may independently fund MUCM as Funded PP.

**Q4.3 What starts a Promo Window?**
A transaction that meets **all** of the following:
- MNS ≥ EGP 150
- Reaches COMPLETED state
- Merchant is an active, verified **business** merchant at transaction time
- Transaction is not fraud-flagged

A transaction refunded before completion never starts a window. A later refund or chargeback of the first transaction does not reset or extend the window; cashback on that transaction is clawed back. Fraud can void a window.

**Q4.4 Does the window pause if I don't shop there for a while?**
No. The window is calendar-time, not "three active months." If the first qualifying transaction is January 10, the window ends April 10 regardless of how often the user transacts. It does not pause, stretch, or restart.

**Q4.5 Does each merchant have its own clock?**
Yes, and each user–merchant pair has its own clock. Example: User U's first qualifying transaction with Merchant A is January 10 (window January 10 → April 10), and with Merchant B is March 5 (window March 5 → June 5). On April 20, Merchant A is after the window (Aura funds EGP 0; merchant A funds base only if enabled), while Merchant B is still inside the window (Aura funds base as Promo PP).

**Q4.6 What happens after my window with a merchant ends?**
Aura-funded cashback for that pair is EGP 0. Cashback at that merchant is disabled by default. The merchant must explicitly enable cashback; if it does, the merchant funds base cashback plus any MUCM itself, credited as Funded PP. The cashback formula is unchanged; only the funding source (and internal class) changes.

**Q4.7 Will the app tell me when my Aura-funded window is ending?**
Yes. The customer-facing app discloses that the three-calendar-month Aura cashback window applies per user–merchant pair and that post-window cashback depends on merchant enablement. Once enabled by the merchant, cashback continues as merchant-funded.

**Q4.8 What is MUCM?**
Merchant User-Cashback Match (MUCM) is an optional merchant-funded addition equal to `UCB_Gross × merchant_match_rate`, with permitted rates 0% (default), 50%, 75%, or 100%. MUCM is always Funded PP and is available to business merchants both inside and after a pair's window, including cover mode. MUCM is EGP 0 on individually listed items and PP-funded portions.

**Q4.9 Why did my cashback show as Promo PP last month and Funded PP now?**
Internal classes are not shown to users; users see one spendable PP balance. The change reflects who funded the cashback: Aura inside the pair's window, merchant after it (if enabled) or under cover mode. Promo PP is spent first internally, and has the 24-month inactivity expiry; Funded PP does not time-expire while the account is open and in good standing.

**Q4.10 Why was my cashback lower than I expected?**
Check, in order:
1. **PP-funded share:** cashback is earned on the card-funded portion only. If part of the purchase was paid in PP, that portion earns nothing.
2. **MNS below EGP 150:** no cashback.
3. **Tiered CEM cap:** eligible MNS is capped at EGP 100,000, EGP 1,000,000, or EGP 10,000,000 depending on the transaction milestone; large tickets earn on the capped amount only.
4. **Risk ceiling:** remaining per-user limit (EGP 250,000/month, EGP 1,000,000/year). Excess is not generated.
5. **After the window with cashback disabled:** Aura funds EGP 0; no cashback unless the merchant has enabled and funded it.
6. **Aura budget pause inside the window:** if the merchant's EGP 50,000/month Aura budget or Guardrail D is exhausted, Aura base pauses for the rest of the calendar month unless the merchant enabled cover mode. The window is not extended.
7. **Individually listed item:** no cashback, ever, in any period or channel.
8. **Non-signed merchant at virtual card POS:** no POF and no cashback.

**Q4.11 Is there a monthly cashback cap on my account?**
There is no user-facing monthly cashback cap — the old EGP 20,000 cap is retired. Two limits exist:
- **Tiered CEM caps** on eligible MNS per transaction (EGP 100,000 / 1,000,000 / 10,000,000 by milestone).
- **Per-user risk ceiling** of EGP 250,000/month and EGP 1,000,000/year of total cashback accrual, an anti-fraud control.

If the risk ceiling is reached, the app shows that the monthly cashback limit has been reached and when it resumes. Cashback above the limit on that transaction is **not generated** — it is not owed, not carried forward, and not a forfeiture of already-credited PP. A full reversal within the same calendar month restores that month's headroom; a reversal in a later month does not restore a closed month.

**Q4.12 What is the per-merchant Aura budget and how does it affect me?**
Aura caps Aura-funded Promo base at **EGP 50,000 per calendar month per merchant across all that merchant's customer Promo Windows**, as a sub-bound of Guardrail D (EGP 3,000,000/month aggregate). If the merchant's Aura budget is exhausted, Aura base cashback pauses for the remainder of that calendar month. It resumes next month if the pair is still inside its three-month window; the window itself does not pause or extend. During a pause, the merchant may enable **cover mode** to fund base + MUCM as Funded PP; already opted-in MUCM continues as merchant-funded even if cover is off.

**Q4.13 What is Guardrail D?**
Guardrail D is Aura's aggregate monthly ceiling on Aura-funded Promo base cashback (hard ceiling EGP 3,000,000/month unless amended). When aggregate Aura-funded cashback would exceed the approved pilot budget, Aura Promo base pauses for affected transactions. Merchant-funded cashback and previously opted-in MUCM are excluded from Guardrail D and continue. The stricter of Guardrails A, B, and D applies; the per-merchant Aura budget is subordinate to D.

**Q4.14 Can Aura extend my three-month window because of a budget pause?**
No. The window does not pause, stretch, or reset for any reason. Aura funding resumes next month only if the pair is still inside its original three-month window. This is disclosed to merchants and customers.

**Q4.15 Can I get cashback at an individual seller?**
No. Individually listed items have no Promo Window and no cashback in any period or channel. See §11.

**Q4.16 Can I reopen a window with a new account, device, or address?**
No. The window is keyed to the verified user identity and verified merchant/business identity (business/tax registration, payout account, verified owner). Re-registering, new devices, branches, display-name changes, or new accounts do not restart the clock. Fraud-proven attempts void Promo benefits and may claw back Promo PP, with account freeze or ban.

**Q4.17 What does "cashback is credited" mean — when does PP appear?**
Cashback is finalized only when the transaction reaches the completed/settlement-eligible state (Phase 3 §4.4). PP is credited at that point with the pair's window snapshot and funding source; pending or unpaid orders do not yet produce spendable PP.

**Q4.18 Can a merchant's cashback setting change my existing PP?**
No. Configuration changes are prospective and versioned; each transaction snapshots the configuration in force at transaction time. Changes never alter cashback on completed transactions or already-credited PP.

**Q4.19 Does a subscription change my cashback?**
No. Subscription plans (Free, Growth, Scale, Enterprise) never change POF, cashback, MUCM, PP class, or a pair's Promo Window.

---

## 5. Merchant and Operator Questions — Promo Windows, Funding, and Budgets

**Q5.1 Why do different customers get different cashback treatment at my store?**
Because Aura funding is tied to each `(user, merchant)` pair's own three-calendar-month Promo Window, not to your store's age or a merchant-wide clock. On the same day, one customer may be in month 2 with you (Aura funds base as Promo PP, subject to Aura budgets) while another customer's window with you has ended (Aura funds EGP 0; cashback applies only if you have enabled and funded it).

**Q5.2 When does my first customer's window start?**
At that customer's first qualifying completed transaction with your business (MNS ≥ EGP 150, COMPLETED, active verified business merchant at transaction time, not fraud-flagged). It does not start at signup, onboarding, or a failed/refunded-before-completion order.

**Q5.3 When do I start paying for base cashback?**
Only after a specific customer's pair window ends and only if you have enabled cashback. Cashback is **disabled by default** after the window. Aura prompts you to pre-enable merchant-funded cashback no later than 30 days before the earliest customer window ends, with a projected merchant cost at your category mix and MUCM setting.

**Q5.4 If I enable cashback, do I pay for customers still inside their Aura window?**
No. While Aura Promo funding is available for that pair, Aura remains the base funder; you may fund only MUCM if you opt in. You are charged for base cashback only after that pair's window ends (when you have enabled cashback) or during an Aura budget pause if you enable cover mode.

**Q5.5 What appears on my dashboard?**
The merchant dashboard shows:
- Customers currently inside Promo Windows at your business
- Customers rolling off in the next 30 days
- Aura budget used and remaining for the calendar month (against the EGP 50,000/month per-merchant Aura budget)
- Current cashback-enabled setting and MUCM rate with effective timestamps
- Projected merchant cost at your category mix and MUCM setting (cost simulator)
- Statements itemizing POF, VAT on POF, gateway fee, merchant-funded cashback (post-window base / cover-mode base / MUCM), and the PP reserve deposit line

**Q5.6 What is the difference between "merchant-funded base" and MUCM?**
- **Base cashback** (`Base_Credited`) is the 45%-of-POF base on CFEM. After a pair's window, if you enable cashback, you fund it. During a budget pause inside the window, cover mode funds it.
- **MUCM** is your optional uplift (0/50/75/100% of base UCB), always merchant-funded, available both inside and after the window.
Both are credited to customers as Funded PP and both are merchant costs. Neither is charged for PP-funded portions or for individually listed items.

**Q5.7 What is cover mode?**
Cover mode is the merchant-funded replacement of Aura base cashback **during an Aura budget pause inside a pair's Promo Window**. When you enable cover mode:
- Aura funds EGP 0
- You fund base + MUCM as Funded PP
- PTC remains at the non-Aura-funded level (POF), honoring Guardrail A/B

If cover mode is off during a pause, Aura funds EGP 0 and base cashback is not generated; any MUCM you had already opted into continues as merchant-funded (unless you turn MUCM off). When Aura budget resumes next month, if the pair is still inside its original window, Aura again funds base as Promo PP and your MUCM continues per your setting. Cover mode does not extend the window.

**Q5.8 My store hit the EGP 50,000 Aura budget — what happens?**
Aura Promo base pauses for your store for the remainder of that calendar month. Your customers still inside their three-month windows simply do not receive Aura-funded base on transactions during the pause; their windows do not extend. You can enable cover mode to keep funding base + MUCM as Funded PP. Next month, Aura funding resumes for pairs still inside their windows. You are not charged for Aura-funded Promo base in any month.

**Q5.9 Is the EGP 50,000 budget per customer or per store?**
Per **merchant**, per calendar month, across all your customer Promo Windows combined. It is a sub-bound of Guardrail D and subordinate to it.

**Q5.10 What is Guardrail D and can my store be affected by other merchants?**
Guardrail D is Aura's aggregate Aura-funded Promo base ceiling (hard EGP 3,000,000/month). If aggregate Aura-funded Promo base would exceed the approved pilot budget, Aura Promo base pauses for affected transactions platform-wide. Merchant-funded cashback and previously opted-in MUCM are excluded and continue. Enable cover mode if you want base + MUCM funded during a pause.

**Q5.11 Can I change my MUCM rate or turn cashback on/off at any time?**
Yes. Changes are versioned with effective timestamps and apply prospectively only. Every transaction snapshots the configuration in force at transaction time. You may also run MUCM as a time-boxed campaign uplift with start/end timestamps. Changes do not affect transactions already completed.

**Q5.12 Can I set a monthly cashback budget cap for my store?**
Yes. You may set an optional monthly cashback budget cap. When the cap is reached in a calendar month, further cashback generation for your store pauses (customer-facing surfaces show no cashback offer for that merchant) until the next month or until you raise the cap. The cap never reduces cashback on transactions already completed.

**Q5.13 Does my subscription plan change POF, cashback, MUCM, or windows?**
No. Subscriptions never change POF, cashback, MUCM, PP class, or a pair's Promo Window. Subscription fees are a separate fixed/feature fee.

**Q5.14 How are merchant-funded cashback amounts charged to me?**
The merchant is charged at generation for every PP it funds:
- MUCM in any period
- Base UCB + MUCM after a pair's window (if cashback enabled)
- Base UCB + MUCM in cover mode during an Aura budget pause
The charge is recorded as a merchant-funded cashback liability and a PP reserve deposit into the PP Redemption Reserve. The merchant is not charged for Aura-funded Promo base or for PP-funded sale portions. Refund/chargeback clawbacks follow Phase 3 §21.

**Q5.15 Does a customer gifting my cashback PP to someone cost me again?**
No. Gift conversion does not create a new merchant charge: the merchant (or Aura) already funded the PP's reserve at generation. Converting PP to a recipient's Payout Balance only changes the liability from PP to Payout Balance after the conversion commission. Any clawback of merchant-funded PP after a merchant refund follows Phase 3 §21.

**Q5.16 Does the Aura conversion commission apply to my cashback?**
No. The conversion commission applies when a user sends a gift or donation and it finalizes. It is Aura revenue, deducted from the recipient's payout credit, not a merchant charge.

**Q5.17 What if a customer's first transaction is refunded — does their window reset?**
No. The window is not reset or extended. Cashback on the refunded transaction is clawed back under Phase 3 §21; the window's original start and end dates stand. A transaction refunded before completion never started a window.

**Q5.18 Can a suspended/restarted store get a new three-month Aura-funding period?**
No. The window is keyed to the verified merchant identity (business/tax registration, payout account, verified owner), and suspension/reactivation does not reset it (unless the suspension was fraud-related, in which case fraud action applies). New branches, display names, or re-registrations do not restart pairs' windows.

**Q5.19 How do I model my cashback cost?**
Use the merchant cost simulator/projections: projected merchant cost at your category mix and MUCM setting, presented both as a percentage of MNS and as a worked EGP example. Reference total customer cashback at 100% MUCM: C1/C2 7.65% of eligible MNS; C3 7.20%; C11 2.25% (before CEM, card-funded-share, or risk-ceiling effects). Remember:
- Cashback is earned on card-funded shares only
- CEM caps eligible MNS at the tiered amounts
- After a pair's window, if you enable cashback at 0% MUCM, you fund the base only
- Inside the window, you fund only your MUCM (if any)

**Q5.20 I'm an individually listed seller — can I enable cashback or a Promo Window?**
No. Individually listed items have no Promo Window, no base cashback, and no MUCM in any period or channel. See §11.

**Q5.21 Can the merchant see which customers are in a window?**
The dashboard displays counts of customers inside Promo Windows and rolling off in the next 30 days, plus Aura budget used/remaining. It does not create a merchant-wide clock. Privacy rules (PDPL) govern customer-level data shown to merchants; do not expose identity beyond what the product surface authorizes.

**Q5.22 Why does the merchant statement show a "PP reserve deposit" line?**
Every PP credit must be cash-backed. When a merchant funds cashback, the cashback amount is deposited into the PP Redemption Reserve at generation. It is the merchant's cash outlay for merchant-funded cashback, not an additional fee and not Aura revenue. Aura-funded Promo base is funded separately by Aura.

**Q5.23 What are Guardrails A, B, C, and D in plain terms?**
- **A — Minimum Platform Transaction Contribution:** after platform-funded incentives, Aura's transaction contribution must stay at or above the category floor (50% of the category POF; floor scales ×0.70 for individually listed items).
- **B — Maximum Platform-Funded Incentives:** Aura-funded incentives ≤ 50% of POF per transaction. Merchant-funded cashback is excluded.
- **C — Merchant Total-Cost Disclosure:** merchant total cost is disclosed as a percentage of MNS before activation/settlement.
- **D — Aggregate Aura Budget:** total Aura-funded Promo base ≤ EGP 3,000,000/month hard ceiling unless amended. The per-merchant EGP 50,000/month Aura budget is a sub-bound.

**Q5.24 What is the merchant's "total cost" of a transaction?**
Merchant total cost includes POF + VAT on POF + gateway fee + any merchant-funded cashback (base after window/cover mode + MUCM) + virtual card issuer fee where applicable. For individually listed items: POF at 0.70× + VAT + gateway only. Cashback funded by Aura is not a merchant cost. Exact disclosure is rendered before activation/settlement per Phase 3 §7.2.

**Q5.25 Can I negotiate a different POF or special window?**
No. POF is category-scheduled; there are no volume tiers, welcome rates, or subscription POF discounts. Enterprise contracts never alter the §3.1 POF schedule or §8 guardrails for ordinary transactions; any negotiated variation requires a written amendment referencing Phase 3.

**Q5.26 What happens if my settlement is insufficient to cover merchant-funded cashback?**
The shortfall becomes a negative merchant balance carried against future settlements (Phase 3 §21.1). Your optional monthly cashback budget cap bounds exposure in advance.

---

## 6. Gifts, Donations, and Conversion

**Q6.1 How do I send a gift?**
Chat and story gifts are funded in PP from any class (Promo, Funded, or Purchased), consumed in the standard spending order (Promo → Funded → Purchased). Your PP is debited at initiation into PP Escrow. The recipient must accept, or the gift releases on the applicable escrow timing, within the 72-hour window. Chat gift minimums are based on the recipient's **verified follower count**: <1,000 free; 1,000–1,999 PP 5; 2,000–3,999 PP 10; 4,000–7,999 PP 15; ≥8,000 PP 20. One gift per chat start (or first reply after conversation expiry). Senders must be 18+ (local age of majority; 19+ in South Korea).

**Q6.2 What happens when a gift is accepted or released?**
The sender's PP is extinguished (conversion finalizes). Aura deducts the conversion commission — default **50% of the gift amount, all-in** — and credits the recipient's separate **Payout Balance (EGP)** with the net:

```
Conversion_Commission = Gift_Amount × conversion_commission_rate   # default 50%
Payout_Credit         = Gift_Amount − Conversion_Commission
```

Example: PP 50 gift accepted → commission PP 25 (EGP 25); recipient Payout Balance +EGP 25. The recipient never receives PP of any class.

**Q6.3 What if the recipient declines or never responds?**
Within the 72-hour escrow, a decline or timeout returns the **exact original PP lots** to the sender (including the original classes) with no commission. Chat initiation: if the recipient never replies within 72 hours, the full gift returns to the sender in the original PP class. This is the "no ghosting" protection.

**Q6.4 How do donations work?**
Any eligible user may start or schedule live streams; viewers donate user-chosen amounts, minimum **EGP 5**, from any PP class. At donation, the sender's PP is debited and extinguished and Aura records a **provisional** conversion at the same default 50% commission, crediting the recipient's Payout Balance as non-withdrawable for a **7-day decline window**. If the recipient declines within 7 days, the provisional conversion and commission are reversed and the full original PP lots are restored to the sender. If not declined, the conversion becomes final on day 7, the commission is recognized, and the origin hold clock begins (Purchased T+30 / Funded T+21 / Promo T+14 from finality). Donations have no 72-hour escrow.

**Q6.5 Why did the recipient get EGP instead of my PP?**
Conversion is one-way by design. PP is never transferred to another user. A finalized gift or donation extinguishes the sender's PP and credits the recipient's Payout Balance (EGP), which cannot be spent at merchants, gifted, transferred, or converted back to PP — it can only be withdrawn at Stage 2 after KYC/AML, holds, and the minimum threshold.

**Q6.6 What commission does Aura charge?**
The default conversion commission is **50% of the gross gift/donation amount, all-in** ("typically around 50%"), disclosed before sending and versioned; changes apply prospectively only. There is **no separate 5% social platform fee** and **no separate Aura withdrawal fee**. Payment processors or banks may charge their own receiving, withdrawal, or FX fees at payout; those are third-party pass-through costs, disclosed where possible, and are not Aura revenue.

**Q6.7 Can I fund gifts/donations from Promo PP?**
Yes. Any PP class can fund a gift or donation. The same 50% commission, KYC, origin hold (Promo T+14 from finality, or after the 7-day donation decline window), velocity caps, ring detection, and clawback rules apply. Promo-funded gifts get no exception and no better rate.

**Q6.8 What are the limits on receiving gifts/donations?**
Gross received gifts/donations are capped at **EGP 50,000/day and EGP 500,000/month per recipient across all senders** (measured on gross gift value before commission). Per-send and per-sender limits, payout limits by KYC tier and partner rules, and AML monitoring also apply.

**Q6.9 Can I send a gift to myself, my own account, a device I control, or a friend in a ring?**
No. Self-gifting, self-donation, gift rings, collusive conversion, and coordinated transfers are prohibited and treated as fraud. Detection uses account-graph, device, payment-instrument, payout-account, bank-account, IP, and KYC-identity link analysis. Consequences can include balance revocation, freezing, forfeiture, and permanent ban.

**Q6.10 Can I get my PP back after a gift is accepted / donation is final?**
Generally no. Conversion is final and the PP is extinguished. Exceptions: recipient declines or times out within the applicable window (72 hours for gifts; 7 days for donations), or a later refund/chargeback/fraud clawback reverses the underlying credit (see §9).

**Q6.11 Can I see my Payout Balance at MVP?**
At MVP, finalized gifts/donations may credit a **non-withdrawable** Payout Balance only if legal confirms that accrual is permissible. If legal does not confirm, social gifting/conversion itself defers to Stage 2. Do not promise accrual at MVP; use the approved script in §16.

**Q6.12 How do recipients withdraw a Payout Balance?**
Withdrawal is **OFF at MVP** and Stage 2 only. At Stage 2 it runs through a CBE-licensed remittance/payment services partner to the recipient's own verified PayPal or Egyptian bank account, after: minimum EGP 100, recipient age 18+ (19+ South Korea), KYC/AML (Tier 1 or Tier 2), and maturity of origin-specific holds. No third-party payout, cash, or crypto is allowed.

**Q6.13 What are origin holds and why does part of my Payout Balance stay unavailable?**
Payout credits are tracked in lots by the origin class of the PP converted, and the hold clock starts at conversion finality (gift release; donation day 7):

| Origin of PP converted | Hold after finality |
|---|---|
| Purchased PP | T+30 days |
| Funded PP (merchant-funded) | T+21 days |
| Promo PP (Aura-funded) | T+14 days |
| Mixed-source gift/donation | Proportional split; each lot matures under its own origin hold |
| Donation (any origin) | 7-day decline window first, then origin hold |

Example: a PP 100 gift funded PP 60 Promo + PP 40 Funded converts at 50% commission to EGP 50 → EGP 30 Promo-origin lot (T+14) + EGP 20 Funded-origin lot (T+21). Each lot matures separately. The recipient can withdraw only matured, KYC-cleared amounts at Stage 2.

**Q6.14 Will I get a receipt or statement for gifts/conversions?**
Ledgers record the sender's PP debit/extinguishment, the commission revenue on finalization, the recipient's Payout Balance credit and origin lots, and any reversal. Tax documents and receipts follow Phase 3 §18 and applicable law; CX should not promise a specific tax outcome.

**Q6.15 Does the recipient have to pay tax on gifts/donations?**
Potentially under applicable law; that classification is an open legal/tax item (Phase 3 §18.4). Do not give tax advice. Refer users to their own tax adviser and escalate formal tax questions to Compliance/Legal.

**Q6.16 Can a recipient refuse to keep a donation after day 7?**
No decline right exists after the 7-day window; the conversion is final. Later reversal is limited to refund/chargeback/fraud clawback and legal process.

---

## 7. Payout Balance and Withdrawal (Stage 2; MVP Conditional)

**Q7.1 What is Payout Balance and how is it different from PP?**
Payout Balance is a separate EGP ledger balance representing converted, finalized gift/donation proceeds owed to the recipient. It is not PP; it cannot be spent at merchants, funded as a gift, transferred to another user, purchased, or converted back to PP. Created only by finalized gift/donation conversion. It can only be withdrawn at Stage 2.

**Q7.2 What are the withdrawal requirements?**
- Withdrawal feature is **OFF at MVP**; Stage 2 only
- Minimum withdrawal **EGP 100**
- Recipient **18+** (local age of majority; **19+ South Korea**)
- **KYC/AML** passed (Tier 1 or Tier 2; no-KYC limit is EGP 0)
- **Origin holds** matured (Purchased T+30 / Funded T+21 / Promo T+14 from finality; donation 7-day decline window first; mixed-source proportional)
- Withdrawal to the **recipient's own verified PayPal or Egyptian bank account** via the licensed remittance/payout partner; account name must match verified identity
- No third-party payout, cash, or crypto
- Account open and not frozen/under review; attempts to change payout destination trigger a cooling period and may require step-up verification

**Q7.3 What are the KYC tiers?**

| Tier | Requirement | Withdrawal limit |
|---|---|---|
| None | No KYC | EGP 0 (cannot withdraw) |
| Tier 1 | Standard KYC: national ID, liveness/selfie match, sanctions/PEP/adverse-media screening | ≤ EGP 10,000/month |
| Tier 2 | Enhanced KYC: proof of address, source of funds/wealth, enhanced review | Higher, per partner and legal limits |

Tier 2 or source-of-funds review may be required for high-risk, high-value, or unusual cases. Identity verification may also be required by partners and for age assurance.

**Q7.4 What fees apply to withdrawals?**
No separate Aura withdrawal fee. Aura's 50% all-in conversion commission was already deducted at conversion finalization. The licensed payout partner/processor or bank may charge actual withdrawal, receiving, or FX fees; these are disclosed before confirmation and are pass-through, not Aura revenue. Aura does not set or retain FX spreads.

**Q7.5 Why is my Payout Balance not withdrawable even though I see it?**
Possibilities:
1. Withdrawal is not live (MVP) — Stage 2 only.
2. Minimum EGP 100 not reached.
3. KYC not completed or tier limit reached.
4. Origin hold has not matured (T+14/T+21/T+30 from finality; donation 7-day decline first).
5. Donation still within the 7-day provisional decline window (non-withdrawable).
6. Account under freeze/review, or payout destination not verified/cooling period active.

**Q7.6 What if a donation is declined within 7 days?**
The provisional conversion is fully reversed: the commission is reversed, the recipient's provisional Payout Balance credit is removed, and the sender's exact original PP lots are restored (in the original classes). The sender should see their PP balance restored.

**Q7.7 What if my payout fails or is returned?**
Failed/rejected payouts return to the recipient's Payout Balance (ledger entry `PAYOUT_WITHDRAWAL_FAILED_RETURN`), subject to the reason for failure (for example, mismatched name, closed account, partner rejection) being resolved. Repeat failures may require a manual review or new destination verification.

**Q7.8 What if a chargeback, refund, or fraud finding occurs after conversion or payout?**
The conversion is reversed: the recipient's Payout Balance is debited by the payout credit and Aura reverses the related commission. If the funds were already paid out, a **negative Payout Balance** (or lawful receivable) is recorded; further payouts are blocked, future credits offset, and the licensed partner's recovery process applies. Freezes and account bans are possible. Chargeback on Purchased PP that was spent/gifted/converted creates a negative `PURCHASED_PP` balance and may freeze all balances, lead to recovery, and result in a permanent ban.

**Q7.9 Can I transfer or gift my Payout Balance?**
No. Payout Balance is non-transferable and non-giftable. It has no P2P transfer, assignment, or sharing capability.

**Q7.10 Can I use my Payout Balance to shop?**
No. It is not spendable at merchants and cannot be converted back to PP.

**Q7.11 What happens to my Payout Balance if I delete my account or am banned?**
On voluntary deletion: during the 30-day grace period, a matured Payout Balance may be withdrawn if Stage 2 withdrawal is live and the account is not frozen. After effective deletion, unpaid Payout Balance is handled under partner rules, applicable law, and escheatment; forfeiture applies only to the extent legally permitted. On ban/termination: Payout Balance is frozen pending review and released or paid only after KYC/AML, fraud clearance, and legal review, or forfeited only to the extent permitted by law and the licensed partner's rules. A ban does not automatically erase a lawful payout obligation already accrued, but Aura may offset proven fraud/chargeback losses.

**Q7.12 How is my Payout Balance protected?**
Funds are safeguarded with the licensed remittance/payout partner; Aura never holds Payout Balance principal as operating float. The balance is reconciled 1:1 with partner records. Payout controls include name-matched destination, sanctions screening, velocity limits, and failed-payout returns.

**Q7.13 What documents will I need for KYC/source of funds?**
Tier 1: national ID and liveness/selfie match. Tier 2: proof of address and source-of-funds/wealth documentation. The licensed partner and Aura's AML program may request additional documents for high-risk, high-value, or unusual activity, and periodically refresh information.

**Q7.14 Why do you ask where my money came from / what I do?**
AML/CFT obligations require customer due diligence, sanctions/PEP/adverse-media screening, transaction monitoring, and enhanced due diligence in higher-risk cases. These checks apply at conversion/payout stages and can lead to freezes pending review. Refusal to complete required checks may prevent payout.

**Q7.15 Is Payout Balance a bank account or e-money?**
No. It is a separate EGP ledger balance representing converted gift/donation proceeds owed to the recipient, safeguarded with the licensed partner and withdrawable only as described. It is not a bank deposit, does not pay interest, and is not a general-purpose spendable balance.

---

## 8. Purchased PP (Stage 2, Licensing-Gated)

**Q8.1 Can I buy PP now?**
No. Purchased PP is **OFF at MVP** and Stage 2 only, subject to licensing, issuer/prepaid partner integration, app-store and web payment integration, legal/tax confirmation, and AML/age controls. When enabled, it is available through the iOS App Store, Google Play, and Aura web checkout.

**Q8.2 What does Purchased PP do?**
It creates `PURCHASED_PP`, spendable everywhere PP is accepted, giftable, non-withdrawable directly, non-transferable except via gifting, and non-expiring on a time basis while the account is open and in good standing. It is spent after Promo PP and Funded PP.

**Q8.3 Why will the in-app price be higher than the web price?**
Web checkout avoids app-store commissions. The in-app price grosses up the web base price for the store's commission:

```
Web_Price_pre_tax         = P0
In_App_Price_pre_tax     = P0 ÷ (1 − store_commission_rate)
In_App_Price_rounded     = round up to the store's available price tier
```

Example (before taxes) for 100 PP with web base P0 = EGP 100:

| Channel | Pre-tax price | Formula |
|---|---|---|
| Web checkout | EGP 100.00 | P0 |
| iOS App Store / Google Play — 30% commission | EGP 142.86 | 100 ÷ (1 − 0.30) = 142.857… |
| App store — 15% eligible rate (illustrative) | EGP 117.65 | 100 ÷ (1 − 0.15) = 117.647… |

The user receives **100 PP** in every channel. Applicable taxes are added according to store rules and displayed before payment; store price tiers may round the amount. Aura does not control Apple/Google commission rates. The store commission is deducted by Apple/Google and is never Aura revenue.

**Q8.4 What taxes and FX fees apply to Purchased PP?**
Displayed prices may exclude local taxes (such as VAT); the store or web checkout shows the total tax before payment. If the payment currency differs from the card currency, the bank/card issuer may apply FX/fees; Aura discloses estimated FX where possible and does not receive that fee. Store receipts are issued by the store; web receipts follow Aura/PSP and ETA requirements.

**Q8.5 Who can buy PP and what limits apply?**
Users must be **18+** (or local age of majority; **19+ South Korea**) and pass age/identity verification. Aura may impose daily/monthly purchase limits and purchased-balance limits by region, payment method, account age/history, and verification tier, and may lower limits for risk.

**Q8.6 What is the refund policy for Purchased PP?**
- **Generally final:** purchases are generally final and non-refundable except where required by local law.
- **Apple App Store / Google Play:** users must request refunds directly from Apple/Google; Aura cannot refund app-store purchases. If the store approves, Aura reverses the corresponding **unspent** Purchased PP and adjusts payment/reserve records; store commission treatment follows store rules.
- **Web purchases:** user submits a support ticket. Refunds return to the original payment method only, for **unspent** balance, generally within the statutory/consumer window. FX differences and non-refundable payment fees may reduce the refund.
- **Unspent balance only:** once PP is spent, gifted, or converted, it is generally non-refundable except where mandatory law requires otherwise. Store/statutory cooling-off rights for digital content apply only as required and disclosed at purchase.

**Q8.7 What if I file a chargeback instead of using the store/support?**
A chargeback on a legitimate charge may cause PP and Payout balances to be frozen, a negative balance (negative `PURCHASED_PP` and/or negative Payout Balance), debt recovery, and account ban. Fraudulent chargebacks are treated as fraud. Always direct users to the store (Apple/Google) or Aura support for web purchases first.

**Q8.8 Does Purchased PP expire?**
No time-based expiry while the account is open and in good standing. Deletion, ban, or termination forfeits remaining PP without refund except where mandatory law requires otherwise.

**Q8.9 Can I withdraw Purchased PP directly?**
No. No PP class can be withdrawn directly. Purchased PP can be spent, gifted/donated (converting to a recipient's Payout Balance after commission), or refunded only if unspent via the original payment channel.

**Q8.10 Can I buy PP and gift it to myself to cash out?**
No. Self-gifting, self-donation, gift rings, and collusive conversion are prohibited and detected. Buying PP, gifting, and attempting payout to a controlled account is treated as buy→gift→payout laundering. Controls include source-of-funds review, refund-to-original-method enforcement, origin holds (T+30 for Purchased PP), payout destination name matching, card/store mismatch checks, and account banning.

**Q8.11 Does buying PP earn cashback?**
No. Buying PP is a purchase of a virtual item; cashback is earned only on card-funded purchases at business merchants under the cashback rules.

**Q8.12 Does buying PP change my tier, window, or cashback?**
No. Purchased PP does not change POF, the Promo Window, MUCM, or cashback rules. Spending Purchased PP earns no cashback on the PP-funded portion.

---

## 9. Refunds, Reversals, Chargebacks, and Holds

**Q9.1 What happens to cashback if a purchase is refunded or charged back?**
The cashback credit is clawed back against its original funding source, class, and lot. The PP Ledger reverses the exact class sub-account (Promo or Funded). If the applicable balance is insufficient because PP was spent or converted, a **negative PP balance** is created against future eligible credits/accrual, with lawful recovery per partner/issuer rules.

**Q9.2 What if the PP was already gifted or converted when the underlying purchase is refunded?**
The conversion is reversed: the recipient's Payout Balance is debited by the payout credit and Aura reverses the related conversion commission. If the recipient already withdrew the funds, a negative Payout Balance (or lawful receivable) is recorded; further payouts are blocked, future conversions/payouts offset, and partner recovery/debt processes apply. A freeze may apply pending KYC/AML/fraud review. Example: a Funded PP 50 gift converted to EGP 25 (50% commission) and paid out, then the underlying purchase is charged back → sender's original Funded PP lot −50 (negative if insufficient), recipient Payout Balance −25, commission revenue reversed, negative Payout Balance −25 or receivable, recovery and possible ban.

**Q9.3 Why is my PP balance negative?**
A refund, chargeback, or fraud reversal occurred after the credited PP was spent or converted, leaving insufficient balance in the original class sub-account. A negative PP balance is offset against future eligible credits/accrual; debt recovery may apply per partner/issuer rules and the Terms.

**Q9.4 What about a partial refund?**
POF, VAT, cashback, and any converted amount/commission are reversed proportionally. The original PP lots partially reverse to the extent of the refund.

**Q9.5 Does a refund reset or extend the Promo Window?**
No. The window's original `promo_start_at`/`promo_end_at` stands. A refund before completion never started a window; a refund after completion claws back the cashback on that transaction only.

**Q9.6 Can I request a refund for PP I spent or gifted?**
PP is a virtual item; spending it is final. Gifts/donations that finalized are final unless the recipient declines/times out within the applicable window or a chargeback/fraud reversal applies. Purchased PP refunds are covered in §8.6 (unspent only, original payment method; store purchases via Apple/Google; web via support).

**Q9.7 What if I paid with a virtual card at a merchant and want a refund?**
That is a merchant/card transaction subject to the merchant's refund policy and the PSP/acquirer rules; cashback and POF on the original transaction adjust under Phase 3 §21, and the card-issuer fee follows provider rules. The virtual card is POS-only (Stage 2) and cannot be used to withdraw cash.

**Q9.8 What happens to delivery fees and tips on cancellation/refund?**
Delivery-fee refunds follow Phase 3 §13.2: the fee is locked at confirmation; before rider commitment, delivery revenue and rider earnings are normally EGP 0 subject to the cancellation policy; after rider commitment, justified rider cancellation/compensation is recorded separately; on refund of a delivery fee the 11% Aura delivery revenue is reversed; on refund of a tip the rider tip entry is reversed. Tips remain refundable to the customer until rider completion. Item-value refunds never include the delivery fee in MNS/POF recalculation.

**Q9.9 What if I dispute a transaction with my bank rather than the merchant/Aura?**
A chargeback can trigger freezes, negative balances, recovery, and account action as in §9.2–9.3. Encourage users to resolve first with the merchant, store (Apple/Google), or Aura support for web purchases. Fraudulent chargebacks are treated as fraud.

**Q9.10 How do holds work for refunds/fraud?**
Accounts or balances may be frozen while a refund, chargeback, or fraud review is pending. During a freeze, PP/Payout Balance may be unavailable; the review may release, reverse, or forfeit only where legally permitted. Users can contact support; Trust & Safety owns the decision.

---

## 10. Account Closure, Inactivity, and Forfeiture

**Q10.1 What happens to my PP if I delete my account?**
A **30-day grace period** applies before deletion becomes effective, during which you can cancel and the account remains under normal rules (no new gifting/conversion abuse; high-risk activity may be restricted). At effective deletion, all remaining PP (Promo, Funded, Purchased) is **forfeited without refund**, except where mandatory law requires otherwise. Deletion does not convert PP to cash.

**Q10.2 What happens to my Payout Balance if I delete my account?**
During the grace period, a matured Payout Balance may be withdrawn if Stage 2 withdrawal is live and the account is not frozen. After effective deletion, unpaid Payout Balance is handled under partner rules, applicable law, and escheatment; forfeiture applies only to the extent legally permitted. Aura may require KYC completion before paying.

**Q10.3 What happens on ban or termination?**
Remaining PP balances are forfeited without refund effective on termination, except where mandatory law requires otherwise. Fraud, chargeback, or abuse findings may also claw back prior credits and create negative balances/debt. Payout Balance is frozen pending review; it is released or paid only after KYC/AML, fraud clearance, and legal review, or forfeited only to the extent permitted by law and the licensed partner's rules. A ban does not automatically erase a lawful payout obligation already accrued, but Aura may offset proven fraud/chargeback losses.

**Q10.4 Does Promo PP expire?**
Yes: after **24 consecutive months of account inactivity**, with at least 30 days' prior notice (in-app and email/SMS where available), applied lot-by-lot to all Promo PP held at expiry. Inactivity = no successful sign-in and no successful account activity (PP spend, gift/donation send, or completed transaction) for 24 months. Signing in or completing eligible account activity before the deadline resets the inactivity clock. Expiry is a liability reduction, not revenue, and not a refund or cash payout.

**Q10.5 Do Funded PP or Purchased PP expire?**
No time-based expiry while the account remains open and in good standing. Mere inactivity does not forfeit them; only closure/termination as above does.

**Q10.6 Does any other event forfeit my PP?**
No. No program cap, risk-ceiling truncation, or budget pause voids already-credited PP. The only expiry/forfeiture events are Promo inactivity expiry, refund/chargeback/fraud clawbacks, and deletion/ban/termination, plus legally required escheatment or court/regulator action.

**Q10.7 What happens to records after deletion?**
Financial, AML, and tax records required by law remain retained for the required periods (for example, at least five years for AML records), consistent with Phase 3 §18/§20 and PDPL. Deletion removes/account-disables personal data as permitted, subject to legal retention obligations.

**Q10.8 Can I appeal a closure/forfeiture decision?**
Contact support; Trust & Safety reviews the case. For forfeiture, outcomes are constrained by mandatory law and partner rules. CX must not reverse risk decisions or promise restoration.

---

## 11. Individual Sellers vs Business Merchants

**Q11.1 Do individual sellers ever pay POF or receive cashback funding?**
Individually listed items pay POF at the category rate × 0.70. They have **no cashback, no MUCM, no Promo Window, and no launch funding** in any period or channel. Aura receives the full POF; no cashback cost arises.

**Q11.2 What POF does an individually listed item pay?**
Category rate × 0.70. Examples: C1/C2 8.5% → 5.95%; C3 8.0% → 5.60%; C11 2.5% → 1.75%. Individually listed items remain subject to the Guardrail A floor scaled ×0.70 (e.g., C11 floor 1.25% × 0.70 = 0.875% of MNS).

**Q11.3 What happens if an individual seller registers as a business?**
New transactions move from the 0.70 multiplier to 1.00 **prospectively only**. Past transactions are not recomputed and no cashback is granted retrospectively for individually listed transactions. A buyer's Promo Window at that merchant is keyed to the verified business identity and runs from the pair's first qualifying completed transaction while the merchant is a verified business; it is never backdated across individual-seller transactions.

**Q11.4 Can an individual seller opt into cashback or MUCM?**
No. Cashback and MUCM are business-merchant features only.

**Q11.5 How do we detect business-like individual sellers?**
Business-like signals trigger review and prospective reclassification. A monthly cap applies to discounted-MNS treatment (10 transactions / EGP 25,000 monthly discounted-MNS cap per Phase 3 §3.3). CX should not adjudicate classification; escalate to Merchant Success/Risk.

**Q11.6 Do individual sellers get cashback when they buy from others?**
As buyers, yes if they meet the buyer eligibility rules and transact with a business merchant. Their own selling status does not prevent them from earning buyer cashback. As sellers, their listings never generate cashback for buyers.

---

## 12. Virtual Card POS and Delivery — Quick Answers

**Q12.1 Does the virtual card give cashback or trigger POF?**
The virtual card is a **Stage 2** feature through a CBE-licensed issuer partner; it is POS-only and does not allow cash withdrawal. At transaction time:
- **Signed, active business merchant:** POF applies, cashback applies at the business rate under the normal pair-window funding rules, and the card-funded share determines CFEM.
- **Signed, active, individually listed seller:** POF applies at 0.70×; cashback is EGP 0.
- **Non-signed merchant:** no POF, no cashback; no Aura transaction contribution; card-issuer fee is pass-through.

**Q12.2 Can I withdraw cash from the Aura virtual card?**
No. The card is a semi-open prepaid card, POS/online use only, with no cash withdrawal. It is not the PP or Payout Balance rail. Payout Balance withdrawal (Stage 2) runs through a separate licensed remittance/payout partner.

**Q12.3 Is the card-issuer fee Aura revenue?**
No. Card-issuer fees are pass-through costs excluded from PTC and guardrails. Gateway fees and card-issuer fees are recorded as pass-through ledger entries at provider cost.

**Q12.4 How does delivery pricing work?**
Delivery is a separate revenue layer from merchant POF. Delivery fees never enter MNS and POF never applies to delivery fees. Aura takes 11% of the delivery fee; the rider receives 89% plus 100% of tips (tips are never Aura revenue). The delivery fee is locked at confirmation; there is no rider–customer negotiation, no surge pricing, and no small-order penalties. Third-party rider fallback is disclosed before payment.

**Q12.5 How do delivery refunds work?**
See §9.8. Delivery fee refunds reverse the corresponding 11% Aura delivery revenue; tip refunds reverse the rider tip entry. Item-value refunds never include delivery fee in MNS/POF recalculation.

---

## 13. Subscriptions, Tax, and Commercial Policies

**Q13.1 Does subscribing change my POF, cashback, window, MUCM, or PP class?**
No. Subscription plans (Free, Growth EGP 2,500/month, Scale EGP 7,500/month, Enterprise EGP 20,000+/month) never change POF, cashback, MUCM, PP class, or a pair's Promo Window. AI usage is never unlimited on a fixed-price plan.

**Q13.2 What is VAT on POF and how is it collected?**
POF is a separate taxable supply of Aura's marketplace/brokerage services taxed at the statutory 14% VAT on the POF fee. VAT-registered merchants recover the VAT on POF as input tax (≈14/116 ≈ 12.1% of POF), so the net effective rate is ≈87.9% of the category rate. Aura collects/remits through ETA filings and issues an ETA-compliant eInvoice for every Aura transaction. ETA does not "approve" a fee schedule, and Aura cannot compel POF from merchants who don't use Aura.

**Q13.3 What merchant cost is disclosed?**
Guardrail C discloses merchant total cost as a percentage of MNS before activation/settlement, including POF, VAT on POF, gateway fee, merchant-funded cashback (where applicable), and virtual card issuer fee (where applicable).

**Q13.4 Are there any undisclosed charges?**
No. Aura charges only the published schedule (POF, subscriptions, advertising, AI, enterprise, delivery, gift/donation conversion commission) plus documented pass-through costs (gateway, card issuer, app-store commission, partner/processor/FX fees). No hidden margin, no separate 5% social fee, no separate Aura withdrawal fee.

**Q13.5 Do riders/tips interact with cashback or POF?**
No. Delivery fees and tips are separate from MNS and POF. Rider tips are 100% pass-through and never Aura revenue.

**Q13.6 What payment methods are used for settlement?**
Collection and settlement run through a licensed payment provider/acquirer; Aura never custodies merchant funds. PP and Payout Balance use their respective licensed partners and reserves. Aura never holds customer balances as operating float.

---

## 14. Referral and Acquisition (Monetary Referral Retired)

**Q14.1 Do I get commission, a match, or a bonus for inviting friends or merchants?**
No. The monetary referral model is **permanently removed**: no referral commission (any tier), no deduction from anyone's cashback, no merchant referral match, no platform match subsidy, no performance/crew/crew-leader bonuses, no referrer subscriptions, no referral reward windows, and no financial Referral Ledger. No referral-based transaction liability, credit, or reward exists.

**Q14.2 What remains of invite links/codes?**
A referral/invite code may remain purely as **non-financial acquisition attribution** for marketing analytics (first-touch source measurement). It creates no transaction-level liability, credit, or reward and lives in the analytics domain, not the financial ledger.

**Q14.3 What do I tell a user asking about a referral program they saw earlier?**
Use the §16 script. Do not promise payment, do not calculate amounts, and do not reference retired tiers. Legacy program claims are escalated to Legal per the transition terms applicable when the activity occurred.

**Q14.4 How does Aura grow if there's no monetary referral?**
Through non-financial attribution and the value loop: Aura funds base cashback inside each pair's three-calendar-month Promo Window; merchants can invest in cashback/MUCM after the window; PP spend, gifting, and conversion keep value circulating in the ecosystem. Acquisition budgets are planned in Phase 4.1; incentives are governed by the 45%-of-POF formula and Guardrails A–D.

**Q14.5 Can any future feature reintroduce monetary referral?**
Only through an explicit future Phase 3 amendment; it cannot be added by CX, Merchant Success, marketing, or local scripts.

---

## 15. Stage Gates, Legal Open Items, and What CX Must Not Promise

| Area | Status | What CX says |
|---|---|---|
| Payout Balance withdrawal | OFF at MVP; Stage 2 only | "Not available at MVP; Stage 2 will require KYC/AML, holds, minimum EGP 100, and a licensed partner." Do not give dates |
| MVP Payout Balance accrual | Conditional on legal opinion | "Finalized gifts/donations may show a non-withdrawable Payout Balance only if legal confirms accrual is permissible; otherwise social conversion launches at Stage 2." |
| Purchased PP | OFF at MVP; Stage 2 licensing-gated | Do not sell or promise availability; explain the Stage 2 policy if asked |
| Virtual card POS | OFF at MVP; Stage 2 | Do not promise cashback/POS; explain the Stage 2 rules if asked |
| iOS social monetization | Deferred; App Store Guideline 3.1.1 decision required | No commitment about iOS gifting; social ships Android/web at launch per current decision |
| Tax classification of cashback PP, Purchased PP, commissions, recipient income, expiry, forfeiture | Open; confirm before respective launch | Do not give tax advice or promise tax treatment; refer to own adviser and escalate |
| Obliged-entity allocation, remittance perimeter, forfeiture enforceability, age-control enforceability | Legal opinion required as Stage 2 gate | Explain disclosed policy; do not promise legal outcomes |
| App Store anti-steering / store pricing rules | Confirm with Apple/Google before Stage 2 | Explain the pricing formula and that store commissions are set by Apple/Google; do not promise a specific in-app price yet |
| ETA electronic distribution platform registration | Open; confirm at activation | Do not advise on tax registration; escalate to Compliance |
| Conversion commission rate changes | Rate versioned, prospective, with notice | Quote only the rate currently shown in the user's send preview; do not promise a fixed rate forever |
| Merchant cashback settings, budgets, cover mode | Live policy (Phase 3) | Explain as in §§4–5 |
| Risk ceiling / CEM / Guardrail D / per-merchant Aura budget | Live policy (Phase 3) | Explain as in §4; never waive |

**Never say or promise:**
- "You can withdraw your PP."
- "Your Payout Balance is available now" (at MVP) or "withdrawal launches next month/quarter".
- "Aura can refund your App Store/Google Play purchase."
- "Your cashback expired because you hit the cap."
- "Aura funds cashback for three active months" or "Aura funds forever".
- "The merchant's first three months" (there is no merchant-wide clock).
- "The merchant match defaults to 50% of referral commission" (retired).
- "There is a 20,000 EGP cap."
- "Gifts preserve your PP class for the recipient."
- "There is a 5% social fee" or "a 2% withdrawal fee".
- "We will extend your Promo Window because of the budget pause."
- "You can withdraw after 14/21/30 days" without the KYC, minimum, Stage 2, and deletion/freeze conditions.
- "Referral earnings are coming back."

---

## 16. Approved Response Scripts

Use these as the baseline. Personalize names/dates/amounts only; do not add commitments.

### S1 — "How do I withdraw my cashback / PP?"
> Platform Points are a virtual item you can spend with merchants in Aura. They can't be withdrawn directly as cash. The only way Points become a withdrawable balance is when you send a finalized gift or donation: the Points convert to the recipient's separate Payout Balance in EGP after Aura's 50% all-in conversion commission, and the recipient can withdraw that balance at Stage 2 after identity verification and the applicable holding period. Withdrawal isn't available at MVP.

### S2 — "Why can't I withdraw my Payout Balance?"
> Payout Balance withdrawal is not switched on at MVP; it is a Stage 2 feature. When it launches, withdrawals will be available through a licensed payout partner to your own verified PayPal or bank account, with a minimum of EGP 100, identity verification, and the origin holding period (14 days for Aura-funded Points, 21 days for merchant-funded Points, 30 days for purchased Points; donations add a 7-day decline window). If your balance comes from gifts, any amount still in its holding period or decline window is shown as unavailable. Nothing is lost by waiting, and there is no Aura withdrawal fee.

### S3 — "Why is the merchant funding cashback for this customer / why did Aura cashback change?"
> Aura funds the base cashback for each customer's first three calendar months with a given merchant, starting from their first qualifying completed purchase at that business. Once that three-month period ends for a customer, Aura's funding ends for that customer pair; if the merchant has enabled cashback, the merchant funds the cashback from then on. The cashback formula is the same — only who funds it changes. The merchant dashboard shows how many customers are in their Aura-funded window and which ones roll off in the next 30 days.

### S4 — "Why did Aura-funded cashback stop for a customer before three months?"
> Two limits can pause Aura's Promo funding inside a customer's three-month window: the merchant's Aura budget (EGP 50,000 per calendar month across all its customers) and Aura's aggregate monthly Promo budget (Guardrail D). A pause lasts for the rest of that calendar month and does not extend the three-month window. During a pause, the merchant can enable cover mode to fund cashback itself; any merchant match already opted into continues. Next month, Aura funding resumes for customers still inside their window.

### S5 — "The gift was declined / timed out — where are my Points?"
> When a gift is declined or isn't accepted within 72 hours, the escrow returns the exact Points you sent, in the same internal classes, with no commission charged. For a donation, if the recipient declines within 7 days, the conversion is fully reversed and your Points are restored. Please check your PP balance; if the return isn't visible after the escrow/decline window has closed, share the gift or donation reference and we'll investigate.

### S6 — "Why did I receive less than the gift amount?"
> Aura's conversion is one-way: when a gift or donation finalizes, the sender's Points are converted to your Payout Balance in EGP after Aura's all-in conversion commission of 50% (typically around 50%). There is no separate social platform fee or Aura withdrawal fee. Payout Balance withdrawals at Stage 2 may also carry actual third-party processor or bank fees, disclosed before you confirm.

### S7 — "I want a refund for Purchased PP" (Stage 2)
> For purchases made through the Apple App Store or Google Play, refunds are handled by Apple or Google under their policies — Aura can't process them directly. For web purchases, contact Aura support; refunds are only available for unspent balance and are returned to your original payment method, less any non-refundable payment or FX fees. Points already spent, gifted, or converted are generally non-refundable except where local law requires otherwise. If you dispute a charge with your bank instead, your balances may be frozen, a negative balance may be recorded, and the account may be suspended.

### S8 — "I'm deleting my account — what happens to my Points and Payout Balance?"
> Deleting your account starts a 30-day grace period during which you can cancel the deletion. At the end of that period, any remaining Platform Points — Promo, merchant-funded, or purchased — are forfeited without refund, except where mandatory law requires otherwise. If you have a Payout Balance and withdrawal is live at that time, you may withdraw matured amounts during the grace period if your account isn't frozen. After deletion, any unpaid Payout Balance is handled under our licensed partner's rules and applicable law. If your account is banned or terminated for a violation, remaining Points are forfeited and Payout Balance is frozen pending review.

### S9 — "My cashback was lower than I expected / my monthly limit was reached"
> Cashback is based on the card-paid part of an eligible purchase at a business merchant (purchases paid with Points don't earn cashback on the Points-paid portion) and is capped per transaction by the tiered eligible-amount limits. There is no user-facing monthly cashback cap, but a per-user anti-fraud ceiling of EGP 250,000 per month and EGP 1,000,000 per year applies; if reached, the monthly limit has been reached and cashback resumes next month. Any cashback above the limit is simply not generated on that transaction — it doesn't reduce Points you already have. Also check whether your Aura-funded three-month window with that merchant has ended or whether the merchant had a cashback pause for the current month.

### S10 — "Why is the in-app price higher than the website?"
> Apple and Google charge Aura a commission on in-app purchases, often up to 30%. To deliver the same number of Points, the in-app price reflects that commission, while the website avoids it. For example, a 100-Point package with a EGP 100 web price is about EGP 142.86 before tax at a 30% store commission, or about EGP 117.65 at 15%. The exact price shown in the app is rounded to the store's available price tier and includes applicable taxes at checkout. Aura doesn't set Apple's or Google's commission.

### S11 — "My Points balance is negative / my cashback was reversed"
> When a purchase is refunded or charged back, the cashback from that purchase is reversed against the same original Points lot. If those Points were already spent or converted, the reversal creates a negative Points balance that will be offset against future cashback, and where Points were converted and paid out, the recipient's Payout Balance is reversed or recovered under our partner's rules. This is not a general penalty; it corrects the original credit. If you believe this is wrong, share the transaction and refund reference and we'll review.

### S12 — "I'm an individual seller — do I get a Promo Window / cashback?"
> Individually listed items don't have a Promo Window or cashback — not during launch and not later. They pay a reduced Platform One Fee (70% of the category rate). If you register as a business, the business rate applies only to future transactions; past individual transactions aren't recalculated and don't earn cashback.

### S13 — "A friend invited me — do they get commission?"
> Aura no longer operates a paid referral program. Invite links or codes may be used only for non-financial attribution analytics and don't create any commission, match, bonus, or reward for you or your friend. Any legacy program questions are handled under the transition terms and reviewed by our legal team.

### S14 — "When will withdrawal / Purchased PP / the virtual card be available?"
> Those features are planned for a later stage and are not available at MVP. I can't give you a launch date, but I can explain how they will work once enabled, including the identity verification, holding periods, fees, and age requirements.

### S15 — "My Promo Points are about to expire"
> Promo Points expire after 24 consecutive months of account inactivity, and we notify you at least 30 days before expiry. Signing in or completing eligible account activity (spending Points, sending a gift or donation, or completing a purchase) resets the inactivity clock. Merchant-funded Points and purchased Points don't expire on a time basis while your account is open and in good standing.

### S16 — "I hit my free limit — why do I have to pay/subscribe now?"
> Each feature includes a free allowance (for example, creating games is free twice a day, hosting group events twice a month). Once you reach a feature's limit, you can either subscribe to Aura for expanded access across features, or pay a one-time fee for that single use — there's no charge unless you choose one of those options. Joining games and events stays free; the limit only counts what you create or host. A fee is only taken when the action actually goes through — if it fails on our side, it's refunded automatically.

### S17 — "Can I run a sponsored game / bet Points or money on a game?"
> No — sponsored games can only be run by a business, an organization, or Aura itself, with prizes funded by the sponsor; players always join for free. Regular games you create can't carry money or Points stakes, and player-versus-player wagering isn't available. If someone offers you a paid-entry or prize game outside the badged Sponsored format, please report it to us.

### S18 — "I joined a game after reaching my limit — was I charged?"
> No. Limits count games you *create*, never games you join. Joining and playing regular or sponsored games is always free. Only creating beyond your daily free creations needs a subscription or the single-game fee.

### S19 — "Someone was abusive on game voice / was following me in Hide-and-Seek"
> You can mute, block, or leave any game instantly from the game screen — leaving also stops your location sharing for that game immediately. Please also submit an in-app report with the game reference so our safety team can review the session; Hide-and-Seek visibility applies only inside that game and only after both players opted in.

### S20 — "Date: who sees my location, and can I stop it?"
> Date is for verified 18+ users only. A trusted person you choose must accept the supervision invite in the app, and they can see your live location only while the meetup is running — no one else, and not before or after. You can stop sharing at any time from the meetup screen, which ends the sharing immediately. If your trusted contact declines, the meetup won't be confirmed and any per-use fee is refunded.

### S21 — "I'm selling my phone — what fee/cashback applies?"
> Selling your own item is an individual-seller listing: listing is free, and if it sells through Aura the reduced individual Platform One Fee applies, with no cashback or Promo Window on that sale — that's the standard rule for non-business sellers. If you also run a registered business, business listings follow the normal business rules instead.

### S22 — "I posted a task — when is the worker paid / what happens in a dispute?"
> Your bid is held securely in escrow when a worker accepts — it isn't taken as a fee. Once you confirm the work is done (or the release rule applies), the worker is paid the bid minus Aura's disclosed commission on that task. If there's a problem, open a dispute before confirming completion and the escrow stays frozen while our team reviews; if the task is cancelled before acceptance, the escrow returns to you in full.

### S23 — "We're a business posting a job — when are we charged?"
> Posting and receiving applications are free. The fixed per-hire fee you confirmed in the console is charged once, when you confirm a successful hire for an applicant who accepted your offer. Applicants are never charged anything, at any stage.

---

## 17. Escalation and Disposition Guide

| Trigger / signal | Route to | Tier 1 action before escalation | Key evidence to attach |
|---|---|---|---|
| User claims cashback was "voided" or references a cap | CX Ops / documentation | Explain no cap forfeiture; check whether excess was not generated or clawback occurred | Transaction ID, PP ledger entries, risk-ceiling/CEM snapshot |
| Request to extend a Promo Window or restart after device/account change | Tier 2 CX → Merchant Success/Risk | Explain window is fixed per verified pair; cannot be extended or reset | Pair IDs, promo_start_at/promo_end_at, identity verification notes |
| Merchant disputes Aura budget pause or wants more than EGP 50,000/month Aura budget | Merchant Success → Finance Ops | Explain EGP 50,000/month cap and Guardrail D; cover mode option | Merchant ID, monthly Aura-funded Promo base total, budget ledger |
| Merchant says they never enabled cashback but was charged | Merchant Success → Finance Ops | Check configuration version/effective timestamp and transaction snapshot | Config version, effective timestamp, transaction snapshot, statement line |
| Recipient says Payout Balance is wrong / missing | CX → Finance Ops/Payout partner liaison | Reconcile conversion: gross, 50% commission, net credit, origin split | Gift/donation ref, conversion ledger entries, Payout Balance ledger, partner ref |
| Donation declined but PP not restored | Tier 2 CX → Finance Ops | Verify within 7-day window, reversal entries, original lots | Donation ref, `PAYOUT_DONATION_DECLINED_REVERSAL`, PP restoration entries |
| Gift escrow timeout / chat gift not returned after 72h | Tier 2 CX → Finance Ops | Check escrow state, exact-lot restoration | Gift ref, escrow ledger entries, timestamps |
| Withdrawal fails / destination mismatch / name mismatch | Payout Ops → Compliance | Do not promise manual payout; check partner reason code and KYC destination rules | Withdrawal ref, partner status, KYC tier, destination verification |
| Suspected self-gifting, gift ring, collusive conversion, synthetic identity | Trust & Safety / MLRO | Do not tip off or accuse; preserve records; restrict if urgent | Account graph, device/payment/payout links, velocity flags |
| Chargeback after spend/gift/conversion/payout | Risk & Chargeback team | Explain reversal/negative balance/recovery; route evidence | Chargeback ref, underlying txn, PP/Payout entries, payout status |
| KYC/EDD request or sanctions hit | Compliance / MLRO | Collect documents through secure channel; no account specifics | Alert ref, screening result, customer response |
| User asks for tax advice or tax document treatment of gifts/PP/conversions | Compliance/Legal | Provide only approved receipts; do not advise | Request details, jurisdiction |
| Store refund request for App Store/Google Play | Tier 1 guidance to store | Direct user to Apple/Google; do not promise Aura refund | Store purchase receipt, store reference |
| Web Purchased PP refund request | CX → Finance Ops | Check unspent balance, original payment method, statutory window | Purchase ref, PP balance/spend history, payment ref |
| Account deletion / ban with Payout Balance | Trust & Safety + Finance Ops + Legal | Apply 30-day grace rules; freeze/handle Payout per policy | Closure/ban record, Payout Balance lots, holds, partner status |
| Legal request (law enforcement, regulator, subpoena) | Legal/Compliance only | Do not respond with data; route immediately | Request document, jurisdiction, deadline |
| Vulnerability/abuse pattern in gifting or promotions | Trust & Safety + Product | Document pattern; preserve evidence | Screenshots, account IDs, timestamps |
| Merchant requests a POF/guardrail waiver or special window | Merchant Success → Legal/Finance | Cannot promise; written amendment required | Request, merchant ID, proposed terms |

**Disposition principles:** correct the record when policy was misstated; never fabricate ledger entries or improvise adjustments; every financial adjustment must be an auditable append-only reversing entry referencing the original event, owned by Finance Ops.

---

## 18. Old Gap Resolution Disposition and Rule Register

### 18.1 Disposition of v1 gap resolutions (G1–G13)

| Old gap | v1 resolution | v2 disposition |
|---|---|---|
| G1 Active Merchant Month undefined | Defined Active Merchant Month / clock | **Retired.** Superseded by per-user–merchant Promo Window (Phase 3 §4.2; this FAQ §4) |
| G2 Referral link validity & attribution timing | Referral link 30 days; attribution at first qualifying purchase | **Retired.** Monetary referral removed; non-financial attribution only (Phase 3 §6) |
| G3 Cashback monthly cap enforcement timing | EGP 20,000 cap, transaction-date basis | **Retired.** 20K cap retired; tiered CEM caps per transaction and risk-ceiling truncation (Phase 3 §§2.1, 22) |
| G4 Streak rules contradictory | Defined but not active for MVP | **Not part of current economic model.** Streak mechanics are not in Phase 3; any future streak requires Phase 3/Phase 5 amendment and validation |
| G5 Account closure cashback terms | 30-day grace; forfeiture after | **Retained and expanded** per Phase 3 §14.6 (all PP classes; ban/termination; Payout Balance handling) — FAQ §10 |
| G6 Default merchant match 100% / 50% | Changed to 50% of RC | **Superseded.** MUCM options 0% (default) / 50% / 75% / 100% of base UCB; merchant-funded Funded PP (Phase 3 §5) |
| G7 Merchant match change timing | Prospective only, snapshot version | **Retained in principle** and applied to all cashback/MUCM configuration with effective timestamps (Phase 3 §5.2) |
| G8 Business-side cost visibility | Profitability dashboard required | **Retained** as merchant cost/statement transparency (Phase 3 §7.2–7.3, §19.3) with updated cost components (no referral match; PP reserve deposit; merchant cashback) |
| G9 Validation "meaningful action" conflation | Split into engagement vs commercial actions | **Retained.** Engagement actions tracked separately; only commercial actions count toward discovery-to-transaction funnel |
| G10 North Star "value-creating" undefined | VAL-011 definition | **Retained and updated** (see §18.2) |
| G11 Merchant incremental value gate not hard | VAL-012 hard gate | **Retained and updated** to remove referral match, include merchant-funded cashback and other direct Aura costs (see §18.2) |
| G12 Merchant risk state visibility | RSKT-021 states visible | **Retained** (CLEAR/MONITOR/REVIEW/HELD/BLOCKED) |
| G13 Merchant financial health visibility | FIN-025 dashboard | **Retained** (outstanding settlements, pending refunds, chargebacks, disputes, net position) |

### 18.2 Rule register (old IDs and replacement status)

| Rule ID | Status | Current rule / replacement |
|---|---|---|
| REF-021 | **Retired** | Referral link validity has no monetary effect; no referral liability exists |
| REF-022 | **Retired** | No referral attribution event creates monetary rights; non-financial marketing attribution is analytics-only |
| REF-023 | **Retired** | No referral persistence/window; no re-attribution monetary rules |
| REF-024 | **Superseded** | Phase 3 §5.1: MUCM options 0% (default), 50%, 75%, 100% of base UCB; merchant-funded Funded PP; business-only |
| REF-025 | **Retired** (referral); replaced by Phase 3 §5.2 | All cashback/MUCM config changes are versioned with effective timestamps, prospective only, transaction-time snapshot; optional monthly merchant cashback budget cap pauses future generation |
| FIN-023 | **Retired** | 20K cap retired. Current: tiered CEM caps and per-user risk ceiling (EGP 250,000/month, EGP 1,000,000/year); truncation = excess not generated; same-calendar-month reversal restores headroom; no cap forfeiture (Phase 3 §§2.1, 21, 22) |
| FIN-024 | **Redefined** | Account closure/forfeiture: 30-day grace for voluntary deletion; effective deletion forfeits all remaining PP without refund except where mandatory law requires otherwise; ban/termination forfeits remaining PP; Payout Balance frozen and handled under licensed partner rules/law, forfeiture only where legally permitted (Phase 3 §14.6; FAQ §10) |
| FIN-025 | **Retained** | Merchant financial health dashboard: outstanding settlements, pending refunds, chargebacks, disputes, net position, plus merchant-funded cashback and PP reserve deposit items in the statement (Phase 3 §19.3; FAQ §5.5) |
| RSKT-021 | **Retained** | Merchant risk-state visibility (CLEAR/MONITOR/REVIEW/HELD/BLOCKED) and required actions |
| VAL-011 | **Retained (updated)** | Value-creating transaction for the North Star Metric: MNS ≥ EGP 150 AND `PTC_Final ≥ category_floor_rate × MNS` (floor scaled ×0.70 for individual items) AND COMPLETED AND not refunded/charged back/fraud-flagged |
| VAL-012 | **Retained (updated)** | Merchant Incremental Value Gate (hard gate): for the majority of sufficiently active pilot merchants, `Merchant Incremental Gross Profit > Merchant Aura Economic Cost`, where cost = POF + VAT on POF + Gateway Fee + merchant-funded cashback (MUCM + post-window/cover-mode base) + Promotion Spend + Subscription + other directly attributable Aura costs. Referral match is removed |

> IDs not listed here remain owned by Phase 5 / Phase 5.1 rule families and are aligned in the Phase 5/5.1 propagation pass. Where an old company document cites a retired rule, this register controls.

---

## 19. Source Map (Phase 3 Authority)

| Topic | Phase 3 authority |
|---|---|
| Base formula, CEM, CFEM, UCB, MUCM, risk ceiling, guardrails, budgets | §§2.1–2.4, §8, Appendix A |
| PP unit, classes, spending order, Virtual Items Policy, Payout Balance | §§2.5–2.8 |
| POF ladder, rate determination, individual sellers | §§3.1–3.4 |
| Promo Window, funding lifecycle, cover mode, budget pauses, transition visibility | §4.2, §4.3, §4.4 |
| MUCM and configuration governance | §5.1, §5.2 |
| Referral removal | §6 |
| Merchant economics, transparency, cost disclosure, statements | §7, §19.3 |
| Subscriptions, ads, AI, enterprise | §§9–12, §16 |
| Decision #214 expansion: Core Monetization, Play, Group Events, Date, C2C, Hire | §16.7 (economics); behavior in Phase 8 §§8.10–8.16; technical rules Phase 5.1 §14A |
| Delivery and tips | §13 |
| Gifting, donations, conversion, Payout Balance withdrawal, Purchased PP, expiry/forfeiture, anti-abuse | §§14.1–14.7 |
| Revenue architecture, virtual card POS | §§16–17 |
| VAT/ETA, regulatory items | §18 |
| Payments, settlement, state machines | §19 |
| Ledgers (incl. Payout Balance Ledger, Promo Window state) | §20, Appendix B |
| Refunds, reversals, chargebacks, clawback | §21 |
| Anti-fraud economics and risk ceiling | §22 |
| Consolidated eligibility | §23 |
| Invariants | §25 |
| Consolidated numbers, worked examples, commercial summary | Appendices A, C, D |

---

## 20. Reality Expansion — Random, Play, Group Events, Date, Sell/Buy, Hire (Decision #214)

Authority: Phase 3 §16.7 (economics), Phase 5 §16A + Phase 5.1 §14A (rules), Phase 8 §§8.10–8.16 (product behavior). CX must not promise launch dates for gated items (Play wagering, Date) — see §15.

**Q20.1 How do free limits work?**
Each feature has its own free allowance counted on Aura's server (Africa/Cairo calendar): creating map games 2/day, hosting group events 2/month, initiating Date meetups 2/month (18+ only). Past a limit: subscribe for expanded access across features, or pay the one-time fee for that single use. Joining games/events is always free. Sponsored-game entry is always free and never counts.

**Q20.2 What does the subscription actually unlock?**
More usage of features — nothing else. It does not change prices, cashback, Promo Windows, or Points; it does not count as following anyone or unlock anyone's gated content profile by itself (Phase 3 §14.1.4). It ends at the end of the paid period if cancelled.

**Q20.3 Can I make a sponsored game, or put up money/Points as a prize?**
No. Sponsored games are run only by businesses, organizations, clubs/venues, or Aura, with the sponsor funding the prizes (e.g. a padel tournament whose winner gets two free games, a club medal). Regular user-created games have no stakes and no player-funded prizes, and wagering between players is not available.

**Q20.4 How do live location and voice work in games?**
Only inside a live game, only for players who opted in: racers see each other; in Hide-and-Seek the hunter sees the prey and the prey does not see the hunter. Leaving a game stops your sharing immediately, and game locations are discarded when the game ends. Mute/block/report are always available in-session.

**Q20.5 Group events: what's capped?**
Hosting: 2/month free, then subscription or a per-event fee. Joining is always free. Your general presence rules still apply — hosting never turns on background tracking.

**Q20.6 Date: age, trusted contact, and who sees my location?**
18+ verified accounts only. You pick a trusted person (family, sibling, friend — anyone you trust); they must accept in the app for that specific meetup. Only they (and you) can see your live location, only while the meetup runs. You can stop sharing instantly. If they decline or don't respond, the meetup isn't confirmed and any fee is refunded.

**Q20.7 Why didn't Date appear in Random?**
By design: Date is explicit-intent only and is excluded from Random, stories, and presence discovery.

**Q20.8 Selling my own stuff: fees and cashback?**
Listing is free. Sales through Aura use the individual-seller fee (70% of the category rate) with no cashback or Promo Window — the same rule as other individually listed items. Business sellers use business terms instead.

**Q20.9 Hiring: bids, escrow, and business fees?**
*Person tasks:* your EGP bid is escrowed when a worker accepts; on confirmed completion the worker is paid minus Aura's disclosed task commission; disputes freeze the escrow. *Business jobs:* posting/applying are free; the business pays its console-configured fixed fee once per successful hire. Applicants never pay.

**Q20.10 Why can't I use multiple accounts for more free creations/events?**
Free allowances are per person, not per account. Splitting activity across duplicate accounts to multiply allowances is treated as abuse and can lead to restrictions after review.

---

## 21. Maintenance and Governance

- **Single source of truth:** Phase 3 economics. This FAQ must not contain an economic rule, rate, threshold, or hold that is absent from Phase 3. Any new exception requires a Phase 3 amendment first.
- **Change triggers:** Phase 3 rate/threshold change, Stage 2 activation of a gated feature (withdrawal, Purchased PP, POS), legal opinion outcomes, partner/app-store rule changes, new regulator guidance, or product-surface changes that alter what users see.
- **Review cadence:** review this FAQ at each stage gate and after any Phase 3 amendment. CX macros and help-center articles must cite this document's version.
- **Feedback loop:** CX may not change policy, but recurring questions or unclear policy should be logged as documentation/policy issues for Finance/Legal/Product review.
- **Precedence reminder:** in any conflict, Phase 3 prevails; legal/regulatory requirements override Phase 3 where mandatory.

---

**End of Phase 5.2 — Business CX Operations FAQ (Version 2.0)**
