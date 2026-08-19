# Incident Ticket: Shared Application Access

**Ticket:** AIS-0147  
**Priority:** Normal  
**Assigned role:** Junior Linux Systems Administrator

## Company Context

Acme Internal Systems runs an internal application on `app01`. The application team, `appdev`, uses shared resources on the server while the service account `appsvc` runs application checks.

## Reported Incident

Jordan from the application team reports that access to part of the internal application resources stopped working after routine server maintenance. Jordan says the resource was available during the previous workday. Other application activity on the server appears normal.

## Expected Behavior

Members of the `appdev` team should be able to work with the shared application resources they are responsible for. The service account must continue to operate normally. Access outside the application area should not be changed.

## Your Mission

Investigate the issue on `app01`, identify the reason Jordan's expected access is failing, and restore access using the smallest safe change. Confirm that the service account and unrelated system access remain unaffected.

You may use normal administrative access on the lab VM. Do not rebuild the VM as a workaround and do not make broad permission changes elsewhere on the server.

## Success Criteria

- Jordan can perform the expected shared-directory operation again.
- Existing application resources remain available to `appsvc`.
- The final configuration follows the existing team ownership and permission model.
- Your findings and verification are recorded in `/opt/lab/evidence/stage1_report.txt`.
