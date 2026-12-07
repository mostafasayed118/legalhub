# LegalHub — Stitch canvas audit and design-gap plan (2026-12-01)

Project: [LegalHub Mobile App](https://stitch.google.com/projects/17670909757013221834)
Repo: `C:\flutter_projects\law_app` · Branch at audit: `main` @ `b658c54`
Design authority: Stitch. Behaviour authority: the shipped app.

---

## 1. Canvas audit (measured before/after)

### Before

| Measure | Value |
|---|---|
| Screen instances | 188 |
| Source screens | 182 |
| Reference assets (960×540) | 6 |
| Unique titles (incl. dark variants) | 174 |
| Light/dark families | 89 |
| Duplicate titles | 8 (8 extra instances) |
| X columns (distinct) | 16, including one off-canvas node at `x=-457` |
| Y range | 722 … 102,106 |
| Unlabeled instances | 97 |
| Hidden instances | 0 |

The canvas was a single 16-column, 102k-tall scatter: duplicate dark screens at
far-right x (3178/3632/4086), a second duplicate band at `y=102106`, and six
reference images dropped between product screens.

### Cleanup applied

1. **Hid 9 nodes** (reversible; Stitch MCP exposes no `delete_screen`):
   the 8 duplicate instances plus the Lexis reference prototype.
2. **Re-laid the 179 visible nodes** into **6 pair-columns** (light left, dark
   right, 40 px apart), 900 px column pitch, 100 px vertical gap:
   `x = 0, 900, 1800, 2700, 3600, 4500`; canvas **5320 × 23,887**.
3. **Labeled every visible instance** with its screen title (0 unlabeled).
4. Moved the 6 reference assets to a **References row** at the bottom,
   labeled `Reference 1…6`.

### Hidden nodes (restore by setting `hidden: false`)

| Instance | Title | Why |
|---|---|---|
| `651c6c1c` | Sign Up (Dark Mode) | duplicate (kept `4c3c46`) |
| `9ee26dc2` | Matter Discussion (Dark Mode) | duplicate at x=4086 (kept `098547`) |
| `d0a20d00` | Collaboration Task Board (Dark Mode) | duplicate at y=102106 (kept `b166e5`) |
| `eb9f8582` | Citation Manager (Dark Mode) | duplicate at x=3178 (kept `105da3`) |
| `dfb25312` | Legal Research AI Assistant (Dark Mode) | duplicate (kept `cfb1ae`) |
| `38ae7358` | Statutory Research Browser (Dark Mode) | duplicate at y=102106 (kept `207730`) |
| `f4a01bd4` | Conflict Waiver Status (Dark Mode) | duplicate (kept `9b6649`) |
| `978c02d6` | Take Action: Conflict Resolution (Dark Mode) | duplicate (kept `0e6faa`) |
| `28f04e6d` | Lexis Legal Operations Platform | external reference prototype |

> Limitation: the Stitch MCP surface has no screen-delete call. Hiding is the
> safe, reversible equivalent. Permanent deletion remains a Stitch-UI action.

---

## 2. Design inventory vs the app

App inventory at audit time: **47 route constants** in `lib/app/router.dart`
(`AppRoutes`) and **47 `*_screen.dart` files** under `lib/features/`.

### 2.1 Matched (design → shipped surface)

| Design family | App surface |
|---|---|
| Sign In, Sign Up, Forgot Password ×3, Onboarding, Onboarding Success | `/sign-in`, `/sign-up`, `/forgot-password{,/otp,/reset}`, `/onboarding`, `/onboarding/success` |
| Accept Invitation, Invitation Accepted | `/accept-invitation` (in-screen accepted state, `accept_invitation_screen.dart:129-135`) |
| Home Dashboard | `/home` |
| Settings & Localization, Account Settings | `/settings`, `/settings/account` |
| User Profile, Delete Account | `/profile` (delete-account sheet) |
| Privacy Policy, Terms of Service | `/privacy`, `/terms` |
| Search, Page Not Found | `/search`; router unmatched surface |
| Notification Feed, Notification Settings | `/notifications/feed`, `/notifications` |
| Case Details, Matter Created, Matter Discussion | `/matters/:id`; create success view (`matter_create_success_view.dart`); thread detail / workspace section |
| Create Matter, Matter list | `/matters/new`, `/matters` |
| Document Vault, Document Details | `/vault`, `/vault/:id` |
| Legal Library, Library Document, Article Reader, Library Saved ×3, Library Search | `/library`, `/library/:id`, `/library/articles/:id`, `/library/saved`, `/library/search` |
| Attorney Search/Directory, Attorney Profile, Attorney Form | `/discovery`, `/discovery/:id`, `/platform-admin/attorneys` |
| Consultation Type, Select Date & Time, Review & Confirm Booking, Booking Success | `/book` wizard (`booking_category_step`, `booking_datetime_step`, `booking_review_step`, `booking_success_step`) |
| Billing & Invoices, Invoice Details | `/invoices`, `/invoices/:id` |
| Message Center, Video Call, Video Consultation | `/messages`, `/video` |
| Pending Approvals, Approval Detail: Conflict Waiver | `/approvals` + approval detail sheet |
| Compliance Alerts, Alert Detail: Conflict Detected | `/alerts` + alert detail sheet |
| Audit Trail | `/organizations/audit` |
| Conflict Check Search, Conflict Report Details | `/conflicts/check` |
| Conflict Disclosure: Matter Selection / Party Identification / Analysis Findings / Final Review | `/conflicts/disclose` (wizard) |
| Organizations Hub, Create Organization, Invite Member, Member Roster | `/organizations` (+ create sheet, invite sheet, embedded roster) |
| Platform Admin | `/platform-admin` |
| Legal Research AI Assistant | `/research` |
| Collaboration Task Board | `/tasks` |

### 2.2 Partial (surface exists, design scope not fully met)

| Design | Shipped today | Gap |
|---|---|---|
| Case Management Dashboard | `/matters` list | no KPI/portfolio dashboard |
| Compliance Audit Trail | `/organizations/audit` (org-scoped) | no platform-wide compliance trail |
| Audit Trail | same | design is a cross-org trail |
| Partner Notification Settings | `/notifications` (user-level prefs) | no org/partner-level settings |
| Conflict Waiver Status | `/conflicts/check` status only | no dedicated waiver-status surface |
| Waiver Approval Detail | generic approval detail sheet | waiver-specific fields/decision UX |
| Matter Discussion | thread detail + workspace section | design's discussion surface not a route |

### 2.3 Missing (designed, no app surface)

23 screens in 19 families, all with light/dark variants unless noted.

| # | Design family | Stitch screen ids (light / dark) |
|---|---|---|
| 1 | Conflict Resolution Overview | `21e4ce4c` / `605f577f` |
| 2 | Conflict Resolution Dashboard | `46f277da` / `201575e0` |
| 3 | Take Action: Conflict Resolution | `fee03c6f` / `0e6faa42` |
| 4 | Resolution Action: Ethical Wall | `03bc517f` / `b89e52b6` |
| 5 | Request Conflict Waiver | `58f668a1` / `e3fd57dd` |
| 6 | Conflict Waiver Status | `a85345c9` / `9b664907` |
| 7 | Waiver Approval Detail | `2288090b` / `3ccc93aa` |
| 8 | Conflict Analytics Report | `044014c3` (dark only) |
| 9 | Conflict Analytics Report: Executive Summary | `26f5ee2d` / `3dc2d7d3` |
| 10 | Conflict Analytics: Ethical Wall Audit | `9aee581c` / `1cba863d` |
| 11 | Risk Dashboard Overview | `fa2caa1f` / `4fff5d0e` |
| 12 | Statutory Research Browser | `e1f2157b` / `20773078` |
| 13 | Citation Manager | `6e1cf06c` / `105da3f7` |
| 14 | Legal Draft Workspace | `5b83c122` / `5562952a` (+ dark-only duplicate `720c5967`) |
| 15 | Shared Case Workspace | `aa1c3c82` / `516f4020` |
| 16 | Global Compliance Map | `ef01fe0f` / `f86c1432` |
| 17 | Filing Submission Workspace | `800dad7f` / `e641ae5b` |
| 18 | Regulatory Filings Dashboard | `48b13ef4` / `45478abd` |
| 19 | Advanced Analytics | `a07d44b0` / `c030e8f7` |

---

## 3. Plan — waves

Ordering rationale: conflict governance extends the existing approvals /
conflict-check domain (closest data model); research/drafting extends the
library + AI research domain; filings/compliance and analytics need new
aggregates and are last.

### W1 — Conflict governance (highest value)

Screens: Conflict Waiver Status, Request Conflict Waiver, Waiver Approval
Detail, Conflict Resolution Overview, Conflict Resolution Dashboard, Take
Action: Conflict Resolution, Resolution Action: Ethical Wall, Conflict
Analytics Report, Executive Summary, Ethical Wall Audit, Risk Dashboard
Overview.

Data: extend the existing conflict/approval demo gateways (waiver requests,
resolution actions, analytics aggregates). No new Supabase migration until the
owner approves a live-apply window.

### W2 — Research and drafting

Screens: Statutory Research Browser, Citation Manager, Legal Draft Workspace
(resolve the `LegalDraft Workspace` duplicate), Shared Case Workspace.
Data: library corpus + research findings already exist; add draft/citation
seams with demo data.

### W3 — Compliance and filings

Screens: Global Compliance Map, Filing Submission Workspace, Regulatory
Filings Dashboard.
Data: new compliance/filing demo models; map to the existing alerts surface.

### W4 — Analytics

Screens: Advanced Analytics.
Data: aggregate over matters/documents/invoices demo data.

### W5 — Small parity completions

Screens: Case Management Dashboard (KPI variant of `/matters`), platform-wide
Compliance Audit Trail, Partner Notification Settings (org-level).

### Per-wave definition of done

- New route(s) in `AppRoutes` + router entry; screen + cubit/state + demo
  gateway; EN/AR/TR strings with ARB parity; widget/bloc tests.
- Gates: `flutter analyze` 0, `dart format` clean, full suite green,
  `verify_ledger.sh` PASS, `verify_arb_parity.sh` PASS,
  `verify_policy_tests.sh --check` PASS.
- Visual evidence: emulator/device captures, human-reviewed wave artifacts
  (contract rule 6 — never CI golden tests).
- No production Supabase writes without an owner-approved apply window.

---

## 4. Decisions needed

1. **Wave order**: confirm W1 first (recommended) or reprioritise.
2. **Data posture** for the future suite: demo/fake gateways (default) or real
   Supabase tables/RPCs (adds migrations + live apply).
3. **Deletion**: the 9 hidden canvas nodes are reversible; permanent deletion,
   if wanted, is a Stitch-UI action.

---

## 5. Canvas hygiene rules (going forward)

- One family = one light/dark pair, 900 px pitch, 100 px vertical gap.
- New screens are placed at the bottom of the shortest column; no negative x.
- Label every instance with its screen title.
- Reference/exploration screens live in the References row, not among product
  screens.

---

## 6. Close-out (2026-12-03)

**Status: CLOSED.** The owner closed the Phase 10 campaign on 2026-12-03,
after the device sweep and the phone-width polish wave landed.

| Wave | Surfaces in this plan | Landed |
|---|---|---|
| W1 | 11 conflict-governance screens | PRs #29–#39 |
| W2 | 4 research/drafting screens | PRs #40–#43 |
| W3 | 3 compliance/filing screens | PRs #44–#46 |
| W4 | 1 analytics screen | PR #47 |
| W5 | 3 parity completions | PRs #48–#50 |
| Follow-up | device-review fixes, entry-navigation fix, docs truth, phone polish | PRs #51–#55 |

22 new routes: one per §2.3 family (19 — light/dark are two designs of the
same surface, not two routes) plus the three §2.2 partials promoted in W5
(Case Management Dashboard, platform-wide Compliance Audit Trail, Partner
Notification Settings). The W1–W5 list is in §3; the device sweep captured
exactly these 22 plus the two pre-existing conflict routes. Every screen is
demo-only: fake gateways in the demo composition root, no Supabase table,
adapter or RPC — §3's data posture held.

- **Device evidence:** `docs/device_e2e_2026-12-02_83664b4.md` — 24 screens
  mounted on an Infinix X6882 (Android 14), binary-safe captures attributed
  by OCR, agent visual review, five defects fixed and re-confirmed on the
  device.
- **Gates at close** (`main` @ `c6963d7`): CI green — 2,645 tests passed,
  12 skipped; `verify_ledger.sh` PASS (115 checks, 2,617 declarations);
  `verify_arb_parity.sh` PASS (en = ar = tr = 1,541);
  `verify_policy_tests.sh --check` PASS (126 checks).
- **l10n disclosure:** `conflictDashboardDaysPending` is an existing key
  whose value changed in all three locales (bare noun → ICU plural carrying
  `{count}`; the English `@` metadata block was added). No key was added to
  ar/tr, none removed, and no other value changed.
- **Not built:** "Matter Discussion" (§2.2) stays a partial. The app ships
  thread detail plus the workspace section, not the design's discussion
  surface; it was never in W1–W5. The design exists (light `098547`, dark
  `9ee26dc2`, hidden as a duplicate), so it can be scheduled as its own
  wave if the owner wants it.

---

## 7. Matter Discussion promoted (2026-12-03)

**Status: LANDED.** The owner scheduled the last unscheduled design as its own
wave, and it shipped demo-only — same posture as W1–W5. This section
supersedes the §2.2 "Matter Discussion" partial row and the §6 "Not built"
bullet; both stay as written because they recorded the state before this wave.

| Item | Record |
|---|---|
| PR | #57 — `feat(discussions): add the Matter Discussion surface` |
| Commit | `e4487eb` (branch `feat/matter-discussion`) |
| Merge | `1e7ca37` on `main` (merge commit, branch deleted) |
| Design | light `8793f58258f244aba7ee41c57610307b` ("Matter Discussion"), dark `098547673f094ecbb37c59cc7e41ee66`; Stitch project `17670909757013221834` |
| Routes | `/discussions`, `/discussions/:threadId` (route-only; no Home entry, no `/messages` AppBar action) |
| Gates | PR CI run `47150830314` on `e4487eb` (the PR head): **2,659 tests passed, 12 skipped**; main CI run `47153955623` on `1e7ca37` (the merge commit): success, same count. Ledger (2,631 declarations), ARB (en = ar = tr = 1,559) and policy (126 checks) gates PASS at the same pins |
| Pins | 2,631 tracked declarations / 2,659 cases; screens 69 → 71 |

**Surface.** `DiscussionListScreen` renders the design's three synthetic
threads — `MATTER #2024-082` Regulatory Compliance Audit,
`MATTER #2023-115` M&A Intellectual Property, `MATTER #2024-004` Labor Law
Litigation — with their previews and activity dates. Expanded windows
(≥840dp) render a `TwoPane` master/detail that auto-selects the first loaded
thread once; compact/medium windows push the transcript, and a wide deep link
opens the two-pane with that thread selected (the `/messages/:threadId`
pattern). `DiscussionThreadScreen` renders the header (title, matter
reference, participant count, avatar stack with `+N`), the day divider, the
three seeded posts (Marcus Vance 10:42 with `Exhibit_A_v2.pdf`; the reader
10:45 carrying the `SEC Rule 14a-8` citation card; Elena Rodriguez 11:02
flagged for review), and a composer with attach/tag demo affordances.

**Data posture.** `FakeDiscussionGateway` is registered in
`_registerDemoGateways` behind the usual `isRegistered` guard — no env flip,
no Supabase table, adapter or RPC. `DiscussionThread`/`DiscussionPost` are a
separate demo domain, so the design's fields (preview, attachments, citation,
flag) exist without widening the frozen `Message`/`MessageThread` contracts.
The composer appends **locally in `DiscussionThreadCubit`** and never calls a
gateway: there is no send/edit/upload/citation write path, and reopening a
thread returns the fake seed. The footer states "Demo mode — messages stay in
this session" rather than the design's end-to-end-encryption claim, which a
surface that stores and sends nothing must not make.

