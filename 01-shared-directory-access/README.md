# Lab 01: Shared Directory Access Incident

## Scenario

Acme Internal Systems operates an internal application server named `app01`. The application team uses a shared directory on the server for configuration and operational files. A team member reports that access which previously worked is no longer available.

Your task is to investigate the incident as a junior Linux systems administrator, restore the expected access, and document what you found.

## Environment

- Ubuntu 22.04 LTS (Jammy Jellyfish)
- Vagrant and VirtualBox
- One VM: `app01`
- One application team: `appdev`
- Application service identity: `appsvc`
- Affected team user: `jordan`
- Application resources under `/opt/internalapp`

## Learning Objectives

- Work with absolute and relative paths
- Inspect the current directory and navigate the filesystem
- Create and inspect files and directories
- Understand users, groups, supplementary group membership, and identity
- Troubleshoot ownership and directory permissions
- Distinguish read, write, and execute/traverse permission on directories
- Choose the smallest safe filesystem access fix
- Verify a change from the affected user's perspective

## Skills Practiced

`pwd`, `ls`, `cd`, `mkdir`, `touch`, `cat`, `id`, `groups`, `stat`, `find`, `chmod`, `chown`, and `chgrp`.

## Lab Architecture

```text
01-shared-directory-access/
├── Vagrantfile
├── README.md
├── mission/
│   └── MISSION.md
├── scripts/
│   ├── provision.sh
│   └── validate.sh
├── evidence/
└── instructor/
    ├── HINTS.md
    └── SOLUTION.md
```

The guest copies the validator to `/opt/lab/validate.sh` and creates `/opt/lab/evidence/` for the incident report.

## Start the Lab

From this directory:

```powershell
vagrant up
vagrant ssh
```

Read the student ticket in `mission/MISSION.md` before investigating the VM.

## Validate Your Work

Inside the VM, run:

```bash
sudo /opt/lab/validate.sh
```

The validator inspects the resulting system state and tests the affected user's access. It does not check command history.

## Evidence

After resolving the incident, create `/opt/lab/evidence/stage1_report.txt`. Include:

- affected user
- affected resource
- observed symptom
- investigation performed
- root cause
- fix applied
- verification performed

Do not copy the instructor files into the VM or use them as the incident report.

## Reset

To return to the original incident state:

```powershell
vagrant destroy -f
vagrant up
```

The provisioning process rebuilds the environment automatically.
