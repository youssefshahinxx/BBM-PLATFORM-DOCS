# Aura — Phase 6: User Experience (UX) — Detailed Specification

**Date:** September 25, 2026
**Document Status:** Locked Specification
**Parent Document:** Phase 5.1 — Technical Product Rules
**Previous Phase:** Phase 5 — Commercial & Product Rules
**Next Phase:** Phase 6.1 — Business Experience (UX) — Detailed Specification
**Related Documents:** Phase 1 — Product Strategy & Technical Definition; Phase 2.1 — Product Definition, Validation & Specification; Phase 3 — Business Model & Economics; Phase 3.1 — Monetization Architecture & Revenue Sources; Phase 4 — Validation Framework & Success Metrics; Phase 4.1 — Go-to-Market Strategy

---

# 1. Purpose

Phase 6 defines the detailed **consumer-facing user experience** of Aura.

It translates the product definition and technical rules into:

* information architecture,
* navigation,
* screen hierarchy,
* interaction patterns,
* states,
* user journeys,
* component behavior,
* content hierarchy,
* feedback patterns,
* accessibility requirements,
* and UX acceptance criteria.

This document defines **how the user experiences Aura**.

It does not define:

* merchant UX,
* database schema,
* infrastructure,
* implementation architecture,
* exact framework APIs,
* or source-code structure.

Merchant-facing UX is defined in:

> **Phase 6.1 — Business Experience (UX) — Detailed Specification**

---

# 2. UX Product Principle

Aura must communicate one idea immediately:

> **Discover what's worth doing, buying, visiting, or experiencing around you right now.**

The experience should therefore prioritize:

```text
Context
→
Relevance
→
Understanding
→
Action
→
Confidence
→
Transaction
→
Reward
```

The user should not need to understand Aura's internal business model to use the product successfully.

---

# 3. UX Principles

## UX-001 — Map First

The Map is the default home surface.

---

## UX-002 — Local Relevance First

Nearby and currently relevant content receives stronger visual priority than generic content.

---

## UX-003 — Actionable Discovery

A user should be able to move from discovery to an appropriate action without unnecessary navigation.

---

## UX-004 — Progressive Disclosure

Show the information required for the current decision first.

Detailed information appears progressively.

---

## UX-005 — One Primary Action

A screen should have one visually dominant primary action whenever a primary user objective exists.

---

## UX-006 — Explain Before Commitment

Before a user commits to:

* payment,
* booking,
* claiming,
* redemption,
* or reward spending,

the relevant terms must be understandable.

---

## UX-007 — No Hidden Financial Surprises

The user should see the amount they are expected to pay before payment confirmation.

---

## UX-008 — Reward Transparency Without Formula Complexity

Users see actual reward amounts rather than Aura's internal financial formulas.

---

## UX-009 — Organic Discovery Integrity

Sponsored content must remain distinguishable from organic discovery.

---

## UX-010 — Recoverable Errors

UX errors should explain:

1. what happened,
2. whether anything was saved,
3. what the user can do next.

---

## UX-011 — Persistent Orientation

Users should always understand:

* where they are,
* what they are viewing,
* and how to return to their previous context.

---

## UX-012 — Trust Before Conversion

The interface must communicate:

* business identity,
* relevant terms,
* payment state,
* fulfillment state,
* and reward state.

---

# 4. Consumer Information Architecture

Aura is organized around five primary surfaces:

```text
Discover
Business
Social
Explore
User
```

Primary navigation:

```text
┌──────────────────────────────────────┐
│                Content               │
│                                      │
│          Current Surface             │
│                                      │
├──────────────────────────────────────┤
│ Discover │ Explore │ Social │ User  │
└──────────────────────────────────────┘
```

Business pages are contextual destinations rather than permanent primary-navigation tabs.

---

# 5. Navigation Model

## 5.1 Primary Navigation

The consumer application uses a bottom navigation model.

Recommended structure:

| Tab          | Purpose                                       |
| :----------- | :-------------------------------------------- |
| **Discover** | Nearby map and live activities                |
| **Explore**  | Broader discovery                             |
| **Social**   | Followed businesses and social content        |
| **User**     | Profile, rewards, orders, referrals, settings |

The Business surface is accessed contextually from:

* activities,
* search,
* Explore,
* Social,
* saved content.

---

# 5.2 Discover

