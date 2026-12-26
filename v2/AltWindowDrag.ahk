#Requires AutoHotkey v2.0
#Warn Unreachable, Off
; This script modified from the original: http://www.autohotkey.com/docs/scripts/EasyWindowDrag.htm
; by The How-To Geek
; http://www.howtogeek.com

Alt & LButton::HK1_Alt___LButton()
return

EWD_WatchMouse:
EWD_WatchMouse()
return

;###############  V1toV2 FUNCS  ###############
HK1_Alt___LButton() {
global
CoordMode("Mouse")                                ; Switch to screen/absolute coordinates.
MouseGetPos(&EWD_MouseStartX, &EWD_MouseStartY, &EWD_MouseWin)
WinGetPos(&EWD_OriginalPosX, &EWD_OriginalPosY, , , "ahk_id " EWD_MouseWin)
EWD_WinState := WinGetMinMax("ahk_id " EWD_MouseWin)
if (EWD_WinState = 0)                             ; Only if the window isn't maximized
    SetTimer(EWD_WatchMouse,10) ;              Track the mouse as the user drags it.
return
}
EWD_WatchMouse() {
global
EWD_LButtonState := GetKeyState("LButton", "P") ? "D" : "U"
if (EWD_LButtonState = "U")                         ; Button has been released, so drag is complete.
{
    SetTimer(EWD_WatchMouse,0)
    return
}
EWD_EscapeState := GetKeyState("Escape", "P") ? "D" : "U"
if (EWD_EscapeState = "D")                          ; Escape has been pressed, so drag is cancelled.
{
    SetTimer(EWD_WatchMouse,0)
    WinMove(EWD_OriginalPosX, EWD_OriginalPosY, , , "ahk_id " EWD_MouseWin)
    return
}
; Otherwise, reposition the window to match the change in mouse coordinates
; caused by the user having dragged the mouse:
CoordMode("Mouse")
MouseGetPos(&EWD_MouseX, &EWD_MouseY)
WinGetPos(&EWD_WinX, &EWD_WinY, , , "ahk_id " EWD_MouseWin)
SetWinDelay(-1)                                 ; Makes the below move faster/smoother.
WinMove(EWD_WinX + EWD_MouseX - EWD_MouseStartX, EWD_WinY + EWD_MouseY - EWD_MouseStartY, , , "ahk_id " EWD_MouseWin)
EWD_MouseStartX := EWD_MouseX                   ; Update for the next timer-call to this subroutine.
EWD_MouseStartY := EWD_MouseY
return
}
