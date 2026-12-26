;;;;;;;;;;;;;;;;;;;;;;;; 3rd level ;;;;;;;;;;;;;;;;;;;;;;;;;
+Capslock::Capslock
Capslock::ESC

space::space
space::Send {space}

space & i::
if GetKeyState("Shift") = 1
    Send +{Up}
else
    Send {Up}
return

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

space & x::send, +{DEL}
space & c::send, ^{INS}
space & v::send, +{INS}

space & b::Send, ^{Left}
space & f::Send, ^{Right}

space & n::send {DEL}
space & h::Send {Backspace}
space & m::Enter
space & d::CopyLine()


space & /::Send {\}
            
space & [::
if GetKeyState("Shift") = 1 {
    ScrollLeft()
} else {
    send {WheelUp}
}
return
    
space & ]::
if GetKeyState("Shift") = 1 {
   ScrollRight() 
} else {
    send {WheelDown}
}
return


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
space & 1::Send {space}
space & 2::Send {"}  
space & 5::ToggleTitleBar()
space & 6::ToggleCaps()
;; space & 7::
space & F12::Reload
space & F11:: 
	RUN C:\green\Adventure\Adventure.exe "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\StartUp\AutoHotKeyU64.ahk"
return
space & 0::
  Suspend Permit
  if (A_IsSuspended) {
	Suspend Off
  } else {
	Suspend On
  }
  return
Space & +::send,{Volume_Up}
Space & -::send,{Volume_Down}

