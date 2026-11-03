# Test Plan

This checklist records tests that should be performed in the authorized Windows 11 lab VM. Mark items complete only after observing the result.

## Process collector

- [x] Script runs without an error message in PowerShell (October 29, 2026).
- [x] Script reports the process count (163 in the initial run).
- [x] Script reports a CSV output path.
- [ ] Verify the CSV exists and opens correctly.
- [ ] Verify header names and compare CSV row count to reported process count.
- [ ] Check a sample of process names, process IDs, parent IDs, and timestamps.
- [ ] Document how unavailable executable paths are handled.
- [ ] Test behavior when output cannot be written (controlled test).

## Planned collectors

- [ ] Network connections: verify local/remote addresses, ports, TCP state, owning PID.
- [ ] Scheduled tasks: verify task names, paths, state, and actions if accessible.
- [ ] Recently modified files: apply bounded directories/time windows and verify timestamps.
- [ ] Prefetch: report availability, handle disabled/missing folders and permission limits.
- [ ] Registry Run keys: collect relevant user/machine entries with source paths.

## Integration and security

- [ ] Run every collector and confirm predictable CSV names and schemas.
- [ ] Record collection timestamps and errors without silently omitting failed modules.
- [ ] Review collected fields for sensitive data and limit what reaches the AI component.
- [ ] Include clearly labeled evidence in AI findings and manually validate suspicious claims.
- [ ] Run an end-to-end demo on an authorized test system.
- [ ] Check GitHub Desktop for accidental CSV/log/secret staging before pushing.

## Test notes template

| Date | Windows build | PowerShell version | Module | Expected result | Actual result | Pass/Fail | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 2026-10-29 | To record | To record | Processes | Complete collection and CSV export | Console reports 163 processes and export path; CSV contents not yet checked | Partial | Initial test |
