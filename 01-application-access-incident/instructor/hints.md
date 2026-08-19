# Progressive Hints

Use these only when the learner has reached the corresponding point in the investigation.

## Hint 1: Conceptual Direction

Start with the application symptom and work outward. A running Linux server does not guarantee that every process can read every resource it needs.

## Hint 2: Investigation Direction

Identify which account the application uses, then trace the exact resource it is trying to load. Inspect that resource and each directory leading to it.

## Hint 3: Useful Tools

Commands such as `id`, `ps`, `systemctl`, `journalctl`, `find`, `ls -l`, `namei -l`, `stat`, and `sudo -u` can help you compare application identity with filesystem access.

## Hint 4: Strong Direction

Compare the access requirements of `appsvc` with the owner, group, and mode of the configuration resource named by the application. Check whether the resource's parent directories permit traversal. The least-privilege repair should adjust the specific access relationship that is inconsistent with the intended application design.
