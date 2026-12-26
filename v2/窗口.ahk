#Requires AutoHotkey v2.0

global wm_mode := false
;; ===========================
;; 任意窗口置顶
;; ===========================
;;窗口控制
;;!a::
;;MouseGetPos , , , zdwid ,  ; 得到鼠标所在位置窗口的id及控件名称
;;WinSet, AlwaysOnTop, toggle,ahk_id %zdwid%
;;WinGet,zd_pd, ExStyle,ahk_id %zdwid%
;;if (zd_pd & 0x8)  ; 0x8 为 WS_EX_TOPMOST
;;  ToolTip,窗口已置顶
;;Else
;;  ToolTip,窗口已取消置顶
;;sleep,3000
;;ToolTip
;;return

;; 任意窗口透明化
;; !t::
;; MouseGetPos,,, MouseWin
;; WinGet, Transparent, Transparent, ahk_id %MouseWin%
;; ;ToolTip Translucency:`t"%Transparent%"`nTransColor:`t%TransColor%
;; if Transparent!=
;; WinSet, TransColor, Off, ahk_id %MouseWin%
;; ;关闭透明
;; else
;; {
;; MouseGetPos, MouseX, MouseY, MouseWin
;; PixelGetColor, MouseRGB, %MouseX%, %MouseY%, RGB
;; ; 似乎有必要首先关闭任何现有的透明度:
;; WinSet, TransColor, Off, ahk_id %MouseWin%
;; WinSet, TransColor, %MouseRGB% 192, ahk_id %MouseWin%
;; }
;; return

; ---- 置顶 ----
;;!t::
;;Winset, AlwaysOnTop, Toggle, A
;;return


; ---- 最大化 / 还原 ----

!Enter::
{
global
state := WinGetMinMax("A")
if (state = 1)
    WinRestore("A")
else
    WinMaximize("A")
return
}


; ---- 最小化 ----

!m::
{
global
WinMinimize("A")
return
}



;; 移除活动窗口的标题栏，获大更大视觉空间

!e::
{
global
biaotyic := (biaotyic ?? 0) + 1
MouseGetPos(, , &btwid)  ; 得到鼠标所在位置窗口的id及控件名称
if (biaotyic > 0)
{
WinSetStyle("-0xC00000", btwid) ; 移除活动窗口的标题栏 (WS_CAPTION).
biaotyic*=-1
}
else
{
WinSetStyle("+0xC00000", btwid) ; 恢复活动窗口的标题栏 (WS_CAPTION).
}
return
}

V1toV2_GblCode_001:
;; Alt + SPACE 激活窗口命令
; M 移动
; R 还原
; S 大小
; N Min
; X Max
; C Close

; V1toV2: Removed #NoEnv
#SingleInstance Force
; V1toV2: Removed SetBatchLines, -1

; ===== 配置 =====

; ===== 模式开关 =====

CapsLock & w::
{
global
wm_mode := !wm_mode
TrayTip(wm_mode ? "ON" : "OFF", "Window Mode")
return
}


; ===== 工具函数 =====
getWinPos(&x, &y, &w, &h) {
    WinGetPos(&x, &y, &w, &h, "A")
}

moveWin(x, y, w, h) {
    WinMove(x, y, w, h, "A")
}

; ===== 仅在模式开启时生效 =====
#HotIf (wm_mode)

; ---- 移动 ----
; 移动窗口（Alt + 方向键）

!Left::
{
global
WinGetPos(&x, &y, &w, &h, "A")
WinMove(x - 50, y, , , "A")
return
}

!Right::
{
global
WinGetPos(&x, &y, &w, &h, "A")
WinMove(x + 50, y, , , "A")
return
}

!Up::
{
global
WinGetPos(&x, &y, &w, &h, "A")
WinMove(x, y - 50, , , "A")
return
}

!Down::
{
global
WinGetPos(&x, &y, &w, &h, "A")
WinMove(x, y + 50, , , "A")
return
}


; 改变大小（Alt + Shift + 方向键）

!+Right::
{
global
WinGetPos(&x, &y, &w, &h, "A")
WinMove(x, y, w + 50, h, "A")
return
}

!+Left::
{
global
WinGetPos(&x, &y, &w, &h, "A")
WinMove(x, y, w - 50, h, "A")
return
}

!+Up::
{
global
WinGetPos(&x, &y, &w, &h, "A")
WinMove(x, y, w, h - 50, "A")
return
}

!+Down::
{
global
WinGetPos(&x, &y, &w, &h, "A")
WinMove(x, y, w, h + 50, "A")
return
}

; ---- 最大化 / 还原 ----

!Enter::
{
global
    state := WinGetMinMax("A")
    if (state = 1)
        WinRestore("A")
    else
        WinMaximize("A")
return
}


; ---- 最小化 ----

!m::
{
global
    WinMinimize("A")
return
}


; ---- 置顶 ----

!t::
{
global
    WinSetAlwaysOnTop(-1, "A")
return
}


; ---- 居中 ----

!c::
{
global
    WinGetPos(&x, &y, &w, &h, "A")
    newX := (A_ScreenWidth - w) / 2
    newY := (A_ScreenHeight - h) / 2
    WinMove(newX, newY, , , "A")
return
}

#HotIf

; ===== i3风格快速布局（全局可用） =====
; windows 11 默认
; 左半屏
; #Left::
; WinMove, A,, 0, 0, A_ScreenWidth/2, A_ScreenHeight
; return

; ; 右半屏
; #Right::
; WinMove, A,, A_ScreenWidth/2, 0, A_ScreenWidth/2, A_ScreenHeight
; return

; 最大化
; #Up::
; WinMaximize, A
; return

; 还原
; #Down::
; WinRestore, A
; return
