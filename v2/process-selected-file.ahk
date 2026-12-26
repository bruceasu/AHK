#Requires AutoHotkey v2.0
; AutoHotkey 1.x

^!m::
{
    selectedPath := GetSelectedFile()
    if (selectedPath = "") {
        MsgBox("没有检测到选中的文件")
        return
    }

    Run("`"c:\green\bin\mv.cmd`" `"" selectedPath "`"")
return
}

^!d::
{
    selectedPath := GetSelectedFile()
    if (selectedPath = "") {
        MsgBox("没有检测到选中的文件")
        return
    }

    Run("`"C:\green\shredx.exe`" `"" selectedPath "`"")
return
}


GetSelectedFile() {
    selectedPath := GetSelectedExplorerFile()
    if (selectedPath != "")
        return selectedPath

    selectedPath := GetSelectedDesktopFile()
    if (selectedPath != "")
        return selectedPath

    return ""
}


GetSelectedExplorerFile() {
    hwnd := WinGetID("A")
    shell := ComObject("Shell.Application")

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
    windowClass := WinGetClass("A")

    if (windowClass != "Progman" && windowClass != "WorkerW")
        return ""

    selected := ListViewGetContent("Selected Col1", "SysListView321", "A")

    if (selected = "")
        return ""

    desktop := A_Desktop
    selectedPath := desktop "\" selected

    if FileExist(selectedPath)
        return selectedPath

    commonDesktop := A_DesktopCommon
    selectedPath := commonDesktop "\" selected

    if FileExist(selectedPath)
        return selectedPath

    return ""
}
