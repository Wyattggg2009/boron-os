# Boron OS — Daniel
**Generation 1 / Version 1.3.0 / Build 1300 — development preview**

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

## Deployment
GitHub Pages should continue deploying from `amelia-dev` (root). After deployment, reload https://wyattggg2009.github.io/boron-os/ and check Update Center for build 1300. The stable main branch is unchanged. See docs/acceptance.md for real-browser testing.
