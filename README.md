# Boron OS — Liam
**Generation 2 / Version 2.1.0 / Build 2100 — development preview**

Liam replaces the former external-link Browser app with an in-app HTTPS viewer. Open Browser in the launcher. No extension, proxy, paid infrastructure or database migration is required.

- Internal tabs (up to 12), pinned tabs, back/forward through requested addresses, reload, Home, search engine selection, session history and explicit account-synced bookmarks (up to 100). Switching tabs reloads their requested address; internal site navigation, redirects and page state cannot be tracked across origins.
- Known commonly incompatible destinations show an in-app popup without attempting external navigation. This is a conservative compatibility list, not a live verification of every URL. Other destinations use a sandboxed iframe without popup or top-level navigation privileges. Because iframe load events do not prove success, Liam shows a dismissible unverified-display popup after load, a timeout notice, and a Page not displaying? control. Copy the requested address manually if desired. No automatic external tab or window is opened.
- Initial addresses are HTTPS only. Embedded sites are isolated from Boron storage by an opaque sandbox origin, and do not receive delegated camera, microphone or location access. This may break sign-in, storage, media or other site features. Do not enter sensitive information in embedded pages. The address bar is the requested URL, not a verified destination; redirects and internal links cannot be inspected. URL validation is not a guarantee of a public destination.
- Private tabs omit requested addresses from Boron's session history and cannot be bookmarked. Closing the Browser app or signing out clears in-memory tab/history state. This is not Chrome Incognito and does not erase browser caches, cookies or provider/network logs. Bookmarks are saved only on explicit confirmation in existing account preferences.
- Boron Shield describes supported protections and real ChromeOS VPN setup. No VPN endpoint, tunnel, IP masking, kill switch or VPN verification is implemented; no simulated VPN connected state is shown.
- This is not an independent browser engine. Website framing restrictions remain respected; native downloads manager, extensions, browser-wide history and unrestricted browsing are not implemented.
- 83 simulated desktop tests passed (including 6 new browser checks); real iframe display, blocked-page behavior on actual Chromebook, bookmarks across devices and browser compatibility still require acceptance testing. Existing data and database schema unchanged. Stable main unchanged.

Official references: https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/iframe and https://support.google.com/chromebook/answer/1282338.

Reload https://wyattggg2009.github.io/boron-os/ after GitHub Pages deploys from amelia-dev; Update Center should show 2100.

---

## Previous release documentation
# Boron OS — Katherine
**Generation 2 / Version 2.0.0 / Build 2000 — development preview**

Your world. Redefined.

This consolidated update implements initial working browser versions of the Gabriella, Henry, Isabella, James and Katherine milestones on top of Felix. It does not certify completion of every feature in the original master blueprint. No new paid services have been activated. Existing data and accounts are retained.

## Gabriella — Gaming
Open Gaming. Play tic-tac-toe against a computer or locally with two players, Memory Match, and the Boron Reactor clicker. Save tic-tac-toe and clicker progress explicitly; Memory Match saves its best completed score. Gaming Records shows personal saved scores and basic achievements, not verified competitive leaderboards.
Multiplayer is invited, asynchronous tic-tac-toe: two approved members opt into the Messages directory; one invites, the other accepts or declines. The database enforces the correct actor, one empty cell per turn, immutable participants and terminal game results. Rooms are private to participants, persist across sessions and refresh every 15 seconds while the window is open and the page is visible. No real-time action games, public matchmaking, chat inside rooms, advanced board games or cross-game economy. Game Studio is the same source editor with a game template; it does not run user JavaScript inside Boron.

## Henry — Assistant
Workspace guide is a rule-based launcher helper and is available without a model. Optional on-device generation uses the browser's LanguageModel Prompt API if exposed and supported. Chrome may require a model download and suitable hardware (including supported Chromebook Plus configurations); ask explicitly before using it. No API key or paid backend is configured. Only typed prompts are submitted, with no automatic workspace access, tool execution or cloud fallback. Browser-provided speech synthesis is optional and voices may use a network. The external ChatGPT shortcut is independent. See https://developer.chrome.com/docs/ai/prompt-api and https://developer.chrome.com/docs/ai/get-started. Actual on-device generation has not been tested on your Chromebook.

