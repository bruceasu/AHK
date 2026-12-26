;#Requires AutoHotkey v1.1.33+
#SingleInstance Force
SendMode Input

return

^!p::
;PromptDir := A_ScriptDir "\prompts"
PromptDir := "D:\prompts"
WinGet, TargetID, ID, A
KeyWait, p
KeyWait, Ctrl
KeyWait, Alt
if !InStr(FileExist(PromptDir), "D")
    FileCreateDir, %PromptDir%
if !InStr(FileExist(PromptDir), "D") {
    MsgBox, 48, Markdown, % "無法建立資料夾：" PromptDir
    return
}
if IsObject(Paths)
    Menu, MarkdownFiles, DeleteAll
Paths := []
Loop, Files, % PromptDir "\*.md", F
{
    Paths.Push(A_LoopFileFullPath)
    Caption := StrReplace(A_LoopFileName, "&", "&&")
    Menu, MarkdownFiles, Add, %Caption%, PasteMarkdown
}
if !Paths.Length() {
    Paths := ""
    MsgBox, 64, Markdown, % "請先放入 UTF-8 的 .md 檔案：" PromptDir
    return
}
Menu, MarkdownFiles, Show
return

PasteMarkdown:
Path := Paths[A_ThisMenuItemPos]
FileRead, Body, *P65001 %Path%
if (ErrorLevel || Body == "") {
    MsgBox, 48, Markdown, % "檔案無法讀取或內容為空：" Path
    return
}
WinWaitActive, ahk_id %TargetID%,, 1
if ErrorLevel {
    MsgBox, 48, Markdown, 原視窗已失去焦點，取消貼上。
    return
}
Clipboard := ""
Clipboard := Body
ClipWait, 2
if ErrorLevel {
    MsgBox, 48, Markdown, 無法寫入剪貼簿。
    return
}
if WinActive("ahk_id " TargetID)
    SendInput, ^v
return
