# Phase 7.4.1 — Auth & Business Schema Foundation (Track B)

**Status:** Implementation guide + reference migration  
**Date:** December 22, 2026  
**Continues from:** Phase 7.4, Track B  
**Required before:** Phase 7.5 feature queries  
**SQL:** [`sql/phase-7.4.1-auth-business-foundation.sql`](sql/phase-7.4.1-auth-business-foundation.sql)

> This sub-phase replaces the database-readiness placeholder in Phase 7.5. It establishes only the auth/profile and business-ownership foundation. It is deliberately **not** the complete Aura schema: map discovery, people stories, presence, follows, likes, media policies, and financial tables/functions are later, separately reviewed migrations. Phase 7.4's SQL examples are historical scaffolding; do not apply them as the current schema.

## 1. What this migration establishes

- One `public.profiles` row per Supabase Auth user, created by a database trigger.
- Profile fields editable by that user are limited to display name, avatar storage path, and supported locale. A profile row is private to its owner at this stage.
- Business ownership is `businesses.owner_id`; owning a business does not change the user's consumer identity or global profile role.
- Business creation uses an authenticated, validated, atomic RPC. The database takes the owner ID from `auth.uid()`; callers cannot choose an owner, set verification/publication state, or insert directly.
- A request UUID makes retries of one onboarding submission idempotent. Reusing the same request UUID with different input is rejected.
- `business_members` is reserved for staff/admin membership. The owner is represented by `businesses.owner_id`, not a fabricated owner membership role. Client-side membership writes are not enabled in this phase.
- Row-level security is enabled, with least-privilege grants and no anonymous access to profiles or business management rows.

The migration intentionally does **not** create a global `profiles.role` or `profiles.verified` field. A client-editable profile is not an authorization source. Business ownership comes from `owner_id`; staff access comes from a separately authorized membership; platform-admin authority must come from trusted server-managed claims/policies, never user metadata or profile updates.

## 2. Before applying the SQL

The SQL file is a **clean-baseline migration**, intended for the separate Aura application repository. It creates the foundation tables and their policies; it is not an in-place repair script.

1. In `aura`, inspect every file under `supabase/migrations/` and check whether any migration has already been applied to a shared or production database.
2. If the migration history is local and disposable, replace the unapplied Phase 7.4 starter SQL with the reviewed baseline in this guide (or remove that unapplied migration and add this one). Do not keep two migrations that both create `profiles`, `businesses`, or `business_members`.
3. If any legacy migration has been applied to shared data, **do not delete or rewrite it and do not run this SQL unchanged**. First inspect the actual schema, constraints, grants, policies, and data. Write a forward migration that preserves and transforms existing data; validate it against a backup/local clone and have it reviewed before applying.
4. Confirm PostGIS is available in the `extensions` schema. The reference SQL creates it there on a clean local database. If the extension already exists in another schema, stop and adapt the type/function qualification to the installed extension schema; do not attempt to relocate it casually.
5. Keep real user data and production credentials out of local seed fixtures. Never put a Supabase `service_role` key in the mobile app.

Useful read-only checks before deciding which path applies:

```sql
select version, statements
from supabase_migrations.schema_migrations
order by version;

select extname, extnamespace::regnamespace as installed_schema
from pg_extension
where extname = 'postgis';

select table_name
from information_schema.tables
where table_schema = 'public'
  and table_name in ('profiles', 'businesses', 'business_members')
order by table_name;
```

If `supabase_migrations.schema_migrations` is not available in the local CLI version, use `supabase migration list` from the `aura` repository root instead.

## 3. Apply locally — Track B

From the Aura application repository root in PowerShell:

```powershell
supabase start
supabase status
supabase migration new auth_business_foundation
```

Open the newly created migration under `supabase/migrations/` and paste in the contents of the linked SQL file. Review the diff before applying it. On a clean local database, apply/rebuild and generate the types:

```powershell
supabase db reset
pnpm db:types
pnpm check
```

`supabase db reset` destroys the local database contents and reapplies every migration. Use it only when that is intended. Do not run `supabase db push` in Track B.

## 4. Review the resulting schema

Confirm these objects exist:

- Tables: `profiles`, `businesses`, `business_members`.
- Trigger: `on_auth_user_created` on `auth.users`; an Auth signup creates exactly one profile.
- RPC: `create_business_for_current_user(uuid, text, text, double precision, double precision)`.
- RLS enabled on all three public tables.
- No client insert/delete grant on `profiles`; no direct client insert/delete on `businesses`; no client mutation grants on `business_members`.
- The profile update grant contains only `display_name`, `avatar_path`, and `locale`.
- `businesses.visible` and `businesses.verified` default to false and are not client-editable.
- Business owners can read their own business; another account cannot read or modify it. No public business discovery policy exists yet.
- No `referrer` profile role, `prepaid_accounts`, referral payout, or financial ledger is introduced.