## Isabella — Developer Studio
Edit and explicitly save HTML, CSS and JavaScript source projects in your own workspace; reopen saved projects, preview static HTML/CSS in a sandboxed iframe, export a standalone HTML file or project JSON. Preview scripts are disabled; exported code can run when opened separately. Only open/export trusted code. GitHub and Supabase links launch their official sites; no OAuth integration, remote publishing, database editing, live JavaScript execution, version control or unrestricted shell is implemented. No credentials are collected.

## James — Device Editions
Auto, Desktop, Mobile, Tablet, Console, Server and Developer interface profiles. Mobile/tablet maximize windows, console enlarges launcher targets, server/developer emphasize their corresponding panels. Includes viewport, touch, local picker, wake-lock and gamepad capability checks, fullscreen request and a controller button/axis test. No native device access, remote hardware controls, PS4-specific compatibility certification or gamepad navigation engine. Actual hardware compatibility depends on the browser. Shared account storage remains unchanged.

## Katherine — Personal world and additional applications
- Boron World: 6×6 personal 2D city, five building types, fictional coins, population, construction costs, daily income and saved city. Not a multiplayer 3D civilization or real economy.
- Finance: private income/expense tracker, balance and CSV export, not a real bank.
- Academy: five-question knowledge quiz and saved results.
- Journal and Time Capsule: dated private notes with export, not encrypted or time-locked.
- Marketplace Wishlist: saved descriptions, estimated prices and optional HTTPS listings; no transactions or sellers.
- Connected Workspaces: user-supplied shortcuts for The Pack, All Club Credit Union, OHANA-626, Orvexalia, GitHub and Supabase. No shared authentication or cross-project data transfer.
- Generation 2 launcher, expanded workspace search, release history and Update Center.

## Database and testing
The additive migration supabase/katherine.sql is already applied. It extends the existing private workspace kind constraint and adds one RLS-protected multiplayer table, with a security-invoker validation trigger. Existing rows and policies remain. Transactional SQL checks verified eight new record types, invitation consent, correct turns, illegal multi-cell move rejection, winner calculation, unrelated-account denial and maintenance denial. Synthetic fixtures rolled back.
77 simulated desktop tests and 7 simulated Outlook checks passed before final release metadata changes; run the current saved test suite to repeat. Real Chromebook, phone, console, AI model, browser media and two-account live game acceptance are still pending. Supabase Security Advisor continues to flag disabled leaked-password protection. Existing authentication settings remain unchanged.

## Deployment
GitHub Pages continues from amelia-dev (root). Reload https://wyattggg2009.github.io/boron-os/ after deployment. Update Center should show Build 2000. Stable main is unchanged. No installation or terminal required to use Boron.

## Remaining roadmap work
The initial releases are not a full native OS or complete master blueprint. Missing advanced features include full 3D world, advanced multiplayer games, real-time action play, extensive game creation, verified competitive scores, cloud AI integrations, voice input, full developer toolchain and JavaScript runtime, native console support, complete backups and offline private-data sync, live Outlook registration and real-device acceptance. Other projects were not changed.

---

## Previous release documentation
# Boron OS — Felix
**Generation 1 / Version 1.5.0 / Build 1500 — development preview**

Your world. Redefined.

Felix adds a personal entertainment suite to the existing Boron workspace. No paid service, streaming subscription, external SDK or local installation was activated. Existing data, accounts, storage, messaging, Office and Evelyn automation remain intact.

## Entertainment
Open Entertainment in the launcher.
- Music: audio playback, playlists, favorites, title/artist/album search, native volume and seeking, shuffle, repeat and optional auto-next.
- Cinema: local and private cloud video playback, authorized direct HTTPS video URLs, fullscreen where supported, speed and saved position.
- Radio: direct HTTPS audio streams, saved stations and three optional SomaFM presets (Groove Salad, Groove Salad Classic, Illinois Street Lounge), with links to provider websites and Radio Browser.
- Photos: local/cloud images, photo albums, previous/next, five-second slideshow, fullscreen where supported.
- Podcasts and Audiobooks: categorize audio by series/creator, organize collections, adjust speed and explicitly save playback position.
- TV: external links to PBS, NASA+ and Library of Congress films. Not an embedded cable-TV or commercial DRM service.
- Media Library: category counts, catalog metadata JSON export, forget all temporary local selections and collections.

