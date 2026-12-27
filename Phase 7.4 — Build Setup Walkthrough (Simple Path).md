# Phase 7.4 — Build Setup Walkthrough (Two Tracks)

**Status:** DEFINITIVE — ONBOARDING
**Date:** December 5, 2026
**Audience:** You (solo builder)
**Starts at:** `Phase 7.2` → Phase 4 (Repository and Monorepo Scaffolding)
**Continues with:** `Phase 7.3` → repository, Supabase, migrations, env, auth
**Ends with:** a running monorepo, a local or cloud database, both apps connected, first Git commit
**Followed by:** Phase 7.4.1 — Schema Reconciliation & Migration Baseline (Track B)

> **v3 alignment and scope note (December 22, 2026):** Phase 3 v2 and Phase 5.1 v2 are authoritative. The legacy schema snippets and 12-table starter are historical scaffolding, **not a current deployable schema**; do not apply or extend them as the feature schema. The cloud-production topology is defined in Phase 7.3: managed Supabase core, Cloudflare web/CDN/WAF, durable queue and replaceable stateless workers. This walkthrough remains a local-development onboarding guide, not a production hosting guide. After setup, complete **Phase 7.4.1 — Schema Reconciliation & Migration Baseline (Track B)** to reconcile migrations against Phase 3 v2, Phase 5.1 v2, and Phase 7.1 before any Phase 7.5 consumer work.

**Two complete tracks:**

| Track | Stack | Database | Sections |
|---|---|---|---|
| **Track A — Simple** | npm workspaces | Cloud Supabase | 5–29 |
| **Track B — Local** | **pnpm + Turborepo** | **Docker + WSL2 + local Supabase** | **Part II (30–45)** |

Both tracks target the same application foundation and checkpoints; the current schema must be reconciled from Phase 3 v2 and Phase 5.1 v2 in Phase 7.4.1, not inherited from the historical 12-table starter. They differ in tooling and database workflow. **Choose one track and stay in it.** Do not mix `npm` and `pnpm`, and do not mix cloud and local Supabase keys in the same environment.

---

## 1. What you will have at the end

A separate application repo called `aura` (the phase documents stay in this docs folder):

```text
aura/
├─ apps/
│  ├─ consumer/        React Native + Expo + TypeScript (phone app)
│  └─ business/        SvelteKit + Tailwind + TypeScript (web console)
├─ packages/
│  ├─ core/            shared TypeScript + Zod logic
│  ├─ supabase/        generated database types
│  ├─ design-tokens/   shared colors, spacing, radius
│  └─ config/          shared TypeScript config
├─ supabase/
│  └─ migrations/      SQL migrations
├─ docs/adr/           architecture decision records
├─ .env.example
├─ .gitignore
├─ package.json        workspace root (npm or pnpm)
├─ pnpm-workspace.yaml (Track B)
├─ turbo.json           (Track B)
└─ README.md
```

By the end:

- The Expo app opens on your phone and says **“Supabase connected ✅”**.
- The SvelteKit console opens in your browser and says **“Supabase connected ✅”**.
- The database is connected. Apply only reviewed migrations reconciled from the current Phase 3 v2/Phase 5.1 v2 model; the legacy 12-table examples in this walkthrough are historical and are not deployable as the feature schema. Complete Phase 7.4.1 before Phase 7.5.
- You have a test user and an automatically created profile.
- Everything is committed and pushed to GitHub.

---

## 2. Track A — the simple path (important)

> **This section describes Track A only.** If you want **Docker + WSL2 + local Supabase + pnpm + Turborepo**, use **Track B in Part II (sections 30–45)**. Track B is a full, first-class setup — not a small flag or an afterthought.

For Track A, we deliberately avoid the hard parts on Day 1.

| Track A choice | What we do | Why |
|---|---|---|
| Database | **Cloud Supabase** (free plan) | No Docker or WSL2 setup. Same SQL migrations. |
| Package manager | **npm workspaces** | `npm` is already installed with Node. Fewer tools. |
| MapLibre native build | **Defer** | Needs a development build, not Expo Go. Not needed to verify setup. |
| Edge Functions, Paymob, AI, CI/CD | **Defer** | Later phases. Nothing blocks today. |
| NativeWind styling | **Defer** | Added when we build the first real screens. |
| Sentry, i18n, RTL | **Defer** | Phase 12 / Phase 6 polish. |

You can add Docker and local Supabase later without changing application code. The migrations are identical.

**What we are not skipping:** TypeScript strictness, RLS, server authority, integer piasters, UTC, UUIDs, and the Phase 8 people model. Those are in the schema from the first migration.

---

## 3. What “done” looks like

The destination is the same for both tracks. The list below is the **Track A**
checkpoint path. Track B reaches the same application state with the equivalent
checklist in **section 45.1**.

You will stop at these Track A checkpoints:

1. ✅ `node -v` shows v22 (or newer LTS).
2. ✅ `supabase --version` works.
3. ✅ `aura` folder exists and `git status` works.
4. ✅ Expo app is created and opens.
5. ✅ SvelteKit app is created and opens.
6. ✅ `npm install` at the root succeeds.
7. ✅ Supabase project is created and linked.
8. ✅ `supabase db push` finishes successfully.
9. ✅ Table Editor shows 12 tables.
10. ✅ Test user has a profile row.
11. ✅ Expo app shows “Supabase connected ✅”.
12. ✅ Business console shows “Supabase connected ✅”.
13. ✅ First commit is pushed to GitHub.

---

## 4. Rules for this walkthrough

- Do the steps **in order**. Do not skip a checkpoint.
- Run commands in **PowerShell** unless a step says otherwise.
- Every command is explained in plain English before you run it.
- **Never** put real keys in a file that Git tracks, in a screenshot, or in chat.
- If something fails, copy the **exact error** and stop. Do not delete folders or “start over” randomly.
- One terminal window is enough for setup. Later we use two terminals (one per app).

---

## 4.1 Choose your track

Pick **one** track before you create files.

| | Track A — Simple | Track B — Local |
|---|---|---|
| Package manager | npm workspaces | **pnpm workspaces** |
| Task runner | npm scripts | **Turborepo** |
| Database | Cloud Supabase | **Local Supabase in Docker** |
| Docker / WSL2 | Not required | **Required** |
| Best for | Fastest first run | Learning Docker/WSL2 and offline development |
| Setup time | 2–3 hours | 4–6 hours (first Docker image pull is slow) |
| Disk space | ~2 GB | ~8–12 GB (Docker images + WSL2) |
| Sections | 5–29 | Part II (30–45) |

**Rules if you choose Track B:**

1. Do **not** follow sections 5–29 as written. They use npm and cloud Supabase.
2. Use Part II from start to finish. It repeats the shared file contents it needs.
3. Never keep both `package-lock.json` and `pnpm-lock.yaml`.
4. Never mix cloud Supabase keys with local Supabase keys. Local keys come from `supabase status`.
5. If you already completed Track A and want to switch, Part II includes a conversion checklist.

**What Track B uses:**

- **WSL2** for the Linux environment and Docker integration.
- **Docker Desktop** with the WSL 2 backend.
- **Supabase CLI** with local containers.
- **pnpm** for workspace linking and fast installs.
- **Turborepo** for running and caching tasks across apps.
- The same Expo, SvelteKit, `@aura/core`, migrations, and RLS as Track A.

---

## 5. Step 0 — Install the tools

### 5.1 Install Node.js 22 LTS

**Option A — winget (recommended):**

```powershell
winget install OpenJS.NodeJS.LTS
```

**Option B — installer:** open <https://nodejs.org>, download the **LTS** Windows installer, run it, and keep “Add to PATH” checked.

Close and reopen PowerShell after installing.

Check:

```powershell
node -v
npm -v
```

Expected:

```text
v22.x.x
10.x.x   (or newer)
```

> If `winget` installs a newer LTS (for example v24), that is fine as long as it is an even-numbered LTS. Expo and SvelteKit support current LTS releases.

### 5.2 Install Git

```powershell
winget install --id Git.Git -e
```

Close and reopen PowerShell. Check:

```powershell
git --version
```

Expected: `git version 2.x.x`.

Set your identity once:

```powershell
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

Use the same email you will use on GitHub.

### 5.3 Install VS Code

```powershell
winget install --id Microsoft.VisualStudioCode -e
```

Open VS Code once. Install these extensions from the Extensions panel:

- **ESLint**
- **Prettier — Code formatter**
- **Svelte for VS Code**
- **Tailwind CSS IntelliSense**
- **Expo Tools**
- **GitLens**

Optional but useful: **PostgreSQL** (for reading SQL later).

> If the `code` command is not recognized later, open VS Code manually and use **File → Open Folder**.

### 5.4 Install the Supabase CLI

```powershell
npm install -g supabase
```

Check:

```powershell
supabase --version
```

Expected: `2.x.x`.

> If PowerShell blocks `npm` scripts with an execution-policy error, run:
> ```powershell
> Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
> ```
> Then reopen PowerShell. This allows locally created scripts to run; it does not disable Windows security globally.

> If global install fails with permissions, you can use `npx supabase` instead of `supabase` in every command. Try the global install first.

### 5.5 Install Expo Go on your phone

- iPhone: App Store → **Expo Go**.
- Android: Google Play → **Expo Go**.

You do **not** need Android Studio or Xcode for this setup. A physical phone on the same Wi-Fi as your PC is enough.

### 5.6 Create the required accounts

| Account | Required today? | What it is for |
|---|---|---|
| **GitHub** | Yes | Code repository, portfolio |
| **Supabase** | Yes | Cloud PostgreSQL + Auth + Storage |
| **Expo** | Yes (free) | Expo Go and, later, EAS builds |
| MapTiler | Later | Map tiles (Phase 6 map slice) |
| Sentry | Later | Error monitoring (Phase 12) |
| Paymob | Later | Payments (Phase 8) |
| OpenAI | Later | AI features (Phase 8) |
| Cloudflare | Later | Business console hosting (Phase 10) |

Create the first three now at:

- <https://github.com>
- <https://supabase.com> (sign in with GitHub)
- <https://expo.dev> (sign in with GitHub)

✅ **Checkpoint 0:** `node -v`, `npm -v`, `git --version`, and `supabase --version` all print a version.

---

## 6. Step 1 — Create the application repo

We keep the app **separate** from this documents folder. The app lives in a sibling folder.

```powershell
cd C:\Users\Joe\Documents\GitHub
mkdir aura
cd aura
git init
```

What each command does:

- `cd` moves to your GitHub folder.
- `mkdir aura` creates the application folder.
- `cd aura` enters it.
- `git init` starts version control.

Check:

```powershell
git status
```

Expected: `On branch master` or `On branch main`, with no commits yet.

Rename the branch to `main` now:

```powershell
git branch -M main
```

Open the folder in VS Code:

```powershell
code .
```

---

## 7. Create the root files

Create these files in the **root of `aura`** (not inside `apps`).

### 7.1 `package.json`

This makes `aura` an npm workspace. It does not install anything yet.

```json
{
  "name": "aura",
  "private": true,
  "version": "0.1.0",
  "workspaces": [
    "apps/*",
    "packages/*"
  ],
  "scripts": {
    "dev:consumer": "npm run start --workspace=consumer",
    "dev:business": "npm run dev --workspace=business",
    "check": "npm run check --workspaces --if-present",
    "db:push": "supabase db push",
    "db:types": "supabase gen types typescript --linked > packages/supabase/src/types.ts"
  }
}
```

> The workspace names `consumer` and `business` come from the folders we create next. If a scaffold names its package differently, we will fix the script to match.

### 7.2 `.gitignore`

This keeps secrets, dependencies, and build output out of Git.

```gitignore
# Dependencies
node_modules/

# Environment files (never commit real secrets)
.env
.env.*
!.env.example

# Build output
dist/
build/
coverage/
*.tsbuildinfo

# Expo / React Native
.expo/
.expo-shared/
android/
ios/
*.jks
*.p8
*.p12
*.key
*.mobileprovision

# SvelteKit
.svelte-kit/
.wrangler/
.vercel/

# Supabase
supabase/.temp/

# Logs and OS files
*.log
.DS_Store
Thumbs.db

# Sentry
.sentryclirc
```

> `android/` and `ios/` are ignored because Expo generates them when needed. If we later add custom native code, we will stop ignoring them intentionally.

### 7.3 `.gitattributes`

This keeps line endings consistent between Windows and GitHub.

```gitattributes
* text=auto eol=lf
*.png binary
*.jpg binary
*.jpeg binary
*.gif binary
*.ico binary
```

### 7.4 `.editorconfig`

This keeps indentation consistent in VS Code.

```ini
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
indent_style = space
indent_size = 2
trim_trailing_whitespace = true

[*.md]
trim_trailing_whitespace = false
```

✅ **Checkpoint 1:** the `aura` folder contains `package.json`, `.gitignore`, `.gitattributes`, and `.editorconfig`.

## 8. Add the project documents

Create these four files now. They are small but they make the repo look and behave like a real project.

### 8.1 `README.md`

```markdown
# Aura

Entertainment-first, map-driven social platform with opt-in commerce.

## Stack

- Consumer: React Native + Expo + TypeScript
- Business console: SvelteKit + Tailwind CSS + TypeScript
- Backend: Supabase (PostgreSQL + PostGIS + Auth + Storage + Edge Functions)
- Shared logic: `@aura/core` (TypeScript + Zod)
- Shared database types: `@aura/supabase`

## Prerequisites

- Node.js 22 LTS
- npm
- Git
- Supabase CLI
- Expo Go on a phone (for the consumer app)

## Install

```bash
npm install
```

## Environment files

Copy the examples and fill in your Supabase values:

```bash
cp apps/consumer/.env.example apps/consumer/.env
cp apps/business/.env.example apps/business/.env
```

Never commit `.env` files.

## Run the business console

```bash
npm run dev:business
```

Open http://localhost:5173.

## Run the consumer app

```bash
npm run dev:consumer
```

Scan the QR code with Expo Go, or press `w` for the web preview.

## Database

```bash
supabase db push
npm run db:types
```

## Project documents

The product, architecture, and phase specifications live in the separate
`BBM-PLATFORM` documents repository.
```

### 8.2 `SECURITY.md`

```markdown
# Security Policy

## Reporting

Please report security issues privately to the repository owner. Do not open a
public issue for a vulnerability.

## Rules

- Never commit secrets. Use `.env` locally and GitHub Actions secrets in CI.
- The Supabase `service_role` key is server-only. It must never appear in the
  consumer app or the business console.
- Row Level Security (RLS) is enabled on every table.
- All money values are integer piasters (`BIGINT`). No floating point.
- Financial writes happen only on the server through reviewed SQL functions and
  Edge Functions.
