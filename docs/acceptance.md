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