Default tab at application launch after onboarding.

Contains:

* map,
* activity pins,
* search entry,
* filters,
* location context,
* optional nearby activity list.

---

# 5.3 Explore

Contains:

* trending,
* near you,
* recommended,
* categories,
* recently active opportunities.

---

# 5.4 Social

Contains:

* followed businesses,
* merchant posts,
* commerce-enabled posts,
* interactions.

---

# 5.5 User

Contains:

* profile,
* reward balance,
* orders,
* saved activities,
* followed businesses,
* referrals,
* notifications,
* settings,
* support.

---

# 6. Global UX Structure

The application should consistently use:

```text
App Bar
    ↓
Context
    ↓
Primary Content
    ↓
Primary Action
    ↓
Persistent Navigation
```

Context-dependent surfaces may use:

* bottom sheets,
* full-screen detail pages,
* modal confirmation,
* inline states.

---

# 7. Onboarding

# 7.1 Splash Screen

Purpose:

Establish Aura identity while the application initializes.

Content:

```text
AURA
What's happening around you?
```

The splash screen should transition automatically into onboarding or the main application.

---

# 7.2 Welcome Screen

Primary message:

> **What's happening around you?**

Secondary explanation:

> Discover businesses, activities, products, services, and experiences near you.

Primary CTA:

> **Get Started**

Secondary action:

> **Log In**

---

# 7.3 Account Creation

Supported initial account flow:

```text
Get Started
→
Phone / Email
→
Verification
→
Basic Profile
→
Location
→
Discover
```

The account creation process should avoid unnecessary questions before the user reaches discovery.

---

# 7.4 Location Permission

Explain the value before requesting operating-system permission.

Example:

> **See what's around you**
> Aura uses your location to show relevant businesses and activities nearby.

Actions:

```text
Allow Location
Choose Location Manually
Not Now
```

The user may continue with manual location.

---

# 7.5 Manual Location

Users may search for or select:

* city,
* district,
* neighborhood,
* map position.

Manual location becomes the active discovery context until replaced.

---

# 8. Permission States

Location may have:

```text
AVAILABLE
DENIED
RESTRICTED
MANUAL_LOCATION
```

The UX must not repeatedly interrupt users who have denied location access.

---

# 9. Discover — Map Screen

The Map is Aura's primary screen.

## 9.1 Layout

Conceptually:

```text
┌─────────────────────────────────────┐
│ Location / Search                   │
├─────────────────────────────────────┤
│                                     │
│                                     │
│                MAP                  │
│                                     │
│      ●       ◉       ●              │
│            ◉                        │
│                                     │
│                          [Locate]   │
│                                     │
├─────────────────────────────────────┤
│ Filter / Nearby Activities          │
├─────────────────────────────────────┤
│ Discover │ Explore │ Social │ User │
└─────────────────────────────────────┘
```

Exact visual design belongs to implementation/design iteration.

---

# 9.2 Map State

Each business/activity may visually communicate:

### Normal

No currently highlighted active activity.

### Active

Merchant has an active discoverable activity.

### Limited

The activity has limited remaining participation/capacity.

Sponsored status must be represented separately.

---

# 9.3 Map Interaction

Users can:

* pan,
* zoom,
* select pins,
* recenter,
* open filters,
* search,
* change discovery area.

---

# 9.4 Pin Selection

Tapping a pin opens an activity preview rather than immediately leaving the map.

This preserves map context.

---

# 10. Activity Preview Bottom Sheet

The activity preview is the primary bridge between map discovery and detail.

It contains:

* business name,
* category,
* rating where available,
* distance,
* activity title,
* primary value proposition,
* price or discount,
* remaining availability where applicable,
* activity validity,
* primary CTA,
* secondary CTA.

Example:

```text
Pizza House
★★★★☆ 4.7 · 1.2 km

40% OFF Large Pizza

EGP 120 → EGP 72

18 claims remaining

[Claim Offer]
[View Business]
```

---

# 10.1 Activity Preview Actions

### Primary

Depends on activity type:

* Buy
* Claim
* Book
* Reserve

### Secondary

* View Business
* Save
* Share

---

# 10.2 Activity Preview Dismissal

Users can:

* swipe down,
* tap outside where appropriate,
* use system back.

Returning to the map preserves the previous viewport.

---

# 11. Activity Detail

