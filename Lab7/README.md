# Lab 7 - Windows Server Secure User Administration

## Overview

Windows Administration (INFO33192) academic lab documenting windows server secure user administration in a controlled Windows Server environment.

## Lab Environment

Windows Server, PowerShell and Windows management consoles as applicable to the tasks below.

## Least Privilege GPO

Created a lab organizational unit and linked Lab7_LeastPrivilege. Verified the GPO and its link.

## User Rights Assignment

Created a dedicated test group to avoid blocking ordinary users or administrators unintentionally. Configured local logon denial for the test group, Remote Desktop restrictions for contractors and shutdown rights for administrators.

## Client Verification

Refreshed Group Policy on the client and verified application of the least privilege GPO. Created a test user and added it to the denied-local-logon group. The report documents a denied logon and a successful administrative logon.

## Auditing

Configured logon auditing and reviewed successful and failed logon events (4624 and 4625).

## Misconfiguration and Reflection

Simulated an overly broad deny-local-logon assignment by adding Everyone, then documented corrected GPO settings. This illustrates why least privilege and careful policy scope are important; the report does not establish a separate post-correction login test.

## Skills Developed

- Least privilege
- user rights
- RDP restrictions
- Group Policy verification
- logon auditing

## Selected Evidence

### 1. Least Privilege GPOLink

<img src="Screenshots/01-LeastPrivilegeGPOLink.png" alt="Least Privilege GPOLink" width="700">

### 2. Deny Local Logon Policy

<img src="Screenshots/02-DenyLocalLogonPolicy.png" alt="Deny Local Logon Policy" width="700">

### 3. RDPRestriction

<img src="Screenshots/03-RDPRestriction.png" alt="RDPRestriction" width="700">

### 4. Shutdown Rights

<img src="Screenshots/04-ShutdownRights.png" alt="Shutdown Rights" width="700">

### 5. Client Applied Policy

<img src="Screenshots/05-ClientAppliedPolicy.png" alt="Client Applied Policy" width="700">

### 6. Denied Logon Test

<img src="Screenshots/06-DeniedLogonTest.png" alt="Denied Logon Test" width="700">

### 7. Failed Logon Event4625

<img src="Screenshots/07-FailedLogonEvent4625.png" alt="Failed Logon Event4625" width="700">

### 8. Logon Audit Policy

<img src="Screenshots/08-LogonAuditPolicy.png" alt="Logon Audit Policy" width="700">

### 9. Everyone Misconfiguration

<img src="Screenshots/09-EveryoneMisconfiguration.png" alt="Everyone Misconfiguration" width="700">

### 10. Corrected GPO

<img src="Screenshots/10-CorrectedGPO.png" alt="Corrected GPO" width="700">

