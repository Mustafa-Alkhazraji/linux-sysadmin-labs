# Instructor Solution

## Intended Root Cause

The affected user is `jordan`, who is a member of `appdev`. The shared application directory tree is designed so that `appdev` controls team access. The nested configuration directory was left with a different group owner during the incident setup. Its directory mode still grants group access, but that group is not the application team, so Jordan cannot traverse the directory or perform the expected operation.

This is a filesystem ownership and directory-permission problem, not a missing file or a service failure.

## Reasoning Path

1. Confirm the current user and reproduce the symptom as Jordan.
2. Confirm Jordan's supplementary groups and identify `appdev`.
3. Locate the application tree and inspect each parent directory.
4. Compare the ownership and mode of the failing directory with neighboring application directories.
5. Notice that the directory's group owner does not match the team group even though its group permission bits are intended to provide team access.
6. Restore the directory's group owner to `appdev` without changing unrelated paths or broadening permissions.
7. Test both the requested access and the service account's existing access.
8. Record the incident in `/opt/lab/evidence/stage1_report.txt` and run the validator.

## Expected End State

- `/opt/internalapp` is owned by `root:appdev` with mode `2770`.
- `/opt/internalapp/bin` is owned by `root:appdev` with mode `2770`.
- `/opt/internalapp/config` is owned by `root:appdev` with mode `2770`.
- `/opt/internalapp/logs` is owned by `root:appdev` with mode `2770`.
- Existing file ownership and modes remain unchanged.
- `jordan` remains a member of `appdev`.
- Jordan can read the application configuration and create a file in the shared configuration directory.
- `appsvc` can still access the application resources.

## Validation

Run:

```
bash
sudo /opt/lab/validate.sh

```

The validator checks users, group membership, directory and file ownership, exact expected modes, affected-user read/write behavior, and the presence of the learner's evidence report. A missing report is a warning; incorrect system state makes the lab fail.
