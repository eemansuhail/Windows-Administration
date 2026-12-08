# Name = Eeman Suhail
# Date = 25th September, 2026

$cpuStore = 0
$initCheck = Get-Date


while ($true)
{
    
    $thirty = 3
    $sixty = 6


    # Daily Log 

    $logFolder = "C:\Logs"

    if (-not (Test-Path $logFolder))
    {

        New-Item -Path $logFolder -ItemType Directory

    }

    $currentDate = Get-Date -Format "yyyy-MM-dd"

    dailyLog="logFolder\Lab1_$currentDate.log"

    if (-not (Test-Path $dailyLog))
    {

        New-Item -Path $dailyLog -ItemType File

    }

    


    for ($i = 0; $i -lt $sixty; $i++)
    {

        # CPU CHECK 

        
        $cpu = (Get-Counter '\Processor(_Total)\% Processor Time').CounterSamples.CookedValue

        Write-Host ("CPU Usage: {0:F2}%" -f $cpu)

        if ($cpu -gt 80)
        {
             $cpuStore++
        }

        else
        {
             $cpuStore = 0
        }


        if ($cpuStore -eq $thirty) # CPU logging and action
        {
            Write-Host ""
            Write-Host "Warning: CPU above 80% for 30 seconds"

            Add-Content -Path $dailyLog `
            -Value "$(Get-Date): Detected Issue: CPU remained above 80% for 30 seconds. 
                Action Taken: Investigating high CPU processes."
        
            Write-Host ""
            Write-Host "Investigating high CPU usage:"

            $topProcesses = Get-CimInstance Win32_PerfFormattedData_PerfProc_Process |
            Where-Object { $_.Name -ne "_Total" -and $_.Name -ne "Idle" } |
            Sort-Object PercentProcessorTime -Descending |
            Select-Object -First 1 Name, IDProcess, PercentProcessorTime

            $topProcesses | Format-Table -AutoSize

            Write-EventLog `
                -LogName "Application" `
                -Source "Lab1-Monitoring" `
                -EventId 1001 `
                -EntryType Warning `
                -Message "$(Get-Date): Detected Issue: CPU remained above 80% for 30 seconds.
                 Action Taken: Investigating high CPU processes."

        }

        elseif($cpuStore -eq $sixty) # process termination
        {

            try
            {
                Write-Host ""
                Write-Host "Warning: CPU above 80% for 1 minute"

                Add-Content -Path $dailyLog `
                    -Value "$(Get-Date): Detected Issue: CPU remained above 80% for 1 minute. 
                    Action Taken: Identifying process for termination."

                $processStop = Get-CimInstance Win32_PerfFormattedData_PerfProc_Process |
                Where-Object { $_.Name -ne "_Total" -and $_.Name -ne "Idle" } |
                Select-Object -First 1

                Write-Host "Highest CPU Process:"
                Write-Host "Name: (processStop.Name)"
                Write-Host "PID: (processStop.IDProcess)"
                Write-Host "CPU: (processStop.PercentProcessorTime)%"

                Stop-Process -Id $processStop.IDProcess -ErrorAction Stop

                Add-Content -Path $dailyLog  `
                    -Value "$(Get-Date): (processStop.Name) process terminated."

                Write-EventLog `
                    -LogName "Application" `
                    -Source "Lab1-Monitoring" `
                    -EventId 1002 `
                    -EntryType Warning `
                    -Message "$(Get-Date): Detected Issue: High CPU process detected. Action Taken: (processStop.Name) PID (processStop.IDProcess) was terminated."

            }
            catch
            {

                Write-Host "Could not terminate (processStop.Name)."

                Add-Content -Path $dailyLog `
                    -Value "$(Get-Date): Detected Issue: High CPU process. Action Taken: 
                     Termination failed for (processStop.Name). Error: (_.Exception.Message)"

                 Write-EventLog `
                    -LogName "Application" `
                    -Source "Lab1-Monitoring" `
                    -EventId 1003 `
                    -EntryType Error `
                    -Message "$(Get-Date): Detected Issue: High CPU process detected. Action Taken: Failed to terminate (processStop.Name). Error: (_.Exception.Message)"


            }
            

                
        }

        else
        {
            
            Write-Host "CPU values valid"
            Write-Host ""

            Add-Content -Path $dailyLog  `
                -Value "$(Get-Date): CPU values valid"

            
        }


        # MEMORY CHECK 

        if ($i -eq 1)
        {

            $memory = Get-CimInstance Win32_OperatingSystem

            memoryUsage=((memory.TotalVisibleMemorySize - $memory.FreePhysicalMemory) /
                            $memory.TotalVisibleMemorySize) * 100

            Write-Host ("Memory Usage: {0:F2}%" -f $memoryUsage)

            if ($memoryUsage -gt 25)
            {
                Write-Host ""
                Write-Host "Warning: Memory Usage Above 85%!"

                Add-Content -Path $dailyLog  `
                    -Value "$(Get-Date): Memory usage over 85%! Memory is $memoryUsage. Investigate high memory processes."

                Write-EventLog `
                     -LogName "Application" `
                     -Source "Lab1-Monitoring" `
                     -EventId 1004 `
                     -EntryType Warning `
                     -Message "$(Get-Date): Detected Issue: Memory usage above 85%. Current memory usage: 
                      ([Math]::Round(memoryUsage,2))%. Action Taken: Recommended investigation of high memory processes."

                Write-Host "Logged Successfully. Investigate high memory processes."
                Write-Host ""
            }
            else
            {
                Write-Host "Memory values valid"
                Write-Host ""

                
            }


        }

        

        # DISK SPACE CHECK

        if ($i -eq 1)
        {

            $diskspace = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

            disk=(diskspace.FreeSpace / $diskspace.Size) * 100

            Write-Host ("Disk Free Space: {0:F2}%" -f $disk)

            if ($disk -lt 80)
            {
                Write-Host ""
                Write-Host "Warning: Disk Free Space Under 15%!"

                Add-Content -Path $dailyLog  `
                    -Value "$(Get-Date): Disk Space Under 15%!"

                # remediation
                $first = (Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'").FreeSpace
                Remove-Item -Path "C:\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
                $after = (Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'").FreeSpace

                mbFreed=[Math]::Round((after - $first) / 1MB, 2)

                
                Add-Content -Path $dailyLog  `
                    -Value "$(Get-Date): Deleted files in C:\Temp. Space freed: $mbFreed MB"

                Write-EventLog `
                    -LogName "Application" `
                    -Source "Lab1-Monitoring" `
                    -EventId 1006 `
                    -EntryType Information `
                    -Message "$(Get-Date): Detected Issue: Low disk space. Action Taken: 
                    Deleted files from C:\Temp. Space freed: $mbFreed MB."
                
                Write-Host "$mbFreed mb freed."
                Write-Host "Logged Successfully."
                Write-Host ""
            }

            else
            {
                Write-Host "Disk space valid"
                Write-Host ""

                Add-Content -Path $dailyLog  `
                    -Value "$(Get-Date): Disk space valid"
            }


        }

        # Security Event Monitering

        $securityTimeInit = Get-Date
                                      
        # failed log in attempts
        $failedLogins = Get-WinEvent -FilterHashtable @{

            LogName   = "Security"
            Id        = 4625
            StartTime = $initCheck
            EndTime = $securityTimeInit

        } -ErrorAction SilentlyContinue

        if ($failedLogins.Count -ge 3)
{
            $username = $failedLogins[0].Properties[5].Value

            $message = "[SECURITY ALERT] Multiple failed login attempts detected for user: $username,
                identified by Eeman Suhail 991777283 on $(Get-Date)"

            Write-Host $message 

            Add-Content -Path $dailyLog `
                -Value $message

            Write-EventLog -LogName Application `
                -Source "Lab1-Monitoring" `
                -EventId 2002 `
                -EntryType Warning `
                -Message $message

        }
        
        # account lockout

        $accountLockout = Get-WinEvent -FilterHashtable @{
        
            LogName = "Security"
            ID = 4740
            StartTime = $initCheck
            EndTime = $securityTimeInit

        } -ErrorAction SilentlyContinue

        if ($accountLockout)
        {

            $username = $accountLockout[0].Properties[0].Value

            $message = "[SECURITY ALERT] Account lockout detected for user: $username,
                identified by Eeman Suhail 991777283 on $(Get-Date)"

            Write-Host $message

            Add-Content -Path $dailyLog `
                -Value $message
                              
            Write-EventLog -LogName Application `
                -Source "Lab1-Monitoring" `
                -EventId 2003 `
                -EntryType Warning `
                -Message $message
                                        
        }

        # unexpected service stop

        $serviceStop = Get-WinEvent -FilterHashtable @{

            LogName   = "System"
            Id        = 7031, 7034
            StartTime = $initCheck
            EndTime = $securityTimeInit

        } -ErrorAction SilentlyContinue


        if ($serviceStop)
        {
            $serviceName = $serviceStop[0].Properties[0].Value

            $message = "[SECURITY ALERT] Service stop detected: $serviceName,
                identified by Eeman Suhail 991777283 on $(Get-Date)"

            Write-Host $message

            Add-Content -Path $dailyLog `
                -Value "[SECURITY ALERT] Unexpected service stop detected: $serviceName, identified by Eeman Suhail 991777283 on $(Get-Date)"

            Write-EventLog -LogName Application `
                -Source "Lab1-Monitoring" `
                -EventId 2004 `
                -EntryType Warning `
                -Message $message
        }

        $initCheck = $securityTimeInit

        Start-Sleep -Seconds 1

    }


}



