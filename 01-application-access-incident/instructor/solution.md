# Instructor Solution

## 1. Symptom

From inside the VM, the learner runs:

```bash
internalapp status
```

The command returns:

```text
ERROR: Unable to load application configuration.
```

The server is online, the application files exist, and the failure is limited to configuration loading.

## 2. What to Notice

The launcher invokes the application checker as `appsvc`. The checker reads `/opt/internalapp/config/runtime.conf`. The learner should inspect the identity, the resource, and the directory path rather than changing permissions broadly.

Useful evidence includes:

```bash
id appsvc
ls -ld /opt/internalapp /opt/internalapp/config
ls -l /opt/internalapp/config
namei -l /opt/internalapp/config/runtime.conf
stat /opt/internalapp/config/runtime.conf
sudo -u appsvc -- test -r /opt/internalapp/config/runtime.conf
```

The directories allow the intended group to traverse them, and the file has a restrictive mode that grants read access to its group. The file's group, however, does not match the application group used by `appsvc`.

## 3. Evidence to Root Cause

The application runs under `appsvc`, and `appsvc` is a member of the `appsvc` group. `runtime.conf` is readable only by its owner and group. Its owner is `root`, but its group is `root`, so the application identity does not receive the group-read permission. The parent directories are not the blocker; the exact file access is.

This is one primary cause: the required configuration resource has an incorrect group association for the application identity.

## 4. Why It Fails

Linux checks the requesting process's identity against the file owner, group, and mode bits. Because `appsvc` is neither the file owner nor a member of the file's group, the file's group-read bit cannot help it. The checker therefore cannot read the required resource and exits with a failure.

## 5. Safe Corrective Action

Restore the intended group association on the specific resource while preserving the existing restrictive mode:

```bash
sudo chown root:appsvc /opt/internalapp/config/runtime.conf
```

The exact safe command may vary if the learner uses another equivalent least-privilege method, but the result should give `appsvc` the intended read access without granting access to everyone.

Do not use `chmod -R 777`. That would grant write access to every local user across the tree, exceed the application's requirement, and make future tampering easier. It also changes unrelated resources and hides the actual diagnosis.

## 6. Verification

First test the access relationship directly:

```bash
sudo -u appsvc -- test -r /opt/internalapp/config/runtime.conf
```

Then run the application check:

```bash
internalapp status
```

Expected output includes:

```text
Acme Internal Systems application status: healthy
Configuration resource: loaded
```

Finally run the lab validator:

```bash
sudo bash /vagrant/validation/validate.sh
```

It should finish with:

```text
LAB STATUS: PASSED
```

The validator confirms resource presence, the application identity, access, successful application behavior, and that the configuration was not made excessively permissive.

## 7. Reasoning Summary

The disciplined path is to reproduce the symptom, identify the process identity, follow the referenced resource, inspect directory traversal and file permissions, test the hypothesis as the application identity, and change only the mismatched access relationship. The repair restores the intended design instead of masking the problem with broad permissions.
