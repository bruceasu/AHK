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
WinGet, state, MinMax, A
if (state = 1)
    WinRestore, A
else
    WinMaximize, A
return


; ---- 最小化 ----
!m::
WinMinimize, A
return



;; 移除活动窗口的标题栏，获大更大视觉空间
!e::
biaotyic+=1
MouseGetPos , , , btwid ,  ; 得到鼠标所在位置窗口的id及控件名称
if biaotyic>0
{
WinSet, Style, -0xC00000,ahk_id %btwid%; 移除活动窗口的标题栏 (WS_CAPTION).
biaotyic*=-1
}
else
{
WinSet, Style, +0xC00000,ahk_id %btwid%; 恢复活动窗口的标题栏 (WS_CAPTION).
}
return

;; Alt + SPACE 激活窗口命令
; M 移动
; R 还原
; S 大小
; N Min
; X Max
; C Close

#NoEnv
#SingleInstance Force
SetBatchLines, -1

; ===== 配置 =====
step := 50
resizeStep := 50

global wm_mode := false

; ===== 模式开关 =====
CapsLock & w::
wm_mode := !wm_mode
TrayTip, Window Mode, % wm_mode ? "ON" : "OFF", 1
return


; ===== 工具函数 =====
getWinPos(ByRef x, ByRef y, ByRef w, ByRef h) {
    WinGetPos, x, y, w, h, A
}

moveWin(x, y, w, h) {
    WinMove, A,, x, y, w, h
}

; ===== 仅在模式开启时生效 =====
#If (wm_mode)

; ---- 移动 ----
; 移动窗口（Alt + 方向键）
!Left::
WinGetPos, x, y, w, h, A
WinMove, A,, x - 50, y
return

!Right::
WinGetPos, x, y, w, h, A
WinMove, A,, x + 50, y
return

!Up::
WinGetPos, x, y, w, h, A
WinMove, A,, x, y - 50
return

!Down::
WinGetPos, x, y, w, h, A
WinMove, A,, x, y + 50
return


; 改变大小（Alt + Shift + 方向键）
!+Right::
WinGetPos, x, y, w, h, A
WinMove, A,, x, y, w + 50, h
return

!+Left::
WinGetPos, x, y, w, h, A
WinMove, A,, x, y, w - 50, h
return

!+Up::
WinGetPos, x, y, w, h, A
WinMove, A,, x, y, w, h - 50
return

!+Down::
WinGetPos, x, y, w, h, A
WinMove, A,, x, y, w, h + 50
return

; ---- 最大化 / 还原 ----
!Enter::
    WinGet, state, MinMax, A
    if (state = 1)
        WinRestore, A
    else
        WinMaximize, A
return


; ---- 最小化 ----
!m::
    WinMinimize, A
return


; ---- 置顶 ----
!t::
    Winset, AlwaysOnTop, Toggle, A
return


; ---- 居中 ----
!c::
    WinGetPos, x, y, w, h, A
    newX := (A_ScreenWidth - w) / 2
    newY := (A_ScreenHeight - h) / 2
    WinMove, A,, newX, newY
return

#If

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