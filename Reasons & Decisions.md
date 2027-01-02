# Reasons & Decisions

**Purpose:** This document logs the strategic rationale, business justifications, and definitive choices made for every phase of Aura's specification. It is cumulative across all phases.

---

## Supersession & Update Notice — Unified v2 (PP-Integrated, Virtual Items Policy Edition, December 19, 2026)

The authoritative economics are in **Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition)**. Downstream v2 documents (Phase 3.3, Phase 4, Phase 4.1, Phase 5, Phase 5.1, Phase 5.2, Phase 6, Phase 6.1) implement that edition. Earlier decisions below are preserved as history; where they conflict with Phase 3 v2 they are **superseded, updated, or retired** as noted inline and in the table below. New alignment decisions are logged as **#197–#212** at the end of this file. (Phase 6.1 carries companion UX decisions #191–#196; legacy duplicate numbering #071–#087 across the Phase 3 and Phase 3.1 sections and non-sequential #089/#092–#099 in the Phase 3.1 section are retained for traceability.)

| Legacy decision | Disposition | Current rule (see §v2 decisions) |
|---|---|---|
| #010, #048, #058 merchant referral match default | **Updated** | Renamed MUCM; default 0%, options 0/50/75/100% (#201) |
| #011, #047, #059 referrer tier architecture | **Retired** | No monetary referral program or referrer tiers (#208) |
| #014 cashback withdrawal | **Updated** | No direct PP withdrawal; Payout Balance Stage 2 only (#203) |
| #020 referral architecture | **Retired** | Non-financial attribution only (#208) |
| #012, #049, #060 inactivity expiry | **Updated** | 24-month inactivity expiry applies to Promo PP only (#199) |
| #066 volume tiers / 9.5% welcome rate | **Superseded** | Category POF ladder; no welcome rate (#086/#087, #207) |
| #071 EGP 20,000 monthly cap | **Superseded** | No user-facing cap; risk ceiling EGP 250K/month, EGP 1M/year (#200) |
| #072 cashback withdrawal prohibited | **Updated** | Payout Balance separate; Stage 2 licensed withdrawal; MVP accrual conditional (#203) |
| #074 referrer subscriptions | **Retired** | Removed (#208) |
| #080 referral/crew bonus safety | **Retired** | No referral/RC/PMS/bonus architecture (#208) |
| #098, #099 5% social fee / chat gift money flow | **Superseded / Updated** | 50% all-in conversion commission; recipient Payout Balance (EGP), not PP (#202/#203) |
| #096 chat gift & donation surfaces | **Updated** | Gifts/donations conditional at MVP on legal accrual; withdrawal Stage 2 (#202/#203) |

---

## Phase 1 — Product Strategy & Technical Definition

### Decision #001 — Product Positioning

**Decision:** Position Aura as an **Entertainment-First, Map-Driven Social Platform** rather than a commerce-only directory, social clone, or offers application in isolation.

**Rationale:** Aura's core value is connecting people's daily stories on a live map to nearby audiences seeking entertainment, with commerce as a guided, opt-in layer. Individual features — people circles, Stories-style posts, commerce pay-through, rewards, advertising, AI — reinforce this broader positioning. Narrow positioning as "local commerce only" would misrepresent the product and limit the entertainment-first product vision.

---

### Decision #002 — Public-Facing Tagline

**Decision:** Public-facing positioning line is:

> **Entertain first. Discover nearby lives. Link to commerce when you choose.**

**Rationale:** The raw version ("turns nearby business activity into discoverable, actionable, measurable commerce") was accurate but abstract. The revised line clearly communicates the entertainment-first philosophy, the map-based discovery of people's stories, and the opt-in bridge to commerce.

---

### Decision #003 — Core Loop

**Decision:** Core user experience is:

```
ENTERTAIN → DISCOVER → LINK → TRANSACT → REWARD → RETURN
```

**Rationale:** This sequence connects Aura's entertainment-first proposition (people's 24h-active Stories on the map) to measurable commercial value when the user chooses to link to a business. The loop creates a repeatable engagement pattern: entertain first, discover people and places, optionally link to commerce, transact, receive rewards, and return for more.

---

### Decision #004 — MVP Focus

**Decision:** The MVP proves the core entertainment-to-discovery-to-transaction loop before advanced product expansion.

**Rationale:** AI, advanced advertising, missions, scoring, and enterprise capabilities can only create complexity before the core loop (Entertain → Discover → Link → Transact) is proven. The MVP must validate that people can entertain themselves on the map, discover nearby content, and opt-in to commerce at their own pace.

---

### Decision #005 — Marketplace Strategy

**Decision:** Use a **density-before-geography** strategy. Begin in a high-density Cairo pilot district.

**Rationale:** Local marketplace density is more important initially than broad geographic coverage. An empty map destroys the discovery proposition.

---

### Decision #006 — Multi-Layer Commercial Model

**Decision:** Aura is designed around multiple revenue layers rather than relying permanently on transaction fees alone.

**Rationale:** POF provides the transaction backbone; subscriptions, advertising, AI, and enterprise create recurring and diversified revenue.

---

### Decision #007 — Economics Phase Separation

**Decision:** Move all exact financial formulas (cashback percentages, referral tiers, thresholds, merchant match values, subsidy formulas) out of Phase 1 and into Phase 3 / Phase 3.1.

**Rationale:** The raw Phase 1 simultaneously claimed that economics belong to Phase 3 and locked precise financial values. This created a contradiction and weakened the document's professionalism. Phase 1 now defines product-level principles only.

---

### Decision #008 — UCB Removal

**Decision:** Remove all references to "UCB" from Phase 1.

**Rationale:** UCB was used in the raw referral model but never defined. This made the referral model non-executable as written. Phase 3 will define the referral commission base explicitly.

---

### Decision #009 — Economic Guardrail

**Decision:** Total platform-funded incentives per transaction are capped at **50% of POF**.

**Rationale:** The raw model included cashback at 45% of POF plus referral subsidies and bonuses, which could exceed 50% of POF in aggregate and silently turn a healthy transaction economically negative. The 50% cap is a hard guardrail.

---

### Decision #010 — Merchant Referral Match Default

**Status (v2):** **Updated — renamed Merchant User-Cashback Match (MUCM).** Default 0%; options 0/50/75/100% of base UCB; merchant-funded Funded PP. See Decision #201.

**Decision:** MVP default merchant referral match is **0%**. Merchants may optionally enable 50%, 75%, or 100% match.

**Rationale:** The raw default of 100% merchant match created unexpected merchant liability and could discourage merchant onboarding. Optional matching keeps MVP merchant-friendly and commercially safer.

---

### Decision #011 — Referral Tier Complexity

**Status (v2):** **Retired.** No referrer tier architecture exists. See Decision #208.

**Decision:** MVP uses a **single global referrer tier**. Merchant-specific tiering is deferred to Phase 5.1.

**Rationale:** Per-merchant tier calculation added unnecessary complexity for MVP users and engineering. A single global tier is sufficient for MVP validation.

---

### Decision #012 — Cashback Expiry

**Status (v2):** **Updated.** The 24-consecutive-month inactivity expiry applies to **Promo PP only**; Funded PP and Purchased PP have no time-based expiry while the account is open and in good standing. Deletion/ban/termination forfeits remaining PP without refund except where mandatory law requires otherwise. See Decision #199.

**Decision:** Cashback does not expire during active use. If an account is inactive for **24 consecutive months**, credits may expire with prior notice, subject to legal requirements.

**Rationale:** The raw "does not expire while account active" created indefinite liability. The revised rule protects the platform while remaining user-fair.

---

### Decision #013 — Cashback Visibility

**Decision:** Users see cashback as an **EGP amount**, not Aura's internal calculation percentage. Merchants receive the full financial breakdown.

**Rationale:** Showing percentages to users invites comparison and confusion. Showing EGP amounts is cleaner and matches consumer expectations.

---

### Decision #014 — Cashback Withdrawal

**Status (v2):** **Updated.** PP is never directly withdrawable. A finalized gift/donation may convert PP to a separate recipient Payout Balance (EGP), withdrawable only at Stage 2 through a licensed partner; MVP accrual is conditional on legal confirmation. See Decision #203.

**Decision:** MVP reward balances are **in-app credits only**. No cash withdrawal in MVP.

**Rationale:** Cash withdrawal introduces regulatory, financial, and fraud complexity that is out of scope for MVP.

---

### Decision #015 — Technical Architecture

**Decision:** Use a **modular monolith** with clear domain boundaries.

**Rationale:** A single transactional source of truth is important for commerce, rewards, subscriptions, and financial ledgers.

---

### Decision #016 — Initial Technology Direction

**Decision:** Use Flutter + Dart, Supabase/PostgreSQL/PostGIS, MapLibre, and a payment-provider integration initially targeting Paymob.

**Rationale:** This gives the MVP a mobile-first, geospatial, transactional architecture with integrated authentication and database security while keeping payment-provider coupling replaceable.

---

### Decision #017 — Async Financial Processing

**Decision:** Supabase Edge Functions are complemented by a **background job queue** for async reconciliation, webhook retries, and settlement processing.

**Rationale:** Edge Functions alone are not ideal for long-running financial reconciliation. A background job queue ensures reliability and retry-ability.

---

### Decision #018 — Payment Clearing Sub-Ledger

**Decision:** Add a **Payment Clearing sub-ledger** inside the Platform Ledger.

**Rationale:** The raw five-ledger model lacked a dedicated clearing account for provider settlement, chargebacks, and reconciliation. Without it, the ledger model was incomplete.

---

### Decision #019 — Compliance & Privacy Domain

**Decision:** Add **Compliance & Privacy** as a first-class domain boundary.

**Rationale:** The raw domain model lacked any dedicated surface for consent management, data subject requests, or PDPL compliance. This is a regulatory requirement in Egypt.

---

### Decision #020 — Referral Architecture

**Status (v2):** **Retired.** Monetary referral architecture removed permanently; optional non-financial attribution only. See Decision #208.

**Decision:** Referral rewards use a platform-defined commission base with a first-N-purchases / time-limited reward window. Exact percentages and thresholds are defined in Phase 3.

**Rationale:** The raw model defined precise percentages (5%/10%/15%) and windows (first 3 purchases / 90 days) in Phase 1, contradicting the document's own phase separation. The system rewards acquisition and early repeat behavior without creating unlimited lifetime referral liability.

---

### Decision #021 — Gateway Fee Policy

**Decision:** Gateway fees are passed through at actual provider cost.

**Rationale:** Aura's revenue comes from the platform's commercial model rather than payment-provider markup.

---

### Decision #022 — Mobile Platform

**Decision:** Flutter + Dart is the initial mobile implementation direction.

**Rationale:** Aura is fundamentally a mobile-first location product requiring map interaction, notifications, payments, and cross-platform support.

---

### Decision #023 — Map Technology

**Decision:** Use MapLibre as the initial map-rendering direction.

**Rationale:** MapLibre provides strong native map capabilities while reducing dependence on a single proprietary map-rendering platform.

---

### Decision #024 — Currency