**l10n.** 18 new `discussions*` keys in en/ar/tr with English `@` metadata for
the two parameterised keys and ICU plurals for the participant count (Arabic
`=1/=2/few/many/other`, Turkish `=1/other`). No existing key changed — unlike
the W-polish wave, this surface added keys and re-touched none.

**Verification honesty.** There is **no device pass** for this surface. `adb
devices` reported no attached device and the saved wireless endpoint was
unreachable during the wave, so the evidence is the 14 new widget/unit tests
(list, two-pane auto-selection and in-place selection, transcript, local
composer append, load-error arm) plus the analyze/format/ledger/ARB/policy
gates — not a capture from a phone. A device sweep can be run when one is
attached; nothing in the surface blocks it.

**Not built.** Realtime delivery, attachment upload, mention parsing
(`@`/`#` are rendered as plain text), and end-to-end encryption. Each would
need a server slice and a write contract; none exists for demo surfaces.

**UPDATE (2026-12-04): the device pass exists.** Run on the attached Infinix
X6882 (Android 14, HEAD `7d64b2b`) with a temporary harness that was deleted
after the run and is in no commit. Captures, observations and the one finding
(the compact-width IME covers the `bottomNavigationBar` composer, also true of
the messaging thread) are recorded in
`docs/device_e2e_2026-12-04_7d64b2b.md`. The "Verification honesty" paragraph
above is the point-in-time 2026-12-03 record and is unchanged; the device gap
it describes is now closed.

