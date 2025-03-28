;;;;;;;;;;;;;;;;;;;;;;;; 3rd level ;;;;;;;;;;;;;;;;;;;;;;;;;
copy-line:
  Send {HOME}{HOME}{Shift down}{End}{Shift up}^c{End}{Enter}^v
return
ToggleCaps:
	if GetKeyState("CapsLock", "T") = 1
	{
		SetCapsLockState, off
		ToolTip, % "关闭大写", , , 13
		SetTimer, RemoveToolTip, 1000
	}
	else if GetKeyState("CapsLock", "F") = 0
	{
		ToolTip, % "开启大写", , , 13
		SetTimer, RemoveToolTip, 1000
		SetCapsLockState, on
	}
return

space::space
space::Send {space}

; upper row
space & q::send ^{DEL}
space & w::send ^{BACKSPACE}
space & e::=
space & r::Send, {AppsKey}
space & t::Send, {TAB}
space & y::Send, {[}{]}{Left}

space & u::_ 
space & i:: ;;Send {UP}
if GetKeyState("Shift") = 1
    Send +{Up}
else
    Send {Up}
return
space & o::Send {|}
space & p::Send {`{}{`}}{Left}
space & [::send {PgDn}
space & ]::send {PgUp}
space & \::ESC

;;  send {(}{)}{Left} Send {[}{]}{Left} 
;; home row
space & a::+
space & s::-
space & d::goto copy-line
space & f::Send, ^{Right}
space & g::send {DEL}
space & h::Send {Backspace}
space & j::
if GetKeyState("Shift") = 1
    Send, +{Left}
else
    Send, {Left}
return
space & k::
if GetKeyState("Shift") = 1
    Send, +{Down}
else
    Send, {Down}
return
space & l::
if GetKeyState("Shift") = 1
    Send, +{Right}
else
    Send, {Right}
return
space & SC027:: 
  MyKBDMode :=!MyKBDMode
  ToolTip, % "MyKBDMode: " . (MyKBDMode ? "Enable" : "Disable"), , , 13
  SetTimer, RemoveToolTip, 1000
Return

;; lower row
space & z::Send, {!}
space & x::send, +{DEL}
space & c::send, ^{INS}
space & v::send, +{INS}
space & b::Send, ^{Left}
space & n::&
space & m::Enter


space & /::Send {\}

;; number row
space & `:: 
  DeadKeyMode :=!DeadKeyMode
  ToolTip, % "DeadKeyMode: " . (DeadKeyMode ? "Enable" : "Disable"), , , 13
  SetTimer, RemoveToolTip, 1000
Return
space & 1::Send {space}
space & 2::Send {"}  
space & 5::
	; =======================================
	; 移除活动窗口的标题栏，获大更大视觉空间
	; =======================================
	flag := !flag
	MouseGetPos , , , btwid ,  ; 得到鼠标所在位置窗口的id及控件名称
	if flag
	{
	WinSet, Style, -0xC00000,ahk_id %btwid%; 移除活动窗口的标题栏 (WS_CAPTION).
	}
	else
	{
	WinSet, Style, +0xC00000,ahk_id %btwid%; 恢复活动窗口的标题栏 (WS_CAPTION).
	}
	return

space & 6::goto ToggleCaps
space & 7::Send {F11}
space & F12::Reload
space & F11:: 
	RUN C:\green\Adventure\Adventure.exe "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\StartUp\AutoHotKeyU64.ahk"
return

Space & +::send,{Volume_Up}
Space & -::send,{Volume_Down}