- No card data is stored by Aura. Payments are handled by the payment provider.
```

### 8.3 `CHANGELOG.md`

```markdown
# Changelog

All notable changes to this project are documented here.

## [0.1.0] — 2026-12-05

### Added

- Initial monorepo scaffold.
- Expo consumer app.
- SvelteKit business console.
- Shared `@aura/core`, `@aura/supabase`, `@aura/design-tokens`, `@aura/config`.
- Initial database migration with RLS.
- Supabase Auth wiring.
```

### 8.4 `docs/adr/0001-monorepo-and-cloud-supabase.md`

```markdown
# ADR 0001 — Monorepo and cloud Supabase first

**Status:** Accepted
**Date:** 2026-12-05

## Context

Aura has a mobile app, a web console, shared domain types, and one PostgreSQL
database. The builder is solo and wants a simple, production-grade setup.

## Decision

1. Use one npm-workspaces monorepo with `apps/consumer`, `apps/business`, and
   shared `packages/*`.
2. Start with managed Supabase (cloud) instead of local Docker + WSL2.
3. Keep all schema changes in `supabase/migrations` so local and cloud databases
   use the same migrations.
4. Add Docker/local Supabase later only if it becomes useful. Application code
   does not change.

## Consequences

- Faster first working setup, no Docker requirement on Day 1.
- Cloud development requires internet access.
- Migrations and RLS remain the single source of truth.
```

✅ **Checkpoint 2:** the four documents exist.

---

## 9. Step 2 — Scaffold the consumer app (Expo)

From the **root** of `aura`:

```powershell
npx create-expo-app@latest apps/consumer --template default --no-install
```

> If that command rejects the `default` template name, use the shorter form:
> ```powershell
> npx create-expo-app@latest apps/consumer --no-install
> ```
> The default template is the one we want.

What this does:

- Creates `apps/consumer`.
- Uses the official Expo Router + TypeScript template.
- `--no-install` means “do not install yet”; we install everything once from the
  root workspace, which is cleaner.

Expected output ends with something like:

```text
Your project is ready!
```

### 9.1 Check the package name

Open `apps/consumer/package.json` and look at the `"name"` field. It should be:

```json
"name": "consumer"
```

If it is different, change the root `package.json` scripts to use that name.

### 9.2 Add the app scheme

Open `apps/consumer/app.json`. Inside the `"expo"` object, add a `"scheme"`:

```json
{
  "expo": {
    "name": "Aura",
    "slug": "aura",
    "scheme": "aura"
  }
}
```

Keep the other generated fields. The scheme is used later for deep links such as
`aura://auth-callback`.

### 9.3 If a nested Git repo was created

Because `aura` is already a Git repo, the scaffolder should skip Git. Check:

```powershell
Test-Path apps/consumer/.git
```

Expected: `False`.

If it prints `True`, remove only the nested repository:

```powershell
Remove-Item -Recurse -Force apps/consumer/.git
```

> This removes the inner `.git` folder only. It does not touch your root repository.

✅ **Checkpoint 3:** `apps/consumer` exists with `app/`, `package.json`, and `app.json`.

---

## 10. Step 3 — Scaffold the business console (SvelteKit)

From the **root** of `aura`:

```powershell
npx sv create apps/business --template minimal --types ts --add tailwindcss,eslint,prettier --no-install
```

> If the command rejects an option, run `npx sv create apps/business` with no flags
> and use the answer table below.

What this does:

- Creates `apps/business`.
- Uses the minimal SvelteKit template.
- Adds TypeScript, Tailwind CSS, ESLint, and Prettier.
- Does not install dependencies yet.

If the command asks questions instead of accepting the flags, answer exactly:

| Question | Answer |
|---|---|
| Which template? | **SvelteKit minimal** |
| Add type checking with TypeScript? | **Yes, using TypeScript syntax** |
| Select additional options | **tailwindcss**, **eslint**, **prettier** |
| Install dependencies? | **No** |

### 10.1 Check the package name

Open `apps/business/package.json`. The `"name"` should be:

```json
"name": "business"
```

If it is different, update the root scripts to match.

### 10.2 Check Tailwind is present

You should see:

- `apps/business/src/app.css` containing `@import 'tailwindcss';`
- `@tailwindcss/vite` in `apps/business/package.json`

If Tailwind is missing, run this later from the app folder:

```powershell
npx sv add tailwindcss
```

✅ **Checkpoint 4:** `apps/business` exists with `src/routes/+page.svelte` and `package.json`.

---

## 11. What exists now

```text
aura/
├─ apps/
│  ├─ consumer/     Expo app (not installed yet)
│  └─ business/     SvelteKit app (not installed yet)
├─ docs/adr/
├─ package.json
├─ .gitignore
├─ .gitattributes
├─ .editorconfig
├─ README.md
├─ SECURITY.md
└─ CHANGELOG.md
```

The `packages/` folder does not exist yet. We create it next, then install
everything in one command.

## 12. Step 4 — Create the shared packages

Create four folders under `packages/`.

### 12.1 `packages/config`

**`packages/config/package.json`**

```json
{
  "name": "@aura/config",
  "version": "0.1.0",
  "private": true,
  "type": "module"
}
```

**`packages/config/tsconfig.base.json`**

```json
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "ESNext",
    "moduleResolution": "Bundler",
    "strict": true,
    "noEmit": true,
    "skipLibCheck": true,
    "esModuleInterop": true,
    "forceConsistentCasingInFileNames": true,
    "resolveJsonModule": true
  }
}
```

**`packages/config/README.md`**

```markdown
# @aura/config

Shared configuration for Aura packages.

- `tsconfig.base.json` — strict TypeScript defaults for shared packages.
```

### 12.2 `packages/core`

**`packages/core/package.json`**

```json
{
  "name": "@aura/core",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "exports": {
    ".": "./src/index.ts"
  }
}
```

**`packages/core/tsconfig.json`**

```json
{
  "extends": "../config/tsconfig.base.json",
  "include": ["src"]
}
```

**`packages/core/src/index.ts`**

```ts
import { z } from 'zod';

/**
 * Shared, framework-free domain rules.
 * No React Native or Svelte imports are allowed here.
 */

export const displayNameSchema = z.string().trim().min(2).max(40);
export type DisplayName = z.infer<typeof displayNameSchema>;

export const positivePiastersSchema = z.number().int().nonnegative();
export type Piasters = z.infer<typeof positivePiastersSchema>;
```

> `@aura/core` is where money rules, Zod schemas, API contracts, and pure domain
> logic will live. Both apps import it, so the rules cannot drift apart.

### 12.3 `packages/supabase`

**`packages/supabase/package.json`**

```json
{
  "name": "@aura/supabase",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "exports": {
    ".": "./src/index.ts"
  }
}
```

**`packages/supabase/src/types.ts`** (temporary placeholder)

```ts
export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[];

export type Database = {
  public: {
    Tables: Record<string, never>;
    Views: Record<string, never>;
    Functions: Record<string, never>;
    Enums: Record<string, never>;
    CompositeTypes: Record<string, never>;
  };
};
```

**`packages/supabase/src/index.ts`**

```ts
export type { Database, Json } from './types';
```

> This file is replaced automatically after the database migration with real
> generated types. Do not hand-edit `types.ts` after that.

### 12.4 `packages/design-tokens`

**`packages/design-tokens/package.json`**

```json
{
  "name": "@aura/design-tokens",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "exports": {
    "./tokens.json": "./tokens.json"
  }
}
```

**`packages/design-tokens/tokens.json`**

```json
{
  "color": {
    "brand": {
      "500": "#6D28D9",
      "600": "#5B21B6"
    },
    "background": {
      "900": "#0B0B0F",
      "800": "#18181B"
    },
    "text": {
      "primary": "#FAFAFA",
      "secondary": "#A1A1AA"
    }
  },
  "radius": {
    "sm": "8px",
    "md": "12px",
    "lg": "20px"
  },
  "spacing": {
    "1": "4px",
    "2": "8px",
    "3": "12px",
    "4": "16px",
    "6": "24px"
  }
}
```

> Later we will turn these tokens into a Tailwind preset and a NativeWind
> preset, so both apps use exactly the same visual language.

---

## 13. Connect the apps to the shared packages

We add the local packages to each app manually. This is more reliable than
letting npm guess.

### 13.1 Consumer app

Open `apps/consumer/package.json`. Find `"dependencies"` and add these two lines
at the top of that object:

```json
"@aura/core": "*",
"@aura/supabase": "*",
```

Example (your file will contain many more packages):

```json
{
  "dependencies": {
    "@aura/core": "*",
    "@aura/supabase": "*",
    "expo": "...",
    "expo-router": "..."
  }
}
```

### 13.2 Business console

Open `apps/business/package.json`. Add the same two lines to its
`"dependencies"`:

```json
"@aura/core": "*",
"@aura/supabase": "*",
```

> The `"*"` tells npm “use the local workspace package”. It does not download
> anything from the internet.

---

## 14. Install everything once

From the **root** of `aura`:

```powershell
npm install
```

What this does:

- Reads the root `workspaces` list.
- Installs dependencies for both apps and all packages.
- Creates one root `package-lock.json`.
- Links `@aura/core`, `@aura/supabase`, and the other local packages.

Expected: a long install, ending with something like `added 900 packages`.

Then install the root developer tools:

```powershell
npm install -D prettier typescript
```

Then install `zod` into the shared core package:

```powershell
npm install zod --workspace=@aura/core
```

> If PowerShell says the workspace cannot be found, use the folder form:
> ```powershell
> npm install zod --workspace=packages/core
> ```

### 14.1 Consumer dependencies

Install the Supabase client and the React Native URL polyfill:

```powershell
npm install @supabase/supabase-js react-native-url-polyfill --workspace=consumer
```

Install the Expo-managed secure storage (it picks the correct Expo version):

```powershell
cd apps/consumer
npx expo install expo-secure-store
cd ../..
```

> `npx expo install` may print “Installing 1 SDK 5x.x compatible package”. That is
> normal. If it asks to install `expo@latest`, answer no; keep the SDK version
> created by the template.

### 14.2 Business console dependencies

```powershell
npm install @supabase/ssr @supabase/supabase-js --workspace=business
```

### 14.3 Verify the workspace links

```powershell
npm ls @aura/core @aura/supabase --depth=0
```

Expected: both packages listed without `UNMET DEPENDENCY` errors.

✅ **Checkpoint 5:** `npm install` completed, and `node_modules` exists at the root.

## 15. Step 5 — Create the Supabase cloud project

1. Open <https://supabase.com/dashboard>.
2. Click **New project**.
3. Choose your personal organization.
4. Project name: `aura-dev`.
5. Database password: click **Generate a password**, then **copy it into a password manager**. You need it once for linking. If you lose it, you can reset it later.
6. Region: choose the closest region to you. For Egypt, **Europe (Frankfurt)** is a common choice.
7. Plan: **Free**.
8. Click **Create new project** and wait 1–2 minutes.

### 15.1 Save the project values

Open **Project Settings → API** (some dashboards call it **API Keys**). Copy these into a temporary notes file:

| Value | Where | Used by |
|---|---|---|
| Project URL | API settings | Both apps |
| `anon` / publishable key | API settings | Both apps (safe in client) |
| `service_role` / secret key | API settings | Server only — **never** in an app |
| Project ref | Project Settings → General, or the dashboard URL | Supabase CLI |

The dashboard URL looks like:

```text
https://supabase.com/dashboard/project/abcdefghijklmnop
```

The project ref is the last part: `abcdefghijklmnop`.

> **Security rule:** the `service_role` key bypasses RLS. Do not put it in
> `apps/consumer/.env` or `apps/business/.env`. Today we only use the `anon` key
> in the apps. The `service_role` key will live in Supabase Edge Function secrets
> later.

---

## 16. Step 6 — Connect the Supabase CLI

From the **root** of `aura`:

```powershell
supabase init
```

If it asks about generating VS Code settings for Deno, answer **N**. We are not
writing Edge Functions today. Newer CLIs skip this prompt.

The Supabase CLI **3.x** creates `supabase/config.jsonc`. Older CLIs (2.x and
earlier) create `supabase/config.toml`. Both work; use the file your CLI created.

Now log in:

```powershell
supabase login
```

A browser window opens. Approve the CLI. If the browser does not open, copy the
URL printed in the terminal into your browser.

Link this folder to your cloud project:

```powershell
supabase link --project-ref YOUR_PROJECT_REF
```

Replace `YOUR_PROJECT_REF` with the value you saved. It asks for the database
password you created in Step 5. Paste it (the terminal will not show characters).

Check:

```powershell
supabase projects list
```

Your `aura-dev` project should appear with a `●` marker.

> If linking fails with a password error, reset the database password in
> **Project Settings → Database → Reset database password**, then run the link
> command again.

✅ **Checkpoint 6:** `supabase projects list` shows your project.

---

## 17. Step 7 — Create the first migration

> **Historical setup example only — not the feature schema.** The 12-table starter below predates the v2/v3 reconciliation. Do not extend its roles, policies, or tables as the Phase 7.5 schema. After setup, complete **Phase 7.4.1 — Schema Reconciliation & Migration Baseline (Track B)** to reconcile migrations against Phase 3 v2, Phase 5.1 v2, and Phase 7.1.

From the root:

```powershell
supabase migration new init
```

This creates a timestamped file inside `supabase/migrations/`, for example:

```text
supabase/migrations/20261205120000_init.sql
```

Open that file in VS Code. It is empty. Paste **Part A** below, then **Part B**
from the next section, into the **same file**, one after the other. Do not create
two migration files.

### 17.1 Migration Part A — extensions, identity, businesses

