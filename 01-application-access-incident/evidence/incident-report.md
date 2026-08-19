# Incident Report: INC-0001

## Incident Summary

After an application deployment, the internal application on `app01` could no longer load a required configuration resource. The host was online and the application files were present, but the application status check failed.

The issue was resolved by restoring the intended access relationship for the specific configuration resource. No unrelated application components were changed, and permissions remained restrictive.

## Affected Host

- Host: `app01`
- Environment: Acme Internal Systems internal application platform
- Date/time investigated: 2026-08-19

## Observed Symptoms

The application status check was reproduced from inside the VM:

```text
$ internalapp status
ERROR: Unable to load application configuration.
```

The server was online, and the application directory and configuration files existed.

## Investigation

1. Confirmed the host identity and application resources were present.
2. Identified `appsvc` as the application service identity.
3. Followed the application checker to the configuration resource it reads: `/opt/internalapp/config/runtime.conf`.
4. Inspected the parent directories and the file's ownership and permission mode.
5. Tested access directly as `appsvc` to separate an application failure from an identity or filesystem access failure.
6. Compared the application's required access with the file's owner, group, and mode.
7. Formed the hypothesis that the configuration file's group association did not match the group used by the application identity.
8. Applied the smallest change to the affected file only.
9. Repeated the direct access test and application status check.

## Evidence Collected

The application identity exists and belongs to the `appsvc` group:

```text
$ id appsvc
uid=... (appsvc) gid=... (appsvc) groups=... (appsvc)
```

The application checker references `/opt/internalapp/config/runtime.conf`. The application directory and configuration directory permit the intended traversal, while the configuration file uses a restrictive owner/group read mode:

```text
$ ls -ld /opt/internalapp /opt/internalapp/config
 drwxr-x--- ... root appsvc /opt/internalapp
 drwxr-x--- ... root appsvc /opt/internalapp/config

$ ls -l /opt/internalapp/config
-rw-r----- ... root root  ... app.conf
-rw-r----- ... root root  ... runtime.conf
```

The direct access test failed before remediation because `appsvc` could not read the required resource:

```text
$ sudo -u appsvc -- test -r /opt/internalapp/config/runtime.conf
$ echo $?
1
```

The file was not world-writable and the parent directories were not the cause. The evidence showed that the file's group was `root`, while the application identity relied on the `appsvc` group for its intended read access.

## Root Cause

The required configuration file `/opt/internalapp/config/runtime.conf` had an incorrect group association. Its restrictive mode granted read access to its owner and group, but the group was `root` rather than the `appsvc` group used by the application identity.

As a result, the `appsvc` process could not read the configuration resource and the application status check failed.

## Remediation

Changed the group of the affected configuration file while preserving its root ownership and restrictive read-only group mode:

```text
$ sudo chown root:appsvc /opt/internalapp/config/runtime.conf
```

No recursive permission changes were made. Broad access such as `chmod -R 777` would have granted unnecessary write access to all local users and would not follow least privilege.

## Verification

Confirmed that the application identity could read the configuration resource after remediation:

```text
$ sudo -u appsvc -- test -r /opt/internalapp/config/runtime.conf
$ echo $?
0
```

Repeated the application status check successfully:

```text
$ internalapp status
Acme Internal Systems application status: healthy
Configuration resource: loaded
```

The lab validator completed successfully:

```text
$ sudo bash /vagrant/validation/validate.sh
...
LAB STATUS: PASSED
```

## Lessons Learned

- A host and application process can be running while a required resource remains inaccessible.
- Troubleshooting should identify the process identity and inspect the exact resource it needs.
- File owner, group, mode, and parent-directory traversal must be considered together.
- The safest repair is the smallest change that gives the intended identity only the required access.
- Deployment changes should verify configuration ownership and application-readiness behavior before being considered complete.