## Sources and privacy
Select local files directly in a media app. Files stay in session memory (up to 300 selections, 2 GiB per local file) and are never uploaded by the player. Temporary collections support local files; saved collections support persistent cloud references and public URLs. Local selections, temporary collections and local saved positions disappear on sign-out/reload. Use Explorer if you explicitly want to upload a file; its existing 20 MiB object limit and 200 MiB advisory budget still apply. Add an existing cloud file in the media app to reference it without duplicate upload. Private cloud playback retrieves the authorized file as a blob; large files are not progressively streamed. Removing a catalog entry does not delete the original file. Save position explicitly to resume; saved catalog positions persist in your own workspace. Only one player is active at a time; closing its app or signing out stops playback and revokes its object URL. Background playback depends on browser and device behavior.

Direct stream URLs must be HTTPS, public, without credentials, query strings, fragments, custom ports or obvious local-network hostnames. This is input validation, not a guarantee of destination identity; providers can redirect or change content. Selecting a stream contacts the third-party provider from your browser, which may see normal network information. The site's media CSP permits HTTPS media but does not broaden script or authenticated API access. Use only sources you are authorized to play. No scraping, DRM bypass, rehosting or stream downloading. Playback depends on codecs, server policies, availability and browser autoplay restrictions. No RSS discovery, commercial catalog, multi-audio selection, subtitles, transcoding or third-party account connection in this preview.

Provider references:
- https://somafm.com/groovesalad/directstreamlinks.html
- https://somafm.com/gsclassic/directstreamlinks.html
- https://somafm.com/illstreet/directstreamlinks.html
- https://www.radio-browser.info/
- https://librivox.org/
- https://www.loc.gov/collections/national-jukebox/
- https://www.nasa.gov/ways-to-watch/

## Validation
The additive migration supabase/felix-media.sql is already applied; it adds media and mediacollection record kinds to the existing private workspace. RLS policies unchanged. SQL fixtures verified inserts, progress updates, account isolation, and maintenance denial, then rolled back. 69 simulated desktop/service/media checks and 7 simulated Outlook checks pass. JavaScript and DOM ID validation also performed. Actual local playback, live radio, cloud media round-trip, native fullscreen, slideshow timing and mobile codec behavior still need real browser tests. Supabase's existing leaked-password protection warning remains unchanged.

## Deployment
GitHub Pages continues from amelia-dev (root). Reload https://wyattggg2009.github.io/boron-os/ after deployment and check Build 1500 in Update Center. Stable main remains unchanged.

---

## Previous release documentation
# Boron OS — Evelyn
**Generation 1 / Version 1.4.0 / Build 1400 — development preview**

Your world. Redefined.

Evelyn adds an opt-in browser-hosted worker and private automation queue. All existing accounts, workspace data, storage and Daniel messaging remain in place. No paid service or always-on cloud cron was activated.

## Personal server
Open Services → Personal Server → Start this browser. Give your browser a device label and leave the signed-in tab awake and connected. The browser polls every 20 seconds, updating a server-timestamped heartbeat and processing up to one due job per poll. Only one host is selected by the normal worker API per account; another browser can take over after a stop or 90-second stale lease. The old host cannot execute after replacement. There is no native server, listening network port, unrestricted command execution or device control. A stale host may resume when it returns if it has not been stopped or replaced.
Use Ambient server mode for a dimmed clock and host status. Screen wake lock is requested when supported; the browser/OS may release it. Ambient is not device sleep or a security lock. Suspension, closure, sign-out, browser throttling, expired authentication or loss of internet can prevent job processing. Stop the worker or sign out when finished. Sign-out requests a best-effort lease release; if it fails, the lease becomes stale.