```sql
-- =========================================================
-- Aura — initial schema (Day 1)
-- Part A + Part B belong in the same migration file.
-- =========================================================

create schema if not exists extensions;
create extension if not exists postgis with schema extensions;

-- ---------------------------------------------------------
-- Shared helpers
-- ---------------------------------------------------------

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- ---------------------------------------------------------
-- Identity
-- ---------------------------------------------------------

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  avatar_url text,
  locale text not null default 'en',
  role text not null default 'consumer'
    check (role in ('consumer', 'business', 'staff', 'admin', 'referrer')),
  verified boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "profiles are readable by everyone"
  on public.profiles for select
  using (true);

create policy "users can insert their own profile"
  on public.profiles for insert
  with check (auth.uid() = id);

create policy "users can update their own profile"
  on public.profiles for update
  using (auth.uid() = id)
  with check (auth.uid() = id);

create trigger profiles_set_updated_at
  before update on public.profiles
  for each row execute function public.set_updated_at();

-- Automatically create a profile after signup.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, display_name)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'display_name', split_part(new.email, '@', 1))
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------
-- PDPL: consent records (append-only)
-- ---------------------------------------------------------

create table public.consent (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  type text not null,
  granted boolean not null,
  created_at timestamptz not null default now()
);

create index consent_user_idx
  on public.consent (user_id, created_at desc);

alter table public.consent enable row level security;

create policy "users can read their own consent"
  on public.consent for select
  using (auth.uid() = user_id);

create policy "users can record their own consent"
  on public.consent for insert
  with check (auth.uid() = user_id);

-- ---------------------------------------------------------
-- PDPL: privacy events (server writes only)
-- ---------------------------------------------------------

create table public.privacy_event (
  id uuid primary key default gen_random_uuid(),
  account_id uuid not null references auth.users(id) on delete cascade,
  type text not null
    check (type in ('VISIBILITY_CHANGE', 'ACTIVE_EXPIRY')),
  point jsonb,
  consent_action text
    check (consent_action in ('OPT_IN', 'OPT_OUT', 'AUTO')),
  occurred_at timestamptz not null default now()
);

create index privacy_event_account_idx
  on public.privacy_event (account_id, occurred_at desc);

alter table public.privacy_event enable row level security;

create policy "users can read their own privacy events"
  on public.privacy_event for select
  using (auth.uid() = account_id);

-- ---------------------------------------------------------
-- Businesses
-- ---------------------------------------------------------

create table public.businesses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete restrict,
  name text not null,
  category text not null,
  is_individual boolean not null default false,
  location extensions.geography(Point, 4326),
  visible boolean not null default true,
  verified boolean not null default false,
  hours jsonb,
  contact jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index businesses_location_gix
  on public.businesses using gist (location);

alter table public.businesses enable row level security;

create policy "businesses are readable by everyone"
  on public.businesses for select
  using (true);

create policy "owners can insert businesses"
  on public.businesses for insert
  with check (owner_id = auth.uid());

create policy "owners can update their businesses"
  on public.businesses for update
  using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

create policy "owners can delete their businesses"
  on public.businesses for delete
  using (owner_id = auth.uid());

create trigger businesses_set_updated_at
  before update on public.businesses
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------
-- Business members
-- ---------------------------------------------------------

create table public.business_members (
  business_id uuid not null references public.businesses(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null default 'staff'
    check (role in ('staff', 'admin')),
  created_at timestamptz not null default now(),
  primary key (business_id, user_id)
);

create index business_members_user_idx
  on public.business_members (user_id);

alter table public.business_members enable row level security;

create policy "members can read their own memberships"
  on public.business_members for select
  using (user_id = auth.uid());

create policy "owners can manage members"
  on public.business_members for all
  using (
    exists (
      select 1
      from public.businesses b
      where b.id = business_id
        and b.owner_id = auth.uid()
    )
  )
  with check (
    exists (
      select 1
      from public.businesses b
      where b.id = business_id
        and b.owner_id = auth.uid()
    )
  );
```

**Do not run anything yet.** Part B continues in the same file.

### 17.2 Migration Part B — catalog, activities, people layer

Paste this **directly below Part A** in the same migration file.

```sql
-- ---------------------------------------------------------
-- Catalog
-- ---------------------------------------------------------

create table public.catalog_items (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  name text not null,
  description text,
  price_piasters bigint
    check (price_piasters is null or price_piasters >= 0),
  inventory integer
    check (inventory is null or inventory >= 0),
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index catalog_items_business_idx
  on public.catalog_items (business_id);

alter table public.catalog_items enable row level security;

create policy "active catalog items are readable"
  on public.catalog_items for select
  using (active = true);

create policy "business members manage catalog"
  on public.catalog_items for all
  using (
    exists (
      select 1
      from public.businesses b
      where b.id = business_id
        and (
          b.owner_id = auth.uid()
          or exists (
            select 1
            from public.business_members m
            where m.business_id = b.id
              and m.user_id = auth.uid()
          )
        )
    )
  )
  with check (
    exists (
      select 1
      from public.businesses b
      where b.id = business_id
        and (
          b.owner_id = auth.uid()
          or exists (
            select 1
            from public.business_members m
            where m.business_id = b.id
              and m.user_id = auth.uid()
          )
        )
    )
  );

create trigger catalog_items_set_updated_at
  before update on public.catalog_items
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------
-- Business activities
-- ---------------------------------------------------------

create table public.activities (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  type text not null,
  title text not null,
  description text,
  media text,
  status text not null default 'draft'
    check (status in ('draft', 'published', 'active', 'expired', 'suspended')),
  price_piasters bigint
    check (price_piasters is null or price_piasters >= 0),
  claim_limit integer
    check (claim_limit is null or claim_limit > 0),
  claims integer not null default 0
    check (claims >= 0),
  starts_at timestamptz,
  expires_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (
    expires_at is null
    or starts_at is null
    or expires_at > starts_at
  )
);

create index activities_business_idx
  on public.activities (business_id);

create index activities_status_idx
  on public.activities (status, starts_at, expires_at);

alter table public.activities enable row level security;

create policy "published activities are readable"
  on public.activities for select
  using (status in ('published', 'active'));

create policy "business members manage activities"
  on public.activities for all
  using (
    exists (
      select 1
      from public.businesses b
      where b.id = business_id
        and (
          b.owner_id = auth.uid()
          or exists (
            select 1
            from public.business_members m
            where m.business_id = b.id
              and m.user_id = auth.uid()
          )
        )
    )
  )
  with check (
    exists (
      select 1
      from public.businesses b
      where b.id = business_id
        and (
          b.owner_id = auth.uid()
          or exists (
            select 1
            from public.business_members m
            where m.business_id = b.id
              and m.user_id = auth.uid()
          )
        )
    )
  );

create trigger activities_set_updated_at
  before update on public.activities
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------
-- Phase 8: people stories (24h-active is the only map presence)
-- ---------------------------------------------------------

create table public.people_stories (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references auth.users(id) on delete cascade,
  media text,
  caption text,
  one_time boolean not null default false,
  location extensions.geography(Point, 4326),
  active boolean not null default true,
  created_at timestamptz not null default now(),
  active_at timestamptz not null default now(),
  expires_at timestamptz not null default (now() + interval '24 hours')
);

create index people_stories_location_gix
  on public.people_stories using gist (location);

create index people_stories_person_idx
  on public.people_stories (person_id, active);

create index people_stories_active_idx
  on public.people_stories (active, expires_at);

alter table public.people_stories enable row level security;

create policy "active stories are readable"
  on public.people_stories for select
  using (active = true);

create policy "people manage their own stories"
  on public.people_stories for all
  using (person_id = auth.uid())
  with check (person_id = auth.uid());

-- ---------------------------------------------------------
-- Phase 8: live presence only while the app is open
-- ---------------------------------------------------------

create table public.person_presence (
  person_id uuid primary key references auth.users(id) on delete cascade,
  location extensions.geography(Point, 4326),
  app_open boolean not null default false,
  visible boolean not null default true,
  last_seen timestamptz not null default now()
);

alter table public.person_presence enable row level security;

create policy "visible presence is readable"
  on public.person_presence for select
  using (visible = true);

create policy "people manage their own presence"
  on public.person_presence for all
  using (person_id = auth.uid())
  with check (person_id = auth.uid());

-- ---------------------------------------------------------
-- Phase 8: follows
-- Followed + no active posts = persistent presence.
-- ---------------------------------------------------------

create table public.follows (
  follower_id uuid not null references auth.users(id) on delete cascade,
  followed_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (follower_id, followed_id),
  check (follower_id <> followed_id)
);

create index follows_followed_idx
  on public.follows (followed_id);

alter table public.follows enable row level security;

create policy "follows are visible to both people"
  on public.follows for select
  using (auth.uid() = follower_id or auth.uid() = followed_id);

create policy "users can follow"
  on public.follows for insert
  with check (follower_id = auth.uid());

create policy "users can unfollow"
  on public.follows for delete
  using (follower_id = auth.uid());

-- ---------------------------------------------------------
-- Phase 8: likes
-- ---------------------------------------------------------

create table public.likes (
  id uuid primary key default gen_random_uuid(),
  story_id uuid not null references public.people_stories(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  unique (story_id, user_id)
);

create index likes_story_idx
  on public.likes (story_id);

alter table public.likes enable row level security;

create policy "likes are readable"
  on public.likes for select
  using (true);

create policy "users can like"
  on public.likes for insert
  with check (user_id = auth.uid());

create policy "users can remove their like"
  on public.likes for delete
  using (user_id = auth.uid());

-- ---------------------------------------------------------
-- Phase 8: story views
-- ---------------------------------------------------------

create table public.story_views (
  story_id uuid not null references public.people_stories(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (story_id, user_id)
);

create index story_views_user_idx
  on public.story_views (user_id);

alter table public.story_views enable row level security;

create policy "users can read their own views"
  on public.story_views for select
  using (user_id = auth.uid());

create policy "users can record their own views"
  on public.story_views for insert
  with check (user_id = auth.uid());
```

### 17.3 Apply the migration

Save the file, then from the root:

```powershell
supabase db push
```

It asks:

```text
Do you want to push these migrations to the remote database? [Y/n]
```

Type `Y` and press Enter. Enter the database password if asked.

Expected ending:

```text
Finished supabase db push.
```

### 17.4 Verify the tables

Open the Supabase dashboard → **Table Editor**. You should see:

1. `profiles`
2. `consent`
3. `privacy_event`
4. `businesses`
5. `business_members`
6. `catalog_items`
7. `activities`
8. `people_stories`
9. `person_presence`
10. `follows`
11. `likes`
12. `story_views`

Also run:

```powershell
supabase migration list
```

The migration should appear in both the **Local** and **Remote** columns.

> If `db push` fails on `create extension postgis`, open **Database → Extensions**
> in the dashboard, enable **PostGIS** (schema `extensions`), then run
> `supabase db push` again.

✅ **Checkpoint 7:** `supabase db push` finished and the 12 tables are visible.

## 18. Step 8 — Generate the real database types

The app should not guess column names. Supabase can generate TypeScript types
from the live database.

From the root:

```powershell
npx supabase gen types typescript --linked | Out-File -Encoding utf8 packages/supabase/src/types.ts
```

What this does:

- `gen types typescript` reads the linked database schema.
- `--linked` uses the project you linked in Step 6.
- `Out-File -Encoding utf8` writes the result to the shared types file.

Open `packages/supabase/src/types.ts`. It should now begin with:

```ts
export type Json = ...
```

and contain:

```ts
export type Database = {
  public: {
    Tables: {
      profiles: { ... }
      businesses: { ... }
      ...
    }
  }
}
```

> If the file is empty, you are probably not linked. Run
> `supabase link --project-ref YOUR_PROJECT_REF` again, then repeat the command.
>
> If you use **Git Bash**, this version also works:
> ```bash
> npx supabase gen types typescript --linked > packages/supabase/src/types.ts
> ```

From now on, after every migration, regenerate types:

```powershell
npm run db:types
```

✅ **Checkpoint 8:** `packages/supabase/src/types.ts` contains `export type Database`.

---

## 19. Step 9 — Create the environment files

Environment files hold values that differ between your computer and production.
They are ignored by Git.

### 19.1 Consumer app

Create `apps/consumer/.env.example` (committed):

```bash
EXPO_PUBLIC_SUPABASE_URL=
EXPO_PUBLIC_SUPABASE_ANON_KEY=
```

Create `apps/consumer/.env` (not committed) and fill it in:

```bash
EXPO_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co
EXPO_PUBLIC_SUPABASE_ANON_KEY=YOUR_ANON_KEY
```

### 19.2 Business console

Create `apps/business/.env.example` (committed):

```bash
PUBLIC_SUPABASE_URL=
PUBLIC_SUPABASE_ANON_KEY=
```

Create `apps/business/.env` (not committed):

```bash
PUBLIC_SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co
PUBLIC_SUPABASE_ANON_KEY=YOUR_ANON_KEY
```

### 19.3 Root server-only example

Create a root `.env.example` for future server-side tools. Do **not** create a
root `.env` yet.

```bash
# Server-only. Never expose these in a client app.
SUPABASE_URL=
SUPABASE_SERVICE_ROLE_KEY=

# Payments (Phase 8)
PAYMOB_API_KEY=
PAYMOB_SECRET=
PAYMOB_HMAC_SECRET=
PAYMOB_MERCHANT_ID=

# AI (Phase 8)
OPENAI_API_KEY=

# Maps (Phase 6)
MAPTILER_KEY=

# Monitoring (Phase 12)
SENTRY_AUTH_TOKEN=
```

> `EXPO_PUBLIC_*` and `PUBLIC_*` are **compiled into the client**. Only put
> public values there. The `anon` key is designed to be public; RLS protects the
> data. The `service_role` key is not public and must never appear in these files.

### 19.4 Confirm Git ignores the secrets

From the root:

```powershell
git status
```

`apps/consumer/.env` and `apps/business/.env` must **not** appear. Only the
`.env.example` files should appear.

✅ **Checkpoint 9:** both apps have `.env` and `.env.example`, and `git status`
does not list either `.env`.

---

## 20. Step 10 — Configure Supabase Auth

### 20.1 Turn off email confirmation for development

1. Dashboard → **Authentication**.
2. Open **Sign In / Providers** (older dashboards: **Providers**).
3. Click **Email**.
4. Keep **Enable email provider** on.
5. Turn **Confirm email** off for now.
6. Save.

> Turn confirmation back on before production. It is off now so you can create a
> test user without setting up an email server.

### 20.2 Set the URLs

1. Dashboard → **Authentication → URL Configuration**.
2. **Site URL:** `http://localhost:5173`
3. **Redirect URLs:** add all three:
   - `http://localhost:5173/auth/callback`
   - `http://localhost:8081`
   - `aura://auth-callback`
4. Save.

### 20.3 Create a test user

1. Dashboard → **Authentication → Users**.
2. Click **Add user → Create new user**.
3. Email: `test@example.com`
4. Password: choose a strong password and save it somewhere safe.
5. Enable **Auto Confirm User**.
6. Create.

Now open **Table Editor → profiles**. There should be one row with:

- `id` equal to the user's id
- `display_name` equal to `test` (the part before `@`)
- `role` equal to `consumer`

If the row is missing, the signup trigger did not run. Check **Logs → Postgres**
for the error, then tell me the exact message.

### 20.4 Optional: verify RLS is on everywhere

Open **SQL Editor**, paste this, and run it:

```sql
select tablename, rowsecurity
from pg_tables
where schemaname = 'public'
order by tablename;
```

Every row should show `rowsecurity = true`. If any table shows `false`, stop and
tell me which one.

✅ **Checkpoint 10:** the test user exists and `profiles` contains one row.

## 21. Step 11 — Connect the consumer app

