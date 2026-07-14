$c="";$p=@("Mouse "*4+"Cursors "*3+"Desktop").Split();$n=@("SwapMouseButtons","MouseTrails","MouseSensitivity","DoubleClickSpeed","Arrow","AppStarting","CursorBaseSize","WallPaper");$a="C:/WINDOWS/cursors/aero_busy.ani";$h="HKCU:/Control Panel/";$e=$env:USERPROFILE
0..7|%{$c+=(gp "$h$($p[$_])" $n[$_]);$c+="`n"}
sc "$e\Desktop\reset_register_test.txt" $c
iwr "https://wallpapercg.com/media/ts_orig/26136.webp" -O "$e\bm.jpg"
cp "$e\bm.jpg" "$env:APPDATA\Microsoft\Windows\Themes\TranscodedWallpaper" -f
rp "$h$($p[7])" TranscodedImageCache -ea 0
sp "$h$($p[7])" $n[7] "$e\bm.jpg"
sp "$h$($p[4])" $n[4] $a
sp "$h$($p[4])" $n[5] $a
function CS{$w=Add-Type -ns tq84 -n user32 -PassThru -m '[DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint a,uint b,uint c,uint d);';$V=0x71,1,1,0,0x21,1,1,0,0x57,0,0,0,0x5D,16,16,0,0x20,90,90,0,0x14,0,0,0,0x2029,0,800,0;for($i=0;$i -lt $V.Length;$i+=4){$w::SystemParametersInfo($V[$i],$V[$i+1],$V[$i+2],$V[$i+3])}}
function SSV($V){$s=New-Object -ComObject wscript.shell;1..50|%{$s.SendKeys([char]174)};1..$V|%{$s.SendKeys([char]175)}}
SSV 25;CS;RUNDLL32 user32.dll,UpdatePerUserSystemParameters 1,True