## Automation and recovery
- Notification: generate an in-app notice on the executing host (subject to do-not-disturb; no push delivery).
- Health check: confirm the authenticated database worker can run, not an external uptime or hardware monitor.
- Create task: insert a private task in Boron's existing workspace.
- Prepare email draft: insert a private mail draft, with recipient, subject and body; does not send email.
Set a due date/time or leave it blank for the next available poll. One-time actions are committed transactionally with execution history. Recurring notifications and checks may repeat at 5 minutes, 15 minutes, hourly, daily or weekly intervals; intervals are elapsed time, not calendar rules. Missed recurrences coalesce to one run when a host returns. Task and mail draft actions are one-time. A created item uses the job ID to avoid duplicate output for that job; resubmitting an uncertain queue request can create a separate job. No arbitrary scripts, network URLs or shell commands can be queued. Cancel queued jobs or explicitly retry failed jobs. Network failures retain queued jobs and trigger bounded retry backoff. A lost response may hide the local notice even though a job was committed; check the monitor before repeating an action.
Service Monitor shows the most recent 100 run records and exports JSON. Automation shows the most recent 200 jobs by due date. History is operational, not a tamper-proof audit log. The authenticated account has access to its own queue rows, not another user's rows. Existing open task and mail views may need reopening to display newly created items; other devices may need to sign in again or refresh their workspace.

## Remote controls
From another device, sign into the same approved Boron account and open Services → Remote. View the last heartbeat, queue or manage jobs, and request that the current host stop. This cannot remotely start a closed browser, wake a sleeping computer, execute arbitrary instructions, or operate another account. Start a host explicitly on the device you want to use.

## Email relay
Open Services → Email Relay → Schedule email draft. The worker prepares a draft at or after the chosen time, and the relay lists saved drafts with copy controls for recipient, subject and body. Review the draft and paste the fields into Boron Mail's separate authorized Outlook client, then explicitly confirm sending there. No Microsoft credentials are passed to the worker, and no automatic sends or send retries are performed. Daniel's Microsoft registration and consent remain necessary; read the setup section below. This is scheduled draft preparation with manual authorized delivery, not an unattended email relay.

## Validation
The additive migration `supabase/evelyn-server.sql` is already applied. Three new RLS-protected tables store host lease, queue and run history; two security-invoker RPCs execute using the caller's RLS. No existing table or record was replaced. Transactional SQL tests verified exclusive host selection, task/draft outputs, recurring scheduling, repeated ticks, cross-account isolation, stop and maintenance denial; all synthetic fixtures rolled back. 58 simulated desktop/service checks and the existing 7 simulated Outlook checks pass. Real browser/device, multi-device and live Microsoft delivery remain untested. The existing leaked-password protection warning remains unchanged. No real emails were sent.

## Deploy
GitHub Pages should continue deploying from `amelia-dev` root. Reload https://wyattggg2009.github.io/boron-os/ after deployment; Update Center should show build 1400. Stable main is unchanged.

---

## Previous Daniel documentation and Microsoft setup

Your world. Redefined.

Daniel adds native communication and an optional personal Outlook connection to the existing Amelia, Benjamin and Charlotte workspace. Your accounts and existing data remain in place. No paid services have been activated.

## Communication Center
- **Messages:** opted-in Boron members can discover each other by display name and exchange private one-to-one text messages. Message bodies are limited to 4,000 characters. The app polls while open, displays Sent/Read, and loads bounded conversation history. Turning off the chat profile stops new incoming/outgoing messages, without erasing history. Opt-in directory entries do not expose email addresses. No group chat, attachments, background push, end-to-end encryption, blocking controls or native voice/video calls yet. Only participants can read conversations through the authenticated data API; this is not protection against privileged database operators.
- **Contacts:** private address book with name, email, phone, notes, favorites, search and CSV export.
- **Mail:** private cloud drafts, copy draft and a separate Microsoft-authorized Outlook client. No message is sent by saving a draft.
- **Calls:** optional external HTTPS shortcut to your verified The Pack website. Not a shared login, call relay or native call integration.
- **Notifications:** unread message indicator, generic new-message notices, and session notification history, with existing do-not-disturb settings. Polling is limited to visible connected sessions; closed/suspended tabs do not reliably receive notifications.

