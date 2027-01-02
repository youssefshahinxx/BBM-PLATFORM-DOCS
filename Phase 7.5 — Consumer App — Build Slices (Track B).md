# Phase 7.5 — Consumer App — Build Slices (Track B)

**Status:** Step-by-step implementation guide
**Date:** December 22, 2026
**Audience:** Aura application builder  
**Continues from:** Phase 7.4 §27, using **Track B** (pnpm + Turborepo + Docker Desktop/WSL2 + local Supabase)  
**Application repository:** `aura` (this guide belongs in the separate documentation repository)

> Phase 7.4 establishes the local development environment; this phase builds the first consumer-facing slices in that environment. Do one slice at a time, verify its checkpoint, and commit before moving on. The order is **consumer auth → business onboarding → map shell → people layer**.

## 1. Goal and boundaries

Build the consumer app in `apps/consumer` with React Native, Expo, TypeScript, Expo Router, Supabase Auth, PostGIS-backed discovery, and MapLibre. Keep reusable types, validation, and domain rules in `@aura/core`; the app is a presentation client, not an authority for identity roles, business ownership, location visibility, story expiry, or financial outcomes.

This phase covers:

1. Consumer sign-up, sign-in, sign-out, session restoration/guard, and profile.
2. Authenticated business onboarding: create a business owned by the authenticated user.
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

Do this before implementing auth/profile or business-onboarding queries. Follow [Phase 7.4.1 — Auth & Business Schema Foundation (Track B)](Phase%207.4.1%20%E2%80%94%20Auth%20%26%20Business%20Schema%20Foundation%20(Track%20B).md) and its [reference SQL migration](sql/phase-7.4.1-auth-business-foundation.sql) for schema reconciliation and local validation. Phase 7.4 includes legacy schema examples that are historical and non-deployable; do not apply or extend them as the feature schema. Map and people-layer schemas are added and tested in their own later slices. Return here for Slice 1 after the foundation checkpoint passes.

Confirm the current migrations provide, at minimum:

- Auth-linked, owner-private profiles with no client-controlled authorization role or verification flag; business ownership and staff authorization use separate database relationships.
- Businesses and business memberships with an owner relationship, enforced by database constraints and RLS.
- Business owner linkage and staff-membership tables, with database constraints preventing clients from assigning or escalating membership.
- RLS enabled on these foundation tables, least-privilege grants/policies, and tests for anonymous access, two unrelated users, and cross-owner access.
- No retired referrer role, `prepaid_accounts` model, or financial referral objects.

Generate types from the local database after the reviewed migrations are applied:

```powershell
supabase db reset
pnpm db:types
pnpm check
```

If the schema or authorization contract is not ready, stop here and implement/review the required migration and RLS tests before proceeding. Do not make the client compensate for missing server authorization.

**Checkpoint 0 passes when:** the local database can be rebuilt from reviewed migrations, generated types match it, RLS tests pass, the consumer app still starts, and no privileged key is present in client configuration.

### Checkpoint 0 — Do the work

1. From the `aura` root, inspect `supabase/migrations/`, `supabase/config.toml` (or `config.jsonc`), `packages/supabase/package.json`, and the generated type file. Confirm which migration created each existing table; do not assume the Phase 7.4 sample tables match the current product model.
2. Compare the existing schema and policies with Phase 3 v2, Phase 5.1 v2, Phase 7.1 §§7–8 and §15, and Phase 8 §§8.2–8.6. Record missing columns, constraints, indexes, functions, and RLS behavior before writing SQL.
3. Create a forward migration for the required changes; do not rewrite a migration already applied to a shared database. Keep auth/business foundation changes separate from later map and people-layer migrations.

   ```powershell
   supabase migration new consumer_auth_business_foundation
   ```

4. Implement profile-field restrictions and business ownership rules in this migration. Add the SQL authorization tests before wiring screens. Do not create map/people tables or discovery policies in this foundation migration.
5. Rebuild the local database and regenerate types:

   ```powershell
   supabase db reset
   pnpm db:types
   pnpm check
   ```

   `db reset` drops local database contents. If you need any local test data, export or record it first.
6. Run the SQL tests using the repository's existing test setup (for example, `supabase test db` when pgTAP tests are configured). Exercise anonymous, User A, User B, and cross-business cases; do not treat "RLS enabled" alone as proof that access is correct.
7. Review the migration and type diff, then commit this checkpoint before implementing the auth UI.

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

### Slice 1 — Implement in this order

