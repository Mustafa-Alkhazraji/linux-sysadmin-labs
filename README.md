# Linux SysAdmin & Cloud Security Labs

Welcome to a collection of hands-on, scenario-based Linux administration labs built with **Vagrant**, **VirtualBox**, and **Bash**.

## Project Goal
The objective is to build practical troubleshooting and system administration skills for cloud security and DevSecOps work through investigation rather than command memorization.

## Architecture
Each lab is an independent, realistic environment containing:
- `Vagrantfile`: Infrastructure as Code to provision the VM.
- `provision.sh`: Script to configure the scenario and intentionally break/hide things.
- `validate.sh`: A bash script to automatically verify the solution.
- `evidence/`: The learner's incident evidence.

## Labs

### Lab 01: Shared Directory Access Incident

Investigate a team member's loss of access to a shared application resource on an Ubuntu 22.04 server.

See [01-shared-directory-access](01-shared-directory-access/README.md) to start.

