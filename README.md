# Boron OS — Amelia
**Generation 1 / Version 1.0.0 / Build 1000 — development preview**

Your world. Redefined.

Independent browser-based OS. No local installation or terminal required. Built-in applications: Explorer (text files only), Notes, Tasks, Calculator, Clock, Browser (external tabs), Settings, Task Manager, App Store (catalog), System Info, and owner-only Administration.

## Preview from Chromebook
1. Open repository Settings > Pages. Choose Deploy from a branch, amelia-dev, / (root), then Save. This makes the development preview publicly reachable; only its temporary demo is available without an approved account.
2. Visit https://wyattggg2009.github.io/boron-os/ after GitHub confirms deployment.
3. Select Explore a temporary demo. Data is in memory and lost on reload. Test desktop, snapping, switching desks, calculator and ambient mode.
4. Production main remains separate until preview acceptance.

## Owner setup
The independent Supabase project is Boron OS (pvjeuwijvqymbgxhbaug). The foundation migration has already been applied there. Do not run the migration a second time.
In Supabase Dashboard > Authentication > Users, add your own user with your own email and strong password. Verify the email / auto-confirm only your own address as appropriate. Keep credentials private.
Copy the UUID of your own verified user. In SQL Editor run the following, replacing YOUR-USER-UUID with that exact UUID:
```sql
insert into public.boron_members(user_id,role)
values ('YOUR-USER-UUID','owner');
```
Never assign owner based on who signs up first. Membership provisioning is manual through the trusted dashboard. Maintenance starts locked. Owners can sign in during maintenance; ordinary members cannot access their cloud workspace until the owner unlocks it. Use Authentication settings to disable public signups if desired; unapproved accounts cannot access Boron tables.
The browser uses the publishable key only. No privileged keys are needed. User sessions are in memory; refresh or expiry requires signing in again.

## Validation
- Repository JavaScript parsed successfully and referenced HTML element IDs exist.
- Database RLS enabled for all three tables; anon has no read privileges, authenticated users cannot insert memberships or system state.
- Transactional SQL tests passed for owner access, maintenance enforcement, member isolation, unauthorized maintenance modification and outsider denial; fixtures rolled back.
- Supabase security advisor returned no lints at check time.
- Manual browser UI, real account sign-in, API networking, device compatibility, accessibility and PWA installation remain to be tested. This is not a certified stable release.

## Known limitations
Text files only; no nested folders or binary uploads. Notes and tasks save to private cloud with an active approved login. No offline private data caching or sync; offline shell supports temporary demo. Export JSON only, not restoration. App Store is a built-in launcher/catalog. No third-party app installation. Browser opens external tabs, not a real browser engine. Three virtual desktops; no layout persistence. No background calls, push notifications, advanced security vault, AI, office editors, gaming, console-specific edition or personal server yet. Ambient mode does not lock the device or guarantee background operation. Owner maintenance blocks cloud access, not static public assets. Existing cached data in another member's browser may remain visible until its next access check. Do not treat the preview as a secure device lock. The system is a web application, not a replacement for ChromeOS.

## Release gate
Complete the browser checklist in docs/acceptance.md before merging and selecting main as the stable GitHub Pages source. No paid services activated.