### 21.1 Create the Supabase client

Create the folder `apps/consumer/src/lib/` and the file
`apps/consumer/src/lib/supabase.ts`:

```ts
import 'react-native-url-polyfill/auto';
import * as SecureStore from 'expo-secure-store';
import { createClient } from '@supabase/supabase-js';
import { AppState } from 'react-native';
import type { Database } from '@aura/supabase';

const storage = {
  getItem: (key: string) => SecureStore.getItemAsync(key),
  setItem: (key: string, value: string) => SecureStore.setItemAsync(key, value),
  removeItem: (key: string) => SecureStore.deleteItemAsync(key),
};

export const supabase = createClient<Database>(
  process.env.EXPO_PUBLIC_SUPABASE_URL!,
  process.env.EXPO_PUBLIC_SUPABASE_ANON_KEY!,
  {
    auth: {
      storage,
      autoRefreshToken: true,
      persistSession: true,
      detectSessionInUrl: false,
    },
  },
);

// Refresh the session only while the app is in the foreground.
AppState.addEventListener('change', (state) => {
  if (state === 'active') {
    supabase.auth.startAutoRefresh();
  } else {
    supabase.auth.stopAutoRefresh();
  }
});
```

What this file does:

- Stores the login session in the phone's secure storage.
- Stops URL-based session detection (we are not using browser redirects yet).
- Refreshes the token only while the app is open.
- Uses the generated `Database` type, so table and column names are checked by
  TypeScript.

### 21.2 Replace the home screen with a connection check

Open `apps/consumer/app/(tabs)/index.tsx` and replace the **entire file** with:

```tsx
import { useEffect, useState } from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { supabase } from '@/src/lib/supabase';

export default function HomeScreen() {
  const [status, setStatus] = useState('Checking Supabase…');

  useEffect(() => {
    let cancelled = false;

    async function check() {
      const { error } = await supabase
        .from('profiles')
        .select('id')
        .limit(1);

      if (cancelled) return;

      setStatus(
        error ? `Not connected: ${error.message}` : 'Supabase connected ✅',
      );
    }

    check();

    return () => {
      cancelled = true;
    };
  }, []);

  return (
    <View style={styles.container}>
      <Text style={styles.title}>Aura</Text>
      <Text style={styles.status}>{status}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#0B0B0F',
    gap: 12,
  },
  title: {
    color: '#FAFAFA',
    fontSize: 32,
    fontWeight: '700',
  },
  status: {
    color: '#A1A1AA',
    fontSize: 16,
    textAlign: 'center',
    paddingHorizontal: 24,
  },
});
```

> The `@/` alias points to the app root. If your editor shows a red underline,
> restart the TypeScript server in VS Code: **Ctrl+Shift+P → TypeScript: Restart
> TS Server**.
>
> If your Expo app uses the classic `App.tsx` entry instead of Expo Router (this
> repository’s scaffold does), put the same screen in `App.tsx` and import
> `./src/lib/supabase`. Do not create `app/(tabs)/index.tsx` in that case.

### 21.3 Start the app

From the root:

```powershell
npm run dev:consumer
```

Expected:

- A QR code appears in the terminal.
- The line `Metro waiting on exp://...` appears.

On your phone:

1. Open **Expo Go**.
2. Android: tap **Scan QR code**. iPhone: use the Camera app and tap the banner.
3. Wait for the JavaScript bundle to load.

You should see:

```text
Aura
Supabase connected ✅
```

> Use the phone for this check. `expo-secure-store` is native-only; the web
> preview may not support session storage yet.
>
> If the phone cannot reach Metro, make sure the phone and PC are on the same
> Wi-Fi. If that still fails, stop the server and run:
> ```powershell
> cd apps/consumer
> npx expo start --tunnel
> ```
> Then scan the new QR code.

### 21.4 If it says “Not connected”

Check these in order:

1. Did you restart Expo after creating `.env`? Stop with `Ctrl+C`, then run
   `npm run dev:consumer` again.
2. Is `EXPO_PUBLIC_SUPABASE_URL` exactly `https://<ref>.supabase.co` (no slash
   at the end)?
3. Is the key the **anon** key, not the `service_role` key?
4. Does the `profiles` table exist in the Table Editor?
5. Is the phone online?

✅ **Checkpoint 11:** the phone shows “Supabase connected ✅”.

## 22. Step 12 — Connect the business console

The console uses `@supabase/ssr`. The server reads the session from cookies, so
authentication will work later without exposing server keys.

### 22.1 Create the environment schema and server hook

SvelteKit **3** replaced typed `$env/static/public` with `$app/env/public` and a
new `src/env.ts` file. Create `apps/business/src/env.ts`:

```ts
import { defineEnvVars } from '@sveltejs/kit/env';

export const variables = defineEnvVars({
  PUBLIC_SUPABASE_URL: { public: true, static: true },
  PUBLIC_SUPABASE_ANON_KEY: { public: true, static: true },
});
```

These two values are safe in client code. Never add the `service_role` key.

> On SvelteKit **2**, skip `src/env.ts` and import the two values from
> `$env/static/public` in the hook instead.

Create `apps/business/src/hooks.server.ts`:

```ts
import { createServerClient } from '@supabase/ssr';
import {
  PUBLIC_SUPABASE_URL,
  PUBLIC_SUPABASE_ANON_KEY,
} from '$app/env/public';
import type { Handle } from '@sveltejs/kit/hooks';
import type { Database } from '@aura/supabase';

export const handle: Handle = async ({ event, resolve }) => {
  event.locals.supabase = createServerClient<Database>(
    PUBLIC_SUPABASE_URL,
    PUBLIC_SUPABASE_ANON_KEY,
    {
      cookies: {
        getAll: () => event.cookies.getAll(),
        setAll: (cookiesToSet) => {
          cookiesToSet.forEach(({ name, value, options }) => {
            event.cookies.set(name, value, { ...options, path: '/' });
          });
        },
      },
    },
  );

  event.locals.safeGetSession = async () => {
    const {
      data: { session },
    } = await event.locals.supabase.auth.getSession();

    if (!session) {
      return { session: null, user: null };
    }

    const {
      data: { user },
      error,
    } = await event.locals.supabase.auth.getUser();

    if (error) {
      return { session: null, user: null };
    }

    return { session, user };
  };

  return resolve(event, {
    filterSerializedResponseHeaders: (name) =>
      name === 'content-range' || name === 'x-supabase-api-version',
  });
};
```

> On SvelteKit **2**, import `Handle` from `@sveltejs/kit` and the two
> `PUBLIC_*` values from `$env/static/public`.

### 22.2 Tell TypeScript about `locals`

Replace `apps/business/src/app.d.ts` with:

```ts
import type { SupabaseClient, Session, User } from '@supabase/supabase-js';
import type { Database } from '@aura/supabase';

declare global {
  namespace App {
    interface Locals {
      supabase: SupabaseClient<Database>;
      safeGetSession: () => Promise<{
        session: Session | null;
        user: User | null;
      }>;
    }
  }
}

export {};
```

### 22.3 Load the session for every page

Create `apps/business/src/routes/+layout.server.ts`:

```ts
import type { LayoutServerLoad } from './$types';

export const load: LayoutServerLoad = async ({
  locals: { safeGetSession },
}) => {
  const { user } = await safeGetSession();
  return { user };
};
```

> We return only the user, not the session object. The access token stays in the
> HTTP-only cookie and is not serialized into the page.

### 22.4 Query the database on the home page

Create `apps/business/src/routes/+page.server.ts`:

```ts
import { displayNameSchema } from '@aura/core';
import type { PageServerLoad } from './$types';

export const load: PageServerLoad = async ({ locals }) => {
  const { count, error } = await locals.supabase
    .from('profiles')
    .select('*', { count: 'exact', head: true });

  return {
    connected: !error,
    profileCount: count ?? 0,
    message: error?.message ?? null,
    coreWorks: displayNameSchema.safeParse('Aura').success,
  };
};
```

### 22.5 Show the result

Replace `apps/business/src/routes/+page.svelte` with:

```svelte
<script lang="ts">
  import type { PageProps } from './$types';

  let { data }: PageProps = $props();
</script>

<svelte:head>
  <title>Aura Business</title>
</svelte:head>

<main>
  <h1>Aura Business</h1>

  {#if data.connected}
    <p class="ok">Supabase connected ✅ ({data.profileCount} profiles)</p>
  {:else}
    <p class="error">Not connected: {data.message}</p>
  {/if}

  <p class="muted">
    Shared core package:
    {data.coreWorks ? 'working ✅' : 'not working ❌'}
  </p>
</main>

<style>
  :global(body) {
    margin: 0;
    background: #0b0b0f;
    color: #fafafa;
    font-family:
      Inter, ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont,
      'Segoe UI', sans-serif;
  }

  main {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 1rem;
    padding: 1.5rem;
    text-align: center;
  }

  h1 {
    margin: 0;
    font-size: 2.25rem;
    line-height: 1.1;
  }

  p {
    margin: 0;
    font-size: 1.1rem;
  }

  .ok {
    color: #34d399;
  }

  .error {
    color: #f87171;
  }

  .muted {
    color: #71717a;
    font-size: 0.875rem;
  }
</style>
```

### 22.6 Run the console

From the root:

```powershell
npm run dev:business
```

Open <http://localhost:5173>.

Expected:

```text
Aura Business
Supabase connected ✅ (1 profiles)
Shared core package: working ✅
```

> This page uses scoped inline CSS, so it does not need Tailwind or an
> `app.css` file. If you add Tailwind later, replace the `<style>` block with
> utility classes.

### 22.7 If the console says “Not connected”

1. Stop the server and start it again after changing `.env`.
2. Confirm `PUBLIC_SUPABASE_URL` and `PUBLIC_SUPABASE_ANON_KEY` are in
   `apps/business/.env` (not only in the root).
3. Confirm the key is the **anon** key.
4. Run the TypeScript check:
   ```powershell
   npm run check --workspace=business
   ```
5. If it says `Cannot find module '@aura/core'`, run `npm install` at the root
   again and confirm `"@aura/core": "*"` is in `apps/business/package.json`.

✅ **Checkpoint 12:** the browser shows “Supabase connected ✅”.

## 23. Step 13 — Run both apps together

You need **two terminals**. Both start from the root of `aura`.

**Terminal 1 — business console:**

```powershell
cd C:\Users\Joe\Documents\GitHub\aura
npm run dev:business
```

Leave it running. Open <http://localhost:5173>.

**Terminal 2 — consumer app:**

```powershell
cd C:\Users\Joe\Documents\GitHub\aura
npm run dev:consumer
```

Leave it running. Scan the QR code with Expo Go.

> To stop a server, click its terminal and press `Ctrl+C`.

---

## 24. Step 14 — First commit and push to GitHub

### 24.1 Check what will be committed

From the root:

```powershell
git status
```

You should see the project files. You should **not** see:

- `node_modules`
- `apps/consumer/.env`
- `apps/business/.env`
- `.expo`
- `.svelte-kit`

If a `.env` file appears, stop and fix `.gitignore` before committing.

You can double-check tracked env files:

```powershell
git ls-files | Select-String "\.env"
```

Expected: only `.env.example` files.

### 24.2 Commit

```powershell
git add .
git commit -m "chore: scaffold Aura monorepo and initial schema"
```

### 24.3 Create the GitHub repository

1. Open <https://github.com/new>.
2. Repository name: `aura`.
3. Visibility: **Private** for now (make it public when the portfolio is ready).
4. Do **not** add a README, `.gitignore`, or license. The local repo already has them.
5. Click **Create repository**.

### 24.4 Push

Copy the repository URL from GitHub, then run:

```powershell
git remote add origin https://github.com/YOUR_USERNAME/aura.git
git push -u origin main
```

The first push opens a browser window for GitHub sign-in. Approve it.

Check:

```powershell
git log --oneline
```

You should see your first commit.

✅ **Checkpoint 13:** the code is on GitHub and no `.env` file is there.

---

## 25. Track A troubleshooting

> Track B troubleshooting is in **section 45.4**. The items below assume npm and cloud Supabase.

| Problem | What to do |
|---|---|
| `npm.ps1 cannot be loaded` | Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, reopen PowerShell. |
| `supabase` is not recognized | Close and reopen PowerShell. If it still fails, use `npx supabase` instead of `supabase`. |
| `supabase link` rejects the password | Reset it in **Project Settings → Database → Reset database password**, then link again. |
| `db push` fails on `postgis` | Enable **PostGIS** in **Database → Extensions** (schema `extensions`), then run `supabase db push` again. |
| Generated `types.ts` is empty | Confirm `supabase projects list` shows the project. Run the command again in Git Bash if PowerShell encoding fails. |
| Expo QR code does not load | Phone and PC must be on the same Wi-Fi. Allow Node.js through Windows Firewall. Try `npx expo start --tunnel` inside `apps/consumer`. |
| Expo Go says the SDK is incompatible | Update Expo Go from the store. Then run `npx expo install --fix` inside `apps/consumer`. |
| `$env/static/public` or `$app/env/public` cannot be imported, or values are empty | On SvelteKit 3, confirm `apps/business/src/env.ts` exports `defineEnvVars(...)`. The `.env` file must be `apps/business/.env`, and the dev server must be restarted after changing it. On SvelteKit 2, use `$env/static/public` instead of `$app/env/public`. |
| `relation "profiles" does not exist` | The migration was not pushed, or the CLI is linked to a different project. Run `supabase migration list`. |
| `permission denied for table profiles` | RLS policy or grant is missing. Re-run the migration and send me the exact error. |
| Port 5173 is already in use | Stop the other process, or run `npm run dev:business -- --port 5174`. |
| `git push` asks for a password | GitHub no longer accepts account passwords. Use the browser sign-in or a personal access token. |
| `code` is not recognized | Open VS Code manually: **File → Open Folder → aura**. |
| npm prints peer-dependency warnings | Warnings are normal. Do not use `--force` unless a command actually fails. |

When an error is not in this table, copy the **full terminal output** and the
**step number** into chat. Do not delete `node_modules` or the database as a first
response.

---

## 26. What we deliberately skipped today

| Item | When we add it |
|---|---|
| Docker + WSL2 + local Supabase | **Track B covers this fully.** Track A uses cloud Supabase. |
| pnpm + Turborepo | **Track B covers this fully.** Track A uses npm workspaces. |
| MapLibre map + native development build | Phase 6 map slice. Requires `npx expo prebuild` and a development build, not Expo Go. |
| NativeWind styling | First real UI slice. |
| Edge Functions + Paymob | Phase 8. |
| Full finance/ledger migration | Next backend step (Phase 5 of the build plan). |
| GitHub Actions CI/CD | Phase 10. |
| EAS Build + app store | Phase 10 / Phase 13. |
| Cloudflare deployment | Phase 10. |
| Sentry | Phase 12. |
| `pg_cron`, `pgvector`, AI | When those features start. |
| i18n + Arabic RTL | Phase 6 polish. |