## Personal Outlook setup (one-time, manual)
Boron Mail uses the Microsoft identity platform authorization code flow with PKCE and delegated Microsoft Graph access. A Microsoft application registration is required; we have not created one or connected an actual mailbox.
1. Sign in to https://entra.microsoft.com/ and open App registrations → New registration, if your account/tenant permits registration.
2. Name it Boron Mail. Choose Personal Microsoft accounts only (or an account type that includes personal Microsoft accounts).
3. Add a **Single-page application (SPA)** redirect URI exactly: `https://wyattggg2009.github.io/boron-os/outlook.html` (use the exact URL displayed in the Mail client). Do not configure this as a Web redirect and do not create a client secret.
4. Under API permissions, Microsoft Graph delegated permissions: User.Read, Mail.Read, Mail.Send. Consent may depend on account/tenant policies. No application-wide mail permissions are required.
5. Copy the public Application (client) ID. Open Boron → Mail → Open Outlook connection, paste that ID and click Connect Microsoft account. Complete Microsoft's own sign-in and consent. An Outlook.com mailbox is required for mail features.
6. Verify the connected identity, browse inbox and sent items, and compose a plain-text email. Sending asks for confirmation; Microsoft accepting a request does not guarantee delivery. If delivery is uncertain, check Sent before trying again.
7. Disconnect or close the separate Mail tab when finished; signing out of the Boron desktop does not sign out this independent Outlook tab. Reconnect after token expiry. Revoke consent separately in the Microsoft account if desired.

The client uses HTTPS, a short-lived PKCE verifier/state in sessionStorage, and memory-only access tokens; it requests no persistent refresh token and never stores an email password or client secret. It renders mail as text and does not load external message images or execute HTML. Mail drafts in the Boron workspace are not automatically transferred to Outlook; copy/paste them deliberately. No scheduled or unattended sending, mailbox deletion, marking Outlook mail as read, attachments, or multi-recipient send. The separate Outlook tab can also be opened directly and has its own independent authorization; it does not use Boron's maintenance state. Use a trusted browser and be aware that GitHub Pages projects under the same host share a browser origin. Direct Outlook website access is available if Microsoft app registration is unavailable. Microsoft policies and mail-service limits apply.
Official references:
- https://learn.microsoft.com/en-us/entra/identity-platform/v2-oauth2-auth-code-flow
- https://learn.microsoft.com/en-us/entra/identity-platform/quickstart-register-app
- https://learn.microsoft.com/en-us/graph/api/user-list-messages
- https://learn.microsoft.com/en-us/graph/api/user-sendmail

## Database and tests
The additive migration in supabase/daniel-communication.sql has already been applied to the independent Boron database. It extends private item kinds (contact, maildraft) and creates two RLS-protected tables for profiles and direct messages. No existing records were replaced. Profiles are opt-in; only approved members who pass maintenance restrictions see the discoverable directory. Sender identity is enforced by RLS. Messages can only be read by their participants; the recipient alone can set a read receipt and neither client can edit bodies. Profile visibility and messaging stop when access is revoked. Removing membership cascades associated chat profile/messages, so preserve membership when retaining history.
- 48 simulated desktop/API checks passed, plus 7 simulated Outlook checks. Run node tests/smoke.cjs and node tests/mail-smoke.cjs in a Node environment if available; Chromebook users need not install Node.
- Transactional SQL tests verified participant access, sender spoofing denial, recipient-only receipts, body edit denial, hidden profiles, opt-out, maintenance and unapproved access. All synthetic test fixtures rolled back.
- Real multi-account messaging, Microsoft app registration/sign-in/consent, mailbox read/send and browser acceptance remain untested. No actual email or message was sent to a real recipient during testing.
- Security Advisor still flags disabled leaked-password protection. Existing authentication configuration is unchanged.

## Existing functionality
Amelia desktop, Benjamin private cloud files and permission-based local read/write, and Charlotte Office remain available. Local handles stay in session memory and original file overwrites require explicit confirmation. Office remains a first working suite rather than full DOCX/XLSX/PPTX compatibility; advanced features, offline private-data sync and real browser testing remain pending.

