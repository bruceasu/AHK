#Requires AutoHotkey v2.0
#Warn Unreachable, Off
CopyLine()
{
  Send("{HOME}{HOME}{Shift down}{End}{Shift up}^c{End}{Enter}^v")
  return 
}

KillLine() {
  Send("{Shift down}{End}{Shift up}{Ctrl down}{x}{Ctrl up}")
  return
}


ToggleCaps()
{
   	if GetKeyState("CapsLock", "T") = 1
	{
		SetCapsLockState("off")
		ToolTip("关闭大写", , , 13)
		SetTimer(RemoveToolTip,1000)
	}
	else if GetKeyState("CapsLock", "T") = 0
	{
		ToolTip("开启大写", , , 13)
		SetTimer(RemoveToolTip,1000)
		SetCapsLockState("on")
	}
    return 
}

ToggleCaps2()
{
    CapsLockState := GetKeyState("CapsLock", "T") ? "D" : "U"
    if (CapsLockState = "D")
    {
        SetCapsLockState("AlwaysOff")
        ToolTip("关闭大写", , , 13)
		SetTimer(RemoveToolTip,1000)
    } 
    else
    {
        SetCapsLockState("AlwaysOn")
        ToolTip("开启大写", , , 13)
        SetTimer(RemoveToolTip,1000)
    }
    KeyWait("\")
    return
}
;; =======================================
;; 移除活动窗口的标题栏，获大更大视觉空间
;; =======================================
global flag := True
ToggleTitleBar()
{
    global flag

	flag := !flag
	MouseGetPos(, , &btwid)  ; 得到鼠标所在位置窗口的id及控件名称
	if flag
	{
	WinSetStyle("-0xC00000", btwid) ; 移除活动窗口的标题栏 (WS_CAPTION).
	}
	else
	{
	WinSetStyle("+0xC00000", btwid) ; 恢复活动窗口的标题栏 (WS_CAPTION).
	}
	return
}


; ---------------------------------------------------------
; 显示/隐藏系统隐藏文件
; ---------------------------------------------------------
global hiddenFilesSetting := 1
ShowHide() {
    global hiddenFilesSetting
    if (hiddenFilesSetting = 1)
        hiddenFilesSetting := 2
    Else
        hiddenFilesSetting := 1
    RegWrite(hiddenFilesSetting, "REG_DWORD", "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced", "Hidden")
    Send("{Browser_Refresh}")
    Return 
}

; ---------------------------------------------------------
; 关闭显示器
; ---------------------------------------------------------
closeMonitor() {
    Sleep(1000) ; 让用户有机会释放按键 (以防释放它们时再次唤醒显视器).
    ErrorLevel := SendMessage(0x112, 0xF170, 2, , "Program Manager") ; 关闭显示器 0x112 为 WM_SYSCOMMAND, 0xF170 为 SC_MONITORPOWER. 可使用 -1 代替 2 打开显示器，1 代替 2 激活活显示器的节能模式
}

; ---------------------------------------------------------
; 当前窗口置顶
; ---------------------------------------------------------
toggleCurrentWindowOnTop() {
    WinSetAlwaysOnTop(-1, "A") ; A在AutoHotkey里表示当前活动窗口的标题
    ExStyle := WinGetExStyle("A")
    if (ExStyle & 0x8) ; 0x8 为 WS_EX_TOPMOST.在WinGet的帮助中
        ToolTip("置顶")
    else
        ToolTip("取消置顶")
    Sleep(1000)
    ToolTip()
}

; ---------------------------------------------------------
; 按 F1 键最大化或还原窗口
; ---------------------------------------------------------
Maximize() {
    ; 获取当前窗口的状态（最大化，最小化，正常）
    windowState := WinGetMinMax("A")
    if (windowState = 1)  ; 如果窗口最小化，则还原
    {
        WinRestore("A")
    }
    else if (windowState = 0)  ; 如果窗口未最大化，最大化
    {
        WinMaximize("A")
    }
    return 
}


; ---------------------------------------------------------
; 调节亮度
; 一般仅笔记本电脑有效
; ---------------------------------------------------------
AdjustScreenBrightness(step) {
    service := "winmgmts:{impersonationLevel=impersonate}!\\.\root\WMI"
    monitors := ComObjGet(service).ExecQuery("SELECT * FROM WmiMonitorBrightness WHERE Active=TRUE")
    monMethods := ComObjGet(service).ExecQuery("SELECT * FROM wmiMonitorBrightNessMethods WHERE Active=TRUE")
    minBrightness := 0

    for i in monitors {
        curt := i.CurrentBrightness
        break
    }
    if !IsSet(curt)
        return
    toSet := curt + step
    If (toSet > 100) {
        Return
    }
    If (toSet < minBrightness) {
        toSet := minBrightness
    }

    for i in monMethods {
        i.WmiSetBrightness(1, toSet)
        break
    }
}
; ---------------------------------------------------------


;###############  V1toV2 FUNCS  ###############
RemoveToolTip() {
global
ToolTip(, , , 13)
SetTimer(RemoveToolTip,0)
Return
}
