# This folder contains 5 files : 
## README.MD
This is this file which describe other files.

## script_powershell.ps1
A powershell script that modify many things in your windows :
- Swap the mouse buttons (left and right click)
- Add mouse trails
- Change double click speed value (more difficult to double click)
- Change mouse icon cursor to a constant blue loading circle
- Change the wallpaper
- Change the size of the mouse icon cursor 

## code.py
The python code to put in HackyPi which download ```script_powershell.ps1``` from a google drive and execute it.
In addition to the script_powershell.ps1 changes, It start the narrator, the high contrast and zoom windows functionalities.
It display " . . . " when executing the script and display "DONE" when the execution is finished.  

## reset_all.ps1
Reset all parameters modified in ```script_powershell.ps1``` to default value (not the ones before execution but some default value pre-defined)

## refresh.bat
Call ```reset_all.ps1``` with ```-ExecutionPolicy Bypass``` 
