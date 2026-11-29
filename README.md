# Boron OS — Charlotte
**Generation 1 / Version 1.2.0 / Build 1200 — development preview**

Your world. Redefined.

Charlotte extends Benjamin and Amelia with local write access and an integrated productivity suite. The existing Supabase project, accounts, workspace data, private cloud storage and maintenance controls are preserved.

## Local Files: read and write
Open Explorer → Local Files (device) → Open writable folder, and approve the browser's read/write request. Browse selected folders, preview supported files, create new local folders and empty text files, copy files into the selected folder, edit UTF-8 text (up to 512 KB), and explicitly Save original or Save As. Existing names are checked before new files/folders are created. Original text replacement asks for confirmation, checks for external modifications, and preserves UTF-8 BOM and consistent CRLF line endings where detected. No local deletion or renaming is offered. Local handles are session-only; no automatic local file upload or cloud synchronization occurs. Browser support and OS-restricted directories apply. If direct folder writing is unavailable, choose individual files and save a separate copy through the picker or browser download. Copies and other supported exports are separate actions. Local writes can create empty files if interrupted after creation; filesystem changes by another app can race with collision checks.

## Charlotte Office
Open Office from Launchpad or the desktop.
- Writer: text/Markdown-style headings and lists, template, word count, page preview, local text import, local Save As, Markdown export and browser print/PDF.
- Sheets: 20 rows × 8 columns per worksheet, up to 6 sheets, cell references, arithmetic, SUM/AVERAGE/AVG/MIN/MAX/COUNT and ranges, bounded formula engine (no eval), error handling, CSV import/export, simple column bar chart, workbook JSON export.
- Slides: up to 30 text slides, three themes, add/duplicate/delete, presentation navigation, HTML export and print/PDF.
- Calendar: month view, date/time events, details, editing and trash.
- Notebook: multi-page notebooks, up to 25 pages, Markdown export.
- Planner: three-column task board, due dates, priorities, status, CSV export.
- Whiteboard: drawing canvas, pen color/width, undo/clear, PNG and JSON export.
- PDF: select a local PDF and launch the browser's native viewer in a separate tab, save a copy. No PDF editing or merging.
- Productivity Trash and Office Backup: restore/delete records, JSON backup and validated restore as new copies (up to 100 records per import).
- Saved productivity records use existing per-account RLS and maintenance policies; explicit Save plus optional autosave after the first manual save for the document-style editors. Unsaved drafts may be lost when closing/reloading; autosave is not an offline queue. Simultaneous edits may conflict.

## Deploy
GitHub Pages should continue deploying from `amelia-dev` (root). After deployment, open https://wyattggg2009.github.io/boron-os/ and reload. Update Center should show build 1200. No separate installation, npm or terminal is needed. Stable main is unchanged.

## Supabase and validation
The additive Charlotte migration expands the allowed kinds in public.boron_items with document, spreadsheet, presentation, event, notebook, planner and whiteboard. No existing records or access policies were replaced. The migration is already applied; do not rerun it. Transactional synthetic tests verified all seven kinds, approved owner/member access, maintenance denial and cross-account isolation; fixtures rolled back. Existing private storage bucket and its policies are unchanged.
42 simulated DOM/API checks passed, including previous regression checks, local write/abort protection, formulas, CSV, document save, calendar, slides, notebooks, planner, whiteboard, PDF controls and validated backup. JavaScript, service worker and HTML ID checks passed. Actual browser file access, writes, cloud API round trips, print/PDF, canvas rendering, media playback and PWA installation still need end-to-end browser acceptance.
Security Advisor still reports leaked-password protection disabled; authentication settings remain unchanged.

## Limits
This is a first working productivity preview, not full Microsoft Office compatibility. Native DOCX/XLSX/PPTX import/export, advanced rich-text formatting, animations, collaborative editing, recurring calendar events, system notifications, offline private-data sync, encrypted vault, binary version history and complete cloud-binary backups remain future work. Spreadsheet formulas are limited to the documented grammar and same-sheet references; CSV export contains evaluated values, not formulas. Editor records have a 240 KB client limit and existing database size limits. Backups contain private plaintext; store them securely. Print/PDF uses the browser print dialog. Local file access is never unrestricted and browser-mediated permissions may persist until revoked in site settings. No paid services were activated.