1. Confirm the app's Expo Router entry and existing alias/client paths. Reuse `apps/consumer/src/lib/supabase.ts`; do not create a second Supabase client. Keep the existing `(tabs)` group and put authentication routes in a separate `(auth)` group.
2. Add an auth state provider in `apps/consumer/src/features/auth/AuthProvider.tsx`. On mount, load the persisted session once with `supabase.auth.getSession()`, subscribe to `supabase.auth.onAuthStateChange`, update provider state synchronously in the callback, and unsubscribe on unmount. Represent startup as `loading | signedOut | signedIn`; surface session-load errors.
3. Add `apps/consumer/app/(auth)/_layout.tsx`, `sign-in.tsx`, and `sign-up.tsx`. Use controlled email/password fields, shared validation from `@aura/core` where available, disabled submit/loading states, and visible error text. Call `signInWithPassword` and `signUp`; use `options.data.display_name` only for non-authoritative profile display data.
4. Add an authenticated route layout around the existing app routes, for example `apps/consumer/app/(app)/_layout.tsx`. While session state is loading, render a loading screen; when signed out, `router.replace` to sign-in; when signed in, render the protected routes. Add the inverse redirect for an already signed-in user opening sign-in.
5. Move or group the current tab home under the authenticated route group without changing unrelated screens. Keep a root `apps/consumer/app/_layout.tsx` responsible for providers and route-stack setup.
6. Add `apps/consumer/src/features/profile/useProfile.ts` (or the app's existing query convention) to select only the signed-in user's safe profile fields by `auth.uid()`. Add a profile screen/form that updates only `display_name`, `avatar_path`, and `locale`; `avatar_path` is a private storage object path, not an arbitrary URL. Never send authorization fields or another user's ID.
7. Add a sign-out button that calls `supabase.auth.signOut()`, handles errors, and lets the auth-state listener drive navigation. Do not separately clear navigation state while the sign-out request fails.
8. Run `pnpm check`, start with `pnpm dev:consumer`, then test sign-up, sign-in, profile update, app restart/session restoration, and sign-out on the Track B Android/Expo target. Use two users to verify profile isolation. Fix failures before committing Checkpoint 1.

### Tests and checkpoint

Verify with two test accounts:

- New user can register, gets one profile, and can sign in/out.
- A restored valid session reaches the protected app route; a signed-out session cannot.
- A profile update persists after reload and cannot alter authorization or verification state.
- One user cannot read or modify the other user's protected profile data.
- Loading, invalid credentials, offline/network failure, and sign-out states are usable and recoverable.

**Checkpoint 1 passes when:** these checks pass on the Track B target device, `pnpm check` passes, and the auth/profile slice is committed. Stop here before beginning business onboarding.

## 5. Slice 2 — Business onboarding

### Scope

Provide an authenticated onboarding path to enter a business name, category, and an optional initial location. On success, show the new business and its owner-accessible state; allow cancellation and retry after a recoverable failure.

### Authorization and data rules

- The current architecture models the owner with `businesses.owner_id`; `business_members` governs additional business staff. In the create operation, the database must set `owner_id = auth.uid()` and apply owner authorization. Do not invent an `owner` membership role unless a reviewed schema decision adds and governs that role.
- Do not promote or mutate the user's global profile role to grant ownership. An account remains a consumer while owning a business; business ownership is a business-level relationship.
- RLS must prevent another user from creating membership for themselves in someone else's business or editing a business they do not own.
- Validate name/category/location at the boundary using shared schemas where appropriate. Use a manual location entry or map selection; location permission is optional.
- Keep onboarding separate from business verification. A newly created business is not verified merely because the user owns it.

### Slice 2 — Implement in this order

1. Add a separate, forward migration only if the reviewed business schema/RLS is missing an onboarding requirement. Define required fields, allowed categories from Phase 3, owner linkage, and uniqueness/idempotency behavior; regenerate types after applying it.
2. Implement the recommended `create_business_for_current_user` PostgreSQL function/RPC. It must set `owner_id` from `auth.uid()`, validate inputs, create the business atomically, and return the created row. Do not accept a client-supplied owner ID. Pin `search_path`, grant execute only to `authenticated`, and add negative authorization tests; use `SECURITY DEFINER` only if required to satisfy the reviewed RLS design and secure it accordingly.
3. Add shared input validation in `packages/core` (or reuse an existing business schema). Reject blank/oversized names and categories outside the authoritative set. Treat the location as optional and validate coordinates/range before sending.
4. Add `apps/consumer/app/(app)/business/onboarding.tsx` with name/category inputs, optional location choice, submit/cancel, field-level errors, and a pending state that prevents accidental double-submit.
5. Add `apps/consumer/src/features/business/createBusiness.ts` as the single typed mutation entry point. Call `supabase.rpc('create_business_for_current_user', ...)`, return the typed business record, and pass server errors to the form; do not optimistically claim creation succeeded.
6. On success, navigate to a basic business-owner summary/details route and show the saved name/category/location. Keep verification status visibly separate from ownership.
7. Add/execute database tests for atomic owner assignment, anonymous denial, User B denial, and attempted cross-business membership escalation. Add UI validation/retry checks.
8. Run `pnpm db:types` if a migration changed, then `pnpm check` and the existing SQL tests. Verify User A can manage only the business they own and User B cannot alter it; commit Checkpoint 2.

### Tests and checkpoint

Verify:

- An authenticated user can create one business with `owner_id` set to their account exactly once.
- Missing/invalid fields show actionable errors and do not create partial business/member records.
- Anonymous creation is rejected.
- A second user cannot list private management data, edit, delete, or claim membership in the first user's business.
- Retry behavior does not create duplicate businesses after a timeout or uncertain response.

**Checkpoint 2 passes when:** creation and cross-account authorization tests pass, the app displays the resulting business, `pnpm check` passes, and the slice is committed. Stop here before adding native maps.

## 6. Slice 3 — Native map shell and business pins

### Native setup

MapLibre React Native requires a native development build. Add only the Expo-compatible MapLibre and location dependencies selected for the current Expo SDK; use `expo install` for Expo-managed native packages and follow the MapLibre package's current native setup instructions. Reinstall with pnpm and rebuild the Android development client after native dependency/config changes. Do not use Expo Go as proof that native map support works.

### Slice 3 — Implement in this order

1. Check the Expo SDK and current package versions. From the repository root, install location support through Expo's version resolver and MapLibre in the consumer workspace:

   ```powershell
   pnpm --filter consumer exec expo install expo-location
   pnpm --filter consumer add @maplibre/maplibre-react-native
   ```

   If the installed MapLibre release has additional native peer dependencies or a config plugin, follow that release's setup notes and keep the dependency versions compatible with the current Expo SDK.
2. Configure only the foreground location permission text in `apps/consumer/app.json`/`app.config.*`. Do not add background location permissions. Add a restricted public map-style token only if the chosen provider requires one.
3. Add `apps/consumer/src/features/map/MapScreen.tsx`, `useCurrentLocation.ts`, `useBusinessViewport.ts`, and `BusinessMarker.tsx` (adapt to established casing/naming). Keep the map view, permission flow, viewport query, and pin UI separate.
4. Create the reviewed database viewport query/RPC in a migration if one does not exist. It accepts viewport bounds and approved filters, applies visibility/eligibility server-side, orders/clusters as specified, and caps returned rows. Do not query all businesses and filter client-side.
5. Add an Expo Router map route and make it the authenticated landing screen. Request location only after the user taps the locate/nearby action; if permission is denied or times out, keep the map usable at a documented default/manual viewport.
6. Subscribe to map camera/viewport changes with a debounce; cancel or ignore stale requests. Fetch only the current viewport using TanStack Query. Render distinct loading, empty, permission-denied, and retryable-error states.
7. Add a simple business preview interaction that opens on pin tap and preserves camera center/zoom when dismissed. Do not add checkout or payment behavior in this slice.
8. Build and launch the native Android development app:

   ```powershell
   pnpm --filter consumer exec expo prebuild --platform android
   pnpm --filter consumer exec expo run:android
   ```

   Rebuild after any native dependency or config-plugin change. Confirm the current physical device/emulator can reach the local Supabase API before debugging map queries.
9. Test permission grant/deny, manual fallback, viewport bounds/cap, stale request handling, pin preview/return, and network failure. Record map/query performance; run `pnpm check` and SQL tests, then commit Checkpoint 3.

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

### Slice 4 — Implement in this order

1. Compare current story/presence/follow/like tables and Storage policies with Phase 3 v2, Phase 5.1 v2, Phase 8 §§8.2–8.6, and Phase 7.1 §§7.2/15. Create separate migrations for people data and its policies; do not enable broad public reads or client-controlled expiry.
2. Represent active stories and map-visible people through a server query/view/RPC that uses database time and the agreed visibility rules. Enforce a 24-hour active window server-side; the client receives only eligible people and active story metadata.
3. Add a private media bucket/policy and a signed upload/read flow. Install `expo-image-picker` through Expo's package resolver. Validate file type/size and ownership at the server/storage policy boundary; upload first, then create the story record through the reviewed path.
4. Implement the people map layer in `apps/consumer/src/features/people/PeopleLayer.tsx` and the circle component in `PeopleCircle.tsx`. Consume the same bounded viewport query contract as the map shell; render the profile image/emoji and story-count ring/dots according to Phase 8.
5. Add `apps/consumer/src/features/people/MediumView.tsx` as a bounded overlay/modal: current person's story items, left/right story navigation, previous/next person, profile action, close action. Preserve the map camera state; do not add an infinite list.
6. Add follow/unfollow mutations that use the authenticated user ID at the database boundary and obey the unique follower/followed constraint. Update TanStack Query cache only after success or use a rollback-safe optimistic update. Unfollow must remove follow-based persistent map visibility.
7. Add like/unlike mutations with a unique `(story_id, user_id)` constraint and owner-scoped RLS. Likes/follows must not call reward, ledger, or payout operations.
8. Test two accounts for visibility, private media, follow/unfollow, like/unlike, and cross-user denial. Test expired story exclusion using database time, location opt-out/manual discovery, medium-view navigation, and map camera restoration. Run `pnpm db:types` after migrations, `pnpm check`, and SQL tests; commit Checkpoint 4 only after all pass.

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
