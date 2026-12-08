# Lab 2 - Remote Administration of Windows Server
# PowerShell command reference

<#

# Establishing Remote Connection

Enable-PSRemoting -Force
Get-Service WinRM
Test-WSMan <SERVER-IP>

Set-Item WSMan:\localhost\Client\TrustedHosts -Value "<SERVER-IP>"

Enter-PSSession -ComputerName <SERVER-IP>

# Local Users and Groups

New-LocalGroup -Name "Helpdesk"
Get-LocalGroup -Name "Helpdesk"

$password = Read-Host "Enter password" -AsSecureString

New-LocalUser -Name "mgmt_user" -Password $password

Add-LocalGroupMember -Group "Helpdesk" -Member "mgmt_user"

Get-LocalGroupMember -Group "Helpdesk"

# Service Management

Get-Service Spooler

Set-Service -Name Spooler -StartupType Manual

Stop-Service -Name Spooler

Get-CimInstance Win32_Service -Filter "Name='Spooler'" |
    Select-Object Name, State, StartMode

# Security Event Logs

Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4624} -MaxEvents 5

Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4625} -MaxEvents 5

Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4732}

Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4733}

# Firewall Management

New-NetFirewallRule `
    -DisplayName "Lab - RDP from Management Subnet" `
    -Direction Inbound `
    -Protocol TCP `
    -LocalPort 3389 `
    -RemoteAddress "<MANAGEMENT-SUBNET>" `
    -Action Allow

Disable-NetFirewallRule -DisplayName "Lab - RDP from Management Subnet"

Get-NetFirewallRule -DisplayName "Lab - RDP from Management Subnet"

# End Remote Session

Exit-PSSession

#>
