#Requires AutoHotkey v2.0
#Include BTT.ahk

ReadImeTable(path) {
    data := StrSplit(FileRead(path, "UTF-8"), "`n", "`r")
    table := Map()
    reading := false
    for line in data {
        if line = "/* IME_TABLE" {
            reading := true
            continue
        }
        if line = "*/"
            break
        if !reading
            continue
        separator := InStr(line, "=")
        if separator
            table[SubStr(line, 1, separator - 1)] := StrSplit(Trim(SubStr(line, separator + 1)), " ")
    }
    return table
}

class DoublePinyin {
    mode := ""
    code := ""
    candidates := []
    returnToCantoneseCode := ""

    __New(table, icons, mode, x, y, opacity, numbered := false) {
        this.table := table
        this.icons := icons
        this.iconOpacity := opacity
        this.numbered := numbered
        this.iconWindow := Gui("+AlwaysOnTop -Caption +ToolWindow +E0x20 -DPIScale", "srf_icon")
        this.iconWindow.MarginX := 0
        this.iconWindow.MarginY := 0
        this.iconPicture := this.iconWindow.AddPicture("w16 h16")
        MonitorGetWorkArea(MonitorGetPrimary(), &left, &top, &right, &bottom)
        x := Max(left, Min(x, right - 16))
        y := Max(top, Min(y, bottom - 16))
        this.iconWindow.Show("Hide x" x " y" y)
        this.SetMode(mode)
    }

    RegisterKeys(selections, escapeClears := false, extraLetter := "") {
        HotIf((*) => this.mode = "sp")
        for letter in StrSplit("abcdefghijklmnopqrstuvwxyz")
            Hotkey("$" letter, ObjBindMethod(this, "EnterCode", letter))
        if extraLetter != ""
            Hotkey("$" extraLetter, ObjBindMethod(this, "EnterCode", ";"))

        HotIf((*) => this.candidates.Length > 0)
        for key, index in selections
            Hotkey("$" key, ObjBindMethod(this, "Select", index))

        HotIf((*) => this.code != "")
        Hotkey("Backspace", ObjBindMethod(this, "Backspace"))
        Hotkey("Enter", ObjBindMethod(this, "CommitLiteral", false))
        Hotkey("LShift", ObjBindMethod(this, "CommitLiteral", true))
        if escapeClears
            Hotkey("Escape", ObjBindMethod(this, "Clear"))

        if escapeClears {
            HotIf((*) => this.mode = "sp")
            Hotkey("Escape", (*) => this.SetMode(""))
        }
        HotIf()
    }

    SetMode(mode) {
        this.Clear()
        this.mode := mode
        this.UpdateIcon()
    }

    ToggleMode(mode, notify := false, *) {
        enabled := this.mode != mode
        this.SetMode(enabled ? mode : "")
        if notify {
            btt("Mode: " mode (enabled ? " Enable" : " Disable"),,, 13, {FontSize: 14})
            static clearNotice := () => btt(,,, 13)
            SetTimer(clearNotice, -1000)
        }
    }

    UpdateIcon() {
        if !this.icons.Has(this.mode) {
            this.HideIcon()
            return
        }
        iconFile := A_ScriptDir "....双拼输入法" this.icons[this.mode]
        if !FileExist(iconFile) {
            this.HideIcon()
            return
        }
        this.iconPicture.Value := iconFile
        this.iconWindow.Show("NA")
        WinSetTransparent(this.iconOpacity, this.iconWindow.Hwnd)
    }

    HideIcon() {
        this.iconWindow.Hide()
    }

    EnterCode(key, *) {
        if StrLen(this.code) = 4
            this.Select(1)
        this.code .= key
        if this.returnToCantoneseCode != "" && this.code = this.returnToCantoneseCode {
            this.ToggleMode("CantoneseMode", true)
            return
        }
        this.RefreshCandidates()
    }

    RefreshCandidates() {
        this.candidates := this.table.Get(this.code, [])
        if StrLen(this.code) = 4 {
            if this.candidates.Length = 1 {
                this.Select(1)
                return
            }
            if !this.candidates.Length {
                this.Clear()
                return
            }
        }

        text := this.code
        for index, candidate in this.candidates
            text .= this.numbered ? "`n" index ". " candidate : (index = 1 ? "`n" : " ") candidate
        if CaretGetPos(&x, &y) {
            x += 10
            y += 20
        } else {
            x := y := ""
        }
        if this.numbered
            btt(text, x, y, 16, {FontSize: 20, Font: "Microsoft YaHei"})
        else
            ToolTip(text, x = "" ? unset : x, y = "" ? unset : y, 16)
    }

    Select(index, *) {
        if index <= this.candidates.Length {
            candidate := this.candidates[index]
            this.Clear()
            SendText(candidate)
        }
    }

    Backspace(*) {
        this.code := SubStr(this.code, 1, -1)
        if this.code = ""
            this.Clear()
        else
            this.RefreshCandidates()
    }

    CommitLiteral(disableMode, *) {
        SendText(this.code)
        if disableMode
            this.SetMode("")
        else
            this.Clear()
    }

    Clear(*) {
        this.code := ""
        this.candidates := []
        if this.numbered
            btt(,,, 16)
        else
            ToolTip(,,, 16)
    }
}
