#Requires AutoHotkey v2.0

#Include %A_ScriptDir%\funs.ahk
#Include %A_ScriptDir%\mouse-mode2.ahk
#Include %A_ScriptDir%\AutoCorrect.ahk



;;;;;;;;;;;;;;;;;;;;;;;; capslock ;;;;;;;;;;;;;;;;;;;;;;;;;
SetCapsLockState("alwaysoff")

CapsLock::Return
; 左Alt、Ctrl修饰键常与 Capslock 键一同使用，但如果没有按下能与 Capslock 配合的键则会绕过上面的规则触发大写锁定，故禁用
<!Capslock::Return
<^Capslock::Return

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


;; CapsLock & b::ToggleMyKbdMode()
;; CapsLock & q::ToggleDeadKeyMode()
 
;---- CapsLock + \ === CapsLock
CapsLock & \::ToggleCaps2()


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

CapsLock & t::toggleCurrentWindowOnTop()
CapsLock & y::closeMonitor() 
CapsLock & g::ShowHide()
CapsLock & m::ToggleMouseMode()
CapsLock & p::ToggleAutoCorrectMode()
; ---------------------------------------------------------
; 调节音量
; ---------------------------------------------------------
;;Capslock & =::Send {Volume_Up 1}
;;Capslock & -::Send {Volume_Down 1}
;;Capslock & 0::Send {Volume_MUTE}

Capslock & -::AdjustScreenBrightness(-5)
Capslock & =::AdjustScreenBrightness(5)


CapsLock & n::DEL
CapsLock & h::BS

CapsLock & F12::Reload()
CapsLock & F11:: 
{
global
 	Run("C:\green\Adventure\Adventure.exe `"C:\ProgramData\Microsoft\Windows\Start Menu\Programs\StartUp\AutoHotKeyU64.ahk`"")
return
}

;---- Mouse Controller ----

CapsLock & Up:: MoveMouseUp()
CapsLock & Down::MoveMouseDown()
CapsLock & Left::MoveMouseLeft()
CapsLock & Right::MoveMouseRight()

;---- CapsLock + Enter(Push Release) === Mouse Left Push(Release) ----
CapsLock & Enter::
{
global
SendEvent("{Blind}{LButton Down}")
KeyWait("Enter")
SendEvent("{Blind}{LButton Up}")
return
}

V1toV2_GblCode_001:
; ---- Scroll Left ----

CapsLock & WheelUp::ScrollLeft()

;---- Scroll Right ----
CapsLock & WheelDown::ScrollRight()

CapsLock & [::
{
global
if GetKeyState("Shift") = 1 {
    ScrollLeft()
} else {
    Send("{WheelDown}")
}
return
}

CapsLock & ]::
{
global
if GetKeyState("Shift") = 1 {
    ScrollRight()
} else {
    Send("{WheelUp}")
}
return
}

V1toV2_GblCode_002:
; 中击
CapsLock & /::MButton
; 右击

CapsLock & '::RButton
; 左击
CapsLock & SC027::LButton