---

## 8. Matter Discussion on the messaging seam — W1 (2026-12-04)

**Status: LANDED.** The owner approved promoting the surface off the demo fake
as W1 of a three-wave plan (W1 promotion + composer IME fix, W2 attachments,
W3 mentions), with end-to-end encryption parked. This section supersedes the
§7 "Data posture" and "Not built" paragraphs as statements of the **current**
state; both stay as written because they recorded the 2026-12-03 demo posture.

| Item | Record |
|---|---|
| PR | #60 — `feat(discussions): promote Matter Discussion onto the messaging seam (W1)` |
| Commit | `c530fec` (branch `feat/w1-discussions-messaging`; 21 files, +1,483/−208) |
| Merge | `4b5728c` on `main` (merge commit, branch deleted) |
| PR CI | run `47308999757` on `c530fec`: `format + analyze + test` pass (6m36s), `release bundle + debug APK ABI` pass (6m11s; the release AAB step is owner-gated on missing `SUPABASE_URL`/`SUPABASE_ANON_KEY` secrets and skipped, the debug APK ABI guard ran) |
| Main CI | run `47320012994` on `4b5728c`: success, both jobs (`format + analyze + test` 6m22s, `release bundle + debug APK ABI` 5m41s) |
| Gates | Local: analyze 0, format 0 changed, ledger PASS (115), ARB PASS (en = ar = tr = 1,559), policy PASS (126 checks) |
| Suite | **2,678 passed / 12 skipped**; 2,650 tracked declarations; pins updated at `README.md:36` and `docs/DEEP_DIVE.md` (~125, ~478–481) |

