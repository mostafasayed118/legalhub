# ADR-0012 — Result types are per-domain designs; unification permanently dropped

- **Status:** Accepted
- **Date:** 2026-11-26
- **Supersedes:** none
- **Related:** audit finding "three parallel Result sealed types"; wave 4 Fix 2

## Context

The code-quality audit flagged three success/failure wrappers as duplication:
`Result<T>` in `lib/core/errors/result.dart`, `AuthOutcome<T>` in
`lib/core/auth/auth_outcome.dart`, and `OrgOutcome<T>` in
`lib/core/organizations/organization_models.dart`. Wave 4 (Phase 2, 2026-11-26)
was asked to unify them or stop with measured evidence.

The wrappers are not interchangeable:

| Type | Variants | Failure payload |
|---|---|---|
| `Result<T>` | `Success` / `Failure` | `AppError` (code, userMessage, kind, messageKey) |
| `AuthOutcome<T>` | `AuthSuccess` / `AuthFailed` | `AuthFailure {AuthFailureKind kind, String? message}` |
| `OrgOutcome<T>` | `OrgSuccess` / `OrgFailed` | `OrgFailure {OrgFailureKind kind, String? message}` |

Two further types are deliberately outside the question:
`MembershipHydrationResult` (`HydrationSucceeded` / `HydrationFailed` with
`MembershipHydrationFailureKind`) because hydration has its own success payload
and failure vocabulary; and `ViewState<T>` because it is presentation state
(loading / success / empty / error / offline / unauthorized), not a Result.

Call sites branch on the specific failure kinds — for example
`AuthFailureKind.membershipDenied`, `AuthFailureKind.sessionExpired`,
`OrgFailureKind.lastPartner`, `OrgFailureKind.duplicateMember`. Folding those
into `AppError` would erase the domain-specific branches or force every call
site to re-derive them from a generic code string. That is a semantic rewrite,
not a type-spelling change.

## Decision

### 1. The three types are intentional domain-specific designs

`Result<T>` is the general data/domain boundary whose failures are already
presentation-ready `AppError`s. `AuthOutcome<T>` and `OrgOutcome<T>` are
auth- and organization-domain contracts whose failure kinds are part of their
type safety. They stay as they are.

### 2. Unification was evaluated and permanently dropped

On 2026-11-26 the owner, Muse, ChatGPT and River GLM-5.3-Flash reviewed the
wave-4 STOP and agreed: unification is permanently dropped (Option B). The
rewrite spans about 66 files and 737 auth/org references, and passing gates
would not prove that each mapped failure means the same thing in the new
system. On an app already scored 7.9/10, the change offered no bug fix and no
performance win; the consistency benefit did not justify the semantic risk.

Wave 4 stopped at Fix 2 under the brief's explicit STOP condition: unification
is a semantic rewrite, not type spelling, and half-unification (for example
aliasing `AuthOutcome` to `Result` while `OrgOutcome` stays separate) is
forbidden.

### 3. Measured reference counts at the decision point

Measured on `685802f` across `lib/` and `test/` with substring matching (the
counts include type usages such as `Result<`; word-boundary matching gives
different numbers). Reproduce with:

```powershell
foreach($p in @('AuthOutcome|AuthSuccess|AuthFailed','OrgOutcome|OrgSuccess|OrgFailed','Result<|Success<|Failure<')){ $refs=(rg -n $p lib test | Measure-Object).Count; $files=(rg -l $p lib test | Measure-Object).Count; "$p => refs=$refs files=$files" }
```

| Type family | References | Files |
|---|---|---|
| `AuthOutcome` / `AuthSuccess` / `AuthFailed` | 227 | 24 |
| `OrgOutcome` / `OrgSuccess` / `OrgFailed` | 510 | 40 |
| `Result` / `Success` / `Failure` | 2,467 | 248 |

### 4. This is a closed decision, not an unresolved task

Future waves and reviewers must not re-litigate this finding. If the decision
ever changes, it requires a new owner decision and a dedicated wave; it must
not be re-opened as part of another fix wave.

## Consequences

- The three types remain as they are; no code change follows from this ADR.
- The audit finding is closed as **"evaluated and dropped by design"**, not as
  deferred work.
- The failure-kind branching that call sites rely on stays intact, and no
  mapping layer is introduced that could silently change error semantics.
- Gates are unaffected: this is a documentation-only decision.
