# Phase 7.5 — Consumer App — Build Slices (Track B)

**Status:** Implementation guide  
**Date:** December 21, 2026  
**Audience:** Aura application builder  
**Continues from:** Phase 7.4 §27, using **Track B** (pnpm + Turborepo + Docker Desktop/WSL2 + local Supabase)  
**Application repository:** `aura` (this guide belongs in the separate documentation repository)

> Phase 7.4 establishes the local development environment; this phase builds the first consumer-facing slices in that environment. Do one slice at a time, verify its checkpoint, and commit before moving on. The order is **consumer auth → business onboarding → map shell → people layer**.

## 1. Goal and boundaries

Build the consumer app in `apps/consumer` with React Native, Expo, TypeScript, Expo Router, Supabase Auth, PostGIS-backed discovery, and MapLibre. Keep reusable types, validation, and domain rules in `@aura/core`; the app is a presentation client, not an authority for identity roles, business ownership, location visibility, story expiry, or financial outcomes.

This phase covers:

1. Consumer sign-up, sign-in, sign-out, session restoration/guard, and profile.
2. Authenticated business onboarding: create a business and establish its owner membership.
3. A native map shell with user-location permission/fallback and business pins.
4. The people layer: 24-hour-active stories, circles, medium view, follow, and like.

It does **not** add checkout/payments, financial rewards, referral payouts, background location, production deployment, or the business web-console onboarding flow. Do not add an infinite feed.

## 2. Track B working loop

Run commands from the `aura` application repository root in PowerShell unless a step explicitly says otherwise. Continue using pnpm and the local Supabase instance from Phase 7.4; do not switch to npm, cloud keys, or `supabase db push`.

Start the local backend:

```powershell
supabase start
supabase status
```

Run the consumer app:

```powershell
pnpm dev:consumer
```

The map requires native code and a development build; Expo Go is not a completion target for that slice. Use Android for the Track B native-device checkpoint. A local iOS development build requires macOS.

Before each slice:

```powershell
git status --short
pnpm check
```

After a slice, run its targeted checks plus `pnpm check`, review the diff, and commit the checkpoint. Use `supabase db reset` only when you intend to recreate the **local** database from migrations; it deletes local database contents.

## 3. Checkpoint 0 — Verify schema, types, and access rules

Do this before implementing feature queries. Phase 7.4 includes legacy schema examples that are explicitly marked historical and non-deployable. Do not apply or extend them as the feature schema. Reconcile migrations against Phase 3 v2, Phase 5.1 v2, and Phase 7.1, then generate local Supabase types.

Confirm the current migrations provide, at minimum:

- Auth-linked profiles with a server-controlled `consumer` default; client profile edits cannot change roles or verification state.
- Businesses and business memberships with an owner relationship, enforced by database constraints and RLS.
- Business discovery fields and a PostGIS location index, plus a bounded viewport query that does not expose private/unpublished records.
- People stories with server-defined active/expiry state, private media access rules, follows, likes, and presence/consent fields required by the approved product model.
- RLS enabled for every client-accessible table, explicit grants/policies, and tests for anonymous access, two unrelated users, cross-business access, and owner membership.
- No retired referrer role, `prepaid_accounts` model, or financial referral objects.

Generate types from the local database after the reviewed migrations are applied:

```powershell
supabase db reset
pnpm db:types
pnpm check
```

If the schema or authorization contract is not ready, stop here and implement/review the required migration and RLS tests before proceeding. Do not make the client compensate for missing server authorization.

**Checkpoint 0 passes when:** the local database can be rebuilt from reviewed migrations, generated types match it, RLS tests pass, the consumer app still starts, and no privileged key is present in client configuration.

## 4. Slice 1 — Consumer auth screens and profile

### Scope

- Add sign-up, sign-in, and sign-out screens/routes using Supabase Auth.
- Restore the session on app launch and show an intentional loading state while checking it.
- Guard authenticated routes; send signed-out users to sign-in and signed-in users to the app shell.
- Subscribe to auth state changes and clean up the subscription on unmount.
- Read the signed-in user's profile and support editing only user-editable fields such as display name, avatar reference, and locale.
- Present validation, provider/database errors, duplicate-account errors, offline state, and email-confirmation state clearly.

### Implementation constraints

- Use the existing typed Supabase client and secure mobile session storage from Phase 7.1/7.4; the service-role key must never enter an app environment or bundle.
- Use Expo Router route groups/layout guards consistent with the existing app structure; avoid duplicating session state in multiple stores.
- Treat UI guards as navigation behavior only. RLS protects profile access; role, verification, and session authorization are not determined by editable client profile data.
- Handle profile creation according to the reviewed database/auth trigger design. Do not silently create a second conflicting profile from the client.
- Avoid blocking or awaiting database calls inside the Supabase auth-state callback; update auth state and perform follow-up work safely outside it.

### Tests and checkpoint

Verify with two test accounts:

- New user can register, gets one profile, and can sign in/out.
- A restored valid session reaches the protected app route; a signed-out session cannot.
- A profile update persists after reload and cannot change role/verification fields.
- One user cannot read or modify the other user's protected profile data.
- Loading, invalid credentials, offline/network failure, and sign-out states are usable and recoverable.

**Checkpoint 1 passes when:** these checks pass on the Track B target device, `pnpm check` passes, and the auth/profile slice is committed. Stop here before beginning business onboarding.

## 5. Slice 2 — Business onboarding

### Scope

Provide an authenticated onboarding path to enter a business name, category, and an optional initial location. On success, show the new business and its owner-accessible state; allow cancellation and retry after a recoverable failure.

### Authorization and data rules