This is intentional. A working, verified foundation is more valuable than a large
half-configured stack.

---

## 27. Next step (both tracks)

The setup foundation is done. Do not build Phase 7.5 features on the historical setup schema.

1. Complete **Phase 7.4.1 — Schema Reconciliation & Migration Baseline (Track B)**. It reconciles the existing migrations against Phase 3 v2, Phase 5.1 v2, and Phase 7.1, adds RLS/grants and SQL authorization tests, and regenerates types. On Track A, apply the same reconciliation rules before consumer work.
2. Continue with **Phase 7.5 — Consumer App — Build Slices (Track B)**. Start with its Checkpoint 0 handoff verification, then build the slices one at a time with a checkpoint and commit after each:

   - consumer auth screens;
   - business onboarding;
   - native map shell and business pins;
   - people layer — 24h-active story, circle, medium view, follow, like.

The legacy SQL examples in this walkthrough are historical and must not be used as the feature schema.

---

## 28. Track A command cheat sheet

> Track B uses pnpm, Turborepo, Docker, and local Supabase. Its command reference is **section 45.3**.

```powershell
# Go to the project
cd C:\Users\Joe\Documents\GitHub\aura

# Install after pulling changes or editing package.json
npm install

# Run the apps (use two terminals)
npm run dev:business
npm run dev:consumer

# Database
supabase db push
npm run db:types
supabase migration list

# Checks
npm run check --workspace=business

# Git
git status
git add .
git commit -m "type: short description"
git push
```

---

## 29. Track A final checklist

- [ ] Node 22 LTS, Git, VS Code, Supabase CLI installed.
- [ ] `aura` repository created and opened in VS Code.
- [ ] Root `package.json`, `.gitignore`, `.gitattributes`, `.editorconfig` created.
- [ ] Expo consumer app scaffolded.
- [ ] SvelteKit business console scaffolded.
- [ ] Four shared packages created.
- [ ] `npm install` succeeds at the root.
- [ ] Supabase cloud project created and linked.
- [ ] First migration pushed.
- [ ] 12 tables visible with RLS enabled.
- [ ] Generated database types exist.
- [ ] Both `.env` files created and ignored by Git.
- [ ] Test user created with an automatic profile row.
- [ ] Consumer app shows “Supabase connected ✅”.
- [ ] Business console shows “Supabase connected ✅”.
- [ ] First commit pushed to GitHub.

**End of Track A.**

---

# Part II — Track B: Docker + WSL2 + Local Supabase + pnpm + Turborepo

> **This is a complete setup, not a recommendation.** Track B replaces the package manager, task runner, and database workflow. The app code and SQL schema stay the same.

---

## 30. Track B architecture

Track B uses three layers:

```text
Windows 11 host
├─ PowerShell
│  ├─ pnpm (workspace installs)
│  ├─ Turborepo (task runner)
│  ├─ Supabase CLI (talks to Docker)
│  ├─ Expo / Metro (consumer app)
│  └─ SvelteKit / Vite (business console)
│
├─ Docker Desktop for Windows
│  └─ WSL 2 backend
│     └─ Supabase containers:
│        Postgres + PostGIS, Kong, Auth (GoTrue), Studio,
│        Storage, Realtime, Inbucket, imgproxy, ...
│
└─ Ubuntu on WSL 2
   ├─ Linux shell (learning lab)
   └─ docker CLI connected to Docker Desktop
```

Why this layout:

- **Docker Desktop** manages the Supabase containers. On Windows it uses the **WSL 2 backend**, so the containers really run in a lightweight Linux VM.
- **Ubuntu on WSL 2** gives you a real Linux terminal and the `docker` CLI. You can inspect the same Supabase containers from inside Ubuntu.
- **pnpm and Turborepo run on Windows** because Expo Go + Metro + local Supabase ports are much more reliable on the host. You are still using WSL 2 for Docker, which is the part you want to learn.
- **Supabase CLI runs on Windows** so its health checks and published ports work with Docker Desktop without extra WSL networking configuration.

If you later want to run the whole app stack inside Ubuntu, section 45.5 explains the trade-offs. It is not required for Track B.

### 30.1 What changes compared with Track A

| Area | Track A | Track B |
|---|---|---|
| Workspace file | `package.json` `workspaces` | `pnpm-workspace.yaml` |
| Install | `npm install` | `pnpm install` |
| Scripts | npm workspaces | Turborepo |
| Local package links | `"*"` | `"workspace:*"` |
| Database | Cloud project + `db push` | Local Docker + `db reset` |
| Types | `--linked` | `--local` |
| Env URL | `https://<ref>.supabase.co` | `http://127.0.0.1:54321` or LAN IP |
| Docker | Not used | Required |
| WSL 2 | Not used | Installed and used for Docker |

---

## 31. Step B0 — Install WSL 2

### 31.1 Check Windows version and virtualization

You need:

- Windows 11 (or Windows 10 version 2004+).
- Virtualization enabled in BIOS/UEFI (Intel VT-x or AMD-V).
- Administrator access.

Open **Task Manager → Performance → CPU** and check that **Virtualization: Enabled**.

### 31.2 Install WSL 2 and Ubuntu

Open **PowerShell as Administrator** (right-click Start → Terminal (Admin) or Windows PowerShell (Admin)).

```powershell
wsl --install -d Ubuntu
```

This enables the Virtual Machine Platform and WSL features, installs the WSL 2 kernel, and installs Ubuntu. Restart the computer when asked.

After restart, Ubuntu opens and asks for a Linux username and password. Choose a simple username (for example `joe`) and a password you will remember. The password is for `sudo` inside Ubuntu.

### 31.3 Verify WSL 2

Open a normal PowerShell window:

```powershell
wsl --status
wsl -l -v
```

Expected:

```text
NAME      STATE           VERSION
* Ubuntu    Running         2
```

The version must be **2**. If it says `1`, run:

```powershell
wsl --set-version Ubuntu 2
```

Update WSL:

```powershell
wsl --update
```

### 31.4 Open Ubuntu

```powershell
wsl -d Ubuntu
```

You are now in a Linux shell. Check:

```bash
uname -a
pwd
ls
```

Type `exit` to return to PowerShell.

> **Path rule:** inside Ubuntu, your Windows `C:` drive is at `/mnt/c/...`. File operations on `/mnt/c` are slower than inside the Linux filesystem (`~/...`). Track B keeps the repo on Windows, so the Supabase CLI on Windows reads it directly; you will only explore `/mnt/c` from Ubuntu when learning.

✅ **Checkpoint B0:** `wsl -l -v` shows Ubuntu with version 2.

---

## 32. Step B1 — Install Docker Desktop

### 32.1 Install

In PowerShell:

```powershell
winget install --id Docker.DockerDesktop -e
```

Or download from <https://www.docker.com/products/docker-desktop/> and run the installer. Choose **Use WSL 2 instead of Hyper-V** if the installer asks.

Restart Windows if the installer asks.

### 32.2 Enable the WSL 2 backend

1. Open **Docker Desktop**.
2. Sign in or choose **Continue without signing in** (a Docker account is optional for local use).
3. Open **Settings** (gear icon).
4. **General** → enable **Use the WSL 2 based engine**.
5. **Resources → WSL Integration** → enable **Enable integration with my default WSL distro** and toggle **Ubuntu** on.
6. Click **Apply & restart**.

Wait until the Docker whale icon in the system tray stops animating and shows **Docker Desktop is running**.

### 32.3 Verify Docker from Windows

Open a new PowerShell:

```powershell
docker --version
docker info
```

`docker info` should include:

```text
Server Version: ...
Operating System: Docker Desktop
...
```

If you see `Cannot connect to the Docker daemon`, Docker Desktop is not running yet. Start it and wait.

### 32.4 Verify Docker from Ubuntu

```powershell
wsl -d Ubuntu
```

Inside Ubuntu:

```bash
docker --version
docker run hello-world
```

Expected: a “Hello from Docker!” message.

If Ubuntu says `docker: command not found`, the WSL integration toggle is off. Go back to Docker Desktop → Settings → Resources → WSL Integration and enable Ubuntu, then reopen Ubuntu.

### 32.5 Understand what you just installed

- **WSL 2** is a lightweight Linux VM managed by Windows.
- **Ubuntu** is your Linux distribution inside that VM.
- **Docker Desktop** runs the Docker engine in its own WSL 2 environment.
- The `docker` command in Ubuntu is wired to Docker Desktop through WSL integration.
- **Containers** are isolated processes. **Images** are their read-only templates. **Volumes** store data that survives container restarts.

✅ **Checkpoint B1:** `docker run hello-world` works in both PowerShell and Ubuntu.

---

## 33. Step B2 — Docker and WSL 2 learning lab

Do this once. It teaches you the commands you will use when something goes wrong.

### 33.1 Basic Docker commands (PowerShell or Ubuntu)

```bash
docker --version
docker info
docker ps
docker ps -a
docker images
docker volume ls
docker system df
```

What they mean:

| Command | Meaning |
|---|---|
| `docker ps` | Running containers |
| `docker ps -a` | All containers, including stopped ones |
| `docker images` | Downloaded images |
| `docker volume ls` | Persistent data volumes |
| `docker system df` | Disk used by images, containers, and volumes |
| `docker logs <name>` | Logs from a container |
| `docker stats` | Live CPU/memory usage (press `Ctrl+C` to stop) |

### 33.2 WSL 2 commands (PowerShell)

```powershell
wsl -l -v
wsl --status
wsl --update
wsl -d Ubuntu
wsl --shutdown
```

`wsl --shutdown` stops all WSL distributions. Docker Desktop may need a few seconds to restart afterwards.

### 33.3 Optional WSL 2 resource limits

If Docker + WSL 2 use too much memory, create `C:\Users\Joe\.wslconfig`:

```ini
[wsl2]
memory=6GB
processors=4
```

Then:

```powershell
wsl --shutdown
```

Restart Docker Desktop. Adjust the numbers to your PC (do not give WSL more than half your RAM).

### 33.4 Safety rules

- **Do not** run `docker system prune -a` while learning. It deletes images and can force a long re-download.
- **Do not** delete Supabase volumes manually. Use `supabase stop --no-backup` when you intentionally want a fresh local database.
- Use `supabase stop` for a normal shutdown. It keeps your data.
- Use `supabase db reset` to re-apply migrations without deleting the Docker images.

✅ **Checkpoint B2:** you can explain the difference between an image, a container, and a volume, and `docker ps` works.

---

## 34. Step B3 — Install pnpm and confirm the Supabase CLI

### 34.1 Install pnpm on Windows

Node 22 ships with Corepack. In PowerShell:

```powershell
corepack enable
corepack prepare pnpm@latest --activate
pnpm -v
```

Expected: a version such as `10.x.x`.

If `corepack` is not recognized or fails:

```powershell
npm install -g pnpm
pnpm -v
```

> Corepack pins the package manager version per project. Global pnpm is a valid fallback. Do not install both npm and pnpm dependencies in the same repo.

### 34.2 Confirm the Supabase CLI

Track B runs the Supabase CLI on **Windows**:

```powershell
supabase --version
```

Expected: `2.x.x`.

If it is missing:

```powershell
npm install -g supabase
```

> Docker Desktop must be running before any `supabase start` command. The CLI needs the Docker engine.

### 34.3 Optional: practice pnpm inside Ubuntu

You do not need this for Track B, but it is useful WSL 2 practice. Inside Ubuntu:

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
source ~/.bashrc
nvm install 22
nvm use 22
npm install -g pnpm
pnpm -v
```

This installs Node and pnpm **inside Ubuntu**. They are separate from the Windows installs. Do not run project commands from both environments at the same time.

✅ **Checkpoint B3:** `pnpm -v` and `supabase --version` work in PowerShell.

---

## 35. Step B4 — Create or convert the repository

### 35.1 Starting fresh with Track B

Use the same folder location:

```powershell
cd C:\Users\Joe\Documents\GitHub
mkdir aura
cd aura
git init
git branch -M main
code .
```

**Stop following Track A at section 7.** Do not create the npm `package.json` from section 7.1. Use the Track B root files in section 36.

### 35.2 Converting an existing Track A repository

If you already completed part of Track A and want to switch, keep the files and change the tooling. First commit or stash your work:

```powershell
git status
git add .
git commit -m "chore: checkpoint before pnpm and local Supabase"
```

Remove npm installs and the npm lockfile:

```powershell
Remove-Item -Recurse -Force node_modules -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force apps/consumer/node_modules -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force apps/business/node_modules -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force packages/core/node_modules -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force packages/supabase/node_modules -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force packages/design-tokens/node_modules -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force packages/config/node_modules -ErrorAction SilentlyContinue
Remove-Item package-lock.json -ErrorAction SilentlyContinue
Remove-Item apps/consumer/package-lock.json -ErrorAction SilentlyContinue
Remove-Item apps/business/package-lock.json -ErrorAction SilentlyContinue
```

Remove the cloud link so Track B cannot accidentally push to the cloud project:

```powershell
Remove-Item supabase/.temp/project-ref -ErrorAction SilentlyContinue
```

> The `supabase/.temp` folder is local and gitignored. Removing `project-ref` only unlinks this folder; it does not delete the cloud project.

You will replace `package.json`, add `pnpm-workspace.yaml`, `.npmrc`, and `turbo.json`, and change `"*"` to `"workspace:*"` in the next sections.

### 35.3 Keep the migration

The SQL migration from section 17 is identical in Track B. Keep the existing file. If you are starting fresh, create it in section 39.

✅ **Checkpoint B4:** the repo exists, and no `package-lock.json` or `node_modules` from npm remain.

---

## 36. Step B5 — Track B root files

### 36.1 `pnpm-workspace.yaml`

Create at the repo root:

```yaml
packages:
  - "apps/*"
  - "packages/*"

# pnpm 12 blocks dependency build scripts by default.
# These packages need their install scripts for native/binary artifacts.
allowBuilds:
  "@sentry/cli": true
  esbuild: true
  sharp: true
