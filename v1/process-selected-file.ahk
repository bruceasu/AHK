; AutoHotkey 1.x

^!m::
    file := GetSelectedFile()
    if (file = "") {
        MsgBox, 没有检测到选中的文件
        return
    }

    Run, "c:\green\bin\mv.cmd" "%file%"
return


^!d::
    file := GetSelectedFile()
    if (file = "") {
        MsgBox, 没有检测到选中的文件
        return
    }

    Run, "C:\green\shredx.exe" "%file%"
return


GetSelectedFile() {
    file := GetSelectedExplorerFile()
    if (file != "")
        return file

    file := GetSelectedDesktopFile()
    if (file != "")
        return file

    return ""
}


GetSelectedExplorerFile() {
    WinGet, hwnd, ID, A
    shell := ComObjCreate("Shell.Application")

    for window in shell.Windows {
        try {
            if (window.HWND = hwnd) {
                selection := window.Document.SelectedItems
                if (selection.Count > 0) {
                    return selection.Item(0).Path
                }
            }
        }
    }

    return ""
}


GetSelectedDesktopFile() {
    WinGetClass, class, A

    if (class != "Progman" && class != "WorkerW")
        return ""

    ControlGet, selected, List, Selected Col1, SysListView321, A

    if (selected = "")
        return ""

    desktop := A_Desktop
    file := desktop "\" selected

    if FileExist(file)
        return file

    commonDesktop := A_DesktopCommon
    file := commonDesktop "\" selected

    if FileExist(file)
        return file

    return ""
}