Activity detail provides the information required before taking action.

Sections:

```text
Activity Header
↓
Value Proposition
↓
Commercial Details
↓
Eligibility
↓
Availability
↓
Business Information
↓
Primary Action
```

---

# 11.1 Commercial Information

Where applicable:

* original price,
* current price,
* discount,
* minimum spend,
* participation conditions.

Reward information may show the **actual expected EGP cashback**, but internal percentage calculations are not exposed.

---

# 11.2 Availability

Examples:

```text
18 remaining
Limited availability
Available today
Available until Friday
```

Countdowns may be used for genuinely time-sensitive activity states.

Countdowns are not the default visual mechanic for every activity.

---

# 11.3 Eligibility

Eligibility should be expressed in plain language.

Example:

> Available to first-time customers.

or:

> Minimum purchase: EGP 400.

---

# 11.4 Activity State Messages

Examples:

### Active

> Available now

### Limited

> Limited availability

### Expired

> This activity has ended

### Suspended

> This activity is currently unavailable

---

# 12. Business Page

The Business page is the merchant's permanent consumer-facing storefront.

## 12.1 Header

Contains:

* business name,
* category,
* rating,
* verified state where applicable,
* location,
* distance,
* operating status,
* contact actions.

---

# 12.2 Business Navigation

The page may contain sections such as:

```text
Overview
Activities
Menu / Products
Services
Social
About
```

Exact tab selection depends on available merchant content.

Empty sections should not be displayed.

---

# 12.3 Business Header Actions

Possible actions:

* Follow
* Share
* Directions
* Call / Contact
* View active activity

The primary action depends on merchant context.

---

# 12.4 Business Activities

Active activities appear prominently near the top of the page.

The user should not have to search for current commercial opportunities.

---

# 12.5 Business Catalog

Catalog is grouped by:

* product category,
* service category,
* merchant-defined menu category.

Items show:

* name,
* image where available,
* description,
* price,
* availability.

---

# 13. Product Detail

A product detail page contains:

* image,
* product name,
* description,
* price,
* availability,
* related activity where applicable,
* purchase action.

Optional:

* quantity,
* modifiers,
* package association.

---

# 14. Service Detail

A service detail page contains:

* service name,
* description,
* price,
* duration,
* availability,
* booking action.

The interface should make appointment selection understandable before checkout.

---

# 15. Package Detail

Packages show:

* included items,
* combined price,
* individual value where applicable,
* package conditions,
* purchase/book action.

---

# 16. Search Experience

Search is available from the major discovery surfaces.

Search can find:

* businesses,
* activities,
* products,
* services.

---

# 16.1 Search Entry

The search field should use intent-oriented placeholder text.

Examples:

> Search businesses, offers, services...

or:

> What are you looking for?

---

# 16.2 Search Results

Results should be grouped or clearly differentiated by content type.

Example:

```text
Activities
Businesses
Products
Services
```

---

# 16.3 Search Empty State

Example:

> **Nothing found nearby**

Secondary guidance:

> Try a different search or expand your area.

Actions:

```text
[Expand Area]
[Change Search]
```

---

# 17. Filters

Users may filter by:

* category,
* price range,
* activity type,
* distance.

Additional filters can be introduced after validation.

---

# 17.1 Filter UX

Filters should display current state.

Example:

```text
Category: Food
Distance: 2 km
Price: EGP 100–300
```

The user can:

* apply,
* clear individual filters,
* clear all.

---

# 18. Explore

Explore is the broader discovery surface.

Primary modules:

```text
Trending
Near You
Recommended
Categories
Recently Active
```

The exact modules may change according to available inventory.

---

# 18.1 Trending

Shows opportunities with meaningful current engagement.

Trending should not simply mean "most viewed historically."

---

# 18.2 Near You

Prioritizes geographic proximity.

---

# 18.3 Recommended

Personalized using approved first-party signals.

Possible signals:

* saves,
* follows,
* previous transactions,
* category preferences,
* current location.

---

# 18.4 Recently Active

Surfaces newly published or meaningfully updated opportunities.

---

# 19. Social Experience

The Social surface presents posts from followed businesses and selected recommendations.

Content may contain:

* text,
* image,
* activity reference,
* product reference,
* service reference,
* CTA.

---

# 19.1 Social Post Card

Example:

