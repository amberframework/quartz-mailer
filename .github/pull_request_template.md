<!-- A person decides the merge. Keep every heading; write "None" under one that has nothing. The Contributor process check reads the Issue section. -->

## Issue
Closes #<!-- number -->. <!-- An issue you claimed with /claim. For an issue with several items, write "Part of #N" and name the items. For a typo or a broken link, replace this line with: No issue: <why, in a few words> -->

## What
<!-- One to three sentences naming what this changes. -->

## Why
<!-- The problem and its evidence (failing spec, measurement, report), readable without opening the issue. -->

## How to verify
**Before:** <!-- what happened on the parent commit -->
**After:** <!-- what happens now, and the command or spec that shows it -->

## Testing
<!-- Each new or changed spec and what it covers. Paste the command and its result line. -->

## Checklist
- [ ] I read the issue, its comments and linked pull requests again just before opening this
- [ ] The specs pass on this pull request
- [ ] Dependency changes are pinned to an exact version and the lock file carries the checksum
- [ ] No debug output, secrets or unrelated files
- [ ] Results that ran only on my machine are labeled unverified