**Decision:** EGP only for MVP.

**Rationale:** The initial market is Egypt. A single currency substantially simplifies transaction, accounting, pricing, and reporting.

---

### Decision #025 — Provider-Based Settlement

**Decision:** Merchant settlement follows the payment provider's actual settlement framework, with T+2 as the platform's target where supported.

**Rationale:** Settlement is a payment-infrastructure concern and must not be treated as an unrestricted Aura-controlled process.

---

### Decision #026 — Initial Market

**Decision:** Begin in Cairo, Egypt, using a high-density pilot district.

**Rationale:** The initial marketplace requires sufficient local supply and demand to make the discovery proposition meaningful.

---

### Decision #027 — Validation Strategy

**Decision:** Aura will validate the marketplace progressively before scaling.

**Rationale:** Validation reduces the risk of building a technically complete but commercially weak platform. Detailed methodology belongs to Phase 4.

---

### Decision #028 — MVP Boundary

**Decision:** The MVP proves the core entertainment-to-discovery-to-transaction loop: users entertain themselves with people's 24h-active Stories on the map, discover nearby content via people circles and map zoom, optionally link to a business for a pay-through transaction, receive rewards, and create measurable value. It excludes advanced AI, advanced advertising, missions, enterprise, virtual card POS, and other secondary systems.

**Rationale:** The MVP must validate the entertaining-first experience — that users engage with people's stories on the map, use map zoom for discovery, and opt-in to commerce when they choose. Proving this loop before adding complexity ensures the platform's distinguishing feature (entertainment-first) is validated early.

---

### Decision #029 — Documentation Structure

**Decision:** Phase 1.md is a public-facing document. Reasons & Decisions.md tracks internal rationale.

**Rationale:** The raw Phase 1 mixed internal meta-commentary, "Next Phase" status, and a full internal decision log into the same file. Separating public content from internal rationale improves professionalism and clarity.

---

**End of Reasons & Decisions — Phase 1**

---

## Phase 2 — Problem Validation & Market Evidence

### Decision #030 — Scope Separation of Phase 2 from Phase 2.1

**Decision:** Phase 2 contains only problem validation, market evidence, hypotheses, and the validation framework. Product specification, feature definition, and solution design belong to Phase 2.1.

**Rationale:** The raw Phase 2 conflated problem validation with product specification, and ended with "End of Phase 2.1." Phase 1's dependency map defines these as separate documents. Keeping them separate improves document clarity and lets each phase be reviewed on its own terms.

---

### Decision #031 — Removal of Financial Values from Phase 2

**Status (v2):** **Historical; current rule expanded.** Financial rates and rules are defined in Phase 3 v2. The monetary referral architecture is retired; merchant-funded cashback/MUCM and per-pair Promo Windows are the current commercial hypotheses. See Decision #208.

**Decision:** All specific financial percentages, thresholds, and monetary caps (cashback rate, referral commission rate, business contribution rate, cashback cap) are removed from Phase 2. They are defined exclusively in Phase 3 and Phase 3.1.

**Rationale:** The raw Phase 2 cited "3.25% business contribution," "1.5% referral commission," "6.5% cashback," and "EGP 100 cap." These values were never locked in revised Phase 1 and belong to the financial specification. Keeping them in Phase 2 reintroduced the phase-separation error corrected in Phase 1.

---

### Decision #032 — Tier 1A vs Tier 1B Evidence Reclassification

**Decision:** U.S.-sourced research (SOCi, BrightLocal, Baymard) is classified as **Tier 1B — Analogical Verified Evidence**, not Tier 1A.

**Rationale:** Aura's launch market is Cairo, Egypt. U.S. data validates structural consumer behavior but does not establish Egyptian market facts. Presenting it as direct evidence would be misleading to stakeholders, investors, and regulators.

---

### Decision #033 — Egypt-First Evidence Standard

**Decision:** All local market claims require Tier 1A sources: CAPMAS, MSMEDA, CBE, MCIT, ETA, PDPL, ECA, or Paymob public documentation.

**Rationale:** Establishes intellectual credibility with industry specialists, investors, and regulators. Anchors the product in verifiable local data rather than imported assumptions.

---

### Decision #034 — Hypothesis Expansion to H1–H10

**Status (v2):** **Updated / replaced.** Legacy H8 (optional business-funded referral) and H10 (single global referrer tier) are retired in Phase 2 v2 and replaced with merchant cashback/MUCM, PP spend, and gift-conversion hypotheses; H11 (Payout Balance) is added. The authoritative validation register is **Phase 4 v2 H1–H11** with no referral hypothesis. See Decision #210.

**Decision:** Expand from 6 hypotheses to **10 (H1–H10)**, covering both behavioral assumptions (H1–H6) and commercial model assumptions (H7–H10). H10 is new and tests merchant preference for a single global referrer tier.

**Rationale:** The commercial model — platform-governed cashback, optional referral, pass-through gateway fees, global referrer tiers — is a core pillar of Phase 1 and must be validated alongside behavioral assumptions.

---

### Decision #035 — Validation and Invalidation Thresholds Required

**Decision:** Every hypothesis carries an explicit numeric **validation threshold** and **invalidation threshold**.

**Rationale:** Prevents retroactive justification of results. Forces the team to define success before running experiments. Enables decisive go / pivot / stop decisions.

---

### Decision #036 — Competitive Landscape Expanded

**Decision:** The competitive landscape matrix is expanded to include Egyptian telecom / bank super-apps (Vodafone Cash, Etisalat Cash), hyperlocal delivery players (Breadfast, Rabbit), and merchant SaaS providers (Foodics, Ordable).

**Rationale:** Aura competes in an existing Egyptian market. Failing to position against local super-apps, vertical delivery players, and merchant back-office tools would be commercially negligent. The expansion makes the analysis credible to Egyptian stakeholders.

---

### Decision #037 — Market Sizing Numeric and Tier-Labeled

**Decision:** Phase 2 includes a numeric TAM / SAM / SOM model with explicit tier labels. Figures are drawn from CAPMAS / MSMEDA where available (Tier 1A), and derived ranges are labeled Tier 3.

**Rationale:** Investors, partners, and stakeholders require a defensible view of market size. Labeling estimates by tier prevents over-claiming. The raw Phase 2 described the TAM / SAM / SOM structure but provided no numbers, which was incomplete for a public-facing market evidence document.

---

### Decision #038 — Regulatory Constraints Locked

**Decision:** VAT, CBE, PDPL 2020, and ECA rules are documented as **constraints**, not hypotheses.

**Rationale:** Regulatory compliance is non-negotiable. The financial engine, data model, and user consent flows must reflect these requirements from day one.

---

### Decision #039 — Five-Tier Evidence Hierarchy

**Decision:** Formalize five tiers: Tier 1A (direct verified), Tier 1B (analogical verified), Tier 2 (internal measured), Tier 3 (product hypothesis), Tier 4 (anecdotal / informal).

**Rationale:** Prevents conflation of analogical research with local facts. Ensures every statistic in the documentation carries a tier tag. Protects the project from intellectual criticism.

---

### Decision #040 — Citation Registry Required

**Decision:** Every phase with market evidence must include an appendix citation registry with organization, title, year, tier, and notes.

**Rationale:** Transparency and traceability. Every claim must be attributable. Full URLs and methodology notes are maintained in the internal research repository and referenced by ref ID.

---

### Decision #041 — Validation Framework V1–V4 Replaces 6B–6E

**Decision:** Phase 2 defines a four-stage validation framework: **V1 Problem Discovery, V2 Concierge Marketplace, V3 Real Transaction Test, V4 Economics Validation.** All references to "6B–6E" are removed.

**Rationale:** The raw Phase 2 referenced "Phase 1 validation funnel stages 6B–6E," which do not exist in revised Phase 1. This was an orphaned artifact from an earlier draft. The V1–V4 framework is now canonical and will be referenced by Phase 4.

---

### Decision #042 — Geographic Scope Locked

**Decision:** Launch in Egypt only. Pilot in one Cairo district. MENA expansion only after Egyptian unit economics are proven positive on ≥100 real transactions.

**Rationale:** Prevents premature geographic expansion. Aligns with the density-before-geography strategy from Phase 1.

---

### Decision #043 — Hypothesis Scorecard Maintained

**Decision:** Maintain a live **Hypothesis Validation Scorecard** (Appendix B) updated after each validation stage.

**Rationale:** Provides a single source of truth for the project's evidence state. Makes invalidation visible and prevents sunk-cost bias.

---

### Decision #044 — Chronology Correction

**Decision:** Phase 2 is dated September 25, 2026. The raw Phase 2 was dated September 16, 2026, which preceded the revised Phase 1 date of September 23, 2026.

**Rationale:** Phase 2 must post-date Phase 1 to reflect the correct sequence of work. Chronological consistency is required for a public-facing documentation suite.

---

**End of Reasons & Decisions — Phase 2**

---

## Phase 2.1 — Product Definition, Validation & Specification

### Decision #045 — Financial Values Removed from Phase 2.1

**Status (v2):** **Historical; current rule expanded.** Rates, MUCM, conversion commission, and Payout Balance rules are defined in Phase 3 v2; the monetary referral architecture and referrer tiers are retired. See Decision #208.

**Decision:** All specific financial percentages, thresholds, caps, and default values are removed from Phase 2.1. Cashback rates, referral commission rates, merchant match defaults, and platform subsidy formulas are defined exclusively in Phase 3 and Phase 3.1.

**Rationale:** The raw Phase 2.1 stated the 45% of POF cashback, 5% / 10% / 15% referral tiers, 100% merchant match default, EGP 500 subsidy cap, and multiple thresholds. These were already deferred to Phase 3 during the Phase 1 revision. Reintroducing them in Phase 2.1 repeated the phase-separation error corrected in Phase 1.

---

### Decision #046 — UCB Removed (Re-Confirmed)

**Status (v2):** **Updated.** UCB is now explicitly defined in Phase 3 v2 as the User Cash-Back base; the old referral commission base is retired and Phase 2.1 no longer references it.

**Decision:** All references to "UCB" are removed from Phase 2.1. Phase 2.1 refers only to a "platform-defined referral commission base."

**Rationale:** UCB was removed from Phase 1 as undefined. Its reappearance in the raw Phase 2.1 reintroduced an ambiguous term into the product specification. Phase 3 will define the referral commission base explicitly.

---

### Decision #047 — Single Global Referrer Tier Locked for MVP

**Status (v2):** **Retired.** No referrer tiers exist; see Decision #208.

**Decision:** MVP uses a single global referrer tier. All qualifying referrers receive the same platform-defined referral commission rate. Merchant-specific tiering and multi-tier progression are deferred.

**Rationale:** The raw Phase 2.1 described merchant-specific referral tiers with three progression levels. Revised Phase 1 locked a single global tier for MVP to reduce complexity for users and engineering. Phase 2.1 now reflects this lock.

---

### Decision #048 — Merchant Match Default Locked to 0%

**Status (v2):** **Updated.** Renamed MUCM; default 0%, options 0/50/75/100% of base UCB. See Decision #201.