```text
Pizza House
2h

New family meal available tonight.

[Image]

EGP 280

[View]
```

---

# 19.2 Social Actions

Users can:

* like,
* comment,
* save related activity,
* follow/unfollow,
* share,
* open commerce CTA.

---

# 19.3 Commerce-Enabled Post

A commerce CTA must lead directly to the relevant action.

Example:

```text
[Book Now]
```

opens the booking journey rather than merely opening the business profile.

---

# 20. Comments

Comments are public.

Users can:

* open comments,
* create comments,
* report content,
* view merchant responses.

---

# 20.1 Comment States

```text
Posting
Posted
Failed
Pending Review
Removed
```

---

# 20.2 Comment Error

Example:

> Couldn't post your comment.

Actions:

```text
[Try Again]
```

---

# 21. Save Experience

Saving creates a lightweight relationship with the activity.

When saved:

> Saved

When unsaved:

> Removed from Saved

The interaction should not force navigation away from the current screen.

---

# 22. Follow Experience

Following a business:

```text
Follow
→
Following
```

The user receives that business's content through the Social surface and approved notifications.

---

# 23. Share Experience

Sharing opens the operating system's native share interface where supported.

Aura attaches a trackable destination.

The user should not be forced to copy links manually unless required.

---

# 24. User Profile

The User surface contains the user's personal Aura state.

Primary sections:

```text
Profile
Rewards
Orders
Saved
Following
Referrals
Notifications
Settings
Support
```

---

# 25. Reward Wallet

The reward area shows:

```text
Available Cashback
Pending Rewards
Recent Activity
```

Example:

```text
Cashback
EGP 246.50

Available
EGP 210.00

Pending
EGP 36.50
```

The interface should prioritize actual EGP amounts.

---

# 25.1 Reward Transaction

Each reward entry can display:

* amount,
* source merchant,
* transaction date,
* status,
* whether available/pending/reversed.

---

# 25.2 Reward Spend

When cashback is usable during checkout, the user sees:

```text
Available Cashback: EGP 210.00

Use Cashback
[ Toggle ]

Applied
− EGP 50.00
```

The UI must make clear how much cashback is being used.

---

# 26. Cashback Information

The user should be able to understand:

* how much cashback was earned,
* when it became available,
* where it came from,
* how it was spent,
* and when it was reversed.

The user does not need to see the internal 45%-of-POF formula.

---

# 27. Referral Experience

The referral section includes:

```text
Your Referral Link
Referral Activity
Merchant Progress
Earnings
```

---

# 27.1 Referral Dashboard

Example:

```text
Referral Activity

12 successful referrals

Pizza House
Active
8 / 10

Beauty Studio
Champion
25 / 25
```

The exact commission percentage is not displayed in the user-facing experience.

Actual EGP earnings are displayed.

---

# 27.2 Referral Sharing

Primary action:

> **Share Your Referral**

Secondary:

> Copy Link

The experience should prioritize native sharing.

---

# 27.3 Referral Progress

Progress should be expressed in behavioral terms.

Example:

> 8 of 10 successful referrals

rather than exposing the underlying economic rate.

---

# 28. Orders

The Orders section is the user's transaction history.

Each order displays:

* merchant,
* order number,
* date,
* amount,
* status,
* activity/product,
* reward where applicable.

---

# 28.1 Order States

```text
Payment Pending
Paid
Processing
Ready
Completed
Refunded
Disputed
Cancelled
```

Only applicable states are displayed for the order type.

---

# 28.2 Order Detail

Order detail contains:

* merchant,
* purchased items,
* price,
* discount,
* total paid,
* transaction status,
* redemption instructions,
* reward outcome,
* support action.

---

# 29. Checkout

Checkout is designed around confidence and clarity.

Structure:

```text
Items
↓
Quantity
↓
Discount
↓
Payable Total
↓
Reward Information
↓
Payment Method
↓
Confirm
```

---

# 29.1 Checkout Principles

The user must know:

* what they are buying,
* from whom,
* how much they pay,
* what reward they receive,
* and what happens next.

---

# 29.2 Checkout Button

The CTA must state the action and amount.

Example:

> **Pay EGP 120**

rather than:

> Continue

---

# 29.3 Payment Method

Payment methods are presented according to provider availability.

The user cannot select an unavailable payment method.

---