**Wiring.** `SupabaseDiscussionGateway` (`lib/data/discussions/`) implements
the unchanged `DiscussionGateway` seam by delegating to the existing
`MessageGateway` (`fetchThreads`, `fetchMessages`, `sendMessage`,
`watchMessages`) and mapping `MessageThread`/`Message` →
`DiscussionThread`/`DiscussionPost`. The seam registration moved out of
`_registerDemoGateways` into the usual env flip in
`service_locator_features.dart`: the fake when the backend is local-only,
`SupabaseDiscussionGateway(serviceLocator<MessageGateway>())` otherwise.
There is no new table, adapter or RPC — the surface rides the messaging
contract that already exists.

**Write and live path.** `DiscussionThreadCubit` now sends through the
gateway (trim, 2,000-character guard mirroring the `send_message` RPC, inline
`sendError` state, draft kept on failure and cleared on success) and
subscribes to `watchPosts` while the thread is open: events dedupe by post id,
the transcript retains 200 rows, and a reconnect backfills through `load`.
`FakeDiscussionGateway` gained the same in-instance send and a never-emitting
watch, so both modes exercise one cubit write path.

**Mapping honesty (real rows vs the demo seed).** The messaging schema has no
author user-id and no preview/citation/flag/attachment columns, so real rows
map `isOwnPost: false` — the display name from the messaging projection
renders instead of the localized "You" the fake uses. `preview`, `citation`,
`flag` and `attachments` are hidden when absent rather than fabricated; the
composer's demo note appears only when `backendIsLocalOnly`, like the header
and list notes. The real thread therefore looks slightly leaner than the
`098547` design, by design.