- The server/database must bind the created business to `auth.uid()` and atomically establish the owner's `business_members` record. Prefer a narrowly scoped, validated database operation or an existing reviewed server path; do not rely on client-supplied `owner_id`.
- Do not promote or mutate the user's global profile role to grant ownership. Business access is derived from business membership; an account may remain a consumer while owning a business.
- RLS must prevent another user from creating membership for themselves in someone else's business or editing a business they do not own.
- Validate name/category/location at the boundary using shared schemas where appropriate. Use a manual location entry or map selection; location permission is optional.
- Keep onboarding separate from business verification. A newly created business is not verified merely because the user owns it.

### Tests and checkpoint

Verify:

- An authenticated user can create one business and receives owner membership exactly once.
- Missing/invalid fields show actionable errors and do not create partial business/member records.
- Anonymous creation is rejected.
- A second user cannot list private management data, edit, delete, or claim membership in the first user's business.
- Retry behavior does not create duplicate businesses after a timeout or uncertain response.

**Checkpoint 2 passes when:** creation and cross-account authorization tests pass, the app displays the resulting business, `pnpm check` passes, and the slice is committed. Stop here before adding native maps.

## 6. Slice 3 — Native map shell and business pins

### Native setup

MapLibre React Native requires a native development build. Add only the Expo-compatible MapLibre and location dependencies selected for the current Expo SDK; use `expo install` for Expo-managed native packages and follow the MapLibre package's current native setup instructions. Reinstall with pnpm and rebuild the Android development client after native dependency/config changes. Do not use Expo Go as proof that native map support works.

### Scope

- Render a MapLibre map using the configured map style/provider abstraction.
- Request foreground location only when the user invokes a location-dependent action; explain the purpose first.
- Show a current-location indicator when permission and a usable fix are available.
- Provide manual map movement/search or another documented fallback when permission is denied, unavailable, or timed out.
- Query businesses for the visible viewport only, with a bounded result count and server-side eligibility/privacy filtering; display pins and a useful empty/error/loading state.
- Preserve the map viewport when opening a business preview and returning.

### Constraints

- Do not request background location or continuously publish coordinates. Location is transient and used only for the approved foreground discovery behavior.
- Do not fetch an unbounded business list and filter it on-device. PostGIS and server authorization are authoritative; the map renderer does not decide ranking or visibility.
- Keep provider tokens/configuration limited to public client values with provider-side restrictions. Never bundle service credentials.
- Debounce viewport requests, cancel stale requests, avoid refetching on every render, and use TanStack Query/cache patterns already selected for the app.

### Tests and checkpoint

Verify on a physical Android device or supported Android development target:

- The development build launches and renders map tiles.
- Allow, deny, and unavailable-location paths behave correctly; manual map use still works without location permission.
- Panning/zooming requests only the current viewport and returns bounded, authorized pins.
- Empty, loading, and network-error states are clear; returning from a pin preview restores the viewport.
- No background-location permission or tracking has been introduced.

Record viewport-query latency and map render/tap-to-preview performance on the target device/network; compare against the provisional Phase 7 performance targets and record deviations rather than masking them.

**Checkpoint 3 passes when:** the native map and permission/fallback paths work, discovery is bounded and authorized, `pnpm check` passes, and the slice is committed. Stop here before adding people stories.

## 7. Slice 4 — People layer

### Scope

- Show people circles on the map from the approved visibility rules.
- Open the medium view from a circle; support previous/next people, profile navigation, and story navigation without introducing an infinite feed.
- Create a story with approved media/caption flow and display its active state for 24 hours.
- Support follow/unfollow and like/unlike with stable loading and retry behavior.
- Return to the same map viewport after closing the medium view or profile.

### Product, privacy, and security rules

- A story is active for the server-defined 24-hour interval. The client may render expiry but cannot extend active status, choose authoritative timestamps, or create presence by sending a fabricated location.
- Live location is shared only while the app is open and only under the required consent/privacy rules. No background location or indefinite last-known presence.
- Follow persistence, active-story visibility, circle representation, and zoom filtering follow Phase 3/8 and Phase 7.1; unfollow removes follow-based persistent visibility.
- Upload media through the approved private storage flow with validation and access controls; do not expose private originals through a public bucket by default.
- Likes and follows are social interactions, not financial/reward events. No PP award or money write is triggered by either action.
- RLS must prevent cross-user mutation of stories, follows, and likes; expiry and derived presence are enforced by server/database state.

### Tests and checkpoint

Verify:

- Only eligible/authorized people appear at each visibility state; a user can opt out/deny location without losing manual discovery.
- Story creation and media access follow the privacy policy; expired stories stop appearing as active without a client-side clock being authoritative.
- Follow/unfollow changes visibility as specified; like/unlike is idempotent and cannot affect another user's records.
- Two test users cannot read private media or mutate each other's stories/social actions.
- Medium-view navigation is bounded, responsive, and returns to the preserved map state.

**Checkpoint 4 passes when:** story, circle, medium-view, follow, and like paths pass on the target device; expiry/privacy/RLS tests pass; `pnpm check` passes; and the slice is committed.

## 8. Definition of done

- Checkpoints 0–4 are recorded independently; each feature checkpoint has a focused commit.
- The app uses the Track B pnpm/Turborepo and local Supabase workflow throughout.
- Generated database types are current; migrations are reviewed and reproducible from an empty local database.
- Auth, business membership, discovery, and people data are enforced by server/database authorization, not UI-only checks.
- Location is foreground-only and minimized; stories expire after 24 hours; no infinite feed or financial behavior is added.
- Errors, permission denial, empty states, and retry paths are tested rather than hidden behind success-shaped fallbacks.
- No local secrets or service-role key are committed or bundled.

**Next action:** begin only Checkpoint 0 in the Aura application repository. After it passes, proceed with Slice 1 and stop for its checkpoint before starting Slice 2.