# 29.4 Payment Processing

During payment:

```text
Processing payment...
```

The user should not be encouraged to initiate another payment while the current payment is being resolved.

---

# 30. Payment Success

After verified payment success:

```text
Payment Successful

Order #A12345

EGP 120

[View Order]
```

Reward information may be shown where applicable.

---

# 31. Payment Failure

Example:

> **Payment couldn't be completed**

Possible actions:

```text
[Try Again]
[Choose Another Payment Method]
```

The UI must not state that the payment succeeded when provider confirmation is unavailable.

---

# 32. Payment Pending / Unknown State

Example:

> **We're checking your payment**

> Please don't pay again yet.

Actions:

```text
[View Order]
```

This state prevents duplicate payment attempts.

---

# 33. Booking Experience

For services:

```text
Service
→
Date
→
Time
→
Booking Details
→
Checkout
→
Confirmation
```

---

# 33.1 Available Slot

Slots should clearly communicate:

* date,
* time,
* remaining capacity where relevant.

Unavailable slots are visibly disabled.

---

# 34. Reservation Experience

For reservation-based activities:

```text
Activity
→
Date / Time
→
Quantity
→
Reservation Details
→
Confirm
```

Where payment is required, the user continues into checkout.

---

# 35. Claim Experience

Claim flow:

```text
Activity
→
Claim
→
Eligibility Check
→
Confirmation
→
Redemption / Fulfillment
```

---

# 35.1 Claim Confirmation

Example:

> **Offer claimed**

> Show this code at Pizza House.

```text
QR CODE

Claim ID: AH8294
```

---

# 36. Redemption Experience

Primary redemption model:

```text
QR Code
```

Fallback:

```text
Merchant-assisted manual redemption
```

---

# 36.1 QR Presentation

The QR experience must show:

* merchant,
* activity/order,
* status,
* expiration/validity where applicable.

Example:

> **Ready to Redeem**

> Show this QR code to Pizza House.

---

# 36.2 Redeemed State

After successful redemption:

> **Redeemed**

with:

* timestamp,
* merchant,
* order/activity reference.

A successfully redeemed item cannot be presented as available again unless multi-use behavior is explicitly supported.

---

# 37. Refund Experience

The user can request a refund through the order where eligible.

The interface displays:

* refund eligibility,
* relevant deadline,
* refund amount,
* reward reversal consequences where applicable.

---

# 37.1 Refund Confirmation

Before submission:

> Request refund?

> This may reverse the cashback or referral rewards associated with this transaction.

Primary:

> **Confirm Refund Request**

Secondary:

> Cancel

---

# 37.2 Refund State

```text
Refund Requested
Refund Processing
Refunded
Refund Rejected
```

---

# 38. Reward Reversal UX

If a transaction is refunded after reward credit:

> **Cashback adjusted**

The user should see:

* original reward,
* reversed amount,
* reason,
* resulting balance.

The system should avoid language that suggests the reward was deleted without explanation.

---

# 39. Notifications Center

The User surface includes a notification center.

Categories:

```text
Transactions
Rewards
Businesses
Referrals
Promotions
Account
```

---

# 39.1 Notification Priority

Transactional information takes priority over promotional information.

---

# 39.2 Promotional Notifications

Promotional notifications should be visually distinguishable from critical transaction notifications.

Users must have appropriate control over promotional notifications.

---

# 40. Empty States

Every major collection needs a meaningful empty state.

## Saved

> **Nothing saved yet**

> Save activities you want to come back to.

CTA:

> **Discover Nearby**

---

## Following

> **You're not following any businesses yet**

CTA:

> **Explore Businesses**

---

## Orders

> **No orders yet**

CTA:

> **Start Exploring**

---

## Rewards

> **No rewards yet**

> Your cashback will appear here after eligible transactions.

---

## Referrals

> **No referral activity yet**

CTA:

> **Start Sharing**

---

# 41. Loading States

Loading should preserve context wherever possible.

Preferred behavior:

* skeletons for structured content,
* map loading indicator,
* button progress state,
* inline refresh state.

Avoid blank screens without explanation.

---

# 42. Error States

Errors are classified as:

### Recoverable

Example:

> Couldn't load activities.

CTA:

> Retry

### Action Error

Example:

> Your payment couldn't be completed.

CTA:

> Try Again

### Permission Error

Example:

