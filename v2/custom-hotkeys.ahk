#Requires AutoHotkey v2.0

#h:: {
    previousClipboard := ClipboardAll()
    try {
        A_Clipboard := ""
        Send("^c")
        if !ClipWait(1)
            return
        selectedText := A_Clipboard
    } finally {
        A_Clipboard := previousClipboard
    }

    escapedText := StrReplace(selectedText, Chr(96), Chr(96) Chr(96))
    escapedText := StrReplace(escapedText, "`r`n", "``n")
    escapedText := StrReplace(escapedText, "`n", "``n")
    escapedText := StrReplace(escapedText, A_Tab, "``t")
    escapedText := StrReplace(escapedText, ";", "```;")
    SetTimer(PositionHotstringCaret, 10)
    try {
        entry := InputBox("Type an abbreviation between the colons.`nExample: :R:btw::by the way",
            "New Hotstring",, ":R:::" escapedText)
    } finally {
        SetTimer(PositionHotstringCaret, 0)
    }
    if entry.Result != "OK"
        return
    if !RegExMatch(entry.Value, "^:[^:]*:.+?::") {
        MsgBox("You didn't provide an abbreviation. The hotstring has not been added.")
        return
    }

    FileAppend("`n" entry.Value "`n", A_ScriptFullPath, "UTF-8")
    Reload()
    Sleep(200)
    if MsgBox("The new hotstring could not be loaded. Open this script for editing?",, "YesNo") = "Yes"
        Edit()
}

PositionHotstringCaret() {
    if !WinActive("New Hotstring ahk_pid " ProcessExist())
        return
    Send("{Home}{Right 3}")
    SetTimer(PositionHotstringCaret, 0)
}

:RO:amz::https://amazon.co.jp/
:RO:`;al::`;`;`;###autoload
