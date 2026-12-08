# Lab 2 - Remote Administration of Windows Server

## Overview

This lab focused on remotely administering Windows Server
2022 using three different management tools:

- PowerShell Remoting
- Microsoft Management Console (MMC)
- Windows Admin Center (WAC)

The objective was to perform administrative tasks remotely
and compare each tool based on usability, functionality
and security.

## Lab Environment

- Two Windows Server 2022 machines
- Management server
- Remote server
- PowerShell
- Windows Remote Management (WinRM)
- Microsoft Management Console
- Windows Admin Center

## Part A - PowerShell Remoting

### Connection Setup

- Enabled PowerShell Remoting on both servers.
- Verified that the WinRM service was running.
- Tested connectivity using Test-WSMan.
- Established a remote PowerShell session.

### Administrative Tasks

- Created a local Helpdesk group.
- Created a local user account.
- Added the user to the Helpdesk group.
- Stopped the Print Spooler service.
- Changed its startup type to Manual.
- Retrieved Windows security event logs.
- Created and disabled an inbound RDP firewall rule.

### Security Event Logs

| Event ID | Description |
|---|---|
| 4624 | Successful logon |
| 4625 | Failed logon |
| 4732 | Member added to a local security group |
| 4733 | Member removed from a local security group |

### Troubleshooting

The initial remote PowerShell connection failed due
to a TrustedHosts configuration issue.

I added the destination server to the TrustedHosts
list and successfully established a remote session.

## Part B - Microsoft Management Console (MMC)

I used MMC to remotely perform administrative tasks
through a graphical interface.

### Tasks Completed

- Established an authenticated connection.
- Configured remote MMC snap-ins.
- Created local users and groups.
- Managed the Print Spooler service.
- Filtered security events using Event Viewer.
- Configured an inbound RDP firewall rule.
- Disabled the firewall rule after testing.

### Troubleshooting

The firewall snap-in could not initially be configured
through the standard MMC process. I used Command Prompt
to work around the issue.

## Part C - Windows Admin Center (WAC)

I installed Windows Admin Center on the management
server and connected to the remote server.

### Tasks Completed

- Created local users and groups.
- Managed Windows services.
- Filtered security event logs.
- Created an inbound firewall rule.
- Used PowerShell to modify the firewall address scope.
- Disabled the firewall rule after testing.

### Troubleshooting

Windows Admin Center did not provide the required
option for configuring the IP address scope of the
firewall rule.

I used PowerShell to modify and verify the configuration.

## Part D - Security Considerations

| Tool | Strength | Limitation |
|---|---|---|
| PowerShell | Automation and scripting | Requires command-line knowledge |
| MMC | Familiar graphical administration | Security depends on the snap-in and configuration |
| WAC | Centralized HTTPS-based management | Some advanced settings require PowerShell |

Security concepts explored during this lab included:

- Remote authentication
- Encryption
- Role-based access control
- Least privilege
- Just Enough Administration (JEA)
- Administrative auditing
- Firewall restrictions
- Security event monitoring

## Reflection

I found Windows Admin Center to be the most suitable
option for daily administration in a security-conscious
environment because of its centralized interface,
HTTPS-based management and role-based access control.

PowerShell remains useful for automation and more
advanced configurations, especially when combined
with appropriate authentication, permissions and logging.

This lab helped me understand how different remote
administration tools can be used together to manage
Windows Server environments.

## Skills Developed

- Windows Server administration
- PowerShell Remoting
- WinRM configuration
- Local user and group management
- Windows service management
- Security event log analysis
- Firewall configuration
- Remote connection troubleshooting
- Access control and security auditing

## References

- Microsoft Learn - WinRM Security
- Microsoft Learn - JEA Security Considerations
- Microsoft Learn - Windows Admin Center
- Microsoft Learn - Remote Server Management
