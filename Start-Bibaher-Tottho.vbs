Option Explicit
' Bibaher Tottho - app window launcher (Chrome or Edge, no address bar)
Dim sh, fso, dir, url, exe, cands, i
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
url = "file:///" & Replace(Replace(Replace(Replace(dir, "%", "%25"), "#", "%23"), "\", "/"), " ", "%20") & "/index.html"
cands = Array( _
  sh.ExpandEnvironmentStrings("%ProgramFiles%\Google\Chrome\Application\chrome.exe"), _
  sh.ExpandEnvironmentStrings("%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"), _
  sh.ExpandEnvironmentStrings("%LocalAppData%\Google\Chrome\Application\chrome.exe"), _
  sh.ExpandEnvironmentStrings("%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"), _
  sh.ExpandEnvironmentStrings("%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"))
exe = ""
For i = 0 To UBound(cands)
  If exe = "" Then
    If fso.FileExists(cands(i)) Then
      exe = cands(i)
    End If
  End If
Next
If exe = "" Then
  MsgBox "Google Chrome or Microsoft Edge was not found. Please install Google Chrome.", 48, "Bibaher Tottho"
  WScript.Quit 1
End If
sh.Run """" & exe & """ --app=""" & url & """", 1, False
