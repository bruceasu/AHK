
copy-line:
  Send {HOME}{HOME}{Shift down}{End}{Shift up}^c{End}{Enter}^v
return
 

;;;;;;;;;;;;;;;;;;;;;;;; capslock ;;;;;;;;;;;;;;;;;;;;;;;;;
;; SetCapsLockState, alwaysoff
;; *Capslock::Send {Home}
;; Capslock::Control
;; return

;; Capslock::Control

;这里是替换大写和退格
;;CapsLock::BackSpace
;大写切换不会经常用,平时用shift
;;Shift & CapsLock::CapsLock
;强烈建议这里换成删除,因为删除的按键距离主键盘过远,影响打字效率

;;<!::LControl
;;RCtrl::RAlt

;; *Capslock::
;;	 Send {LControl Down}
;;	 KeyWait, CapsLock
;;	 Send {LControl Up}
;; return

;; swap Alt and Ctrl
;; this doesn't work perfectly, when you need to press Shift or others with Alt or Ctrl
;;Ctrl::Alt
;;Alt::Ctrl

;;Ctrl & CapsLock::
;;    HiraganaMode :=!HiraganaMode
;;    ToolTip, % "HiraganaMode: " . (HiraganaMode ? "Enable" : "Disable"), , , 13
;;    SetTimer, RemoveToolTip, 1000  
;;    KatakanaMode := false
;;Return
;;ALT & CapsLock::
;;    KatakanaMode := !KatakanaMode
;;    ToolTip, % "KatakanaMode: " . (KatakanaMode ? "Enable" : "Disable"), , , 13
;;    SetTimer, RemoveToolTip, 1000  
;;    HiraganaMode := false
;;Return 


CapsLock & b:: 
   MyKBDMode :=!MyKBDMode
   ToolTip, % "MyKBDMode: " . (MyKBDMode ? "Enable" : "Disable"), , , 13
   SetTimer, RemoveToolTip, 1000
Return
 
CapsLock & q::
   DeadKeyMode :=!DeadKeyMode
   ToolTip, % "DeadKeyMode: " . (DeadKeyMode ? "Enable" : "Disable"), , , 13
   SetTimer, RemoveToolTip, 1000
Return
 
 
;---- CapsLock + \ === CapsLock
CapsLock & \::
GetKeyState, CapsLockState, CapsLock, T
if CapsLockState = D
    SetCapsLockState, AlwaysOff
else
    SetCapsLockState, AlwaysOn
KeyWait, \
return

;---- CapsLock === ESC ----
;CapsLock:: Send, {ESC}

CapsLock & i::Up
CapsLock & k::Down 
CapsLock & j::Left 
CapsLock & l::Right
CapsLock & u::HOME
CapsLock & o::END
CapsLock & ,::PgDn
CapsLock & .::PgUp


CapsLock & f::^f
CapsLock & n::!
CapsLock & m::=
CapsLock & p::goto copy-line

CapsLock & g::DEL
CapsLock & h::BS
CapsLock & /::\

CapsLock & F12::Reload
CapsLock & F11:: 
 	RUN C:\green\Adventure\Adventure.exe "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\StartUp\AutoHotKeyU64.ahk"
return




;---- Mouse Controller ----
CapsLock & Up:: 
if GetKeyState("Shift") = 1
    MouseMove, 0, -15, 0, R  ; Mouse Up
else if GetKeyState("Alt") = 1
    MouseMove, 0, -1, 0, R  ; Mouse Up
else
    MouseMove, 0, -5, 0, R  ; Mouse Up
return



CapsLock & Down::
if GetKeyState("Shift") = 1
    MouseMove, 0, 15, 0, R   ; Mouse Down
else if GetKeyState("Alt") = 1
    MouseMove, 0, 1, 0, R   ; Mouse Down
else
    MouseMove, 0, 5, 0, R   ; Mouse Down
return


CapsLock & Left:: 
if GetKeyState("Shift") = 1
    MouseMove, -15, 0, 0, R  ; Mouse Left
else if GetKeyState("Alt") = 1
    MouseMove, -1, 0, 0, R  ; Mouse Left
else
    MouseMove, -3, 0, 0, R  ; Mouse Left
return


CapsLock & Right::
if GetKeyState("Shift") = 1
    MouseMove, 15, 0, 0, R   ; Mouse Right
else if GetKeyState("Alt") = 1
    MouseMove, 1, 0, 0, R   ; Mouse Right
else
    MouseMove, 5, 0, 0, R   ; Mouse Right
return

;---- CapsLock + Enter(Push Release) === Mouse Left Push(Release) ----
CapsLock & Enter::
SendEvent, {Blind}{LButton Down}
KeyWait, Enter
SendEvent, {Blind}{LButton Up}
return

---- Scroll Left ----
CapsLock & WheelUp::    ; 向左滚动
ControlGetFocus, fcontrol, A
Loop 2  ; <-- 增加这个值来加快滚动速度
    SendMessage, 0x114, 0, 0, %fcontrol%, A  ; 0x114 是 WM_HSCROLL, 它后面的 0 是 SB_LINELEFT
return

;---- Scroll Right ----
CapsLock & WheelDown::  ; 向右滚动
ControlGetFocus, fcontrol, A
Loop 2  ; <-- 增加这个值来加快滚动速度
    SendMessage, 0x114, 1, 0, %fcontrol%, A  ; 0x114 是 WM_HSCROLL, 它后面的 1 是 SB_LINERIGHT
return

CapsLock & [::
if GetKeyState("Shift") = 1 {
    ControlGetFocus, fcontrol, A
    Loop 2  ; <-- 增加这个值来加快滚动速度
    SendMessage, 0x114, 0, 0, %fcontrol%, A  ; 0x114 是 WM_HSCROLL, 它后面的 0 是 SB_LINELEFT
} else {
    send {WheelUp}
}
return
    
CapsLock & ]::
if GetKeyState("Shift") = 1 {
    ControlGetFocus, fcontrol, A
    Loop 2  ; <-- 增加这个值来加快滚动速度
        SendMessage, 0x114, 1, 0, %fcontrol%, A  ; 0x114 是 WM_HSCROLL, 它后面的 1 是 SB_LINERIGHT
} else {
    send {WheelDown}
}
return

; 中击
;; CapsLock & /::MButton
; 右击
CapsLock & '::RButton
; 左击
CapsLock & SC027::LButton


; 按 F1 键最大化或还原窗口
F1::
    ; 获取当前窗口的状态（最大化，最小化，正常）
    WinGet, windowState, MinMax, A
    if (windowState = 1)  ; 如果窗口最小化，则还原
    {
        WinRestore, A
    }
    else if (windowState = 0)  ; 如果窗口未最大化，最大化
    {
        WinMaximize, A
    }
return
