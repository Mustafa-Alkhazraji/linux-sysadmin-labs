# Acme Internal Systems: Application Access Incident

## Overview

This portfolio-grade lab simulates a small Linux incident on an internal application host. You will investigate a deployment-related failure, collect evidence, make a controlled repair, and verify the service behavior.

The application is intentionally lightweight. The challenge is Linux investigation and access reasoning, not application development.

## Scenario

Acme Internal Systems operates an internal application platform. Earlier today, Application Engineering completed a deployment. Shortly afterward, the team reported that the application could no longer load a required configuration resource. The server is online and the application files are present, but the application is not behaving normally.

You are the Junior Linux Systems Administrator assigned to investigate `app01`.

## Learning Objectives

- Navigate a Linux application directory structure.
- Identify the identity used by an application.
- Inspect file and directory ownership and permissions.
- Connect an application symptom to a specific resource.
- Form and test a root-cause hypothesis.
- Apply the smallest appropriate corrective change.
- Verify behavior and document an incident.

## Environment

- Ubuntu 22.04 LTS (Jammy Jellyfish)
- Vagrant
- VirtualBox
- One VM: `app01`
- 1 CPU and 1536 MB RAM

## Architecture

```text
Acme Internal Systems
          |
          v
        app01
          |
          +-- /opt/internalapp/
              +-- bin/
              |   +-- internalapp-check
              +-- config/
              |   +-- app.conf
              |   +-- runtime.conf
              +-- data/
                  +-- README
```

## Prerequisites

Install the following on the host machine:

- VirtualBox
- Vagrant
- Git

The lab has been designed for a Windows, macOS, or Linux host with hardware virtualization available to VirtualBox.

## Start the Lab

From this directory, run:

```bash
vagrant up
```

The initial provisioning may take several minutes while Ubuntu package metadata is prepared.

## Access the Server

```bash
vagrant ssh
```

The student-facing mission is in `mission/MISSION.md` on the host. The application can be tested from inside the VM with:

```bash
internalapp status
```

## Mission

Read [mission/MISSION.md](mission/MISSION.md) before investigating. It contains the incident ticket and success criteria without prescribing the implementation.

## Validation

After your repair, run the validator from inside the VM:

```bash
sudo bash /vagrant/validation/validate.sh
```

A successful run ends with `LAB STATUS: PASSED`.

## Evidence

Record your work in the structure provided by [evidence/incident-report-template.md](evidence/incident-report-template.md). Keep the completed report in `evidence/incident-report.md` on the host so it remains available after the VM is removed.

## Reset

To return to the original incident state:

```bash
vagrant destroy -f
vagrant up
```

Provisioning is deterministic and restores the same starting condition each time.
