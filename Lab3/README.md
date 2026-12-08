# Lab 3 - Secure User, Group, and File Management in Active Directory

## Overview

This lab focused on configuring an Active Directory domain, managing users and security groups, enforcing account policies, and controlling access to files using NTFS permissions. I also tested how incorrect group memberships can affect access to confidential resources.

## Lab Environment

- Windows Server 2022
- Active Directory Domain Services (AD DS)
- Active Directory Users and Computers (ADUC)
- Group Policy Management
- Windows Admin Center (WAC)
- PowerShell and Windows Event Logs
- Lab domain: `testdon.test`

## Part A - User Creation

Installed Active Directory Domain Services and promoted the server to a domain controller. Created three test accounts and a disabled standard user template for future account creation.

![Domain configuration](Screenshots/01-DomainConfiguration.png)

![User verification](Screenshots/02-UserVerification.png)

## Part B - Group Management

Created global security groups and assigned users according to their roles.

| User | Security group |
|---|---|
| Alice_User | Standard_Users |
| Bob_Manager | Managers |
| Eve_Contractor | Contractors |

Verified group membership using PowerShell.

![Group membership verification](Screenshots/03-GroupMembershipVerification.png)

## Part C - Security Policies

Configured and verified the domain password and account lockout policies according to the lab requirements.

| Policy | Configured value |
|---|---|
| Minimum password length | 12 characters |
| Password complexity | Enabled |
| Password history | 24 passwords |
| Maximum password age | 90 days |
| Minimum password age | 1 day |
| Account lockout threshold | 5 failed attempts |
| Lockout duration | 30 minutes |
| Lockout counter reset | 30 minutes |
| Reversible password encryption | Disabled |

![Domain password policy](Screenshots/04-DomainPasswordPolicy.png)

## Parts D and E - Folder Structure and NTFS Permissions

Created three folders under `C:\Lab3Data` and configured group-based permissions. Converted inherited permissions to explicit permissions on the Confidential folder before configuring access.

| Folder | Authorized role | Assigned permissions |
|---|---|---|
| Confidential | Managers | Full control |
| Shared | Standard_Users | Read, write and execute |
| Contractors | Contractors | Read and execute |

Administrative and system permissions were also retained. Used Windows Admin Center and `icacls` to verify the access control entries remotely.

![NTFS permission verification](Screenshots/05-NTFSPermissionsVerification.png)

## Part F - Testing Permissions

Tested list, read, write and delete operations using the administrator account and each of the three test accounts. Compared the results against the intended group-based permissions.

### Standard user

![Standard user access test](Screenshots/06-StandardUserAccessTest.png)

### Manager

![Manager access test](Screenshots/07-ManagerAccessTest.png)

### Contractor

![Contractor access test](Screenshots/08-ContractorAccessTest.png)

## Part G - Auditing

Configured account management and object access auditing and reviewed Windows security events.

| Event ID | Description |
|---|---|
| 4624 | Successful logon |
| 4625 | Failed logon |
| 4663 | Object access attempt |
| 4728 | Member added to a global security group |
| 4729 | Member removed from a global security group |

![Failed logon audit](Screenshots/09-FailedLogonAudit.png)

![Object access audit](Screenshots/10-ObjectAccessAudit.png)

## Part H - Security Misconfiguration

To demonstrate the risks of incorrect group membership, I temporarily added Eve_Contractor to the Managers group. This granted access to the Confidential folder without changing its NTFS permissions.

![Incorrect group membership](Screenshots/11-GroupMembershipMisconfiguration.png)

![Elevated access test](Screenshots/12-ElevatedAccessTest.png)

I then removed Eve from the Managers group and tested access again. The previously granted privileges were no longer available in the subsequent test.

![Access revocation test](Screenshots/13-AccessRevocationTest.png)

## Reflection

Active Directory and NTFS permissions protect different layers of a system. Active Directory manages identity and group membership, while NTFS permissions determine what authenticated users can access or modify.

The misconfiguration test demonstrated how a single incorrect group assignment can grant unauthorized access to sensitive files. This highlights why least privilege, regular group membership reviews and security auditing are important.

## Skills Developed

- Active Directory deployment and administration
- User and security group management
- Identity and access management (IAM)
- Group Policy configuration
- Password and account lockout policies
- NTFS access control and inheritance
- Role-based access testing
- Windows security event auditing
- Privilege misconfiguration investigation and remediation
- Technical documentation