**IME fix (closes the device finding).** Both compact composers moved out of
`Scaffold.bottomNavigationBar` and into the body `Column`:
`discussion_thread_screen.dart` and
`messaging/presentation/message_thread_detail_surface.dart`. Widget tests pin
the behaviour by pumping each screen with a non-zero
`MediaQuery.viewInsets.bottom` and asserting the composer stays above the
inset; the messaging test was proven red against the old
`bottomNavigationBar` layout before the fix and green after. The two-pane
(discussion) and embedded (messaging) branches already used the body column.

**Tests added.** 10 cubit tests (send, guard, live append, dedupe, retention,
reconnect backfill, close-cancels-subscription), 7 gateway mapping/delegation
tests, screen tests for send success/failure, the conditional posture note and
the compact IME layout, plus two service-locator tests (default fake,
configured flip). No frozen test was edited.

**Still not built.** W2 attachment upload, W3 mention parsing (`@`/`#` still
render as plain text) and end-to-end encryption — encryption is blocked on
owner decisions for key management and threat model and is parked as an
ADR-only item. The surface also remains route-only: no Home entry and no
`/messages` AppBar action, unchanged from §7. The keyboard fix is proven by
widget tests, not by a second device capture; a device re-check can ride the
next attached-device pass.

---

## 9. Matter Discussion — W2 attachments + W3 mentions (2026-12-05)

