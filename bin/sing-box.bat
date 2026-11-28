: Sing-box executable should be in the same directory with this script
cd /d "%~dp0"
: Same
set CONFPATH=<singbox_path.txt

start sing-box.exe run --disable-color -c "%CONFPATH%\config.json" -c "%CONFPATH%\outbound-direct.json" -c "%CONFPATH%\outbound-remote.json" -c "%CONFPATH%\tun-windows.json"