Example catalog check:

```sql
select c.relname as table_name, c.relrowsecurity as rls_enabled
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public'
  and c.relname in ('profiles', 'businesses', 'business_members')
order by c.relname;

select grantee, table_name, privilege_type, column_name
from information_schema.column_privileges
where table_schema = 'public'
  and table_name in ('profiles', 'businesses', 'business_members')
  and grantee in ('anon', 'authenticated')
order by table_name, grantee, column_name, privilege_type;
```

## 5. Exercise the policies with real local test users

Create two **local-only** users in Supabase Studio (Authentication → Users). Copy their Auth UUIDs. In SQL Editor, run the following in a transaction, replacing the UUIDs and the request UUID with fresh values. `SET LOCAL ROLE authenticated` is essential: testing as `postgres` alone bypasses RLS.

```sql
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', 'USER_A_AUTH_UUID', true);

-- User A can see their own profile and no other profile.
select id, display_name, locale
from public.profiles;

-- Creates a private, unverified, unpublished business owned by User A.
select id, owner_id, name, category, visible, verified
from public.create_business_for_current_user(
  '11111111-1111-4111-8111-111111111111',
  'Local test business',
  'C1',
  30.0444,
  31.2357
);

-- The returned owner_id must be User A; visible and verified must both be false.
-- Re-run the exact same RPC request; the returned id must be identical.
select id, owner_id, name, category, visible, verified
from public.create_business_for_current_user(
  '11111111-1111-4111-8111-111111111111',
  'Local test business',
  'C1',
  30.0444,
  31.2357
);

select set_config('request.jwt.claim.sub', 'USER_B_AUTH_UUID', true);

-- User B must not see User A's private profile. Expected: zero rows.
select id, display_name, locale
from public.profiles
where id = 'USER_A_AUTH_UUID';

-- User B must not see User A's private business. Expected: zero rows.
select id, owner_id, name
from public.businesses
where owner_id = 'USER_A_AUTH_UUID';

rollback;
```

Run the same RPC with one of these invalid inputs and confirm it fails without creating a row:

- An unauthenticated/anonymous request.
- Empty or whitespace-only name.
- Category outside `C1`–`C11`.
- Only one coordinate supplied, or latitude/longitude out of range.
- The same request UUID reused with a different name/category/location.

Also attempt to insert directly into `profiles`, `businesses`, and `business_members` as `authenticated`; direct inserts should fail due to missing grants. Confirm User A cannot update `profiles.role` because the migration does not define a profile role, cannot modify business `visible`/`verified`, and cannot insert a membership to grant User B access.

For repeatable CI coverage, port these cases into the Aura repository's existing pgTAP/RLS test setup. Do not treat successful catalog queries as a substitute for authorization tests.

## 6. Generated types and next phase

After applying the migration:

```powershell
pnpm db:types
pnpm check
git diff -- supabase/migrations packages/supabase
```

Review the generated `Database` types and make sure the RPC is present with the expected input and return shape. Commit this schema checkpoint before writing consumer auth screens or business-onboarding queries.

Then continue to **Phase 7.5, Slice 1 — Consumer auth screens and profile**. Implement Slice 2 business onboarding using `create_business_for_current_user`; do not add map/people queries until their separate schema, privacy rules, and RLS policies are designed and tested.

## 7. Design notes / boundaries

- **Profile discovery:** profile rows are private in this foundation. The people layer must add a narrowly scoped public-profile view/RPC that returns only fields approved for discovery; do not broaden direct `profiles` SELECT to all users.
- **Business discovery:** no anonymous or broad authenticated SELECT is granted here. The map slice must add a bounded viewport query/RPC that filters eligible/public businesses server-side.
- **Business location:** optional physical business location is stored as PostGIS `geography(Point,4326)`; the create RPC accepts latitude and longitude and constructs the point in longitude/latitude order.
- **Owner deletion:** the owner FK uses `ON DELETE RESTRICT`. Account deletion must first follow an approved business transfer/archive/anonymization workflow; do not bypass the FK or cascade-delete business records.
- **Membership:** staff invitations, role changes, and removal require separately reviewed server-side authorization. `business_members` is not writable by clients in this foundation.
- **Operational claims:** this SQL is a reference migration for review and local testing, not evidence that the production schema has been deployed or legally approved.
