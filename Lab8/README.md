# Lab 8 - Server Monitoring and Troubleshooting

## Overview

Windows Administration (INFO33192) academic lab documenting server monitoring and troubleshooting in a controlled Windows Server environment.

## Lab Environment

Windows Server, PowerShell and Windows management consoles as applicable to the tasks below.

## Performance Monitoring

Used Performance Monitor and Get-Counter to inspect processor, memory, disk and network activity. Reviewed processes by accumulated CPU time, ran a short CPU workload and exported performance counter results. The exported sample alone does not quantify the peak of the simulated spike.

## Network Troubleshooting

Reviewed IP configuration on the server and client, tested connectivity, simulated a DNS failure and verified DNS after restoring configuration. Reviewed event logs.

## Firewall Verification

Reviewed existing firewall rules, configured inbound and outbound rules, enabled auditing and packet logging, and reviewed firewall-related evidence.

## Active Directory Object Recovery

Checked that Active Directory recovery was enabled, created a test user, deleted it, located the deleted object and restored and verified the account.

## Reflection

Monitoring supports early detection of abnormal activity; troubleshooting helps identify and resolve faults; recovery minimizes disruption. The report notes a discrepancy between WAC and other Windows management tools.

## Skills Developed

- Performance monitoring
- DNS troubleshooting
- firewall auditing
- Active Directory recovery

## Selected Evidence

### 1. Performance Counters

<img src="Screenshots/01-PerformanceCounters.png" alt="Performance Counters" width="700">

### 2. CPUWorkload Simulation

<img src="Screenshots/02-CPUWorkloadSimulation.png" alt="CPUWorkload Simulation" width="700">

### 3. Performance Report

<img src="Screenshots/03-PerformanceReport.png" alt="Performance Report" width="700">

### 4. Connectivity Test

<img src="Screenshots/04-ConnectivityTest.png" alt="Connectivity Test" width="700">

### 5. DNSFailure Simulation

<img src="Screenshots/05-DNSFailureSimulation.png" alt="DNSFailure Simulation" width="700">

### 6. DNSRecovery Verification

<img src="Screenshots/06-DNSRecoveryVerification.png" alt="DNSRecovery Verification" width="700">

### 7. Firewall Rule Verification

<img src="Screenshots/07-FirewallRuleVerification.png" alt="Firewall Rule Verification" width="700">

### 8. Packet Logging

<img src="Screenshots/08-PacketLogging.png" alt="Packet Logging" width="700">

### 9. ADRecovery Enabled

<img src="Screenshots/09-ADRecoveryEnabled.png" alt="ADRecovery Enabled" width="700">

### 10. Deleted ADObject

<img src="Screenshots/10-DeletedADObject.png" alt="Deleted ADObject" width="700">

### 11. Restored ADUser

<img src="Screenshots/11-RestoredADUser.png" alt="Restored ADUser" width="700">