**Decision:** MVP default merchant referral match is 0%. Merchants may opt into higher matching values within platform-approved options defined in Phase 3.

**Rationale:** The raw Phase 2.1 set the default merchant match at 100%, contradicting Phase 1's lock. A 0% default reduces merchant liability, is simpler to explain, and keeps MVP merchant-friendly.

---

### Decision #049 — Cashback Inactivity Expiry Rule Added

**Status (v2):** **Updated.** 24-consecutive-month inactivity expiry now applies to Promo PP only; Funded PP and Purchased PP have no time-based expiry while the account is open and in good standing. See Decision #199.

**Decision:** Cashback does not expire during active use. If an account is inactive for 24 consecutive months, cashback credits may expire with prior notice, subject to applicable legal requirements.

**Rationale:** Phase 1 established this rule to prevent indefinite liability. The raw Phase 2.1 omitted the rule, leaving an inconsistency. Phase 2.1 now carries the rule forward.

---

### Decision #050 — 50% POF Economic Guardrail Referenced

**Decision:** Phase 2.1 references the Phase 1 economic guardrail: total platform-funded incentives per transaction are capped at 50% of POF.

**Rationale:** The raw Phase 2.1 did not reference the guardrail anywhere, even though it defined reward and referral behaviors that could collectively exceed it. Referencing the guardrail in the product spec ensures product behavior remains aligned with the financial model from Phase 3 onward.

---

### Decision #051 — Compliance & Privacy Domain Added to Product Scope

**Decision:** Compliance & Privacy is added as a first-class domain in the Phase 2.1 product scope table. Consent flows, data subject rights, and PDPL alignment are treated as MVP-required.

**Rationale:** Phase 1 added Compliance & Privacy as a domain boundary. The raw Phase 2.1 omitted it from the product scope. Egypt's PDPL 2020 makes this domain non-negotiable for launch.

---

### Decision #052 — Payment Clearing Sub-Ledger Referenced

**Decision:** Section 16 references the Phase 1 Payment Clearing sub-ledger for provider settlement, chargebacks, and reconciliation.

**Rationale:** The raw Phase 2.1 did not mention the clearing sub-ledger, leaving the payment definition disconnected from the ledger architecture locked in Phase 1.

---

### Decision #053 — Validation Section Reframed as Product Conditions

**Decision:** Section 32 is reframed from "Validation Requirements V-001 through V-010" into "Product Conditions for Validation PC-001 through PC-010." These conditions describe what the product must support; validation methodology remains owned by Phase 2 (V1–V4) and Phase 4.

**Rationale:** The raw Phase 2.1 duplicated validation content that belongs to Phase 2 and Phase 4. Reframing as product capability conditions removes the overlap and preserves phase separation.

---

### Decision #054 — MVP Priority Tiers Reconciled

