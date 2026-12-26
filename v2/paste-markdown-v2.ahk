#Requires AutoHotkey v2.0
#SingleInstance Force
PromptDir := A_ScriptDir "\prompts"

^!p::{
    target := WinExist("A")
    KeyWait "p"
    KeyWait "Ctrl"
    KeyWait "Alt"
    try {
        DirCreate PromptDir
        popup := Menu()
        count := 0
        Loop Files PromptDir "\*.md", "F" {
            count += 1
            caption := StrReplace(A_LoopFileName, "&", "&&")
            popup.Add(caption, PasteMarkdown.Bind(A_LoopFileFullPath, target))
        }
        if !count {
            MsgBox "請先放入 UTF-8 的 .md 檔案：" PromptDir
            return
        }
        popup.Show()
    } catch Error as err {
        MsgBox err.Message
    }
}

PasteMarkdown(path, target, *) {
    try {
        body := FileRead(path, "UTF-8")
        if body == "" {
            MsgBox "檔案內容為空：" path
            return
        }
        if !WinWaitActive("ahk_id " target, , 1) {
            MsgBox "原視窗已失去焦點，取消貼上。"
            return
        }
        A_Clipboard := ""
        A_Clipboard := body
        if !ClipWait(2) {
            MsgBox "無法寫入剪貼簿。"
            return
        }
        if WinActive("ahk_id " target)
            Send "^v"
    } catch Error as err {
        MsgBox err.Message
    }
}
