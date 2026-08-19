# Linux SysAdmin & Cloud Security Labs

Welcome to a collection of hands-on, scenario-based Linux administration labs built with **Vagrant**, **VirtualBox**, and **Bash**.

## Project Goal
The objective is to build practical troubleshooting and system administration skills for cloud security and DevSecOps work through investigation rather than command memorization.

## Architecture
Each lab is an independent, realistic environment containing:
- `Vagrantfile`: Infrastructure as Code to provision the VM.
- `provision.sh`: Script to configure the scenario and intentionally break/hide things.
- `validate.sh`: A bash script to automatically verify the solution.

## Labs

### Lab 01: Application Access Incident

Investigate an internal application's inability to load a required configuration resource on an Ubuntu 22.04 server.

See [01-application-access-incident](01-application-access-incident/README.md) to start.

