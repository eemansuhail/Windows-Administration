# Lab 4 - DHCP, DNS and Print Server Configuration

## Overview

Windows Administration (INFO33192) academic lab documenting dhcp, dns and print server configuration in a controlled Windows Server environment.

## Lab Environment

Windows Server, PowerShell and Windows management consoles as applicable to the tasks below.

## DHCP Installation and Security

Installed and authorized the DHCP role in Active Directory. Configured an IPv4 scope, router and DNS options, and enabled DHCP audit logging. The recorded scope is inactive; successful client leasing was not established by this evidence.

## DNS Configuration

Created a forward lookup zone with secure dynamic updates, a webserver host record, a CNAME alias, a reverse lookup zone and a PTR record. Verified records and zone security through PowerShell and reviewed DNS events.

## Print Server Deployment

Installed Print Services and the HP Universal Printing PCL 6 driver. Created a printer, removed unnecessary access such as Everyone, assigned printing permissions to standard users and managers, and configured Point and Print restrictions.

## Troubleshooting and Reflection

Windows Admin Center did not display the DHCP scope as expected. PowerShell and MMC provided alternative verification. The lab demonstrated the importance of DHCP authorization, secure DNS updates, printer permissions and driver installation restrictions, including risks associated with PrintNightmare.

## Skills Developed

- DHCP authorization
- DNS records
- secure dynamic updates
- print access control
- PowerShell verification

## Selected Evidence

### 1. DHCPAuthorization

<img src="Screenshots/01-DHCPAuthorization.png" alt="DHCPAuthorization" width="700">

### 2. DHCPScope Verification

<img src="Screenshots/02-DHCPScopeVerification.png" alt="DHCPScope Verification" width="700">

### 3. DHCPScope Options

<img src="Screenshots/03-DHCPScopeOptions.png" alt="DHCPScope Options" width="700">

### 4. Secure DNSUpdates

<img src="Screenshots/04-SecureDNSUpdates.png" alt="Secure DNSUpdates" width="700">

### 5. DNSHost Verification

<img src="Screenshots/05-DNSHostVerification.png" alt="DNSHost Verification" width="700">

### 6. CNAMEVerification

<img src="Screenshots/06-CNAMEVerification.png" alt="CNAMEVerification" width="700">

### 7. PTRVerification

<img src="Screenshots/07-PTRVerification.png" alt="PTRVerification" width="700">

### 8. Printer Driver Verification

<img src="Screenshots/08-PrinterDriverVerification.png" alt="Printer Driver Verification" width="700">

### 9. Printer Permissions

<img src="Screenshots/09-PrinterPermissions.png" alt="Printer Permissions" width="700">

### 10. Point And Print Restrictions

<img src="Screenshots/10-PointAndPrintRestrictions.png" alt="Point And Print Restrictions" width="700">