**Status: LANDED.** W2 (one matter file per post) and W3 (`@Name` mentions)
landed on top of §8, with end-to-end encryption still parked. This section
supersedes the §8 "Still not built" sentence about W2/W3; the §8 paragraphs
stay as written because they recorded the 2026-12-04 state.

| Item | Record |
|---|---|
| W2 PR | #63 — `feat(discussions): link one matter file per post (W2)` |
| W2 commit | `e57a7ad` (branch `feat/w2-attachments`; 48 files, +2,561/−147) |
| W2 merge | `dfd47ef` on `main` (merge commit, branch deleted) |
| W3 PR | #64 — `feat(discussions): highlight and insert @mentions (W3)` |
| W3 commit | `9a5e9cc` (branch `feat/w3-mentions`; 14 files, +548/−21) |
| W3 merge | `7acd07a` on `main` (merge commit, branch deleted) |
| Docs PR | #65 — `docs(discussions): record the W2/W3 device pass`; merge `6e0b420` |
| PR CI | W2 run `47537463900`: `format + analyze + test` pass (6m29s), `release bundle + debug APK ABI` pass (4m44s). W3 run `47539620265`: 6m10s / 5m10s. Docs run `47541651086`: 6m1s / 5m23s |
| Gates | Local at each tip: analyze 0, format 0 changed, ledger PASS (115), ARB PASS (en = ar = tr = 1,566), policy PASS (126 checks) |
| Suite | **2,722 passed / 12 skipped**; **2,694 tracked declarations**; pins updated at `README.md:36` and `docs/DEEP_DIVE.md` (~125, ~478–481) |
| Device pass | `docs/device_e2e_2026-12-05_7acd07a.md` on the Infinix X6882 (W1 IME re-check, W2 flow, W3 flow) |

