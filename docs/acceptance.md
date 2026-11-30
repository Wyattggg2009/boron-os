# Amelia acceptance checklist (manual, not yet run)
- Open the Pages preview, skip startup, enter demo. No browser console errors.
- Open Explorer and Notes, move/resize/snap windows, switch desks, minimize/restore/close.
- Calculator: 12 + 7 = 19; 8 / 2 = 4; division by zero displays Error.
- Set theme, color, taskbar position, device name and inactivity timeout. Verify changes.
- Add note, task, text file; edit and delete; export JSON. Demo data should vanish on reload.
- Add your owner account through the Supabase dashboard as documented. Sign in and save a note. Sign out, sign back in, verify persistence.
- With a separately approved member account, confirm maintenance denies workspace access. Unlock as owner, verify member can save their own note but cannot read owner's note or access Administration. Lock again and verify API denies member reads/writes.
- Sign out; verify private UI and data are cleared. Reload; sign-in is required.
- Test ChromeOS, phone browser, keyboard navigation and reduced motion. Confirm offline shell loads after successful service-worker installation; private data is not cached. Check PWA installation on supported browser.
- Do not merge until failures are resolved and owner approves preview.

## Build 1001 additions (manual browser checks pending)
- Update Center reports Build 1001, and reload detects new published metadata.
- Complete each of five setup steps, then reopen settings and verify values persist after sign-in.
- Pin/unpin apps and desktop shortcuts in Store; toggle floating/edge taskbar and widgets; switch light/dark and night/safe/focus profiles.
- Save a window layout, wait for the save to complete, sign out and sign back in; verify windows and virtual desktops restored.
- Save and search a note/text file, download, trash, restore, and confirm permanent deletion. Export JSON and import as copies; verify original records remain.
- Confirm optional sounds, notification history, do not disturb, keyboard focus and reduced motion. Verify font sizes and mobile layout.
- Verify approved user can sign in, save, refresh token during an extended session and sign out without retaining private UI. Demo should never send authenticated cloud requests.
- Try offline shell after successful install. Private workspace data must not be available after reload without authentication.
- Run node tests/smoke.cjs in CI or another Node-enabled environment (not required on your Chromebook); tests simulate DOM/API, not real rendering or networking.
- Promote to main only after owner approves the working browser preview.

## Benjamin 1.1.0 build 1100 manual acceptance
- Reload Pages and confirm Update Center shows build 1100. Sign in using the existing owner account. Verify prior Amelia notes, settings and text files remain.
- Open Explorer, create a custom virtual drive and two nested folders. Rename, move and copy a test file; reject duplicate names and circular folder moves. Try search, sorting, favorites and trash/restore.
- Upload a small non-sensitive PNG and a binary file under 20 MiB. Preview the image, download both, compare original contents. Confirm Storage Manager usage changes. Trash, restore and permanently delete the test files via the UI; verify they disappear and storage usage decreases. Never delete real data in a test.
- Edit a text file twice and restore an earlier version. Test legacy text file handling.
- Disable and enable an optional app, pin it, add and remove an HTTPS web shortcut. Core apps must remain available.
- With a separate approved test member (only if authorized), verify each account cannot access the other's objects and maintenance blocks member access. Verify the owner's existing account still works. Never expose real credentials.
- Verify mobile layout, ChromeOS PWA shell, demo isolation and logout cleanup. No actual private file bytes are cached by the shell.
- Review leaked-password protection warning and real storage quotas in Supabase before stable promotion.

## Build 1101 local file acceptance
- Open Explorer → Local Files (device), choose a non-sensitive Downloads folder, grant read access, browse subfolders, search and preview a local text file and image.
- Check a supported audio/video file; playback depends on browser codecs. Try compatibility folder selection and individual file selection.
- Disconnect, close, and sign out; verify local selections and previews disappear. Reopening requires selection again. Verify no cloud file records or storage objects were created by local viewing. Confirm original files are unchanged.

## Charlotte 1.2.0 build 1200 acceptance
- Reload and confirm Build 1200; sign into the existing owner account and verify Amelia/Benjamin data remains accessible.
- Use a disposable local test folder. Open writable folder, create a new text file and folder, copy a test file, edit the text, confirm Save original and verify it in ChromeOS Files. Confirm Save As and original modification detection. Deny permission, try compatibility selection, disconnect and sign out. Verify nothing is uploaded automatically.
- Writer: save, reopen, enable autosave, preview headings, export Markdown, print to PDF. Check local import/Save As.
- Sheets: enter 2 and 3 in A1/A2 and =SUM(A1:A2)*2 in B1; expect 10. Check divide-by-zero and circular refs, worksheet tabs, CSV import/export and charts.
- Slides: add, edit, duplicate, present and export slides; print to PDF. Calendar: create, edit and trash a dated event. Notebook: add pages, save and reopen. Planner: create/move task cards. Whiteboard: draw, undo and export PNG. PDF: choose a known safe local PDF and open native viewer.
- Office Backup: export saved sample records and restore copies. Trash and restore a sample. Confirm private records cannot be seen by a different approved member and maintenance denies member access. Review any errors and the existing password protection warning.

