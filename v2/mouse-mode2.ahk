#Requires AutoHotkey v2.0
#Warn Unreachable, Off
global MouseMode := False
;=========================================================
; 键切换键盘鼠标模式
; --------------------------------------------------------
; 键盘鼠标模式开启有如下快捷键：
; =========================================================
; w: 向上移动光标
; a: 向左移动光标
; s: 向下移动光标
; d: 向右移动光标
; f: 发送鼠标左键
; s: 发送鼠标右键
; d: 发送鼠标中键
; =========================================================
; 需要更多快捷键的话自己添加到下面两个 #If 之间……
; =========================================================
#HotIf MouseMode

	a::MoveCursor("a")
	s::MoveCursor("s")
	w::MoveCursor("w")
	d::MoveCursor("d")
	; 快 
	+a::MoveCursor("a", 15)
	+s::MoveCursor("s", 15)
	+w::MoveCursor("w", 15)
	+d::MoveCursor("d", 15)
	; 快 
	!a::MoveCursor("a", 1)
	!s::MoveCursor("s", 1)
	!w::MoveCursor("w", 1)
	!d::MoveCursor("d", 1)
	z::WheelUp
	x::WheelDown
	+z::ScrollLeft()
	+x::ScrollRight()
	r::HK17_r()
	; 左击
	SC027::LButton
	; 右击
	'::RButton
	; 中击
	/::MButton
	;; 双击
	;;h::MouseClick, left, , , 2

	q::ToggleMouseMode()
#HotIf


MoveCursor(dir, speed := 3)
{
	Loop
	{
		If Not GetKeyState(dir, "P")
			Break
		If (dir == "w")
			MouseMove(0, speed * -1, 0, "R")
		If (dir == "a")
			MouseMove(speed * -1, 0, 0, "R")
		If (dir == "s")
			MouseMove(0, speed, 0, "R")
		If (dir == "d")
			MouseMove(speed, 0, 0, "R")
	}
	Return
}

ToggleMouseMode() {
    global MouseMode
	MouseMode := !MouseMode
	ToolTip("键盘模拟鼠标: " . (MouseMode ? "开启" : "关闭"), , , 13)
	SetTimer(() => ToolTip(,,, 13), -1000)
	Return
}



MoveMouseUp()
{
    if GetKeyState("Shift") = 1
        MouseMove(0, -15, 0, "R")  ; Mouse Up
    else if GetKeyState("Alt") = 1
        MouseMove(0, -1, 0, "R")  ; Mouse Up
    else
        MouseMove(0, -5, 0, "R")  ; Mouse Up
    return
}
MoveMouseDown()
{
    if GetKeyState("Shift") = 1
        MouseMove(0, 15, 0, "R")   ; Mouse Down
    else if GetKeyState("Alt") = 1
        MouseMove(0, 1, 0, "R")   ; Mouse Down
    else
        MouseMove(0, 5, 0, "R")   ; Mouse Down
    return
}
MoveMouseLeft()
{
    if GetKeyState("Shift") = 1
        MouseMove(-15, 0, 0, "R")  ; Mouse Left
    else if GetKeyState("Alt") = 1
        MouseMove(-1, 0, 0, "R")  ; Mouse Left
    else
        MouseMove(-3, 0, 0, "R")  ; Mouse Left
    return 
}
MoveMouseRight()
{
    if GetKeyState("Shift") = 1
        MouseMove(15, 0, 0, "R")   ; Mouse Right
    else if GetKeyState("Alt") = 1
        MouseMove(1, 0, 0, "R")   ; Mouse Right
    else
        MouseMove(5, 0, 0, "R")   ; Mouse Right
    return 
   
}


ScrollLeft() {
    fcontrol := ControlGetClassNN(ControlGetFocus("A"))
    Loop 2  ; <-- 增加这个值来加快滚动速度
    ErrorLevel := SendMessage(0x114, 0, 0, fcontrol, "A")  ; 0x114 是 WM_HSCROLL, 它后面的 0 是 SB_LINELEFT
    return
}


ScrollRight() {
    fcontrol := ControlGetClassNN(ControlGetFocus("A"))
    Loop 2  ; <-- 增加这个值来加快滚动速度
    ErrorLevel := SendMessage(0x114, 1, 0, fcontrol, "A")  ; 0x114 是 WM_HSCROLL, 它后面的 1 是 SB_LINERIGHT
    return
}

;###############  V1toV2 FUNCS  ###############
HK17_r() {
		global
		static lockmousedown := false
		lockmousedown := !lockmousedown
		if (lockmousedown){
			Send("{LButton down}")
		} else {
			Send("{LButton up}")
		}
		return
}
