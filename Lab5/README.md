# Lab 5 - Patch Deployment in Windows Server 2022 with WSUS

## Overview

Windows Administration (INFO33192) academic lab documenting patch deployment in windows server 2022 with wsus in a controlled Windows Server environment.

## Lab Environment

Windows Server, PowerShell and Windows management consoles as applicable to the tasks below.

## WSUS Installation

Installed Windows Server Update Services and management tools. Configured local update storage and completed initial configuration; synchronization activity was recorded.

## Group Policy for Patch Deployment

Created a test organizational unit and linked Lab5_WSUS_Policy. Configured the intranet Microsoft update service location and automatic updates.

## Client Configuration and Verification

Configured DNS on a separate client VM, joined it to the domain, moved it into the test OU and verified the applied GPO and update service configuration.

## PowerShell Update Checks

Initiated a client scan, settings refresh and reporting using update client commands. These commands demonstrate an attempt to check and report updates, not proof that a patch was installed.

## Results and Lessons

The report demonstrates centralized update configuration and client policy verification. End-to-end approval, installation and compliance reporting were not established in the supplied report.

## Skills Developed

- WSUS
- patch management
- Group Policy
- domain membership
- client verification

## Selected Evidence

### 1. WSUSRole Installation

<img src="Screenshots/01-WSUSRoleInstallation.png" alt="WSUSRole Installation" width="700">

### 2. WSUSPost Installation

<img src="Screenshots/02-WSUSPostInstallation.png" alt="WSUSPost Installation" width="700">

### 3. WSUSSynchronization

<img src="Screenshots/03-WSUSSynchronization.png" alt="WSUSSynchronization" width="700">

### 4. Intranet Update Policy

<img src="Screenshots/04-IntranetUpdatePolicy.png" alt="Intranet Update Policy" width="700">

### 5. Automatic Update Policy

<img src="Screenshots/05-AutomaticUpdatePolicy.png" alt="Automatic Update Policy" width="700">

### 6. Client Domain Verification

<img src="Screenshots/06-ClientDomainVerification.png" alt="Client Domain Verification" width="700">

### 7. Applied WSUSPolicy

<img src="Screenshots/07-AppliedWSUSPolicy.png" alt="Applied WSUSPolicy" width="700">

### 8. Client Update Configuration

<img src="Screenshots/08-ClientUpdateConfiguration.png" alt="Client Update Configuration" width="700">

### 9. Client Update Scan

<img src="Screenshots/09-ClientUpdateScan.png" alt="Client Update Scan" width="700">