## Daniel 1.3.0 build 1300 acceptance
- Confirm Update Center shows 1300 and old files, settings and Office records are accessible.
- With two consenting approved test accounts, opt in to Messages, exchange non-sensitive test text, verify sent/read states and unread notices. Verify a third unrelated approved account cannot retrieve the conversation, opt-out prevents new messages, and maintenance blocks ordinary members. Never use real private messages as fixtures.
- Save/edit/search a test contact and a mail draft; verify saving does not send email and CSV export works.
- Register a personal Microsoft SPA as described in README. Open the independent Outlook tab, verify exact redirect and public client ID, consent, connected identity, inbox and sent items, safe text rendering. Test canceling a send. Only send to your own explicitly chosen test address if you want to verify real delivery. Disconnect and verify mailbox cleared. Revoke consent if desired.
- Save your own verified The Pack URL and verify external launch. No native calls or shared account integration in this preview.
- Check mobile and Chromebook layout, session logout, polling, PWA, existing local writing and cloud storage behavior. Review the password protection warning.

## Evelyn 1.4.0 build 1400 acceptance
- Reload and verify 1400. Sign into existing account and verify files and Office records.
- Open Services → Personal Server. Start browser host, verify heartbeat, schedule a notice and a harmless test task, wait for due processing and reopen Tasks to verify the output. Check recurring interval and cancel it after a run.
- Schedule a harmless draft addressed to your own test address, verify the draft appears in Email Relay. No email should be sent automatically. Copy fields and review in the independently authorized Outlook tab; only send if you deliberately choose to.
- Disconnect the network temporarily, queue work before disconnection and verify it remains queued until reconnection. Check Service Monitor and retry a failed test job if available. Never retry an uncertain email send.
- Sign in on another device with the same account, verify heartbeat and remote stop; ensure a second host is rejected while the first lease is fresh. After stopping, explicitly start a new host and verify the old one cannot execute. Sign out and verify local worker stopped. Test with disposable accounts for cross-account isolation and maintenance.
- Start host and enter ambient mode; check status, wake-lock permission and return to desktop. Verify behavior when tab sleeps or is closed; do not assume background processing. Review actual Supabase usage and existing password warning.

## Felix 1.5.0 build 1500 acceptance
- Reload and confirm 1500; verify previous apps and records remain.
- Select disposable local MP3, MP4 and PNG files in Music, Cinema and Photos. Verify playback, seek, volume, speed, next/previous, shuffle, repeat, photo slideshow and fullscreen where supported. Create a temporary collection and verify logout clears it without uploading.
- Upload a small authorized test media file in Explorer, add it as a cloud reference, play, save position, sign out/in and verify resume. Confirm no duplicate binary objects. Remove catalog entry and verify source remains.
- Add SomaFM preset, select to play; confirm no autoplay before selection and stop. Try a permitted direct HTTPS source, and invalid URL rejection. Verify provider links open separately.
- Check podcast and audiobook categorization, saved collections/favorites, search, metadata export and single-player cleanup on app close/sign-out. Test real Chromebook/mobile codecs and storage limits. Review existing security advisor warning.

## Katherine 2.0.0 build 2000 acceptance
- Reload and verify Build 2000; sign in to existing account; check files, Office, messaging, automation and media records.
- Play tic-tac-toe, Memory Match, Reactor; save progress and reopen. With two consenting approved test accounts, opt into Messages, invite and accept a multiplayer game, play turns and verify persisted outcome. A third account must not see the room.
- Use Assistant workspace guide and check whether the actual device exposes the Prompt API. Do not initiate the model download unless desired. Confirm no workspace data is submitted automatically.
- Save a harmless HTML/CSS/JS project; verify static preview does not execute scripts; export and inspect the files. Test mobile/tablet/console/server/developer profiles and actual controller diagnostics.
- Build a city, advance a day, save and reopen. Create test budget entries, journal/capsule notes, wishlist, quiz result and project shortcuts. Use only synthetic data for tests.
- Verify launcher search, release center, and prior real-browser acceptance steps. Stable promotion requires separate real-device review.

## Liam 2.1.0 Build 2100
- Reload, open Browser, navigate to example.com and dismiss the unverified display notice if the page renders. Navigate to GitHub or Google: verify internal notice and no external tab. Test Page not displaying? and timeout. Verify embedded links cannot open popups or navigate the parent.
- Test back/forward, tab creation and closure, pins, bookmarks and private history. Test bookmark synchronization with the same account on another device; do not bookmark URLs with sensitive information. Sign out and confirm frames/history are cleared.
- Open Shield and confirm it never claims VPN protection. Actual ChromeOS VPN setup must use an authorized external provider and system settings.
