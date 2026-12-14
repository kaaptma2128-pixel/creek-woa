[Console]::OutputEncoding=[Text.Encoding]::UTF8
$logLen = (Get-Item C:\CreekGpuW.log).Length
$p = Start-Process C:\creek\stage\CreekGpuW\d3dtest.exe -NoNewWindow -PassThru -RedirectStandardOutput C:\creek\d3d.out -RedirectStandardError C:\creek\d3d.err
$null = $p.Handle
if (-not $p.WaitForExit(60000)) { "TIMEOUT (pid $($p.Id))" } else { "exit code $($p.ExitCode)" }
Get-Content C:\creek\d3d.out, C:\creek\d3d.err
"---- KMD log since start"
$fs = [IO.File]::Open('C:\CreekGpuW.log','Open','Read','ReadWrite'); $fs.Seek($logLen,0) | Out-Null
(New-Object IO.StreamReader($fs)).ReadToEnd(); $fs.Close()