**Status (v2):** **Updated.** The monetary referral architecture is retired; Phase 2.1 P0 now includes PP cashback/spend, PP ledger, non-financial attribution analytics (no financial entry), and merchant financial view; P1 adds merchant cashback configuration and Promo Window dashboard. Gifts/donations, Payout Balance withdrawal, Purchased PP, and virtual card POS are conditional/Stage 2 (see Phase 2.1 §34 and Decisions #202/#203/#205).

**Decision:** P0 / P1 / P2 tiers are reconciled with the Phase 1 MVP boundary (Entertainment-first loop):

- **P0** corresponds to Phase 1's MVP-in list (must block launch): account creation, authentication, location, map with people circles, Stories-style post entry, 24h-active rule, basic circle UI.
- **P1** covers Phase 1's MVP-in items that may ship slightly after launch (basic analytics, people follow/save, social feed for people content, cashback, referral attribution, compliance flows, payment provider integration).
- **P2** corresponds to Phase 1's MVP-out list: advanced AI, advanced advertising, missions, enterprise, virtual card POS, entertainment analytics at scale, commerce-layer features beyond the pay-through bridge.

**Rationale:** The raw Phase 2.1 mixed items across tiers (for example, placing basic people social feed in P1 while Phase 1 included it in MVP-in, and placing referral attribution in P0 in a way that was ambiguous relative to the new Entertainment-first loop). The reconciliation ensures that MVP scope is consistent across Phase 1 and Phase 2.1, with the entertainment layer as the default experience and commerce as the opt-in layer.

---

### Decision #055 — Chronology Correction

**Decision:** Phase 2.1 is dated September 26, 2026. The raw Phase 2.1 was dated September 23, 2026, which preceded the Phase 2 date of September 25, 2026.

**Rationale:** Phase 2.1 must post-date Phase 2 to reflect the correct sequence of work. Chronological consistency is required across the documentation suite.

---

### Decision #056 — Document Status Set to "Definitive"

**Decision:** Phase 2.1 status is "Definitive" (not "Locked").

**Rationale:** "Locked" implies that all values inside the document are frozen, including economic parameters. Because Phase 2.1 defers all financial rates to Phase 3, the correct status is "Definitive" for product structure.

---

**End of Reasons & Decisions — Phase 2.1**

---

## Phase 3 — Business Model, Economics & Monetization (Unified Final)

### Decision #057 — Chronology Correction

**Decision:** Phase 3 is dated October 2, 2026. The raw Phase 3 was dated September 22, 2026, which preceded Phase 2.1 (September 26, 2026).

**Rationale:** Phase 3 must post-date Phase 2.1 to reflect the correct sequence of work. Chronological consistency is required across the documentation suite.

---

### Decision #058 — Merchant Match Default Realigned to 0%

**Status (v2):** **Updated.** Renamed MUCM; default 0%; no platform subsidy/match applies. See Decisions #201 and #208.

**Decision:** The MVP default merchant referral match is **0%**. Merchants explicitly opt into 50%, 75%, or 100% match. The platform onboarding subsidy applies only when the merchant has opted into a match greater than 0%.

**Rationale:** The raw Phase 3 set the default merchant match at 100%, contradicting Phase 1 and Phase 2.1. Aligning to 0% simplifies MVP merchant onboarding, avoids unexpected merchant cost, and remains consistent with the locked Phase 1 decision.

---

### Decision #059 — MVP Single Global Referrer Tier Confirmed

**Status (v2):** **Retired.** No monetary referral or referrer tiers exist; see Decision #208.

**Decision:** MVP uses a single global referrer tier at the Starter rate (5% of UCB). Active (10%) and Champion (15%) tiers are marked Stage 2 (Post-MVP).

**Rationale:** The raw Phase 3 used merchant-specific tiers with Starter / Active / Champion progression. Phase 1 and Phase 2.1 locked a single global tier for MVP. The Stage 2 model is retained in the document for architectural completeness, clearly marked as Post-MVP.

---

### Decision #060 — Cashback Inactivity Expiry Rule Added

**Status (v2):** **Updated.** 24-consecutive-month inactivity expiry applies to Promo PP only; Funded/Purchased PP do not expire on time while the account is open and in good standing. See Decision #199.

**Decision:** Cashback does not expire during active use. If an account is inactive for 24 consecutive months, cashback credits may expire with prior notice, subject to applicable legal requirements.

**Rationale:** The raw Phase 3 stated "No expiry while account remains active" without the inactivity clause. Phase 1 and Phase 2.1 locked the 24-month inactivity rule to prevent indefinite liability. Phase 3 now carries the rule forward.

---

### Decision #061 — Dual Guardrails Confirmed Compatible and Both Binding

**Decision:** Both Guardrail A (PTC_Final ≥ per-category floor, Phase 3 §2.3) and Guardrail B (platform-funded incentives ≤ 50% of POF) are binding. When they would conflict in an edge case, the stricter constraint applies.

**Rationale:** Phase 1 locked the 50% POF cap; Phase 3's raw version defined an MNS-absolute floor (4.25%), then Phase 3 v2 replaced it with the per-category floor table. Both are necessary: Guardrail A protects per-transaction contribution; Guardrail B protects aggregate platform-funded intensity. Verification confirmed the two are compatible across all category rates (maximum platform-funded intensity is 47.295% of POF).

---

### Decision #062 — Payment Clearing Sub-Ledger Integrated

**Decision:** The Platform Ledger includes a Payment Clearing sub-ledger tracking provider settlement received, chargeback deductions, clearing adjustments, and provider fee recharges.

**Rationale:** Phase 1 added this sub-ledger. The raw Phase 3 omitted it. Integrating it into Phase 3 closes the gap between Phase 1's ledger architecture and the payment/settlement mechanics defined here.

---

### Decision #063 — Compliance & Privacy Integrated into Regulatory Alignment

**Decision:** Section 27 now includes explicit rows for PDPL 2020 data protection, consent management, data subject requests, cross-border data transfer, and ECA consumer protection.

**Rationale:** Phase 1 added Compliance & Privacy as a first-class domain. Phase 2 §9 documented PDPL, CBE, ETA, and ECA as regulatory constraints. Phase 3 now reflects these constraints in the financial specification — particularly around consent state, DSR workflows, and retention obligations that interact with financial ledger data.

---

### Decision #064 — Section 29 Reframed as Principle → Resolution Table

**Decision:** Section 29 is renamed "Phase 1 Principles → Phase 3 Resolutions." It no longer describes Phase 1 values as "superseded." It shows how each Phase 1 economic principle is resolved into a Phase 3 concrete rule.

**Rationale:** The raw Section 29 referenced Phase 1 values (co-funded fixed cashback, 6.5%, 1.5% referral, 50/50 PRM) that were already removed during the Phase 1 revision. Framing Phase 3 as "superseding" a version of Phase 1 that no longer exists was misleading. The new table provides traceability from the locked Phase 1 principles to their Phase 3 resolutions.

---

### Decision #065 — Worked Examples Updated for Default 0% Match

**Decision:** Examples 2, 3, and 5 are relabeled with explicit merchant match assumptions. A new Example 8 demonstrates the MVP default merchant match of 0% under a Champion referrer scenario (illustrative of Stage 2 tier behavior).

**Rationale:** All raw examples assumed 100% merchant match. With the default realigned to 0%, the examples needed explicit labels and a new default-match scenario to reflect the MVP state.

---

### Decision #066 — POF Tier Structure and Welcome Rate Locked

**Decision (superseded):** POF tier structure locked at 11% / 10% / 9% / 8.5%; welcome rate 9.5% for 3 active months.

**Supersession:** Phase 3 v2 (Category Ladder — see Decisions #086–#089) replaced the volume-tier + welcome-rate system with the category ladder (C1–C11, base 2.5%); Decision #066 is retained only as history.

---

### Decision #067 — Economic Invariants Extended

**Decision:** Section 28 invariants now include:
- Rule 10: Platform-funded incentives ≤ 50% of POF.
- Rule 11: When the two guardrails would conflict, the stricter rule applies.
- Rule 18: All financial events are append-only and auditable.
Plus the full renumbering to reflect the extended set.

**Rationale:** The raw invariants did not include the 50% POF cap. Adding it ensures the invariant set fully reflects both economic guardrails and the strict-constraint priority rule.

---

### Decision #068 — Subscription and Advertising Sections Marked as Summaries

**Status (v2):** **Updated.** Referrer subscription plans are retired; subscriptions sell merchant/AI software entitlements only and never change POF, cashback, MUCM, PP class, or Promo Window. See Decision #207.

**Decision:** Section 4 (Merchant Subscription Plans), Section 8 (Referrer Subscription Plans), Section 23 (Paid Feature Pricing), and Section 26 (Enterprise) are marked as summaries. Full architecture, entitlements, enforcement, and billing belong to Phase 3.1 — Monetization Architecture & Revenue Sources.

**Rationale:** The raw Phase 3 included detailed subscription and advertising content without a clean handoff to Phase 3.1. Marking them as summaries with explicit cross-references clarifies that Phase 3 defines transaction economics only, while Phase 3.1 owns the revenue-layer architecture.

---

### Decision #069 — Deferred Items List Extended with Handoff References

**Status (v2):** **Updated.** Referrer/Active/Champion referral tiers are retired; deferred items now include Stage-2-only Purchased PP, virtual card POS, Payout Balance withdrawal, and licensed-partner gates. See Decisions #203/#205/#209.

**Decision:** Section 30 (Deferred Items) now includes explicit handoff references: subscription architecture → Phase 3.1, advertising architecture → Phase 3.1, enterprise contracts → Phase 3.1, crew system → Stage 2, Active/Champion tiers → Stage 2.

**Rationale:** Provides clear traceability for every deferred item. Prevents items from falling out of scope between phases.

---

### Decision #070 — Tiered Cashback Eligible MNS (CEM) Replaces Flat Cap

**Decision:** The flat EGP 100,000 Cashback Eligible MNS (CEM) cap is replaced with a **tiered milestone cap**:

| MNS Range | CEM Cap |
|---|---|
| MNS < EGP 1,000,000 | EGP 100,000 |
| EGP 1,000,000 ≤ MNS < EGP 10,000,000 | EGP 1,000,000 |
| MNS ≥ EGP 10,000,000 | EGP 10,000,000 |

The unlock is **step-based, not linear**. A transaction at EGP 999,999 uses the EGP 100,000 cap; a transaction at EGP 1,000,000 uses the EGP 1,000,000 cap.

**Rationale:** The flat EGP 100,000 cap protected the platform on ordinary transactions but created an artificial ceiling that penalized genuinely high-value transactions. The tiered structure preserves the flat-cap protection for the majority of transactions (MNS < EGP 1M) while allowing milestone-scale transactions to unlock proportionally higher reward ceilings only when they reach defined thresholds. The step-based (non-linear) unlock prevents proportional liability growth across the mid-market and avoids creating a linear relationship between transaction size and platform cashback expense. Because Guardrails A and B are expressed as ratios of POF and MNS, and because CEM never exceeds MNS, the tiered structure does not introduce any new guardrail conflict. All three tiers yield the same bound behavior: platform-funded intensity ≤ 47.295% of POF and PTC_Final ≥ 4.4799% of MNS at the 8.5% POF floor.

---

### Decision #071 — Monthly Cashback Credit Limit Retained at EGP 20,000

**Status (v2):** **SUPERSEDED by Decision #200.** The EGP 20,000 monthly cap is retired. There is no user-facing monthly cashback cap; a per-user risk ceiling of EGP 250,000/month and EGP 1,000,000/year applies as an anti-fraud control, and no cap or program-limit forfeits already-credited PP.

**Decision (historical):** The EGP 20,000 monthly cashback credit limit per user is retained. It is not removed in the current model.

**Rationale:** The monthly cap is a **portfolio-level safety constraint**, not a per-transaction guardrail. Without it, a single user executing many high-value transactions in one month could consume a disproportionate share of the platform's reward budget and generate negative platform contribution in aggregate. The per-transaction tiered CEM cap limits single-transaction exposure; the monthly cap limits total monthly exposure regardless of transaction count. Removing it would require a dynamic monthly cap tied to user lifetime value and referral activity — a Stage 2 enhancement, not an MVP change. The EGP 20,000 cap remains the correct MVP posture.

---

### Decision #072 — Cashback Withdrawal Prohibited in MVP

**Status (v2):** **UPDATED by Decision #203.** No direct PP withdrawal exists in any class at any stage. A finalized gift/donation may credit a separate recipient Payout Balance (EGP); withdrawal of Payout Balance is **OFF at MVP**, Stage 2 only via a licensed remittance/payout partner after KYC/AML, minimum EGP 100, own verified PayPal/bank account, and origin holds. At MVP, a non-withdrawable Payout Balance may accrue only if legal confirms it is permissible; otherwise gifting/conversion defers to Stage 2.

**Decision (historical):** Cashback remains **in-app promotional credit only**. No cash withdrawal, no transfer between users, no cash-out in MVP.

**Rationale:** Under CBE regulations, the moment cashback becomes withdrawable, it **converts from promotional credit into e-money**, which triggers:
- E-money Issuer License requirement under CBE regulations
- Anti-Money Laundering (AML) compliance under Law No. 80 of 2002
- Customer Due Diligence (CDD) obligations
- Safeguarding requirements for customer funds

Aura does not hold an e-money license and does not intend to obtain one for MVP. The Egyptian Dar al-Ifta ruling on cashback as a permissible gift (hiba) addresses the **receipt** of cashback, not the **withdrawal** of it as cash. The regulatory classification of the instrument — not the Islamic ruling on the reward — is the binding constraint. Cashback withdrawal is therefore deferred to a future phase requiring an E-money license and full CDD/AML infrastructure.

---

### Decision #073 — Virtual Card POS Payments Added to Phase 3

**Status (v2):** **Updated.** The referral component is retired. Virtual card POS is **Stage 2 and licensing-gated** (semi-open prepaid, no cash withdrawal, CBE-licensed issuer, signed verified business merchants/eligible items only; POF/cashback only at active Aura-signed verified businesses). See Decision #205.

**Decision:** Aura adds **Virtual Card POS Payments** as a Phase 3 capability, enabling users to make in-store payments using a virtual card issued through a **CBE-licensed card issuer partner**. When the merchant is an active Aura-signed merchant, the full Aura economic engine fires (POF, cashback, referral, guardrails). When the merchant is not Aura-signed, the payment completes at normal card processing rates with **no POF, no cashback, and no platform transaction contribution**.

**Rationale:** The virtual card POS capability extends Aura's economic engine into physical retail without altering the underlying transaction economics. It addresses a core gap in the in-app-only model: users who are physically present at a merchant location but have not opened the app. The conditional logic (POF and cashback only at Aura-signed merchants) preserves the integrity of both economic guardrails — no Aura economic liability is created for transactions at non-signed merchants. The card issuer fee is treated as a pass-through cost (gateway-equivalent), excluded from PTC and guardrail calculations. This is economically identical to in-app transactions when the merchant is Aura-signed.

---

### Decision #074 — Virtual Card Issuance Through CBE-Licensed Partner

**Decision:** Aura does **not** issue virtual cards directly. Card issuance is performed through a **CBE-licensed bank or card issuer partner** (e.g., NymCard or equivalent). Aura integrates with the licensed issuer's API for card creation, tokenization, and lifecycle management.

**Rationale:** Card issuance is a regulated activity in Egypt. NymCard received final CBE approval in May 2025 to commercialize card issuance in Egypt, enabling banks, fintechs, and telcos to issue virtual cards instantly. Aura's role is integration, not issuance. This preserves Aura's regulatory posture as a platform, not a payment institution.

---

### Decision #075 — Virtual Card Classification as Semi-Open Prepaid

**Decision:** The Aura virtual card is classified as a **Semi-Open Prepaid Card** under CBE rules — usable at POS terminals and online, **no cash withdrawal**, can be used at any company or establishment without specification.

**Rationale:** This is the correct CBE classification for a reward-linked payment instrument that is not intended as a general-purpose cash access tool. It aligns with the MVP decision to prohibit cashback withdrawal and preserves the separation between promotional credit and e-money.

---

### Decision #076 — Tokenization Compliance Required

**Decision:** Virtual card tokenization must comply with **CBE Tokenization Regulations (approved 21 February 2023)**. Tokenization allows registering payment cards on smart devices and making contactless payments at POS terminals.

**Rationale:** Tokenization is a CBE requirement for card-on-device payments. Non-compliance would block POS acceptance. The tokenization framework also provides fraud protection (card numbers are not stored on device or transmitted at POS).

---

### Decision #077 — Real-Time Merchant Verification Required for Virtual Card POS

**Decision:** For every virtual card POS transaction, the system must verify **merchant signing status at the time of transaction** via the PSP/acquirer data feed and the Aura merchant registry. POF and cashback only fire when the merchant is an active Aura-signed merchant.

**Rationale:** Without real-time verification, a user could attempt to claim cashback at a non-signed merchant, or a merchant that was previously signed but is no longer active could trigger unintended platform liability. Real-time verification is the authoritative control that prevents merchant spoofing and ensures the economic engine only fires where a valid merchant agreement exists.

---

### Decision #078 — Virtual Card Issuer Fee Treated as Pass-Through

**Decision:** The card issuer fee charged by the CBE-licensed partner is treated as a **pass-through cost** (gateway-equivalent), recorded separately in the Payment Clearing sub-ledger, and excluded from PTC and guardrail calculations.

**Rationale:** Consistent with Aura's existing policy on gateway fees (Phase 1 Decision #021), pass-through costs are not Aura revenue and are not counted as platform-funded incentives. This preserves the integrity of both guardrails and ensures that the card issuer's economics do not distort Aura's transaction contribution analysis.

---

### Decision #079 — Virtual Card POS Deferred to Stage 2

**Decision:** Virtual card POS capability is documented in Phase 3 for architectural completeness but is **deferred to Stage 2** (Post-MVP). MVP includes in-app cashback only.

**Rationale:** The virtual card POS capability requires: (1) a CBE-licensed card issuer partner integration; (2) tokenization infrastructure; (3) real-time merchant registry verification via PSP/acquirer data feed; (4) POS acceptance on Meeza or international rails. These dependencies are non-trivial and add operational complexity that is not required to prove the core in-app loop. The economic logic is sound, but MVP focus should remain on the in-app transaction engine.

---

### Decision #080 — Bonus Safety Verified and Guardrails Enforced Automatically

**Status (v2):** **Retired.** Performance bonuses, crew bonuses, crew-leader bonuses, referral commission, and RC/PMS calculations are removed with the monetary referral architecture. See Decision #208.

**Decision (historical):** Performance bonuses, crew bonuses, and crew leader bonuses are platform-funded and capped at **9% of RC combined**. If any calculated bonus would cause `PTC_Final < 4.25% of MNS` or `Platform-funded incentives > 50% of POF`, the bonus is **automatically reduced** to the maximum amount permitted. The guardrails always take priority over the promotional reward.

**Rationale:** At Champion tier (15% of UCB) and 11% POF, the maximum combined bonus is 0.6075% of POF (9% of RC, where RC = 0.7425% of MNS). This is well within the 50% cap. The bonus safety rule ensures that even in edge cases, the guardrails are never violated. Bonuses are paid after month-end reconciliation, calculated only on net eligible RC, and fully clawback-able on refunds, reversals, chargebacks, or fraud.

---

### Decision #081 — Payment Gateway Treatment Extended for Virtual Card

**Decision:** Section 13 (Payment Gateway Treatment) now explicitly covers virtual card POS transactions: the card issuer fee is recorded as a separate pass-through entry, reconciled against provider settlement data, and reversed or adjusted according to the provider's actual refund policy.

**Rationale:** Consistency with existing gateway treatment policy. The card issuer fee is economically equivalent to a gateway fee — it is a cost of processing the payment, not Aura revenue. Treating it identically ensures clean accounting and preserves guardrail integrity.

---

### Decision #082 — Ledger Schema Extended for Virtual Card

**Decision:** Ledger schemas in Appendix D now include a `payment_channel` field (ENUM: `IN_APP`, `VIRTUAL_CARD_POS`) in the User Reward Ledger and Merchant Ledger metadata. The Payment Clearing sub-ledger now includes a `CARD_ISSUER_FEE_RECHARGE` entry type.

**Rationale:** The virtual card POS capability introduces a new payment channel that must be distinguishable in the ledger for reconciliation, reporting, and audit purposes. The card issuer fee is a new pass-through cost that must be tracked separately from gateway fees and platform revenue.

---

### Decision #083 — Anti-Fraud Section Extended for Virtual Card

**Decision:** Section 22 (Anti-Fraud Economics) now includes explicit mitigations for virtual card POS threats: merchant spoofing (real-time registry verification), transaction splitting (velocity controls), card sharing (device binding and biometric authentication), and POS terminal manipulation (PSP fraud controls and chargeback monitoring).

**Rationale:** The virtual card POS capability introduces new attack surfaces that must be addressed. Real-time merchant verification is the primary control; velocity controls and device binding are secondary defenses. Without these controls, the conditional POF/cashback logic could be gamed.

---

### Decision #084 — Economic Invariants Extended for Virtual Card

**Decision:** Section 28 (Economic Invariants) now includes:
- Rule 19: Virtual card POS transactions only trigger POF and cashback when the merchant is an active Aura-signed merchant.
- Rule 20: Virtual card issuer fees are pass-through costs and are not counted as Aura revenue.

**Rationale:** These invariants ensure that the virtual card POS capability cannot be used to bypass the economic guardrails or to inflate Aura revenue recognition. They are non-negotiable platform safety constraints.

---

### Decision #085 — Phase 1 Principles → Phase 3 Resolutions Table Extended

**Status (v2):** **Updated.** The associated referral example row is retired; virtual card POS is Stage 2 and licensing-gated, with no cash withdrawal. See Decision #205.

**Decision:** Section 29 now includes a row for "In-store payment capability" resolved as "Virtual card POS via CBE-licensed issuer; conditional on merchant signing status."

**Rationale:** Provides traceability from the Phase 1 principle (physical-world commerce is part of the local commerce layer) to its Phase 3 resolution (virtual card POS with conditional POF/cashback).

---

### Decision #086 — Worked Examples Extended for Virtual Card POS

**Status (v2):** **Updated.** The "Champion Referral" example label and referral-match scenario are retired with the monetary referral architecture. Current Phase 3 v2 examples use the category POF ladder, PP classes, pair Promo Window, and Stage-2 virtual card POS economics.

**Decision:** Appendix E now includes:
- Example 2: Virtual Card POS at Aura-Signed Merchant, No Referral
- Example 3: Virtual Card POS at Non-Aura Merchant
- Example 6: Virtual Card POS with Champion Referral and 100% Match

**Rationale:** Demonstrates the conditional economic logic (POF and cashback at signed merchants; no POF or cashback at non-signed merchants) and confirms that the card issuer fee does not affect PTC or guardrail calculations.

---

### Decision #087 — Deferred Items List Extended with Virtual Card Handoff

**Status (v2):** **Updated.** Virtual card POS remains Stage 2 and licensing-gated; the card is a semi-open prepaid instrument with **no cash withdrawal**. Direct PP withdrawal never exists; Payout Balance withdrawal is Stage 2 only via a licensed remittance/payout partner. See Decisions #203/#205.

**Decision:** Section 30 (Deferred Items) now includes "Virtual card cash withdrawal" deferred to "Future phase + regulatory review (requires E-money license)." Virtual card POS itself is marked as Stage 2 (Post-MVP).

**Rationale:** Clarifies that the virtual card POS capability is architecturally documented in Phase 3 but operationally deferred to Stage 2, and that cash withdrawal from the virtual card is a separate future-phase item requiring regulatory approval.

---

**End of Reasons & Decisions — Phase 3**

---

# Phase 3.1 Final Decisions

## Decision #071 — Monetization Is Multi-Layered

Aura uses transaction, software, advertising, and enterprise revenue rather than relying solely on transaction fees.

---

## Decision #072 — POF Remains Primary Revenue

POF remains the financial foundation.

---

## Decision #073 — Merchant Subscriptions Are a Core Recurring Revenue Layer

Merchant subscriptions monetize software value without depending entirely on GMV.

---

## Decision #074 — Referrer Subscriptions Monetize Professional Referral Tooling

**Status (v2):** **Retired.** Referrer subscriptions and referral tooling are permanently removed; see Decision #208.

Referrer plans do not buy higher RC percentages.

---

## Decision #075 — Advertising Is Merchant-Funded

Push, banner, and sponsored discovery campaigns are paid marketing services.

---

## Decision #076 — Sponsored Discovery Is Separate From Organic Ranking

Aura may monetize discovery while maintaining the integrity of organic discovery.

---

## Decision #077 — AI Is a Paid Software Layer

AI capabilities beyond the free/basic product surface become a recurring software revenue source.

---

## Decision #078 — AI Usage Is Bounded

Aura does not provide unrestricted AI usage on low fixed-price plans.

---

## Decision #079 — Enterprise Is a Custom Commercial Layer

Enterprise contracts may combine recurring fees, implementation, integrations, support, and AI.

---

## Decision #080 — Missions Are Not Automatically Platform Revenue

Mission rewards remain merchant-funded. Mission software monetization is deferred until willingness to pay is validated.

---

## Decision #081 — Personal Data Is Not a Revenue Product

Aura does not monetize identifiable personal user data.

---

## Decision #082 — Cashback Breakage Is Not a Planned Revenue Source

The business model must remain viable without users abandoning cashback.

---

## Decision #083 — Gateway Markup Is Not Aura Revenue

Payment-provider fees remain pass-through costs.

---

## Decision #084 — No Hidden Monetization

Every merchant charge requires explicit commercial disclosure.

---

## Decision #085 — Commercial Revenue Must Be Ledger-Backed

Every revenue event must map to an auditable ledger entry and source reference.

---

### Decision #086 — Category POF Ladder v2

**Decision:** Phase 3 v2 assigns the Platform One Fee per category (Phase 3 §3.1): C1 Food & Beverage / Cafés / Restaurants 8.5%, C2 Beauty & Wellness 8.5%, C3 Retail & General Merchandise 8.0%, C4 Home / Repair Services 7.0%, C5 Health / Education / Fitness & Professional Services 7.0%, C6 Events & Entertainment 6.0%, C7 Travel, Hotels & Packages 6.0%, C8 Electronics & High-Value Goods 5.0%, C9 Furniture & Home Appliances 4.0%, C10 Vehicles, Motorcycles & Auto Parts 3.0%, C11 Real Estate (Rental, Sale, Brokerage) 2.5%. The rate comes from the listed item's category, not the merchant tier.

**Rationale:** Flat volume tiers distorted margins for high-cost verticals and low-margin ones; a category ladder is disclosed, capped (8.5% max, 2.5% base), and reflects the true nature of each category's costs.

---

### Decision #087 — Individual Seller Discount v2

**Decision:** Individually listed items (non-company sellers) receive a 0.70× multiplier on their category POF rate (Phase 3 §3.3).

**Rationale:** Individual sellers lack the volume of companies; reducing their fees helps acquire informal merchants; the anti-abuse cap (10 txns / EGP 25,000 MNS/month) and reclassification rule bound the abuse surface.

---

### Decision #088 — ETA Accepts Aura's POF (Phase 3 v2)

**Decision:** Aura's POF is positioned as an ETA-visible, taxable marketplace/brokerage service fee (Phase 3 §27). The ETA-acceptance position rests on: no double-tax (POF is a separate taxable supply; Aura never supplies the goods), automatic collection at the statutory rate via ETA filings, full document-level transparency, input-VAT-credit benefit (≈12.1% of POF), formalization contribution, and prepaid-instrument traceability (Semi-Open Prepaid Card, §27.4).

**Rationale:** This gives Aura regulatory standing to compute and collect its fee transparently while respecting ETA's invoicing pipeline; ETA's own digital services framework (electronic distribution platforms) makes such platform-mediated fee collection a recognized precedent.

---

### Decision #089 — Map Presence: Active Posts + Follow-Persistence (Social Layer v1b)

**Decision:** An entity is on the map iff it has active posts (24h-active — Phase 3 §33.2) or is followed by the viewer with no active posts; the 7-day TTL from earlier drafts is canceled (Phase 3 §33.1–§33.3). Live location streams only while the entity has the app open.

**Rationale:** The user said: "the 24h-active is the sole mechanism... followed by the user will keep persistent... not change location only if opened."

---

### Decision #092 — Phase 8 — Social & Entertainment Layer (Map-First)

**Decision:** New file `Phase 8 — Social & Entertainment Layer (Map-First).md` — Phase 8 introduced (phases run to 7 today; Phase 8 keeps numbering consistent).

**Rationale:** The team wants a separate, numbered phase for the entertainment/social layer (people rules, circle UI, medium view, map zoom filtering, chat gift + streaming donation surfaces).

---

### Decision #093 — Post-to-Map Entry Rules

**Decision:** Phase 8 §8.2 — people appear on the map via 24h-active posts; unlimited posting per day; one-time labeled content is required; follow-persistence and unfollow-removes-presence added (Phase 8 §8.2).

**Rationale:** Follows from the user's map-presence rules.

---

### Decision #094 — Circle UI & Medium View

**Decision:** Phase 8 §8.4 (bordered circle by post count, dots border on overflow) and §8.5 (medium view above the circle: stories-style skip, person pic + name, prev/next arrows for fast-forward to adjacent people).

**Rationale:** User-specified UI.

---

### Decision #095 — Map Zoom Engagement Filtering

**Decision:** Phase 8 §8.6 — zoomed-out shows high-engagement people; zoomed-in shows more with lower thresholds.

**Rationale:** User-specified.

---

### Decision #096 — Chat Gift & Streaming Donation Money Surfaces

**Status (v2):** **Updated.** Gifts/donations are funded in PP, convert to the recipient's Payout Balance (EGP) at the default 50% all-in commission, and never credit PP to the recipient. At MVP, social conversion accrues a non-withdrawable Payout Balance only if legal confirms accrual is permissible; otherwise it defers to Stage 2. Withdrawal is Stage 2 only. See Decisions #202 and #203.

**Decision:** Phase 8 §8.9 — chat-gift model and streaming + donations modeled as money surfaces; implemented in Phase 3.1 / Phase 3.3.

**Rationale:** User-confirmed: "Money surfaces: yes, they belong to Phase 3.1/3.3".

---

### Decision #097 — People Rules & Safety

**Decision:** Phase 8 §8.7 — behavioral posting caps; unfollow escape hatch; one-time labels (all flagged for pinning in Phase 8.7.1).

**Rationale:** Team to review/verify caps with user.

---

### Decision #090 — Health Mode: No Infinite Scroll (Social Layer v2)

**Decision:** No-scrolling contract (Phase 3 §32): scrolling is replaced by moving the map to new people; applies to everyone by default.

**Rationale:** Matches the user-stated philosophy "at the end you may get tired → no scrolling, but moving around the map".

---

### Decision #091 — Map Privacy Accounting Is Mandatory (Social Layer v3)

**Decision:** All map visibility changes, post activation/expiry events, and consent actions append PRIVACY_EVENTs (Phase 3 Appendix I); account deletion removes all points.

**Rationale:** Location data is sensitive; the audit trail is the mechanism by which reviewers can verify no abuse.

---

### Decision #098 — Chat Gift & Stream Donation Money Surfaces (Phase 3.1 #37–#39)

**Status (v2):** **Superseded as to fees by Decision #202.** The proposed 5% social platform fee is retired. Gift/donation conversion carries a single default **50% all-in conversion commission** (typically around 50%), disclosed before send and prospective on change; no separate Aura withdrawal fee. Chat minimum gift tiers by verified followers remain as specified, subject to sender age 18+ (19+ South Korea). Donations carry a 7-day decline window.

**Decision (historical):** Chat-as-payment: price per chat start by verified followers tier (0–999 free; 1k–1,999 → 5 EGP; 2k–3,999 → 10 EGP; 4k–7,999 → 15 EGP; ≥8k → 20 EGP). Donations are user-chosen amounts; platform takes a percentage of chat gift revenue and donation revenue (Phase 3.1 §37–§39, §31.1). Platform fee constants proposed at 5%, flagged for user decision.

**Rationale:** User's specs in Phase 8.9: chat price starts at 1k followers (5 EGP); stream donations are user-chosen; revenue = platform % of the transactions (chat gift, donations).

---

### Decision #099 — Chat Gift & Donation Attribution & Money Flow

**Status (v2):** **Updated by Decisions #202 and #203.** Finalized gift/donation extinguishes the sender's PP and credits the recipient's separate Payout Balance (EGP) after the default 50% all-in conversion commission. No PP is credited to the recipient; Payout Balance is not spendable, transferable, giftable, or convertible back to PP. Withdrawal is Stage 2 only. The old 5% platform fee and 2% Aura withdrawal fee are retired.

**Decision (historical):** Attribution: `Chat Gift → Chat Gift Revenue`, `Donation → Stream Donations Revenue` (Phase 3.1 §39.1); money flows viewer → chat fee → recipient (chat), viewer → donation → streamer (donations); Aura Platform % stays with Aura (Prepaid instrument, Phase 3 §27.4).

---

**End of Reasons & Decisions — Phase 3.1 (historical section)**

---

# Unified v2 Alignment Decisions — December 19, 2026 (PP-Integrated, Virtual Items Policy Edition)

These decisions record and align the authoritative Phase 3 v2 model and its propagation through Phase 3.3, Phase 4, Phase 4.1, Phase 5, Phase 5.1, Phase 5.2, Phase 6, and Phase 6.1. They supersede or update earlier decisions as noted above.

### Decision #197 — Virtual Items Policy Adopted for Platform Points

**Decision:** Platform Points (PP) are a **virtual item** — a limited, revocable license to use a digital item inside Aura — with **no monetary value outside the app**. PP is not currency, e-money, a security, property, or a claim on any external cash balance. `1 PP = EGP 1` only for internal pricing, display, and accounting. PP cannot be withdrawn directly, transferred outside the designated gifting/donation flow, or bought from third parties; third-party resale/trading is prohibited and may result in revocation, freeze, or ban. PP is stored in internal classes (`PROMO_PP`, `FUNDED_PP`, `PURCHASED_PP`) while users see one spendable PP balance; spend order is Promo → Funded → Purchased; class is immutable inside the PP balance. No cashback is earned on any PP-funded purchase share.

**Rationale:** The Virtual Items Policy (TikTok-style) keeps PP clearly non-cash and non-withdrawable, closes the PP recycling loop, and provides a consistent consumer policy across cashback, gifts, donations, refunds, expiry, and closure. Internal class separation preserves correct expiry, reversal, and funding-source accounting without exposing classes to users or merchants.

---

### Decision #198 — Per-User, Per-Merchant Three-Calendar-Month Promo Window

**Decision:** The merchant-wide Active Merchant Month / "launch period" funding clock is **retired**. Every verified `(user_id, merchant_id)` pair has its own **three-calendar-month Promo Window**. The window starts at the pair's first qualifying completed transaction: **MNS ≥ EGP 150, transaction COMPLETED, merchant an active verified business at transaction time, and not fraud-flagged**. `promo_end_at = promo_start_at + 3 calendar months` (end-of-month clamp where applicable). The window is calendar-time and immutable: it does not pause, stretch, reset, or restart on inactivity, refund, chargeback (of the first transaction), re-registration, device change, merchant configuration/subscription change, or non-fraud suspension/reactivation. Fraud can void the window and claw back affected benefits. Inside the window with Aura funding available, Aura funds base cashback as Promo PP; after the window, Aura funds EGP 0 and cashback depends on explicit merchant enablement. Per-merchant Aura budget is **EGP 50,000 per calendar month** across all that merchant's customer Promo Windows; aggregate Guardrail D uses `Launch_Subsidy_Budget` with a hard ceiling of EGP 3,000,000/month unless amended by Phase 3. During an Aura budget pause, pair windows do not extend; merchant cover mode is optional; previously opted-in MUCM continues. The merchant dashboard must show in-window customer counts, pairs rolling off in the next 30 days, Aura budget used/remaining, and prompt pre-enablement ≥30 days before the earliest pair window ends.

**Rationale:** Per-pair windows replace a confusing merchant-wide clock with a fair, auditable, fraud-resistant customer–merchant lifecycle. Calendar-time lock prevents gaming and keeps budget controls bounded while preserving a full three months at each business for each customer.

---

### Decision #199 — Promo PP 24-Month Inactivity Expiry; Closure and Forfeiture Rules

**Decision:** **Promo PP** expires after **24 consecutive months of account inactivity**, with at least **30 days' prior notice** (in-app and email/SMS where available), stating amount and expiry date. Eligible account activity or sign-in resets the inactivity clock before expiry. **Funded PP** and **Purchased PP** have **no time-based expiry** while the account remains open and in good standing. Voluntary deletion has a **30-day grace period**; at effective deletion, all remaining PP (all classes) is **forfeited without refund** except where mandatory law requires otherwise. Ban or termination for violation forfeits remaining PP without refund, subject to mandatory law. Payout Balance is separate: on closure/ban it is frozen and handled under licensed partner rules and applicable law; forfeiture only to the extent legally permitted. **No other forfeiture exists** — no cap, program limit, budget pause, or risk-ceiling truncation voids already-credited PP. Expiry/forfeiture is a liability reduction, never planned revenue or a forecast.

**Rationale:** Time-based expiry is limited to Aura-funded Promo PP that is already an expiring promotional instrument; merchant- and user-funded classes are protected while the account is in good standing. Closure forfeiture closes abuse paths without touching legally protected balances. Reserving breakage out of forecasts keeps the model honest.

---

### Decision #200 — No User-Facing Monthly Cap; Per-User Anti-Fraud Risk Ceiling

**Decision:** The EGP 20,000 monthly cashback cap is **retired**. There is **no user-facing monthly cashback cap**. A per-user **risk ceiling** of **EGP 250,000/month and EGP 1,000,000/year** of total cashback accrual applies as an anti-fraud control (not a cashback mechanic). When the risk ceiling binds, the excess cashback is **not generated**; it is not owed, not carried forward, and does not reduce or forfeit already-credited PP. Tiered per-transaction CEM caps (EGP 100,000 / 1,000,000 / 10,000,000 by MNS milestone) remain permanent. Full reversal within the same calendar month restores that month's headroom; later-month reversal does not reopen a closed month.

**Rationale:** The old 20K cap conflicted with the "no cap or program-limit forfeiture" promise and caused user confusion. The risk ceiling bounds attack exposure at very high volume while leaving ordinary users unaffected and preserving already-credited PP.

---

### Decision #201 — Cashback Funding Defaults, MUCM, and Cover Mode

**Decision:** Post-window merchant cashback is **disabled by default**. MUCM default is **0%**; options are **0% / 50% / 75% / 100%** of base UCB, always `FUNDED_PP`, business merchants only (EGP 0 for individually listed items and PP-funded portions). Inside a normal Promo Window with Aura funding available, Aura funds the base as `PROMO_PP` and a merchant opting into MUCM funds only MUCM as `FUNDED_PP`. After the window, if the merchant explicitly enables cashback, the merchant funds **base + MUCM** as `FUNDED_PP`. During an Aura budget pause inside a window, the merchant's **cover mode** setting may fund base + MUCM; if cover mode/off, Aura base is not generated and already opted-in MUCM continues. Cashback enablement and match rates are versioned with effective timestamps and apply prospectively to future transactions only; completed transactions are never repriced. A merchant may set an optional monthly cashback budget cap. Merchant-funded cashback is deducted into the PP Redemption Reserve at settlement; the **PP Reserve Deposit** is its backing allocation, not a second charge. Merchant-facing surfaces must present total customer cashback as a % of MNS and a worked EGP example, and show the full cost breakdown (POF, VAT, gateway, merchant-funded cashback lines). Subscriptions never change POF, cashback, MUCM, PP class, or Promo Window.

**Rationale:** Explicit default-off post-window funding protects merchants from surprise costs while preserving optional advertising value. Versioned governance and statements make every merchant charge auditable and prevent mis-selling.

---

### Decision #202 — 50% All-In Gift/Donation Conversion Commission; 5% Social and 2% Withdrawal Fees Retired

**Decision:** Gifts and donations are funded in **any PP class** (Promo, Funded, or Purchased). A finalized gift/donation **debits and extinguishes the sender's PP** and credits the recipient's separate **Payout Balance (EGP)** at `Gift_Amount × (1 − conversion_commission_rate)`. The default **conversion commission is 50% all-in** ("typically around 50%"), versioned, disclosed before send, and changes apply prospectively. The previously proposed **5% social platform fee** and separate **2% Aura withdrawal fee** are **retired**; the 50% conversion commission is the only Aura charge on conversion, and Aura adds no separate withdrawal fee. Gifts use a **72-hour escrow**; decline or timeout returns the **exact original PP lots** with no commission. Donations have a minimum of **EGP 5**, a **7-day recipient decline window**, provisional non-withdrawable Payout credit, and finalize on day 7; decline reverses commission and restores exact original PP lots. No recipient ever receives PP from a gift or donation. Anti-abuse controls include no self-gifting/self-donation, gift-ring detection, velocity caps (gross received ≤ EGP 50,000/day and EGP 500,000/month per recipient across all senders), and verified-follower tiers for chat gifts where live.

**Rationale:** One transparent all-in conversion commission replaces layered fees, matches the "typically around 50%" disclosure, prevents buy→gift→payout laundering through KYC/holds/refunds, and protects senders through exact-lot restoration.

---

### Decision #203 — Payout Balance (EGP) Separated from PP; Withdrawal Stage 2 Only

**Decision:** **Payout Balance** is a separate EGP monetary ledger balance created **only** by finalized gift/donation conversion. It cannot be bought, spent at merchants, gifted, transferred to another user, topped up, or converted back to PP. **Payout Balance withdrawal is OFF at MVP**; it is a **Stage 2** feature through a **CBE-licensed remittance/payout partner** to the recipient's **own verified PayPal or Egyptian bank account** (name match; no third-party payout). Minimum withdrawal: **EGP 100**. KYC tiers: None = EGP 0 (cannot withdraw); Tier 1 (standard KYC) ≤ EGP 10,000/month; Tier 2 (enhanced KYC) higher per partner/legal limits. Recipient must be 18+ (local majority; 19+ South Korea) and pass KYC/AML. **Origin holds from conversion finality:** Purchased PP T+30; Funded PP T+21; Promo PP T+14; mixed-source gifts/donations split proportionally with each lot carrying its own hold; donations add the 7-day decline window before the origin hold. Payout is safeguarded with the licensed partner; Aura never holds customer payout funds as operating float. **MVP conditional accrual:** at MVP, finalized gifts/donations may credit a non-withdrawable Payout Balance only if legal confirms accrual is permissible; otherwise gifting/conversion defers to Stage 2. Chargebacks/fraud/erroneous payouts may create negative Payout Balance or debt recoverable from future payouts/PP, subject to partner rules and law. No separate Aura withdrawal fee; actual processor/bank/FX fees are pass-through and disclosed before confirmation.

**Rationale:** Separating the spend-only virtual item (PP) from a withheld, EGP payout obligation keeps the CBE/e-money boundary clean, protects recipients through licensed safeguarding and KYC, and makes Stage 2 a controlled flag-flip rather than a redesign.

---

### Decision #204 — Age Gates: 18+ / Local Majority / 19+ South Korea

**Decision:** Users must be **18 years or older (or the local age of majority; 19+ in South Korea)** to buy PP (Stage 2) or send gifts/donations. Age and, where required, identity verification apply before purchase or sending. Payout Balance withdrawal recipients must also meet the age rule and pass KYC/AML at Stage 2. GTM, campaigns, and acquisition targeting must not target minors for PP purchase, gifting, or donation messaging; age gates are hard gates, not marketing preferences.

**Rationale:** Age restrictions align with minor-protection and consumer rules, app-store requirements, and the virtual-item/payout perimeter. Building the age gate into purchase, gifting, donation, and payout flows prevents underage participation and chargeback/regulatory exposure.

---

### Decision #205 — Purchased PP and Virtual Card POS Are Stage 2; Store Pricing and Refund Rules

**Decision:** **Purchased PP** and **virtual card POS** are **OFF at MVP** and licensing-gated Stage 2 features. Purchased PP (`PURCHASED_PP`) is bought through the iOS App Store, Google Play, or web checkout when enabled; age 18+/local majority/19+ South Korea; subject to spending limits, taxes, and FX disclosure. Store pricing reflects app-store commission: `In_App_Price_pre_tax = P0 ÷ (1 − store_commission_rate)`, rounded to the store's tier plus applicable taxes; e.g., P0 = EGP 100 → **EGP 142.86** at 30% and **EGP 117.65** at 15% before tax, while web avoids store commission. Purchases are generally final; refunds are for **unspent balance only** to the original payment method except where mandatory law requires otherwise. App Store/Google Play refunds are requested through the store (Aura cannot process them); web refunds go through Aura support. Spent/gifted/converted PP is generally non-refundable; chargebacks may freeze balances, create negative balances/debt, and ban the account. Purchased PP is non-expiring on a time basis while the account is open and in good standing. Virtual card POS is a semi-open prepaid instrument issued by a CBE-licensed partner, POS-only with **no cash withdrawal**, and triggers POF/cashback only at an active Aura-signed verified business merchant for eligible items; individually listed items are POF-only with no cashback; non-signed merchants complete at normal card rates with no POF/cashback.

**Rationale:** Licensing, tax, store-rule, and AML gates make both features unsafe to launch at MVP. Documenting the pricing formula and refund paths now ensures honest disclosure and a controlled Stage 2 activation.

---

### Decision #206 — Delivery Fee Split Retained: 11% Aura / 89% Rider + 100% Tips Pass-Through

**Decision:** For completed deliveries, **Aura delivery platform revenue = 11% of the delivery fee**, **rider delivery earnings = 89% of the delivery fee**, and **100% of tips pass to the rider**; tips are never Aura revenue. Delivery fees and tips are **excluded from MNS, POF, cashback, CEM, and Promo Window calculations** and must never contaminate them. Delivery fees are separate line items, never embedded in item prices. No surge pricing and no small-order penalties. Where a third-party rider (e.g., BBM) is used, the user is told before payment that times may exceed merchant-delivered orders. Merchant statements show the delivery split separately.

**Rationale:** The prior 11/89 split was not consistently propagated; retaining it with 100% tip pass-through preserves rider economics and keeps delivery a separate revenue layer, not part of transaction POF or cashback.

---

### Decision #207 — Subscription Neutrality and Retirement of Rate-Discount Claims

**Decision:** Merchant subscriptions sell software entitlements only: Free EGP 0; Growth EGP 2,500/month; Scale EGP 7,500/month; Enterprise custom (minimum target EGP 20,000/month) plus implementation/usage per contract. No subscription plan changes POF, cashback eligibility or formula, MUCM, PP class, or Promo Window. Upgrade/downgrade applies entitlements prospectively from the next billing cycle and never reprices completed transactions. The "-0.25pp / 9.75%" or similar transaction-rate discount is **retired**, as are all volume tiers and the 9.5% welcome rate. AI products are separate paid software (AI Business Assistant Core EGP 1,500/month; AI Sales & Booking EGP 3,500/month; AI Enterprise from EGP 10,000/month custom with bounded usage). Advertising remains merchant-funded, budget-capped, measurable, and labeled; sponsored discovery never alters organic ranking.

**Rationale:** Subscriptions must not undermine the category POF ladder or create hidden discount tiers. Clean entitlement-only plans are easier to sell, price, and explain.

---

### Decision #208 — Monetary Referral Architecture Permanently Retired; Non-Financial Attribution Only

**Decision:** Permanently removed from the model: referral commissions at any rate/tier, merchant-funded referral matching (MRM), platform match subsidy (PMS), referrer subscription plans/tooling, financial Referral Ledger and entries, performance/crew/crew-leader bonuses calculated from referral commission, and referral reward windows/eligibility rules. A referral/invite code may remain **only as non-financial acquisition attribution** for marketing analytics (first-touch/source measurement); it must create no transaction-level liability, credit, commission, reward, or financial-ledger entry, and lives in the analytics domain. Any future non-monetary recognition requires a separate phase decision and must not be convertible to monetary value. All GTM, UX, CX, and validation materials must treat referral as disabled; no referral metrics exist.

**Rationale:** Removing monetary referral eliminates self-referral/collusion/account-farming fraud, removes a permanent acquisition liability, and keeps growth funded by the two parties who benefit: Aura during launch and merchants thereafter.

---

### Decision #209 — Legal/Regulatory Gates Are Stage 2 Prerequisites; Fail Closed

**Decision:** The following require written legal/regulatory confirmation and, where applicable, executed licensed-partner agreements before the dependent feature goes live, and the feature fails closed until then: (1) obliged-entity allocation for program-level AML/CFT (Aura vs licensed partners, MLRO, EMLCU/SAR, record retention ≥5 years, independent audit); (2) remittance/payout perimeter and CBE/partner approvals; (3) permissibility of MVP non-withdrawable Payout Balance accrual (otherwise social conversion defers to Stage 2); (4) forfeiture/escheatment enforceability on deletion/ban/termination; (5) age-control enforceability (18+/19+ South Korea and KYC age verification); (6) store pricing/anti-steering/iOS Guideline 3.1.1 and web external purchase rules; (7) licensed issuer/remittance/PSP/card-issuer agreements; (8) KYC/AML/sanctions/PEP/adverse-media tooling and independent audit; (9) virtual card POS (CBE-licensed issuer, semi-open prepaid, tokenization, no cash withdrawal); (10) ETA/VAT treatment where applicable. Until signed, the affected feature remains OFF and is never marketed with a date.

**Rationale:** Egypt's payments, AML, consumer, privacy, and tax perimeter makes legal certainty a launch safety control, not a post-launch cleanup. Failing closed protects users and the company.

---

### Decision #210 — Phase 4 v2 Validation Protocol, Canonical VAL-011/VAL-012, and Launch_Subsidy_Budget

**Decision:** Phase 4 v2 adopts hypotheses **H1–H11** with no referral hypothesis: H8 Cashback & Platform Points Effectiveness; H9 Promo Window & Merchant-Funded Cashback Lifecycle; H10 Gift/Donation Conversion & Payout Balance; H11 Platform Economic Viability. Canonical definitions: **VAL-011 Value-Creating Transaction** = MNS ≥ EGP 150 AND PTC_Final ≥ category_floor_rate × MNS (×0.70 for individually listed) AND COMPLETED AND not refunded/charged back/fraud-flagged; **VAL-012 Merchant Incremental Value Gate** = for the majority of sufficiently active merchants, Merchant Incremental Gross Profit > Merchant Aura Economic Cost (POF + VAT on POF where applicable + gateway pass-through + merchant-funded cashback + promotion spend + subscription + other directly attributable Aura costs; no referral match). `Launch_Subsidy_Budget` pilot parameter: **EGP 250,000/month for validation Stages 1–3** (GTM Stages 0–2), up to **EGP 1,000,000/month at Stage 4 / local expansion** after evidence, **hard ceiling EGP 3,000,000/month** unless amended by Phase 3; per-merchant Aura budget EGP 50,000/month; per-user risk ceiling EGP 250,000/month and EGP 1,000,000/year. Initial pilot gates include PP Spend Rate ≥40% within 60 days, PP Redeemer Rate ≥50%, user disclosure comprehension ≥80%, pre-enable prompt review ≥60%, post-window enablement ≥40%, D30 ≥20%, 30-day activity survival ≥70%, 60-day merchant retention ≥60%. Stage-2 gated features are validated only via Stage 4B readiness (tabletop, sandbox, legal, partner); no live withdrawal, Purchased PP, POS, or offline social conversion without gates. The pilot budget setting may be reconciled in a later validation decision as long as the hard ceiling is respected.

**Rationale:** Phase 4 v1 relied on referral-effectiveness assumptions and the retired 20K cap. H1–H11 align validation to real PP/Promo/merchant-economics behavior and give the pilot clear, auditable gates and budget bounds.

---

### Decision #211 — Phase 4.1 GTM v2 Aligned to Virtual Items Policy and Phase 4 Gates

**Decision:** Phase 4.1 is rebuilt as a density-before-geography, founder-led GTM playbook aligned to Phase 4 v2 and Phase 3 v2. It maps GTM Stages 0–3 to Phase 4 Stages 1–4 (and Stage 4B separately); removes paid referral growth, referral campaigns, referral settings, and referral metrics; uses Tier 1 merchant-assisted acquisition, Tier 2 non-financial share attribution, Tier 3 organic content, Tier 4 gated paid acquisition. Merchant onboarding includes category POF, cashback funding, cost simulator, MUCM/cover-mode consent, default-off post-window cashback, Promo Window rolling-off prompt ≥30 days, disclosure quiz, and statement/dashboard walkthrough. Consumer/merchant assets must use approved PP Virtual Items disclosures, no-cap-forfeiture language, honest conversion/commission/age/Stage-2 messaging, delivery 11/89 + 100% tips pass-through, and no implied withdrawal or gated-feature dates. GTM budgets are separated: `Launch_Subsidy_Budget` (Aura Promo cashback, not marketing), GTM operating budget, and merchant-funded spend; any monetary incentive outside Phase 3 requires a Phase 3 amendment + ledger/validation design.

**Rationale:** The GTM motion must not reintroduce retired referral economics or create customer/merchant misunderstandings that Phase 4 would then have to measure and fix. Actionable scripts, campaign briefs, and gates make launch execution consistent across teams.

---

### Decision #212 — Individual Seller Exclusion from Cashback and Promo Window

**Decision:** Individually listed items (non-company sellers without commercial registration/business tax ID/VAT registration) have `seller_multiplier = 0.70` applied to the category rate (e.g., C10 vehicles 3.0% × 0.70 = 2.1%; C11 real estate 2.5% × 0.70 = 1.75%; C11 floor 0.875%). They receive **no cashback (`UCB_Gross = EGP 0`, `MUCM = EGP 0`), no Promo Window, no MUCM, and no retroactive cashback on later business reclassification** (prospective only). Individually listed scope is goods, vehicles, and real estate listings; not professional services (services imply a business). Business-like signals trigger manual review, prospective reclassification, and anti-abuse monitoring (10 individually discounted transactions or EGP 25,000 discounted MNS per user per month before review). Businesses must not use individual classification to reduce fees or obtain cashback-free treatment. GTM must not promise cashback/Promo/MUCM to individual sellers.

**Rationale:** The 0.70× multiplier already reduces POF for informal sellers; excluding them from cashback/Promo keeps the Aura-funded window tied to verified business merchants and closes misclassification and gaming paths.

---

**End of Reasons & Decisions — v2 Alignment (December 19, 2026)**

*Document history: legacy decisions retained as historical record; inline status notes mark supersession/retirement; unified v2 decisions #197–#212 align the implementation of the PP-Integrated Virtual Items Policy Edition across the documentation suite; decision #213 adds the separate Phase 7.4.1 schema reconciliation gate before Phase 7.5 consumer slices.*

---

# Phase 7.x Implementation Alignment Decisions — December 22, 2026

### Decision #213 — Separate Schema Reconciliation Gate (Phase 7.4.1) Before Consumer Slices

**Decision:** Add **Phase 7.4.1 — Schema Reconciliation & Migration Baseline (Track B)** as a separate prerequisite between Phase 7.4 setup and Phase 7.5 consumer slices. The legacy Phase 7.4 12-table SQL starter is historical, non-deployable setup scaffolding and must not be applied or extended as the feature schema. Existing migrations must be inventoried and reconciled against Phase 3 v2, Phase 5.1 v2, and Phase 7.1 (with Phase 8 §§8.2–8.6 for people behavior). Use reviewed forward migrations when a migration has already been applied; separate auth/business foundation, discovery, and people migrations; preserve server authority, explicit grants plus RLS, database-time story expiry and presence, server-controlled roles/verification/ownership, private media, and no financial/referral/Stage-2 schema ahead of its phase. Phase 7.5 Checkpoint 0 becomes the handoff verification for the Phase 7.4.1 baseline rather than the place where reconciliation is first performed.

**Rationale:** The historical 12-table starter contains unsafe policies and retired model elements (including a referrer role and client-writable role, verification, and story active fields). Isolating reconciliation as its own reviewed migration phase prevents consumer screens from being built on the wrong schema, makes authorization tests a clear gate, and preserves a clean handoff to Phase 7.5.

---

# Product Expansion Decisions — January 2, 2027

### Decision #214 — Additive Real-Life Product Expansion: Random, Play, Group Events, Date, Sell/Buy, Hire/Get Hired, and the Core Monetization Principle

**Decision:** Expand Aura **additively** — no existing layer (entertainment map/stories, business discovery, commerce "Link", PP cashback/Promo Window, gifts/donations, subscriptions, advertising, AI) is cancelled or replaced. The expanded core loop is:

```text
Entertain → Random → Play · Group Event · Date → Sell · Buy · Hire / Get Hired → Reward → Return (to real life)
```

under the north-star principle that Aura makes people **more productive and moves them into real-life activity**, rather than maximizing screen time. **Entertain** remains the existing no-scrolling map of 24h-active people stories. **Random** is bounded one-at-a-time serendipitous navigation (server-selected single nearby item from the user's category preferences and filters — a person story/live, group event, game, restaurant discount, individual-seller product, or task/job offer), never an infinite feed or autoplay chain; the tiredness pause (Phase 3 §24.3) still applies, and **Date is never served via Random**.

**Core Monetization Principle (applies to all features):** every core consumer feature includes a free usage limit; at the limit the user chooses (a) a platform subscription unlocking expanded/unlimited access across all features, or (b) a one-time per-use fee for that feature. Businesses get the same pattern on premium features: limited-time trial, then tier upgrade or per-use fee (configured in the business console). All limits, counters, and entitlement checks are server-side; amounts are Phase 3 registry parameters defined in the economics update batch. A consumer subscription buys **usage access only** and never changes POF, cashback, MUCM, PP class, or any Promo Window.

**Feature rulings:**

- **Play (map games).** Two classes. *Regular* games are user-created: **2 creations/day free**; beyond that the creator needs subscription entitlement or pays a **per-game creation fee** (the fee buys creation access). **Participation is always free and unlimited** — the limit counts creations, never joining, and participants pay no joining fee. Normal users cannot create sponsored games and cannot challenge for money; user-vs-user PP/money wagering is **deferred to Stage 2, fail-closed OFF, pending a written legal opinion**. *Sponsored* games are created **only** by an organization, a business, or the platform (e.g. a padel-court owner running a tournament whose winner receives a coupon for two free games; a certified club awarding a medal): entry is always free, never counts toward any limit, is visually distinct on the map and in its dedicated game-mode screen, and prizes are sponsor-funded (money, coupons, medals, physical prizes from certified organizers). A sponsor can never fund a user-created game — class is decided by creator type plus prize funding, server-verified. Gameplay is real-world and GPS/voice based (e.g. live-visible race to a creator-set finish line; asymmetric Hide-and-Seek where the hunter sees the prey but not vice versa), with game-session-scoped location consent that expires at game end, mute/block/report, instant exit, and location discarded at game end. Anti-stalking and limit-evasion (multi-account) safeguards are mandatory.
- **Group Events.** Person-hosted real-life meetups at a place/time (café, park, compound). **2 hosted events/month free** (the cap counts hosting/creating; joining is free), then subscription or per-event fee.
- **Date.** Paid meetup feature under a strict safety gate: **18+ hard-gated server-side**, a user-chosen **trusted contact** (parent, sibling, friend, relative — any person the user trusts) must be an Aura user who accepts the supervision invite and can view the user's live location **only during the event window**; the user can stop sharing at any time. **2/month free**, then subscription or per-meetup fee. Pricing never overrides the safety gate. Date requires product/legal safety sign-off before launch (deadline-gated like Stage 2 features).
- **Sell / Buy.** Person-to-person sale of owned items (phone, laptop, car, etc.) extends the existing individual-seller model (Phase 3 §3.3: POF ×0.70, no cashback, no Promo Window); buying from merchants remains the existing commerce flow.
- **Hire / Get Hired.** A normal user posts any task/job with a bid amount in **EGP held in escrow** (payment rails, not PP). A business posts jobs (waiter, customer support, receptionist, etc.) and pays a **fixed fee per successfully hired applicant**, configured in the business console. Applicant-side access is free.
- **Reward.** Existing cashback and live gifts remain, joined by sponsored-game prizes and **non-financial follower-unlock milestones** (badges/eligibility via the verified-follower definition, `IDT-015`). Followers are never bought or sold.

**Staging:** Entertain is `FND` (unchanged). Random, Group Events, and C2C Sell/Buy target the `MVP` band in later roadmap phases. Play (non-wagering) follows the events infrastructure. Date and any wagering are legal/safety-gated fail-closed. Phase 7.4.1/7.5 gain **no** new feature schema or slices until the Phase 3/5.1 rule batches for each feature are reviewed.

**Impact matrix (Step 1 of execution):**

| Phase document | Change |
|---|---|
| Phase 1 | Expanded loop + layers (this batch) |
| Phase 2.1 | Actors, domains, journeys, priorities (this batch) |
| Phase 8 | New §§8.10–8.16 product rules (this batch) |
| Phase 2 / 4 / 4.1 | Hypotheses and productive-action metrics (later batch) |
| Phase 3 / 3.1 | Core Monetization Principle + per-feature economics registry (later batch) |
| Phase 5 / 5.1 / 5.2 | `GAME/EVNT/DATE/C2C/JOB` rules, entitlement counters, CX scripts (later batch) |
| Phase 6 / 6.1 | Random/UI, game mode, trusted-contact, console fee/trial UX (later batch) |
| Phase 7 / 7.1 / 7.2 | Voice/GPS services, domain boundaries, roadmap staging (later batch) |
| Phase 7.4.1 / 7.5 | Deferral notes only; no schema/slice changes now (later batch) |
| System design/ 01–03 | Resume after phase batches; then Zoom 2/3 |

**Rationale:** The original loop optimized for screen entertainment with optional commerce. The founder direction is to keep that layer and add *real-life* utility — serendipitous nearby discovery, physical play, gatherings, supervised dating, C2C trade, and work — monetized uniformly through free limits plus subscription-or-per-use, which also gives every feature a consistent entitlement model. Play and Date carry the highest safety/legal risk (live asymmetric location, voice with strangers, paid meetups, wagering), so they are explicitly fenced by creator-type rules, session-scoped consent, age/trusted-contact gates, and fail-closed staging rather than being launched on the same footing as the existing people layer.
