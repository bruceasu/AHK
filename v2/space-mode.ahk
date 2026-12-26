#Requires AutoHotkey v2.0

#Include %A_ScriptDir%\funs.ahk
#Include %A_ScriptDir%\mouse-mode2.ahk
#Include %A_ScriptDir%\颜色神偷2.ahk

;;;;;;;;;;;;;;;;;;;;;;;; 3rd level ;;;;;;;;;;;;;;;;;;;;;;;;;

+Capslock::Capslock
Capslock::ESC

space::space
space::Send("{space}")

space & i::
{
global
if GetKeyState("Shift") = 1
    Send("+{Up}")
else
    Send("{Up}")
return
}

space & j::
{
global
if GetKeyState("Shift") = 1
    Send("+{Left}")
else
    Send("{Left}")
return
}

space & k::            
{
global
if GetKeyState("Shift") = 1
    Send("+{Down}")
else
    Send("{Down}")
return
}

space & l::
{
global
if GetKeyState("Shift") = 1
    Send("+{Right}")
else
    Send("{Right}")
return
}

space & u::HOME
space & o::END
space & ,::PgDn
space & .::PgUp


;;space & a::+
;;space & s::-
;;space & e::=
;;space & q::!
;;space & w::^w
;;space & r::(
;;space & t::Send, {TAB}
;;space & y::{
;;space & p::{

space & z::GetColor()

space & x::Send("+{DEL}")
space & c::Send("^{INS}")
space & v::Send("+{INS}")

space & b::Send("^{Left}")
space & f::Send("^{Right}")

space & n::Send("{DEL}")
space & h::Send("{Backspace}")
space & m::Enter
space & d::CopyLine()


space & /::Send("{\}")

space & [::
{
global
if GetKeyState("Shift") = 1 {
    ScrollLeft()
} else {
    Send("{WheelUp}")
}
return
}

space & ]::
{
global
if GetKeyState("Shift") = 1 {
   ScrollRight() 
} else {
    Send("{WheelDown}")
}
return
}


;; ---- Scroll Left ----

space & WheelUp::ScrollLeft()     ; 向左滚动
;---- Scroll Right ----
space & WheelDown::ScrollRight()   ; 向右滚动


;;  send {(}{)}{Left} Send {[}{]}{Left} 

;; 中击
;; CapsLock & /::MButton
;; 右击
space & SC027::LButton
;; 左击
space & '::RButton

;; ToggleMyKbdMode() 
;; ToggleDeadKeyMode()
;; space & `::


space & \::ToggleCaps()
space & 1::Send("{space}")
space & 2::Send("{`"}")
space & 5::ToggleTitleBar()
space & 6::ToggleCaps()
;; space & 7::
space & F12::Reload()
space & F11:: 
{
global
	Run("C:\green\Adventure\Adventure.exe `"C:\ProgramData\Microsoft\Windows\Start Menu\Programs\StartUp\AutoHotKeyU64.ahk`"")
return
}

#SuspendExempt
space & 0::
{
global

  if (A_IsSuspended) {
	Suspend(false)
  } else {
	Suspend(true)
  }
  return
}
#SuspendExempt False
V1toV2_GblCode_001:
Space & +::Send("{Volume_Up}")

Space & -::Send("{Volume_Down}")