**W2 — schema and contract.** `supabase/migrations/37_message_attachments.sql`
(+ `.down.sql`) adds a nullable `messages.attachment_file_id` FK
(`on delete set null`) and its reverse index. No new table, grant or policy:
writes stay inside the definer `send_message`, reads ride the existing
`messages`/`files` assignment policies. `supabase/rpc/send_message.sql` drops
the 2-arg function first so PostgREST always resolves exactly one signature;
the 3-arg function gates the file on the thread's own org **and** matter
before insert/audit, returns the row with a nested `attachment` object whose
keys match the read-path embed, and leaves the Q1–Q6 gate and §8 audit
untouched. Battery 10.14–10.18 in `supabase/tests/10_send_message_rls.sql`
pins the link, the cross-matter/unknown-file denials and the null arm.

**W2 — client.** `MessageAttachment` VO plus `Message.attachment`; one guarded
mapper serves both wire shapes. `MessageGateway.sendMessage` takes the
optional id and omits `p_attachment_file_id` when null, so every existing
caller keeps its exact params. `SupabaseDiscussionGateway` now takes
`(MessageGateway, StorageGateway)`, resolves the thread matter fail-closed (a
null `matter_id` never widens the picker), lists the matter's files for the
picker, and maps the linked file to the one design chip. `DiscussionThreadCubit`
gains `loadAttachments` / `selectAttachment` / `clearAttachment` /
`attachmentUrl`; the pending chip clears only on an accepted send. The
composer's attach button opens a sheet with loading / error + retry / empty /
list states; tapping a sent chip opens a short-lived signed URL through the
same `StorageGateway` the Files tab uses. 5 new l10n keys.

**W3 — mentions.** `lib/features/discussions/domain/mention_parser.dart`:
`findMentionSpans(body, participants)` returns non-overlapping `@Name` ranges,
longest participant name first, case-insensitive, Unicode word-boundary
guarded (`\p{L}\p{N}_`), so `mail@Ann.com`, `@Anna` (roster only `Ann`) and
`@أحمد` inside `@أحمدي` never match. The post body renders through `Text.rich`
with primary + `w600` mention spans; a body without mentions keeps the same
single-style `Text` path. The existing tag button opens a participant sheet
seeded from the loaded thread roster and inserts `@Name ` at the caret (append
when the field has no valid selection), then re-focuses the field. Tooltip
copy moved from "Tag a matter" to "Tag a participant" in en/ar/tr; 2 new keys.
No notification producer, identity claim or mention persistence: highlights
are derived from the body and roster, so they survive reloads without a schema.

**Migration 37 applied live 2026-12-07.** The earlier token could not upgrade
the cloud project (`DbConfigLoginRoleStatusError`, 403), so the migration and
the 3-arg RPC shipped in the repo first; the owner's new token applied both and
the result was verified (§11). The attachment picker's real-wire path is now
backed by the live 3-arg function; no device pass has exercised it against the
real backend yet.

**Tests added.** W2: fake-gateway corpus/picker/URL tests, adapter
list/scope/not-found/fail-closed/URL/link-mapping tests, cubit attachment
tests, screen tests for the picker (states, pending chip, chip open, seeded
chip demo note) and 11 doubled test files updated. W3: an 11-row parser table
and 3 widget tests (rendered highlight style, caret insert, empty-roster
sheet). No frozen test was edited.

