# PROC-TST-001 — Requirements Are Cited by Tests

**Tags:** Process, Testing, Traceability
**Status:** ✅ Done (2026-11-24)

## Requirement
Every id in the GEN register is cited by at least one test, and every GEN id a test cites exists in the register. A test enforces both directions. APP requirements name their tests in their own file once built.

Since 2026-12-01 (architecture audit) a test cites an id only by starting its name with it (several ids may lead), and the same holds for APP ids: an APP file marked `**Checked by tests:** yes` is cited by at least one test, every APP id a test cites is marked, a retired one is cited by none, and the index in Requirements.md gives each APP file the status mark the file gives. *Why:* twelve APP requirements with tests named them only in comments, and the index had drifted from a file (APP-ACC-001).

## Why
A requirement nobody tests drifts from the code without anyone noticing; pushy enforces the same rule.

## Acceptance Criteria
- [x] `test/requirements_test.dart` fails on an uncited or unknown GEN id
- [x] A built APP requirement lists its tests under Related Tests
- [x] A machine-checked APP requirement is cited by name, and the test fails otherwise (2026-12-01)

## Implementation
Built (2026-11-24). `test/requirements_test.dart` fails when a GEN file is cited by no test, when a test cites an id with no file, when a GEN file lacks its headings, or when the index misses an id. The APP requirements list their tests under "Checked by tests" (APP-QAL-001 and APP-QAL-002 first; many since).

## Related Tests
`test/requirements_test.dart`.

## Related Docs
- [GEN register](../../requirements/gen/README.md)
- [Testing.md](../../Testing.md)
