Function ChangeSettings {
    $winApi = add-type -name user32 -namespace tq84 -passThru -memberDefinition '
   [DllImport("user32.dll")] 
    public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, uint pvParam, uint fWinIni);'

    Set-ItemProperty 'hkcu:\Control Panel\Mouse' -name MouseSensitivity -value 10
    Set-ItemProperty -Path "HKCU:/Control Panel/Cursors" -Name "AppStarting" -Value "C:/Windows/cursors/aero_working.ani"
    Set-ItemProperty -Path "HKCU:/Control Panel/Cursors" -Name "Arrow" -Value "C:/Windows/cursors/aero_arrow.cur"

    $winApi::SystemParametersInfo(0x0071, 10, 10, 0) #speed
    $winApi::SystemParametersInfo(0x0021, 0, 0, 0) #mouse button swap
    $winApi::SystemParametersInfo(0x0057, 0, 0, 0) #cursors
    $winApi::SystemParametersInfo(0x005D, 0, 0, 0) #trails
    $winApi::SystemParametersInfo(0x0020, 550, 550, 0) #doubleclicktime
    $winApi::SystemParametersInfo(0x2029, 0, 32, 0) #cursor size

    

}

Add-Type @"
using System;
using System.Diagnostics;

public class KillPrograms {
public static void kill(){
      foreach (var process in Process.GetProcessesByName("Narrator")){ process.Kill(); }
      foreach (var process in Process.GetProcessesByName("Magnify")){ process.Kill(); }
}}
"@
[KillPrograms]::kill()
ChangeSettings -Verbose
RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters 1, True

#CURSOR ANIMATION
