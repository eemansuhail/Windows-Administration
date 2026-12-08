# Lab 1 - Automated System Health Monitoring and Remediation

## Overview

This lab focused on developing a PowerShell script to
automate system health monitoring, remediation and
security event detection on Windows Server 2022.

The script monitors system resources, identifies
potential issues, performs remediation actions and
records activity through system logs.

## Lab Environment

- Windows Server 2022
- Windows PowerShell
- PowerShell ISE
- Windows Event Viewer
- CIM / WMI
- Just Enough Administration (JEA)

## Part 1 - System Health Monitoring

### CPU Monitoring

- Monitored processor usage using Get-Counter.
- Tracked consecutive high CPU readings.
- Identified processes consuming excessive CPU resources.
- Generated warnings when the configured threshold
  was exceeded.

### Memory Monitoring

- Retrieved memory information using Win32_OperatingSystem.
- Calculated memory utilization.
- Generated warnings when memory usage exceeded 85%.
- Recommended investigating high-memory processes.

### Disk Space Monitoring

- Retrieved disk information using Win32_LogicalDisk.
- Calculated available disk space on the C: drive.
- Generated warnings when free space fell below 15%.

## Part 2 - Automated Remediation

### CPU Remediation

The script was designed to identify and terminate
a high-CPU process after sustained high processor usage.

Try/catch error handling was implemented to record
successful and unsuccessful termination attempts.

### Disk Space Remediation

- Checked available disk space.
- Attempted to remove temporary files from C:\Temp.
- Calculated and logged the reported space recovered.

### Memory Remediation

Logged excessive memory usage and recommended further
investigation rather than automatically terminating
memory-intensive processes.

## Part 3 - Security Event Monitoring

The script was designed to monitor Windows Security
and System event logs using Get-WinEvent.

| Event ID | Description |
|---|---|
| 4625 | Failed logon attempt |
| 4740 | Account lockout |
| 7031 | Unexpected service termination |
| 7034 | Unexpected service termination |

### Detection Logic

- Generate an alert when three or more failed logon
  events are detected within a monitoring window.
- Identify account lockout events.
- Detect unexpected service terminations.
- Record alerts in daily logs and the Windows
  Application event log.

## Part 4 - Auditing and Logging

The script records system health information,
security alerts and remediation attempts.

Logs are stored under:

C:\Logs

Logging provides a record of system activity that
can support troubleshooting, auditing and incident
response.

## Part 5 - Least Privilege Execution

Just Enough Administration (JEA) was explored to
restrict administrative capabilities.

The configuration was tested by attempting commands
outside the permitted scope.

- Restricted available PowerShell commands.
- Restricted file deletion to an authorized directory.
- Tested unauthorized service management commands.
- Identified operations requiring elevated privileges.

## Troubleshooting

### Process Termination

Certain Windows processes could not be terminated
due to access restrictions.

Error handling was added to capture these failures
and record them in the daily log.

### Testing Thresholds

Monitoring thresholds and time intervals were
temporarily adjusted to trigger alerts during testing.

The submitted script was intended to follow the
original lab requirements.

Some screenshots therefore display warnings at
lower utilization levels than the original thresholds.

## Security Considerations

- Principle of least privilege
- Security event auditing
- Automated remediation risks
- Administrative access restrictions
- Incident detection
- System activity baselining

## Results

The lab demonstrated system resource monitoring,
threshold-based warnings, remediation attempts,
daily logging and JEA command restrictions.

Security event detection logic was also implemented.

## Reflection

Monitoring both system health and security events
helps distinguish ordinary system issues from
potential security incidents.

Logging automated remediation actions is important
because administrators and incident responders need
to understand what changes occurred, when they
occurred and why.

Using least privilege reduces the risks associated
with granting automated scripts unnecessary
administrative permissions.

## Skills Developed

- PowerShell scripting
- Windows Server administration
- System performance monitoring
- CIM and WMI queries
- Conditional statements and loops
- Automated remediation
- Exception handling
- Windows event log analysis
- Security monitoring
- Just Enough Administration
- Least privilege execution
- Auditing and technical documentation