```

> pnpm 10 and 11 use `onlyBuiltDependencies: [esbuild, sharp]`.
> pnpm 12 uses the `allowBuilds` map shown above and rewrites the file when you
> run `pnpm approve-builds`. Use the format that matches your installed pnpm:
> `pnpm -v`.

This replaces the npm `"workspaces"` field. pnpm reads it to link `apps/*` and `packages/*`.

### 36.2 `.npmrc`

Create at the repo root:

```ini
# Expo and Metro need a flat, hoisted node_modules layout.
# Without this, React Native can fail to resolve modules in a pnpm monorepo.
node-linker=hoisted
```

> This is the most important pnpm setting for this project. Do not remove it.

### 36.3 `turbo.json`

Create at the repo root:

```json
{
  "$schema": "https://turbo.build/schema.json",
  "ui": "tui",
  "tasks": {
    "dev": {
      "cache": false,
      "persistent": true
    },
    "build": {
      "dependsOn": ["^build"],
      "outputs": ["dist/**", ".svelte-kit/**", "build/**"]
    },
    "check": {
      "dependsOn": ["^check"]
    },
    "lint": {}
  }
}
```

What each task means:

- `dev` — long-running dev servers; never cached.
- `build` — builds a package after its dependencies.
- `check` — TypeScript/Svelte checks; runs after dependency checks.
- `lint` — linting.

### 36.4 Replace root `package.json`

Replace the root `package.json` with:

```json
{
  "name": "aura",
  "private": true,
  "version": "0.1.0",
  "scripts": {
    "dev": "turbo run dev",
    "dev:consumer": "turbo run dev --filter=consumer",
    "dev:business": "turbo run dev --filter=business",
    "build": "turbo run build",
    "check": "turbo run check",
    "lint": "turbo run lint",
    "db:start": "supabase start",
    "db:stop": "supabase stop",
    "db:reset": "supabase db reset",
    "db:status": "supabase status",
    "db:types": "supabase gen types typescript --local > packages/supabase/src/types.ts"
  }
}
```

There is **no `workspaces` field** and **no `packageManager` field yet**. We add Turbo and pin pnpm during install.

> Optional: after `pnpm -v`, run `corepack use pnpm@latest` to write the exact pnpm version into `package.json`. This is recommended for reproducible installs.

### 36.5 Keep the other root files

Use the same files from Track A:

- `.gitignore` (section 7.2)
- `.gitattributes` (section 7.3)
- `.editorconfig` (section 7.4)
- `README.md`, `SECURITY.md`, `CHANGELOG.md`, `docs/adr/` (section 8)

Then add these lines to `.gitignore`:

```gitignore
# Turborepo
.turbo/

# pnpm
pnpm-debug.log*
```

Update the README commands for Track B:

```markdown
## Install

pnpm install

## Run the business console

pnpm dev:business

## Run the consumer app

pnpm dev:consumer

## Database

pnpm db:start
pnpm db:reset
pnpm db:types
```

### 36.6 Add ADR 0002

Create `docs/adr/0002-local-first-stack.md`:

```markdown
# ADR 0002 — Local-first development stack (Track B)

**Status:** Accepted
**Date:** 2026-12-06

## Context

The builder wants to learn Docker and WSL 2 and develop against a local Supabase
instance instead of a cloud project. The project also needs a fast monorepo task
runner.

## Decision

1. Use pnpm workspaces instead of npm workspaces.
2. Use Turborepo for dev, build, check, and lint tasks.
3. Use Docker Desktop with the WSL 2 backend.
4. Run local Supabase containers through the Supabase CLI.
5. Keep Expo/Metro, SvelteKit, pnpm, and the Supabase CLI on Windows for reliable
   device networking. Use Ubuntu on WSL 2 as the Linux and Docker learning
   environment.
6. Keep all schema changes in `supabase/migrations`. Apply them locally with
   `supabase db reset`.

## Consequences

- Local development works offline after the first Docker image pull.
- Docker images and volumes use roughly 8–12 GB of disk.
- WSL 2 and Docker Desktop must be running before `supabase start`.
- The app stack can be moved into Ubuntu later, but Expo device networking then
  requires tunnel or mirrored networking.

## Supersedes

This ADR supersedes ADR 0001 for Track B only. ADR 0001 remains valid for Track A.
```

✅ **Checkpoint B5:** `pnpm-workspace.yaml`, `.npmrc`, `turbo.json`, and the Track B `package.json` exist.

---

## 37. Step B6 — Update the app packages for pnpm

### 37.1 Consumer app

Open `apps/consumer/package.json`.

Add the workspace dependencies:

```json
"@aura/core": "workspace:*",
"@aura/supabase": "workspace:*",
```

Add a `dev` script and a `check` script:

```json
{
  "scripts": {
    "dev": "expo start",
    "check": "tsc --noEmit"
  }
}
```

Keep the existing `start`, `android`, `ios`, `web`, and `lint` scripts.

### 37.2 Business console

Open `apps/business/package.json`. Add:

```json
"@aura/core": "workspace:*",
"@aura/supabase": "workspace:*",
```

The SvelteKit template already has `dev`, `build`, `check`, and `lint` scripts.

### 37.3 Shared core package

Open `packages/core/package.json` and add a check script:

```json
{
  "scripts": {
    "check": "tsc --noEmit"
  }
}
```

> `workspace:*` is pnpm’s explicit “link this local package” protocol. Do not use
> `"*"` in Track B; that is the npm convention.

✅ **Checkpoint B6:** both apps use `workspace:*` for `@aura/core` and `@aura/supabase`.

---

## 38. Step B7 — Install with pnpm

From the root of `aura`:

```powershell
pnpm install
```

What this does:

- Reads `pnpm-workspace.yaml`.
- Installs dependencies for both apps and all packages.
- Creates one `pnpm-lock.yaml`.
- Links `@aura/core`, `@aura/supabase`, `@aura/design-tokens`, and `@aura/config`.
- Uses the hoisted layout from `.npmrc`.

Expected: a long first install.

### 38.1 If pnpm reports ignored build scripts

pnpm 10 and later block dependency install scripts unless they are approved. You
may see:

```text
Ignored build scripts: @sentry/cli, esbuild, sharp.
Run "pnpm approve-builds" to pick which dependencies should be allowed to run scripts.
```

Run:

```powershell
pnpm approve-builds
```

Use the arrow keys and space bar to select `@sentry/cli`, `esbuild`, and `sharp`,
then confirm. If the prompt does not appear, the `allowBuilds` map in
`pnpm-workspace.yaml` already handled it. pnpm 12 may rewrite that file during
approval; re-add any entries it drops.

### 38.2 Install the root tools

```powershell
pnpm add -D -w turbo prettier typescript
```

This installs Turborepo at the workspace root. Check:

```powershell
pnpm turbo --version
```

### 38.3 Install the shared package dependency

```powershell
pnpm --filter @aura/core add zod
```

### 38.4 Install the consumer dependencies

```powershell
pnpm --filter consumer add @supabase/supabase-js react-native-url-polyfill
pnpm --filter consumer exec expo install expo-secure-store
```

> `pnpm --filter consumer exec ...` runs the command inside `apps/consumer`.
> If pnpm says the filter does not match, check the `"name"` field in
> `apps/consumer/package.json` and use that name.

### 38.5 Install the business console dependencies

```powershell
pnpm --filter business add @supabase/ssr @supabase/supabase-js
```

### 38.6 Verify the workspace links

```powershell
pnpm --filter consumer list @aura/core @aura/supabase
pnpm --filter business list @aura/core @aura/supabase
```

Both should show `link:../../packages/...` paths, not registry versions.

### 38.7 If Metro cannot resolve modules

Run:

```powershell
pnpm --filter consumer exec expo-doctor
```

Make sure `.npmrc` contains `node-linker=hoisted`, then delete `node_modules` and
`pnpm-lock.yaml` and run `pnpm install` again. Do not switch back to npm.

✅ **Checkpoint B7:** `pnpm install` succeeds and the workspace links are present.

---

## 39. Step B8 — Set up local Supabase

### 39.1 Initialize Supabase

If neither `supabase/config.jsonc` nor `supabase/config.toml` exists:

```powershell
supabase init
```

The Supabase CLI **3.x** generates `supabase/config.jsonc`. Older CLIs (2.x and
earlier) generate `supabase/config.toml`. Both are supported; use whichever file
your CLI created. Do not keep both.

If you converted from Track A and a config file already exists, keep it. Only
older interactive versions ask the Deno VS Code question; if yours does, answer
**N**.

### 39.2 Configure the local URLs

Open the generated config file and check these values. Change only what is
listed. For CLI 3.x, the file is JSONC (JSON with comments):

```jsonc
{
  "project_id": "aura",

  "api": {
    "port": 54321
  },

  "db": {
    "port": 54322
  },

  "studio": {
    "port": 54323
  },

  "inbucket": {
    "port": 54324
  },

  "auth": {
    "site_url": "http://localhost:5173",
    "additional_redirect_urls": [
      "http://localhost:5173/auth/callback",
      "http://localhost:8081",
      "aura://auth-callback"
    ],
    "enable_signup": true,
    "email": {
      "enable_signup": true,
      "enable_confirmations": false
    }
  }
}
```

For older CLI 2.x, the equivalent values use the TOML format:

```toml
project_id = "aura"

[api]
port = 54321

[db]
port = 54322

[studio]
port = 54323

[inbucket]
port = 54324

[auth]
site_url = "http://localhost:5173"
additional_redirect_urls = [
  "http://localhost:5173/auth/callback",
  "http://localhost:8081",
  "aura://auth-callback"
]
enable_signup = true

[auth.email]
enable_signup = true
enable_confirmations = false
```

The exact order and extra keys may differ. Keep the generated values for anything
not shown. Do not paste the snippet over the whole generated file; edit only the
listed keys.

Why these values:

- `site_url` is the business console URL.
- `additional_redirect_urls` covers the console callback, Expo web, and the
  mobile deep link.
- `enable_confirmations = false` makes local test users usable immediately.

> Config changes require a Supabase restart:
> ```powershell
> supabase stop
> supabase start
> ```

### 39.3 Create the migration

> **Historical setup example only — not the feature schema.** The SQL from section 17 is retained to explain the Track B local setup flow only. Do not build Phase 7.5 features on it. Complete **Phase 7.4.1 — Schema Reconciliation & Migration Baseline (Track B)** to reconcile the migration baseline against Phase 3 v2, Phase 5.1 v2, and Phase 7.1.

If you are starting fresh:

```powershell
supabase migration new init
```

Open the new file in `supabase/migrations/`. Paste the SQL from **section 17.1**
and **section 17.2** into that single file, in order.

If you converted from Track A, the migration already exists. Do not create a
second one.

### 39.4 Start the local stack

Make sure **Docker Desktop is running**. Then, from the root:

```powershell
supabase start
```

The first run downloads several Docker images. This can take 5–15 minutes
depending on your internet connection. Later starts take seconds.

Expected output includes:

```text
Started supabase local development setup.

         API URL: http://127.0.0.1:54321
          DB URL: postgresql://postgres:postgres@127.0.0.1:54322/postgres
      Studio URL: http://127.0.0.1:54323
    Inbucket URL: http://127.0.0.1:54324
      JWT secret: ...
        anon key: ...
service_role key: ...
```

### 39.5 Apply the migration

If this is the first start, Supabase may already have applied the migration. To be
certain:

```powershell
supabase db reset
```

This drops the local database, re-applies every migration in order, and runs
`supabase/seed.sql` if it exists. It does **not** delete Docker images.

### 39.6 Verify the local tables

Open the local Studio:

<http://127.0.0.1:54323>

Go to **Table Editor**. You should see the same 12 tables:

1. `profiles`
2. `consent`
3. `privacy_event`
4. `businesses`
5. `business_members`
6. `catalog_items`
7. `activities`
8. `people_stories`
9. `person_presence`
10. `follows`
11. `likes`
12. `story_views`

Check RLS in the SQL Editor:

```sql
select tablename, rowsecurity
from pg_tables
where schemaname = 'public'
order by tablename;
```

Every row must show `rowsecurity = true`.

### 39.7 Inspect the Docker containers

This is the WSL 2/Docker learning payoff. In PowerShell or Ubuntu:

```bash
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"
```

You should see containers with names such as:

```text
supabase_db_aura
supabase_kong_aura
supabase_auth_aura
supabase_studio_aura
supabase_storage_aura
supabase_realtime_aura
supabase_inbucket_aura
```

Inspect the database container logs:

```bash
docker logs supabase_db_aura --tail 50
```

Check disk usage:

```bash
docker system df
```

### 39.8 Stop and reset

```powershell
supabase stop          # stop containers, keep data
supabase start         # start again
supabase db reset      # re-apply migrations, keep images
supabase stop --no-backup   # stop and delete local data volumes
```

> `supabase stop --no-backup` is the “clean slate” command. Use it only when you
> intentionally want to lose local data. The next `supabase start` will recreate
> the database and apply migrations.

✅ **Checkpoint B8:** local Studio shows 12 tables with RLS, and `docker ps` shows the Supabase containers.

---

## 40. Step B9 — Generate local database types

With local Supabase running, get the keys:

```powershell
supabase status
```

Copy the **anon key**. The output also shows the API URL, Studio URL, and
`service_role` key.

Generate the types:

```powershell
supabase gen types typescript --local | Out-File -Encoding utf8 packages/supabase/src/types.ts
```

Or use the root script:

```powershell
pnpm db:types
```

Open `packages/supabase/src/types.ts` and confirm it contains:

```ts
export type Database = {
  public: {
    Tables: {
      profiles: { ... }
      businesses: { ... }
      ...
    }
  }
}
```

> The local and cloud schemas are identical because they use the same migration.
> Only the generated types’ source differs (`--local` vs `--linked`).
>
> After every migration:
> ```powershell
> supabase db reset
> pnpm db:types
> ```

✅ **Checkpoint B9:** `packages/supabase/src/types.ts` contains the 12 tables.

---

## 41. Step B10 — Local environment files

### 41.1 Business console

Create `apps/business/.env.example`:

```bash
PUBLIC_SUPABASE_URL=
PUBLIC_SUPABASE_ANON_KEY=
```

Create `apps/business/.env`:

```bash
PUBLIC_SUPABASE_URL=http://127.0.0.1:54321
PUBLIC_SUPABASE_ANON_KEY=YOUR_LOCAL_ANON_KEY
```

The business console runs in your Windows browser and talks to the local Supabase
API on the same machine, so `127.0.0.1` is correct.

### 41.2 Consumer app — choose the right URL

The Expo app can run in three places. Each needs a different host:

| Where the app runs | `EXPO_PUBLIC_SUPABASE_URL` |
|---|---|
| Expo Go on a physical phone | `http://YOUR_PC_LAN_IP:54321` |
| Android emulator | `http://10.0.2.2:54321` |
| Expo web on the same PC | `http://127.0.0.1:54321` |

For a physical phone, find your PC’s LAN IPv4 address:

```powershell
ipconfig
```

Look for the **IPv4 Address** of your Wi-Fi adapter, for example `192.168.1.50`.
Then create `apps/consumer/.env`:

```bash
EXPO_PUBLIC_SUPABASE_URL=http://192.168.1.50:54321
EXPO_PUBLIC_SUPABASE_ANON_KEY=YOUR_LOCAL_ANON_KEY
```

Replace the IP with your own. Do not use `127.0.0.1` on a physical phone: that
means “this phone”, not “your PC”.

### 41.3 Allow the phone to reach the local API

1. Windows Defender Firewall may ask to allow **Docker Desktop** and **Node.js**.
   Allow them on **Private networks**.
2. Make sure the phone and PC are on the same Wi-Fi.
3. From the phone browser, open:

   ```text
   http://YOUR_PC_LAN_IP:54321/rest/v1/
   ```

   You should get a JSON error (for example a 401 or “no API key”), **not** a
   timeout. A timeout means the firewall or Docker port is blocking the phone.

> If you use `npx expo start --tunnel`, the JavaScript bundle goes through the
> tunnel, but Supabase API calls still go directly to `YOUR_PC_LAN_IP:54321`.
> Keep the LAN URL.

### 41.4 Create the `.env.example` files

`apps/consumer/.env.example`:

```bash
EXPO_PUBLIC_SUPABASE_URL=
EXPO_PUBLIC_SUPABASE_ANON_KEY=
```

Keep the root `.env.example` from Track A section 19.3. It documents server-only
keys; do not put the local `service_role` key in an app.

### 41.5 Confirm Git ignores the secrets

```powershell
git status
```

`apps/consumer/.env` and `apps/business/.env` must not appear.

✅ **Checkpoint B10:** both apps have local Supabase URLs and the local anon key, and the phone can reach the API.

---

## 42. Step B11 — Create a local test user

Local Supabase disables email confirmation by default, so you can create a user
immediately.

### 42.1 Create the user in local Studio

1. Open <http://127.0.0.1:54323>.
2. Go to **Authentication → Users**.
3. Click **Add user → Create new user**.
4. Email: `test@example.com`
5. Password: choose a strong local password.
6. Enable **Auto Confirm User**.
7. Create.

### 42.2 Verify the profile trigger

1. Go to **Table Editor → profiles**.
2. You should see one row:
   - `display_name` = `test`
   - `role` = `consumer`

If the row is missing, inspect the database logs:

```powershell
docker logs supabase_db_aura --tail 100
```

Look for an error from `handle_new_user` or the `on_auth_user_created` trigger.
Send me the exact error if it is not obvious.

### 42.3 Local email testing (optional)

If you later enable confirmations locally, Supabase captures outgoing emails in
**Inbucket**:

<http://127.0.0.1:54324>

This is a local mail catcher. It never sends real email.

✅ **Checkpoint B11:** the local test user exists and has a profile row.

---

## 43. Step B12 — Run both apps against local Supabase

The application code is identical to Track A. If you are starting fresh, create:

- `apps/consumer/src/lib/supabase.ts` from section 21.1.
- `apps/consumer/App.tsx` (classic entry) or `apps/consumer/app/(tabs)/index.tsx`
  (Expo Router) from section 21.2.
- `apps/business/src/env.ts` from section 22.1 (SvelteKit 3 only).
- `apps/business/src/hooks.server.ts` from section 22.1.
- `apps/business/src/app.d.ts` from section 22.2.
- `apps/business/src/routes/+layout.server.ts` from section 22.3.
- `apps/business/src/routes/+page.server.ts` from section 22.4.
- `apps/business/src/routes/+page.svelte` from section 22.5.

Do **not** change the code for local Supabase. Only the `.env` values differ.

### 43.1 Start the business console

Terminal 1:

```powershell
cd C:\Users\Joe\Documents\GitHub\aura
pnpm dev:business
```

Open <http://localhost:5173>.

Expected:

```text
Aura Business
Supabase connected ✅ (1 profiles)
Shared core package: working ✅
```

### 43.2 Start the consumer app

Terminal 2:

```powershell
cd C:\Users\Joe\Documents\GitHub\aura
pnpm dev:consumer
```

Scan the QR code with Expo Go. Expected:

```text
Aura
Supabase connected ✅
```

### 43.3 If the phone cannot reach local Supabase

1. Confirm Docker Desktop is running and `supabase start` is still active.
2. Confirm `EXPO_PUBLIC_SUPABASE_URL` uses your PC’s LAN IP, not `127.0.0.1`.
3. Open `http://YOUR_PC_LAN_IP:54321/rest/v1/` in the phone browser. A JSON error
   is good; a timeout is a firewall/network problem.
4. Allow Docker Desktop and Node.js through Windows Firewall on private networks.
5. Restart Expo after changing `.env`:
   ```powershell
   pnpm --filter consumer exec expo start -c
   ```
6. If Metro itself cannot connect, use:
   ```powershell
   pnpm --filter consumer exec expo start --tunnel
   ```
   Keep the LAN IP for `EXPO_PUBLIC_SUPABASE_URL`.

### 43.4 If the console cannot connect

1. Confirm local Supabase is running: `supabase status`.
2. Confirm `apps/business/.env` has `PUBLIC_SUPABASE_URL=http://127.0.0.1:54321`.
3. Restart the dev server after editing `.env`.
4. Check the local Studio table: <http://127.0.0.1:54323>.
5. If the Supabase URL is unreachable from Node, try `http://localhost:54321`
   instead of `127.0.0.1` (some Windows network stacks treat them differently).

✅ **Checkpoint B12:** both apps show “Supabase connected ✅” against the local database.

---

## 44. Step B13 — Turborepo daily workflow

### 44.1 Run tasks

```powershell
pnpm dev             # both apps through Turbo (TUI)
pnpm dev:business    # console only
pnpm dev:consumer    # Expo only
pnpm build           # build all packages that have a build script
pnpm check           # TypeScript/Svelte checks
pnpm lint            # lint all packages that have a lint script
```

### 44.2 Filtered tasks

```powershell
pnpm turbo run check --filter=business
pnpm turbo run check --filter=consumer
pnpm turbo run build --filter=business
```

### 44.3 How caching works

Turborepo hashes the inputs of each task (source files, dependencies, environment)
and skips work when nothing changed. The cache lives in `.turbo/` and is ignored
by Git. `dev` tasks are never cached because they are long-running.

### 44.4 Install after changing dependencies

Always run installs from the root:

```powershell
pnpm install
```

Add a dependency to one app:

```powershell
pnpm --filter consumer add some-package
pnpm --filter business add some-package
```

Add a shared dependency:

```powershell
pnpm --filter @aura/core add some-package
```

Do **not** run `npm install` inside `apps/*`. That creates a second lockfile and
breaks the workspace.

### 44.5 First commit for Track B

```powershell
git add .
git commit -m "chore: add pnpm, Turborepo, and local Supabase workflow"
```

Check that `pnpm-lock.yaml` is tracked and `package-lock.json` is not:

```powershell
git ls-files | Select-String "lock"
```

Expected:

```text
pnpm-lock.yaml
```

✅ **Checkpoint B13:** `pnpm dev:business`, `pnpm dev:consumer`, and `pnpm check` all work.

---

## 45. Step B14 — Final checklist, daily commands, and troubleshooting

Track B is complete when every item in 45.1 passes. Section 45.2 is the loop you
will use every day.

### 45.1 Track B final checklist

**Windows, WSL 2, and Docker**

- [ ] Virtualization is enabled in BIOS/UEFI.
- [ ] `wsl -l -v` shows Ubuntu with `VERSION 2`.
- [ ] Docker Desktop is installed and uses the **WSL 2 based engine**.
- [ ] Docker Desktop → Settings → Resources → WSL Integration has **Ubuntu**
      enabled.
- [ ] `docker run hello-world` succeeds in **both** PowerShell and Ubuntu.
- [ ] `pnpm -v` and `supabase --version` work in PowerShell.
- [ ] Ubuntu’s `docker` command talks to Docker Desktop; no second Docker Engine
      is installed inside Ubuntu.

**Repository and package manager**

- [ ] `pnpm-workspace.yaml`, `.npmrc`, `turbo.json`, and the Track B root
      `package.json` exist.
- [ ] `.npmrc` contains `node-linker=hoisted`.
- [ ] Both apps use `"workspace:*"` for `@aura/core` and `@aura/supabase`.
- [ ] `pnpm install` succeeds from the repository root.
- [ ] `pnpm turbo --version` works.
- [ ] `pnpm-lock.yaml` is tracked. `package-lock.json` does not exist.
- [ ] `docs/adr/0002-local-first-stack.md` exists.

**Local database**

- [ ] `supabase/config.jsonc` (CLI 3.x) or `supabase/config.toml` (CLI 2.x) uses
      ports `54321`–`54324` and the local auth URLs from section 39.2.
- [ ] The migration contains the schema from sections 17.1 and 17.2.
- [ ] Docker Desktop is running and `supabase start` succeeds.
- [ ] Local Studio shows all 12 tables.
- [ ] Every table in `public` has RLS enabled.
- [ ] `packages/supabase/src/types.ts` was generated with `--local`.
- [ ] `supabase stop`, `supabase db reset`, and `pnpm db:types` are understood.

**Apps and first commit**

- [ ] `apps/business/.env` points to `http://127.0.0.1:54321`.
- [ ] `apps/consumer/.env` uses the correct host for the device:
      LAN IP for a physical phone, `10.0.2.2` for an Android emulator, or
      `127.0.0.1` for Expo web.
- [ ] Both `.env` files are ignored by Git.
- [ ] Only the local **anon** key is in an app. The local `service_role` key is
      not in any client file.
- [ ] The phone can open `http://YOUR_PC_LAN_IP:54321/rest/v1/` and gets a JSON
      response, not a timeout.
- [ ] The local test user exists and has an automatic `profiles` row.
- [ ] The business console shows “Supabase connected ✅”.
- [ ] The consumer app shows “Supabase connected ✅”.
- [ ] `pnpm check` passes.
- [ ] The first Track B commit is ready or pushed.

Track B produces the same application state as Track A. The differences are the
package manager, the task runner, and a local database instead of a cloud project.

---

### 45.2 The daily loop

1. **Start Docker Desktop.** Wait until the tray icon says **Docker Desktop is
   running**.
2. **Start local Supabase** from the repository root:

   ```powershell
   supabase start
   ```

   If it is already running, this is safe; it reports the current local URLs.
3. **Start the two apps in separate terminals:**

   ```powershell
   pnpm dev:business
   ```

   ```powershell
   pnpm dev:consumer
   ```

4. **After changing the schema**, create a migration, edit it, re-apply it, and
   regenerate the types:

   ```powershell
   supabase migration new add_feature_name
   # edit the new file in supabase/migrations/
   supabase db reset
   pnpm db:types
   ```

5. **Before committing:**

   ```powershell
   pnpm check
   git status
   git add .
   git commit -m "type: short description"
   ```

6. **At the end of the day**, stop the app dev servers with `Ctrl+C`, then:

   ```powershell
   supabase stop
   ```

   This stops the Supabase containers and keeps your local data. You may leave
   Docker Desktop running; it is not required to stop it.

> `supabase db reset` deletes the **local** database contents and re-applies every
> migration. It does not delete Docker images. Do not run it if you need to keep
> local test data.

---

### 45.3 Command cheat sheet

**Workspace and apps**

```powershell
cd C:\Users\Joe\Documents\GitHub\aura

pnpm install
pnpm dev
pnpm dev:business
pnpm dev:consumer
pnpm check
pnpm lint
pnpm build

# One package only
pnpm turbo run check --filter=business
pnpm turbo run check --filter=consumer
pnpm turbo run build --filter=business
```

**Dependencies**

```powershell
pnpm --filter consumer add <package>
pnpm --filter business add <package>
pnpm --filter @aura/core add <package>

# Remove a dependency
pnpm --filter consumer remove <package>
```

**Local database**

```powershell
supabase start
supabase status
supabase stop
supabase stop --no-backup
supabase db reset
supabase migration new <migration_name>
pnpm db:types
```

**Docker and WSL 2**

```powershell
docker ps
docker ps -a
docker images
docker logs supabase_db_aura --tail 100
docker system df
docker stats

wsl -l -v
wsl --status
wsl --shutdown
```

**Git**

```powershell
git status
git add .
git commit -m "type: short description"
git push
```

**Do not use these in Track B**

| Do not run | Why |
|---|---|
| `npm install` in the `aura` repo | Creates a second lockfile and breaks workspace linking. |
| `supabase db push` | Track B applies migrations locally with `db reset`. `db push` targets a linked cloud project. |
| `docker system prune -a` while learning | Deletes images and forces long re-downloads. |
| `supabase stop --no-backup` casually | Deletes local database volumes. |
| `service_role` in an app | Bypasses RLS. Server-side only, and never in Git. |

---

### 45.4 Troubleshooting

Work from the outside in:

```text
Docker Desktop → WSL 2 → Supabase → pnpm → Expo/Metro → app code
```

Do not delete the database or `node_modules` as a first response. Read the first
real error and fix that layer.

#### 45.4.1 “Cannot connect to the Docker daemon”

Typical output:

```text
Cannot connect to the Docker daemon at npipe:////./pipe/dockerDesktopLinuxEngine.
Is the docker daemon running?
```

1. Open **Docker Desktop** and wait until it says **Docker Desktop is running**.
2. Test again:

   ```powershell
   docker info
   ```

3. If it still fails, restart the WSL layer and then restart Docker Desktop:

   ```powershell
   wsl --shutdown
   ```

   This stops Ubuntu and all containers. Your named volumes and local database
   data remain.

4. Update WSL:

   ```powershell
   wsl --update
   ```

5. If Docker was just installed, restart Windows once and try again.

> Inside Ubuntu, do **not** run `sudo service docker start` and do **not** install
> a separate Docker Engine. Docker Desktop owns the engine in Track B.

#### 45.4.2 Ubuntu says “docker: command not found”

Windows Docker works, but the `docker` command is missing in Ubuntu:

1. Open Docker Desktop → **Settings** → **Resources** → **WSL Integration**.
2. Enable **Enable integration with my default WSL distro**.
3. Toggle **Ubuntu** on.
4. Click **Apply & restart**.
5. Close the Ubuntu terminal and open it again:

   ```powershell
   wsl -d Ubuntu
   ```

   ```bash
   docker --version
   docker ps
   ```

If `docker ps` still fails, confirm Docker Desktop is running and repeat the steps.
Do not fix this by installing Docker Engine inside Ubuntu; that creates a second
engine and confusing socket errors.

#### 45.4.3 A Supabase or app port is already in use

Track B uses these ports:

| Port | Service |
|---|---|
| `54321` | Supabase API (Kong) |
| `54322` | Postgres |
| `54323` | Supabase Studio |
| `54324` | Inbucket (local email) |
| `5173` | SvelteKit business console |
| `8081` | Expo Metro bundler |

Find the listener on Windows:

```powershell
$ports = 54321, 54322, 54323, 54324, 5173, 8081

foreach ($port in $ports) {
  $listener = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue
  if ($listener) {
    $listener | Select-Object LocalAddress, LocalPort, OwningProcess
  }
}
```

Then identify the process:

```powershell
Get-Process -Id <PID> | Select-Object Id, ProcessName, Path
```

Fixes:

- If the process belongs to another local Supabase project, go to that project
  and run `supabase stop`. Only one local Supabase stack can use `54321`–`54324`.
- If it is an unrelated app, close that app or change its port.
- If port `8081` is busy, Expo usually offers another port. Accept it; the QR code
  is regenerated automatically.
- If you see Docker/WSL processes on `54321`–`54324`, that is likely the Supabase
  stack itself. Run `docker ps` before stopping anything.
- Changing the Supabase ports in `supabase/config.jsonc` (CLI 3.x) or
  `supabase/config.toml` (CLI 2.x) is possible, but you must also update both
  `.env` files and restart the stack. Avoid changing them in the middle of setup.

Do not kill processes blindly with `taskkill /F`. Identify them first.

#### 45.4.4 The phone cannot reach `http://YOUR_PC_LAN_IP:54321`

This is the most common Track B issue. Work through it in order:

1. **Confirm the URL.** In `apps/consumer/.env`:

   ```bash
   EXPO_PUBLIC_SUPABASE_URL=http://YOUR_PC_LAN_IP:54321
   ```

   `127.0.0.1` on a physical phone means the phone itself, not your PC.

2. **Find the current LAN IPv4 address:**

   ```powershell
   ipconfig
   ```

   Use the IPv4 address of the Wi-Fi adapter that is on the same network as the
   phone, for example `192.168.1.50`.

3. **Restart Expo after changing `.env`:**

   ```powershell
   pnpm --filter consumer exec expo start -c
   ```

4. **Test from the phone browser**, not from the PC:

   ```text
   http://192.168.1.50:54321/rest/v1/
   ```

   A JSON error or “no API key” response is success. A timeout is a network or
   firewall problem.

5. **Check the network.** The phone and PC must be on the same Wi-Fi. Guest Wi-Fi
   often has client isolation. A VPN on the PC can also block LAN connections.
   Turn off the VPN temporarily and retry.

6. **Use a Private network profile on Windows.** Check:

   ```powershell
   Get-NetConnectionProfile | Select-Object Name, NetworkCategory
   ```

   If the active Wi-Fi is **Public**, change it to **Private** in Windows Settings
   → Network & Internet → Wi-Fi → your network → Network profile type.

7. **Allow the firewall.** When Windows asks, allow **Docker Desktop** and
   **Node.js** on **Private networks**. If you dismissed the prompt, add a
   temporary rule in an Administrator PowerShell:

   ```powershell
   New-NetFirewallRule `
     -DisplayName "Aura local Supabase (private)" `
     -Direction Inbound `
     -Action Allow `
     -Protocol TCP `
     -LocalPort 54321 `
     -Profile Private
   ```

   Remove it when you no longer need it:

   ```powershell
   Remove-NetFirewallRule -DisplayName "Aura local Supabase (private)"
   ```

   Do not disable the firewall completely.

8. **Confirm the container port is published:**

   ```powershell
   docker ps --format "table {{.Names}}\t{{.Ports}}"
   ```

   Look for `54321` in the `supabase_kong_aura` row. If Docker Desktop was just
   restarted, run `supabase start` again.

9. **Use the right host on non-phone targets:**

   | Target | URL |
   |---|---|
   | Physical phone | `http://YOUR_PC_LAN_IP:54321` |
   | Android emulator | `http://10.0.2.2:54321` |
   | Expo web on the PC | `http://127.0.0.1:54321` |

If the phone still cannot reach the API, use the Android emulator or Expo web to
finish verification, and send me the exact phone-browser result. Do not switch to
cloud Supabase just to bypass a firewall problem.

#### 45.4.5 pnpm ignored build scripts or native modules fail

Typical message:

```text
Ignored build scripts: esbuild, sharp.
Run "pnpm approve-builds" to pick which dependencies should be allowed to run scripts.
```

Run:

```powershell
pnpm approve-builds
```

Use the arrow keys and space bar to select `esbuild` and `sharp`, then confirm.
Then reinstall:

```powershell
pnpm install
```

If the prompt does not appear, confirm `pnpm-workspace.yaml` contains the format
for your pnpm version. pnpm 12 uses:

```yaml
allowBuilds:
  "@sentry/cli": true
  esbuild: true
  sharp: true
```

pnpm 10 and 11 use:

```yaml
onlyBuiltDependencies:
  - "@sentry/cli"
  - esbuild
  - sharp
```

If a native package still fails after a Node upgrade:

```powershell
pnpm rebuild esbuild sharp
```

If someone ran `npm install` in this repo, remove the npm artifacts and reinstall
with pnpm:

```powershell
Remove-Item package-lock.json -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force node_modules -ErrorAction SilentlyContinue
pnpm install
```

Do not use `npm install --force` to fix a pnpm problem.

#### 45.4.6 Metro cannot resolve `@aura/...` or React Native modules

Check the pnpm layout first:

1. Confirm `.npmrc` contains:

   ```ini
   node-linker=hoisted
   ```

2. Install from the repository root, never from inside `apps/consumer`:

   ```powershell
   pnpm install
   ```

3. Confirm the local packages are linked:

   ```powershell
   pnpm --filter consumer list @aura/core @aura/supabase
   pnpm --filter business list @aura/core @aura/supabase
   ```

   The paths must start with `link:`, not a registry version.

4. Run Expo’s diagnostics:

   ```powershell
   pnpm --filter consumer exec expo-doctor
   ```

5. Clear the Metro cache:

   ```powershell
   pnpm --filter consumer exec expo start -c
   ```

6. If it still fails, remove the hoisted install and reinstall. Keep the lockfile:

   ```powershell
   Remove-Item -Recurse -Force node_modules
   pnpm install
   ```

7. Check that Expo package versions are compatible:

   ```powershell
   pnpm --filter consumer exec expo install --check
   pnpm --filter consumer exec expo install --fix
   ```

Do not add custom Metro resolver overrides before trying the hoisted layout and a
clean install. Those workarounds usually hide the real problem.

#### 45.4.7 Metro will not connect to the phone

Use the tunnel:

```powershell
pnpm --filter consumer exec expo start --tunnel
```

The first run may ask to install `@expo/ngrok`; accept it. The tunnel carries the
**JavaScript bundle** between Metro and the phone. It does **not** tunnel your
Supabase API. `EXPO_PUBLIC_SUPABASE_URL` must still be the LAN URL, and the phone
must still be able to reach port `54321`.

If the tunnel is blocked by a corporate network, use the Android emulator or Expo
web for now. A physical iPhone still needs a working route to both Metro and the
local API.

For Android over USB, an advanced fallback is `adb reverse`:

```powershell
adb reverse tcp:8081 tcp:8081
adb reverse tcp:54321 tcp:54321
pnpm --filter consumer exec expo start --localhost -c
```

This maps the phone’s `localhost` ports back to the PC. Set
`EXPO_PUBLIC_SUPABASE_URL=http://127.0.0.1:54321` in `apps/consumer/.env`
before starting Expo. It requires Android platform tools, USB debugging, and an
authorized USB connection. Skip it if `adb` is not installed.

#### 45.4.8 `supabase db reset` fails

1. Read the **first** SQL error, not the last line of the stack trace.
2. Fix the migration file in `supabase/migrations/`.
3. Run:

   ```powershell
   supabase db reset
   ```

Common causes:

- A table or policy already exists because the SQL was pasted twice.
- A referenced table or function is defined later in the file.
- The migration contains cloud-only SQL or a role that does not exist locally.
- The file was saved with the wrong extension; it must be a `.sql` file inside
  `supabase/migrations/`.

After a config change, restart the stack:

```powershell
supabase stop
supabase start
```

If the local database volume is corrupted and you accept losing local data:

```powershell
supabase stop --no-backup
supabase start
supabase db reset
```

Do not edit an already-applied migration after you start sharing the repo. Add a
new migration instead.

#### 45.4.9 Types are stale or the app cannot see a new table

Run the local sequence:

```powershell
supabase db reset
pnpm db:types
```

Then restart the dev server. TypeScript and SvelteKit do not always pick up a
changed declaration file while running.

If the generated file contains strange characters or fails to parse, regenerate
it through the root script instead of a PowerShell redirect:

```powershell
pnpm db:types
```

#### 45.4.10 Quick recovery ladder

Use these in order. Do not run the whole ladder at once.

```powershell
# 1. Restart the local database stack
supabase stop
supabase start

# 2. Re-apply the schema (destroys local data)
supabase db reset
pnpm db:types

# 3. Rebuild JavaScript dependencies
Remove-Item -Recurse -Force node_modules
pnpm install
pnpm --filter consumer exec expo start -c
```

If you are still stuck, send me:

- the step number,
- the exact command,
- the **full** error output,
- the output of `supabase status`,
- the output of `docker ps`.

Do not send `.env` values that contain secrets. The local anon key is not a
production secret, but the local `service_role` key must never be shared or
committed.

---

### 45.5 Optional — run the whole app stack inside Ubuntu on WSL 2

The primary Track B layout keeps Node, pnpm, Expo, SvelteKit, and the Supabase CLI
on **Windows**. Docker runs through Docker Desktop’s WSL 2 backend, and Ubuntu is
your Linux and Docker learning environment. That is intentional: phone networking
is much easier when Metro runs on the Windows host.

If your learning goal is to live inside Linux, you can move the **entire app** into
Ubuntu later. Treat this as a separate experiment after Track B is working.

```text
Ubuntu on WSL 2
├─ ~/aura                  repository on the Linux filesystem
├─ Node 22 + pnpm
├─ Supabase CLI
├─ Expo / Metro
├─ SvelteKit / Vite
└─ docker CLI ───────────► Docker Desktop (WSL 2 backend)
```

#### What changes

| Area | Primary Track B (Windows) | Full WSL 2 |
|---|---|---|
| Repository location | `C:\Users\Joe\Documents\GitHub\aura` | `~/aura` inside Ubuntu |
| Node, pnpm, Supabase CLI | Windows | Ubuntu |
| SvelteKit in Windows browser | `http://localhost:5173` | Usually `http://localhost:5173` through WSL localhost forwarding |
| Expo on a physical phone | LAN, works directly | Needs tunnel or port forwarding |
| Supabase API on a phone | PC LAN IP | Usually PC LAN IP, because Docker Desktop publishes the port; verify from the phone |
| File performance | NTFS | ext4 is faster for `node_modules` |
| VS Code | Normal Windows window | Use the WSL extension and open `~/aura` |
| Native iOS build | Not available on Windows | Still not available; iOS builds need macOS |

#### Why it is not the default

- WSL 2 has its own virtual network. Windows can reach WSL services through
  localhost forwarding, but a phone on the Wi-Fi cannot reach a Metro server
  running inside WSL by using the PC’s LAN IP.
- Expo tunnel solves Metro, but it does not solve the Supabase API. Your phone must
  still reach `http://YOUR_PC_LAN_IP:54321`, or you need another tunnel/proxy.
- Android emulators and iOS tooling live on Windows/macOS, so a full-WSL app adds
  a cross-boundary debugging layer.
- Windows and Linux build different native `node_modules`. They must never be
  shared between the two environments.

#### If you choose to try it

1. Commit and push the working Windows repository first.
2. Install Node 22 and pnpm inside Ubuntu using section 34.3.
3. Install the Supabase CLI inside Ubuntu:

   ```bash
   npm install -g supabase
   supabase --version
   ```

4. Clone into the **Linux filesystem**, not `/mnt/c`:

   ```bash
   cd ~
   git clone https://github.com/YOUR_ACCOUNT/aura.git
   cd aura
   ```

   Do not run `pnpm install` on a repository under `/mnt/c` and then use the same
   `node_modules` from Windows. Use one environment per checkout.

   Recreate `apps/business/.env` and `apps/consumer/.env` from section 41. They are
   gitignored, so a clone does not include them.

5. Confirm Docker Desktop integration, then install:

   ```bash
   docker ps
   pnpm install
   ```

6. Start Supabase and generate types:

   ```bash
   supabase start
   supabase db reset
   pnpm db:types
   ```

7. Run the business console:

   ```bash
   pnpm dev:business
   ```

   Open `http://localhost:5173` in the Windows browser. If it does not load, WSL
   localhost forwarding is not working; restart WSL with `wsl --shutdown` from
   PowerShell and start Docker Desktop again.

8. Run Expo inside Ubuntu with the tunnel:

   ```bash
   pnpm --filter consumer exec expo start --tunnel
   ```

   Keep `EXPO_PUBLIC_SUPABASE_URL` set to the PC’s LAN IP and test that URL from
   the phone browser first. The tunnel only handles Metro.

9. Open the repository in VS Code from Ubuntu:

   ```bash
   code .
   ```

   Install the **WSL** extension on Windows if VS Code asks.

#### Networking trade-offs

| From | To | Default result |
|---|---|---|
| Windows browser | SvelteKit inside WSL | Works through `localhost` forwarding |
| Windows browser | Supabase Studio inside Docker | Works at `http://127.0.0.1:54323` |
| Phone | Metro inside WSL | **Does not work by LAN IP**; use Expo tunnel |
| Phone | Supabase API | Usually works through Docker Desktop’s published port; verify |
| Android emulator on Windows | Metro inside WSL | Not direct; tunnel or `adb reverse` is simpler |
| iPhone / iPad | Expo Go | Works with tunnel; native iOS builds still need macOS |

Windows 11 22H2 and later has an advanced WSL **mirrored networking** mode
that can make WSL services behave more like Windows services on the LAN:

```ini
# C:\Users\Joe\.wslconfig
[wsl2]
networkingMode=mirrored
```

Then run `wsl --shutdown` and restart Docker Desktop.

This changes Docker Desktop networking and can break existing port publishing.
Do **not** enable it during the initial setup. Use the primary Track B layout until
you have a working baseline, then experiment deliberately.

#### Recommendation

Finish Track B in the primary Windows layout first. You are already using WSL 2
and Docker for the database, which is the part you wanted to learn. Use Ubuntu for
Linux practice, container inspection, and shell work. Move the whole app into
Ubuntu only after the first real feature slice works, and only if the extra
networking work is part of your learning goal.

---

Track B is complete. Return to **section 27** for the next implementation slice:
consumer auth screens, business onboarding, the map shell, and the people layer.

**End of Track B.**

**End of Phase 7.4 — Build Setup Walkthrough (Two Tracks).**
