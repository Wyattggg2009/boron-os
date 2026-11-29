# Boron OS — Benjamin
**Generation 1 / Version 1.1.0 / Build 1101 — development preview**

Your world. Redefined.

Benjamin builds on Amelia's browser desktop, keeping the same account and workspace data. No terminal, npm or local installation is required.

## Benjamin features
- Explorer: five default virtual drives, custom drives, nested folders, breadcrumbs, search, sorting, favorites, rename, move, copy/paste files, recycle bin and restore.
- Existing Amelia text files remain in Personal (C:); their original metadata is retained. Text editing, download and up to three earlier text versions (subject to record size limits).
- Private binary uploads and downloads through the dedicated Supabase Storage bucket, image and text previews, pending-upload recovery, and confirmed permanent deletion via the Storage API.
- Storage Manager: lists private object usage, loaded metadata sizes, 20 MiB per-file bucket limit and 200 MiB client advisory budget. Virtual drives share the same cloud allocation; the budget is not a server-wide cap.
- App Store: search, enable/disable optional built-in apps without erasing data, pin apps and shortcuts; core apps stay enabled.
- Web Apps: save and launch HTTPS website shortcuts externally, without executing third-party code in Boron.
- Existing five-step setup, three desks, layout restoration, notes/tasks, recovery, terminal, help, settings, owner maintenance controls and PWA shell remain available.
- No paid services were activated.

## Open the preview
GitHub Pages should continue deploying from `amelia-dev`, root folder. Visit https://wyattggg2009.github.io/boron-os/ after deployment; reload and check Update Center for build 1101. Existing accounts and their passwords are unchanged. Demo files are temporary and never uploaded.

## Database and storage
The dedicated Supabase project is Boron OS (`pvjeuwijvqymbgxhbaug`). The Benjamin migration has already created a private `boron-files` bucket with a 20 MiB object limit. Do not run the migration again. Object keys use the authenticated user's UUID and a generated file UUID. Authenticated storage SELECT/INSERT/DELETE policies check the user path, approved membership and maintenance status. No public or overwrite policy is added. Existing workspace RLS is unchanged. Never manipulate actual storage objects via SQL; use the Storage API. Only the publishable key is present in the browser.

## Validation
- JavaScript and service worker syntax parsed, HTML ID references checked.
- 27 simulated DOM/API checks passed, covering Amelia regression, drive/folder paths, cycle and duplicate-name checks, binary storage lifecycle, trash/restore, text history, application controls and session cleanup.
- Private bucket configuration and three storage policies verified. Transactional synthetic metadata SELECT/INSERT checks passed for owner access, locked-member denial, cross-account isolation and unapproved-user denial. Test fixtures rolled back; no actual file bytes uploaded.
- SQL DELETE testing was blocked by Supabase's direct storage deletion safeguard; actual Storage API deletion and upload/download require browser acceptance. The simulated storage requests are not a real backend network test.
- Supabase Security Advisor reports leaked-password protection disabled. See https://supabase.com/docs/guides/auth/password-security#password-strength-and-leaked-password-protection. Authentication settings were left unchanged.

## Limits and safety
- Binary files are private; no external sharing, signed links, encrypted vault, ZIP extraction, binary version history or complete binary backup yet. Export JSON contains metadata and text, not binary contents. Download binaries separately.
- Only safe image/text types are previewed; other formats download. Files are not executed by Boron.
- Workspace load is capped at 10,000 records. Folder structure and duplicate prevention are client-managed; concurrent editing on multiple devices can cause conflicts. Folder/drive permanent deletion requires empty children, including trash; restore the folder and empty it first if needed.
- Uploading is two-step (metadata and object); interrupted transfers may leave pending records. Recovery can verify an uploaded pending object. Storage usage is subject to actual provider quotas, bandwidth and other services. Advisory budget is not a hard billing limit.
- Offline shell and temporary demo are available; no offline private file cache or sync. PWA support varies by browser.
- App management controls bundled applications, not arbitrary native software. Web shortcuts open external browser tabs.
- End-to-end Chromium/Chromebook/mobile testing is pending. Stable main is not promoted yet. Follow docs/acceptance.md.

## Build 1101 — Local Files
Open Explorer → Local Files (device), or search Local Files in Launchpad. Select Open local folder and approve read access in the browser. On browsers without the directory picker, use Choose files or Select folder (compatibility). Browse nested folders, search the current folder, preview supported images/text/audio/video, or save a copy. Text previews are capped at 128 KB, media at 100 MiB; directory listings at 2,000 entries and compatibility selections at 5,000 files. Other formats (including PDF and office documents) are download-only. No local file contents or paths are uploaded or stored in Supabase. Original files cannot be edited, renamed or deleted. Close Local Files or select Disconnect to forget the session's selections; browser site permissions may need to be revoked separately. Reload/sign-out requires choosing files again. Browser/OS controls which directories are accessible. The compatibility path and cleanup passed simulated checks; real ChromeOS picker and media playback still need testing.