> Aura needs access to your location to show nearby results.

CTA:

> Enable Location

### System Error

Example:

> Something went wrong.

CTA:

> Try Again

---

# 43. Offline and Weak Connectivity

Where practical:

* previously loaded content remains visible,
* saved items remain accessible,
* local UI interactions can queue where permitted,
* financial actions require current connectivity.

The user must never be shown a false transaction success because of connectivity loss.

---

# 44. Search / Discovery Failure

When discovery cannot retrieve fresh results:

> **We couldn't refresh nearby activities**

The previous valid content may remain visible with a freshness indication.

---

# 45. Accessibility

Aura UX must support:

* readable text,
* sufficient contrast,
* scalable text,
* accessible touch targets,
* screen-reader labels,
* non-color-only state communication,
* meaningful focus order,
* reduced-motion support where applicable.

Icons cannot be the only communication mechanism for critical information.

---

# 46. Touch Targets

Interactive controls should provide comfortable touch areas.

Primary actions should be visually and physically easier to activate than secondary controls.

Destructive actions must not sit immediately adjacent to primary confirmation actions without adequate differentiation.

---

# 47. Typography Hierarchy

The visual hierarchy should consistently distinguish:

```text
Page Title
Section Title
Business Name
Activity Title
Key Value
Supporting Information
Metadata
```

The most important commercial fact should be visually obvious.

---

# 48. Color and State Semantics

Color should support but not independently define:

* success,
* warning,
* error,
* active,
* limited,
* unavailable,
* sponsored.

The same state must have a textual or structural representation.

---

# 49. Motion

Motion should:

* reinforce state change,
* preserve spatial continuity,
* provide feedback,
* avoid unnecessary decoration.

Recommended areas for motion:

* map pin activation,
* bottom-sheet transitions,
* saved/followed feedback,
* checkout state,
* reward credit animation.

Motion must not delay critical actions.

---

# 50. Accessibility for Map

Map interactions must have a non-map alternative.

Users should be able to access nearby results as a list or equivalent accessible representation.

The product must not make the map the only way to understand nearby opportunities.

---

# 51. User Trust Signals

Trust-sensitive screens should expose useful signals such as:

* verified merchant status,
* rating,
* location,
* fulfillment status,
* payment confirmation,
* reward status,
* transaction history.

These signals must never be fabricated or implied where unavailable.

---

# 52. Sponsored Content UX

Sponsored content must be explicitly identifiable.

Example:

```text
Sponsored
Pizza House
```

The label must remain visible enough to distinguish sponsorship from organic discovery.

---

# 53. Organic Ranking UX

The user should experience organic discovery as naturally relevant.

Aura should not expose unnecessary ranking complexity.

Merchant payment should not visually imply that paid placement is the same thing as organic recommendation.

---

# 54. Merchant AI UX

Where enabled, the Business AI Assistant appears as a contextual business interaction.

Example:

```text
Ask Pizza House

"What vegetarian options do you have?"
```

The UI must identify the assistant as AI.

---

# 54.1 AI Entry

AI can be entered through:

* business page,
* product/service context,
* dedicated merchant assistant button.

---

# 54.2 AI Conversation

The interface includes:

* conversation history,
* user message,
* AI response,
* optional suggested questions,
* escalation option.

---

# 54.3 AI Limitation

When the AI cannot reliably answer:

> **I'm not sure based on the business information I have.**

Action:

> **Contact the Business**

or:

> **Ask a Human**

---

# 54.4 AI Action Confirmation

Where AI can initiate booking/order workflows:

```text
AI Suggestion
↓
Review
↓
User Confirmation
↓
Action
```

The user must remain in control of the consequential action.

---

# 55. User Settings

Settings include:

```text
Account
Location
Notifications
Privacy
Language
Appearance
Payments
Rewards
Security
Support
```

Only settings applicable to the current account are shown.

---

# 56. Language

Initial languages:

* Arabic
* English

The interface must support localization without changing the business logic.

---

# 56.1 Arabic UX

Arabic should be treated as a first-class interface rather than a literal translation layer.

The UI must support:

* right-to-left layout,
* Arabic numerals where appropriate,
* localized dates,
* localized text direction,
* mixed Arabic/English content,
* merchant-generated Arabic content.

---

# 57. Currency Presentation

MVP currency is EGP.

