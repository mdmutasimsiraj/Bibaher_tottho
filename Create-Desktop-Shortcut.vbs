Option Explicit
' Creates a Desktop shortcut for Bibaher Tottho
Dim sh, fso, dir, desk, lnk, nm
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
nm = ChrW(2476)&ChrW(2495)&ChrW(2476)&ChrW(2494)&ChrW(2489)&ChrW(2503)&ChrW(2480)&ChrW(32)&ChrW(2468)&ChrW(2469)&ChrW(2509)&ChrW(2479)
desk = sh.SpecialFolders("Desktop")
Set lnk = sh.CreateShortcut(desk & "\" & nm & ".lnk")
lnk.TargetPath = "wscript.exe"
lnk.Arguments = """" & dir & "\Start-Bibaher-Tottho.vbs"""
lnk.WorkingDirectory = dir
lnk.IconLocation = dir & "\bibaher-logo2.ico"
lnk.Description = "Bibaher Tottho"
lnk.Save
MsgBox "Desktop shortcut created. Double-click it to open the app.", 64, "Bibaher Tottho"
