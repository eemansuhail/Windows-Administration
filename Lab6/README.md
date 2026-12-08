# Lab 6 - Configuring and Managing Group Policy Objects (GPOs)

## Overview

Windows Administration (INFO33192) academic lab documenting configuring and managing group policy objects (gpos) in a controlled Windows Server environment.

## Lab Environment

Windows Server, PowerShell and Windows management consoles as applicable to the tasks below.

## GPO Creation and Linking

Created a dedicated organizational unit and linked Lab6_SecurityPolicy. Verified the GPO and inheritance using Group Policy Management and PowerShell.

## Password and Account Lockout Policies

Configured minimum password length, complexity, maximum age, lockout threshold, duration and reset interval. Reviewed password and lockout settings.

## System Hardening

Disabled the guest account, configured a 600-second inactivity limit and configured removable-device installation and storage restrictions.

## Auditing

Configured auditing for logon, user account management, security group management and file system activity. Reviewed policy evidence and generated a failed logon test.

## Verification and Reflection

Used Group Policy refresh, GPO checks, password and lockout queries and Event Viewer. Domain password policy queries verify domain settings, not necessarily enforcement of an OU-linked policy on a client. PowerShell was the most effective verification tool in the report; MMC was useful for configuration and WAC offered less access to GPO settings.

## Skills Developed

- Group Policy
- Windows hardening
- authentication policies
- auditing
- PowerShell

## Selected Evidence

### 1. GPOLink

<img src="Screenshots/01-GPOLink.png" alt="GPOLink" width="700">

### 2. Password Policy

<img src="Screenshots/02-PasswordPolicy.png" alt="Password Policy" width="700">

### 3. Lockout Policy

<img src="Screenshots/03-LockoutPolicy.png" alt="Lockout Policy" width="700">

### 4. Removable Storage Restrictions

<img src="Screenshots/04-RemovableStorageRestrictions.png" alt="Removable Storage Restrictions" width="700">

### 5. Device Installation Restrictions

<img src="Screenshots/05-DeviceInstallationRestrictions.png" alt="Device Installation Restrictions" width="700">

### 6. Guest Account Disabled

<img src="Screenshots/06-GuestAccountDisabled.png" alt="Guest Account Disabled" width="700">

### 7. Inactivity Limit

<img src="Screenshots/07-InactivityLimit.png" alt="Inactivity Limit" width="700">

### 8. Logon Auditing

<img src="Screenshots/08-LogonAuditing.png" alt="Logon Auditing" width="700">

### 9. Group Management Auditing

<img src="Screenshots/09-GroupManagementAuditing.png" alt="Group Management Auditing" width="700">

### 10. File System Auditing

<img src="Screenshots/10-FileSystemAuditing.png" alt="File System Auditing" width="700">

### 11. Failed Logon Event

<img src="Screenshots/11-FailedLogonEvent.png" alt="Failed Logon Event" width="700">