Examples:

```text
EGP 120
EGP 1,250.00
```

Actual formatting is standardized across the application.

Users should not be exposed to unnecessary internal financial precision.

---

# 58. User Safety and Reporting

Users can report:

* businesses,
* activities,
* posts,
* comments,
* inappropriate content,
* misleading information.

The report flow should be short.

```text
Report
→
Reason
→
Submit
→
Confirmation
```

---

# 59. Support

Support is available from:

* order details,
* AI sessions,
* account settings,
* disputed interactions.

Support requests retain the relevant context where technically permitted.

---

# 60. Deep Links

Aura links should support direct opening of:

* business,
* activity,
* product,
* service,
* post,
* referral,
* order.

If the user is not authenticated:

```text
Deep Link
→
Authentication
→
Return to Original Destination
```

The original destination should be preserved where possible.

---

# 61. Universal User Journey

The preferred end-to-end experience is:

```text id="q9xg27"
OPEN AURA
    ↓
DISCOVER
    ↓
ACTIVITY
    ↓
EVALUATE
    ↓
BUSINESS
    ↓
PRODUCT / SERVICE / OFFER
    ↓
CHECKOUT
    ↓
PAYMENT
    ↓
CONFIRMATION
    ↓
FULFILLMENT / REDEMPTION
    ↓
REWARD
    ↓
RETURN
```

The application should minimize unnecessary transitions between these stages.

---

# 62. Core Journey — Discovery to Purchase

```text
Map
 ↓
Active Pin
 ↓
Activity Preview
 ↓
Activity Detail
 ↓
Product
 ↓
Checkout
 ↓
Pay
 ↓
Success
 ↓
Reward
```

---

# 63. Core Journey — Discovery to Booking

```text
Map
 ↓
Activity
 ↓
Business
 ↓
Service
 ↓
Date / Time
 ↓
Checkout
 ↓
Payment
 ↓
Booking Confirmation
```

---

# 64. Core Journey — Claim

```text
Map
 ↓
Activity
 ↓
Claim
 ↓
Eligibility
 ↓
Claim Confirmation
 ↓
QR
 ↓
Redeem
```

---

# 65. Core Journey — Referral

```text
Personal Purchase
 ↓
Referral Eligibility
 ↓
Referral Dashboard
 ↓
Share
 ↓
Referred User
 ↓
Qualifying Transaction
 ↓
Reward
```

---

# 66. Core Journey — Repeat Usage

```text
Previous Transaction
 ↓
Reward
 ↓
Notification / Followed Business
 ↓
New Activity
 ↓
Discovery
 ↓
New Transaction
```

---

# 67. UX Validation Requirements

The UX must be tested against the Phase 4 validation framework.

The core questions are:

### Comprehension

Can the user understand the activity?

### Relevance

Does the user recognize why the activity is being shown?

### Action

Can the user easily determine what to do next?

### Commerce

Can the user complete the transaction without unnecessary friction?

### Reward

Does the user understand the resulting reward?

### Retention

Does the experience create a reason to return?

---

# 68. UX Success Metrics

Initial UX metrics include:

```text
Activity View Rate
Meaningful Action Rate
Checkout Start Rate
Payment Completion Rate
Transaction Completion Rate
Save Rate
Follow Rate
Search Success Rate
D7 Retention
D30 Retention
```

These are measured according to Phase 4 metric definitions.

---

# 69. UX Funnel

The principal consumer funnel is:

```text
Discovery Impression
      ↓
Activity View
      ↓
Meaningful Action
      ↓
Checkout
      ↓
Payment
      ↓
Completed Transaction
      ↓
Reward
      ↓
Repeat Usage
```

A major UX change should be evaluated against this funnel rather than one isolated interaction metric.

---

# 70. UX Guardrail Metrics

A UX change should also monitor:

* abandonment,
* errors,
* refund rate,
* support requests,
* notification opt-outs,
* fraud indicators,
* user complaints.

A higher conversion rate is not sufficient if it produces materially worse trust or operational outcomes.

---

# 71. UX Component System

The initial component family should include:

```text
App Bar
Bottom Navigation
Search Bar
Map
Map Pin
Activity Card
Activity Bottom Sheet
Business Card
Business Header
Catalog Card
Product Card
Service Card
Package Card
CTA Button
Filter Chip
Status Badge
Reward Balance
Order Card
Order Timeline
QR Redemption View
Notification Item
Comment Card
Post Card
Referral Progress
Empty State
Error State
Loading State
Confirmation Modal
```

