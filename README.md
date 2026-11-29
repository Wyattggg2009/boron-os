# Boron OS — Amelia
**Generation 1 / Version 1.0.0 / Build 1001 — completion candidate**

Your world. Redefined.

Independent browser-based OS. No local installation or terminal required. Built-in applications: Explorer (text files and folder labels), Notes, Tasks, Calculator, Clock, Browser (external tabs), Settings, Setup Wizard, Task Manager, App Store (catalog and pinning), Recovery, Terminal, Update Center, Help Center, System Info, and owner-only Administration.

## What's new in build 1001
- Five-step setup wizard; existing account preferences preserved.
- Arctic desktop polish, adjustable text size and reduced motion, five wallpapers and time-adaptive wallpaper, floating or edge taskbar, selectable app pins and desktop shortcuts.
- Three virtual desktops, snap/minimize/maximize/restore and opt-in automatic layout snapshots, stored privately in the existing workspace table.
- Search app names and loaded notes, files and task titles.
- Notes and text-file recycle bin, restore, confirmed permanent deletion, download and folder labels.
- Recovery: JSON export and additive import of supported items, without overwriting existing records.
- Simulated Terminal, Help and Update Center.
- Optional app-opening sound, local notification history, do not disturb and operating profiles. Safe mode limits available apps; focus/gaming hide widgets and shortcuts; night dims the interface; low-power reduces motion.
- In-memory access-token renewal with retry throttling, sign-out cleanup, safe app IDs and role-change handling.
- Cache version bumped to 1001; no private API responses cached.
- No database migrations, existing data edits or paid services required for this update.

## Open the development preview
Repository Settings > Pages should deploy from `amelia-dev`, / (root). Once GitHub confirms deployment, visit https://wyattggg2009.github.io/boron-os/. Sign in with your approved account or explore the temporary demo. Demo data is lost on reload. A newly deployed build may need a reload; open Update Center to see the published build.

Production `main` remains separate until browser acceptance and owner approval.

## Owner and membership setup
The dedicated Supabase project is Boron OS (pvjeuwijvqymbgxhbaug). The foundation migration has already been applied. Do not run it twice. Your existing approved account remains unchanged. New accounts must be created and confirmed in the trusted Supabase dashboard and explicitly provisioned in public.boron_members. Never assign an owner based on signup order. Only approved members have data access; maintenance locks members out while the owner can enter.
Browser code uses the publishable key only. Credentials stay private. Session and refresh tokens remain in memory. Reload requires sign-in again. Ambient is not a security lock: sign out when leaving a device unattended.

## Validation
- JavaScript syntax and HTML ID references checked.
- Fourteen simulated DOM/API smoke checks passed; see tests/smoke.cjs.
- The unchanged database foundation previously passed transactional RLS tests and a Supabase security advisor check.
- No real browser/device, accessibility, PWA installation or end-to-end authentication testing was performed for build 1001. Follow docs/acceptance.md before promoting to stable main.

## Known limits
Text files only (60 KB import limit); folder labels are not hierarchical filesystem folders. Notes require explicit save. The workspace fetch is limited to 1000 items. Layout restore is opt-in and debounced; very recent changes may not be saved on sign-out. Backups are plaintext; imports create new copies of supported non-trash records only, up to 200 items, and may partially succeed if interrupted. No offline private-data cache or offline sync; the offline shell can run the temporary demo. The App Store is a built-in registry, not an installer. The Browser opens external tabs and is not a separate browser engine. Search covers loaded item titles, not the whole internet or file contents. Weather-adaptive wallpapers, full account/device management, push notifications, advanced Office, binary storage, integrations, server/calling/AI/gaming and console-specific support are later work. Some system profiles are labels only. Ambient does not lock the device or keep ChromeOS awake by itself. Maintenance protects backend access, not public static files. Public assets and already loaded client content may remain visible until the next access check. Update detection checks current Pages metadata, not unpublished releases.