**Device pass (2026-12-05).** Real Infinix X6882: the W1 IME re-check
(composer field `y=2016 → y=1251` with `mInputShown=true`, fully above the
keyboard), the W2 flow (picker with two matter files and sizes → pending chip
→ sent chip → chip-opened Chrome), and the W3 flow (roster sheet → insert at
caret `Ping please@Elena Rodriguez ` → sent post carries the exact text). No
`E/flutter`, overflow or `RenderFlex` hits. Evidence:
`docs/device_e2e_2026-12-05_7acd07a.md`.

**Still not built.** A real signed-URL open (the
device pass used the fake's demo URL); mention notifications/identity; the
route-only entry (no Home/`/messages` action, unchanged from §7); end-to-end
encryption (parked on owner key-management, threat-model and recovery
decisions).

---

## 10. Conflict governance — demo-only decision + honesty guard (2026-12-07)

**Status: LANDED (guard, hidden links, tests). Backend wiring not started.**

The 24 conflict-governance surfaces split into 2 real routes
(`/conflicts/check`, `/conflicts/disclose` — they read the app's own
gateways) and 22 demo-only screens backed by 18 credential-free fake
gateways. Wiring the 22 was considered and rejected for now: they span six
domains (waivers 3, resolution/ethical walls 5, analytics 4, research/drafting
4, filing/compliance 4, portfolio/notifications 2), no conflict-governance
table, policy or RPC exists under `supabase/`, and the live migration pipeline
was blocked when this decision was made (the migration 37 apply returned 403;
the owner's 2026-12-07 token has since applied 37, see §11). Reusing
`approval_requests` (`kind='waiver'`) is not a permanent path: the table has no
adverse-matter, safeguard, consent, document, expiry, practice-area or
reference columns, while the waiver domain object already models all of them.
A proper `conflict_waivers` table is required once the live pipeline works.

The honesty defect: the 18 fakes are registered unconditionally, while every
demo note is gated on `backendIsLocalOnly`, so a configured build rendered the
demo screens unlabeled — and the real check screen linked straight into them.

| Item | Record |
|---|---|
| Route guard | `demoOnlyConflictPaths` (21 literals) + `isDemoOnlyConflictPath` (waiver-review path) in `lib/app/router.dart`; a configured build redirects all 22 to `/conflicts/check`, while `/conflicts/check` and `/conflicts/disclose` stay reachable |
| Entry links | `conflict_check_screen.dart` hides the three demo links (Waivers, Resolution Overview, Take action) when `!backendIsLocalOnly` |
| Tests | `test/app/conflicts_demo_posture_test.dart` — 22-path set pin, configured redirect sweep for every demo route + link absence + real surfaces reachable, local-only positive control for the links |
| Not changed | Fakes stay registered; no backend wiring; no migration; no demo screen deleted |

**Wiring order when it is taken up:** waivers (3) → resolution + ethical walls
(5) → filing/compliance (4) → analytics (4), each behind its own schema slice;
research/drafting and portfolio/notifications need separate product decisions.

---

## 11. Migration 37 + the 3-arg send_message applied live (2026-12-07)

**Status: LANDED live and verified.** The owner supplied a working Supabase
access token on 2026-12-07. The Management API query endpoint
(`POST /v1/projects/eutmvevpskerzpqmwplv/database/query`) answered
`select 1`, then applied, in order:

| Step | File | Verified live |
|---|---|---|
| 1 | `supabase/migrations/37_message_attachments.sql` | `messages.attachment_file_id` column and `messages_attachment_file` index exist; the FK to `files` is `on delete set null` |
| 2 | `supabase/rpc/send_message.sql` | one `send_message(uuid, text, uuid)` overload (the 2-arg is gone); the attachment gate is in the body; `messages_insert_assigned` dropped; INSERT on `messages` revoked from `authenticated`; EXECUTE granted to `authenticated` only (`anon` denied) |

Not run: `37_message_attachments.down.sql` (backout stays the reverse order:
restore the previous `rpc/send_message.sql`, then the down migration), and no
device pass of the real wire yet. The policy battery's live half (09.15 /
09.16) was not re-run against the cloud project; the static `--check` gate ran
in CI, and the live probes above cover the same two properties.