Components should be designed for reuse while allowing content-specific variations.

---

# 72. Component State Requirements

Interactive components should support:

```text
Default
Pressed
Selected
Loading
Success
Disabled
Error
Unavailable
```

Financial components may also require:

```text
Pending
Confirmed
Reversed
```

---

# 73. Modal Rules

Modals should be reserved for:

* confirmation,
* destructive actions,
* important warnings,
* focused actions that cannot safely be completed inline.

Routine browsing should use pages or bottom sheets.

---

# 74. Bottom Sheet Rules

Bottom sheets are appropriate for:

* activity previews,
* map-context information,
* filter controls,
* lightweight selection.

They should not contain long multi-step forms.

---

# 75. Primary CTA Rules

The primary CTA must communicate:

```text
Verb + Object
```

Examples:

```text
Buy Pizza
Book Service
Claim Offer
Reserve Spot
Use Cashback
```

Payment CTAs may additionally include amount:

```text
Pay EGP 120
```

---

# 76. Destructive Actions

Examples:

* refund request,
* account closure,
* removing account-related data.

These require:

* clear consequence,
* confirmation,
* recoverability where applicable.

---

# 77. UX Consistency Rules

The same concepts must use the same language throughout the application.

For example:

```text
Activity
Business
Claim
Book
Reserve
Purchase
Cashback
Referral
Order
Redeem
```

Terminology must not change between Map, Business, Checkout, and User surfaces.

---

# 78. UX Content Rules

Content should be:

* concise,
* action-oriented,
* locally understandable,
* explicit about important conditions,
* free of unnecessary internal terminology.

Avoid exposing terms such as:

* POF,
* UCB,
* RC,
* MRM,
* platform contribution.

These belong to internal or merchant-facing financial contexts, not normal consumer UX.

---

# 79. Trust-Critical Language

Use direct wording.

Examples:

> Payment successful.

> Payment is still being verified.

> Cashback is pending.

> Cashback available.

> Offer expired.

> Refund requested.

Avoid ambiguous wording such as:

> Something happened.

---

# 80. Final UX Architecture

Aura's consumer experience is organized as:

```text
                         AURA
                           │
          ┌────────────────┼────────────────┐
          │                │                │
       DISCOVER          EXPLORE          SOCIAL
          │                │                │
         MAP          Recommendations      Posts
          │                │                │
       ACTIVITY        BUSINESS            CONTENT
          │
       BUSINESS
          │
     CATALOG / SERVICE
          │
       COMMERCE
          │
       CHECKOUT
          │
       PAYMENT
          │
     FULFILLMENT
          │
        REWARD
          │
        RETURN
          │
        USER
          │
   Rewards / Orders /
   Saves / Referrals /
   Following / Settings
```

---

# 81. UX Definition of Done

Phase 6 is complete when every MVP consumer journey has:

```text
Screen Definition
+
Navigation Path
+
Primary Action
+
Secondary Actions
+
Loading State
+
Empty State
+
Error State
+
Success State
+
Permission State where applicable
+
Accessibility Requirements
+
Analytics Event Definition
```

The UX must cover at minimum:

* onboarding,
* location,
* discovery,
* activity,
* business,
* catalog,
* purchase,
* booking,
* claim,
* payment,
* redemption,
* cashback,
* referrals,
* social,
* notifications,
* profile,
* settings,
* support.

---

# 82. Phase 6 Final Position

Aura's UX is built around one continuous experience:

```text
SEE
  ↓
UNDERSTAND
  ↓
ACT
  ↓
TRANSACT
  ↓
RECEIVE VALUE
  ↓
RETURN
```

The Map is the entry point.

The Activity is the discovery object.

The Business is the destination for deeper evaluation.

Commerce turns discovery into measurable action.

Rewards create an additional reason to return.

Social and following create persistent relationships.

Subscriptions, advertising, and AI remain commercial layers behind the product rather than becoming distractions from the core consumer experience.

The intended user perception is simple:

> **Aura shows me what is worth doing around me, lets me act on it, and gives me a reason to come back.**

---

**End of Phase 6 — User Experience (UX) — Detailed Specification**
