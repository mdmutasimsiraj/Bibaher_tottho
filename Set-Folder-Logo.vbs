Option Explicit
' Puts the app logo on the folder that holds the Word / Excel / PDF files
Dim sh, fso, app, pick, f, ini, t
Set sh = CreateObject("Shell.Application")
Set fso = CreateObject("Scripting.FileSystemObject")
app = fso.GetParentFolderName(WScript.ScriptFullName)
If Not fso.FileExists(app & "\bibaher-folder.ico") Then
  MsgBox "bibaher-folder.ico not found. Please extract the whole ZIP first.", 48, "Bibaher Tottho"
  WScript.Quit 1
End If
Set pick = sh.BrowseForFolder(0, "Select the folder that has your register files", 1)
If pick Is Nothing Then WScript.Quit 0
Set f = fso.GetFolder(pick.Self.Path)
ini = f.Path & "\desktop.ini"
If fso.FileExists(ini) Then
  If MsgBox("This folder already has its own settings. Replace them?", 36, "Bibaher Tottho") <> 6 Then WScript.Quit 0
  fso.GetFile(ini).Attributes = 0
End If
fso.CopyFile app & "\bibaher-folder.ico", f.Path & "\bibaher-folder.ico", True
Set t = fso.CreateTextFile(ini, True)
t.WriteLine "[.ShellClassInfo]"
t.WriteLine "IconResource=bibaher-folder.ico,0"
t.Close
fso.GetFile(ini).Attributes = 6
f.Attributes = f.Attributes Or 1
MsgBox "Logo set on the folder. If it does not show yet, restart the computer.", 64, "Bibaher Tottho"
