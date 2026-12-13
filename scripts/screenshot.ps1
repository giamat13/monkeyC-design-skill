# Saves a picture of the Connect IQ simulator window (Windows only).
# Usage: powershell -NoProfile -File screenshot.ps1 C:\full\path\out.png
param([Parameter(Mandatory=$true)]$out)
$ErrorActionPreference = 'Stop' 
Add-Type -AssemblyName System.Drawing
Add-Type 'using System;using System.Runtime.InteropServices;public class W{[StructLayout(LayoutKind.Sequential)]public struct R{public int L,T,Ri,B;}[DllImport("user32.dll")]public static extern bool GetWindowRect(IntPtr h,out R r);[DllImport("user32.dll")]public static extern bool PrintWindow(IntPtr h,IntPtr dc,uint f);[DllImport("user32.dll")]public static extern bool SetProcessDPIAware();}'
[W]::SetProcessDPIAware()|Out-Null
$p=Get-Process simulator -ErrorAction SilentlyContinue|?{$_.MainWindowHandle -ne 0}|select -first 1
if(-not $p){throw 'Simulator is not running'}
$r=New-Object W+R;[W]::GetWindowRect($p.MainWindowHandle,[ref]$r)|Out-Null
$b=New-Object Drawing.Bitmap ($r.Ri-$r.L),($r.B-$r.T)
$g=[Drawing.Graphics]::FromImage($b);$h=$g.GetHdc();[W]::PrintWindow($p.MainWindowHandle,$h,2)|Out-Null;$g.ReleaseHdc($h)
$b.Save($out)
