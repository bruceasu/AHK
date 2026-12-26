#Requires AutoHotkey v2.0
#Warn Unreachable, Off
; On-Screen Keyboard (requires XP/2k/NT) -- by Jon
; http://www.autohotkey.com
; This script creates a mock keyboard at the bottom of your screen that shows
; the keys you are pressing in real time. I made it to help me to learn to
; touch-type (to get used to not looking at the keyboard).  The size of the
; on-screen keyboard can be customized at the top of the script. Also, you
; can double-click the tray icon to show or hide the keyboard.

;---- Configuration Section: Customize the size of the on-screen keyboard and
; other options here.

; Changing this font size will make the entire on-screen keyboard get
; larger or smaller:
k_FontSize := 10
k_FontName := "Verdana"  ; This can be blank to use the system's default font.
k_FontStyle := "Bold"    ; Example of an alternative: Italic Underline

; Names for the tray menu items:
k_MenuItemHide := "Hide on-screen &keyboard"
k_MenuItemShow := "Show on-screen &keyboard"

; To have the keyboard appear on a monitor other than the primary, specify
; a number such as 2 for the following variable.  Leave it blank to use
; the primary:
k_Monitor := ""

;---- End of configuration section.  Don't change anything below this point
; unless you want to alter the basic nature of the script.


;---- Alter the tray icon menu:
Tray := A_TrayMenu
Tray.Delete()
Tray.Add(k_MenuItemHide, k_ShowHide)
Tray.Add("&Exit", k_MenuExit)
Tray.Default := k_MenuItemHide


;---- Calculate object dimensions based on chosen font size:
k_KeyWidth := k_FontSize
k_KeyWidth *= 3
k_KeyHeight := k_FontSize
k_KeyHeight *= 3
k_KeyMargin := k_FontSize
k_KeyMargin /= 6
k_SpacebarWidth := k_FontSize
k_SpacebarWidth *= 25
k_KeyWidthHalf := k_KeyWidth
k_KeyWidthHalf /= 2

k_KeySize := "w" . k_KeyWidth . " h" . k_KeyHeight
k_Position := "x+" . k_KeyMargin . " " . k_KeySize

;---- Create a GUI window for the on-screen keyboard:
myGui := Gui()
myGui.OnEvent("Close", GuiClose)
myGui.SetFont("s" . k_FontSize . " " . k_FontStyle, k_FontName)
myGui.Opt("-Caption +E0x200 +ToolWindow")
TransColor := "F1ECED"
myGui.BackColor := TransColor  ; This color will be made transparent later below.

;---- Add a button for each key. Position the first button with absolute
; coordinates so that all other buttons can be positioned relative to it:
ogcButton1 := myGui.Add("Button", "section " . k_KeySize . " xm+" . k_KeyWidth, "1")
ogcButton2 := myGui.Add("Button", k_Position, "2")
ogcButton3 := myGui.Add("Button", k_Position, "3")
ogcButton4 := myGui.Add("Button", k_Position, "4")
ogcButton5 := myGui.Add("Button", k_Position, "5")
ogcButton6 := myGui.Add("Button", k_Position, "6")
ogcButton7 := myGui.Add("Button", k_Position, "7")
ogcButton8 := myGui.Add("Button", k_Position, "8")
ogcButton9 := myGui.Add("Button", k_Position, "9")
ogcButton0 := myGui.Add("Button", k_Position, "0")
ogcButton := myGui.Add("Button", k_Position, "-")
ogcButton := myGui.Add("Button", k_Position, "=")
ogcButtonBk := myGui.Add("Button", k_Position, "Bk")

ogcButtonTab := myGui.Add("Button", "xm y+" . k_KeyMargin . " h" . k_KeyHeight, "Tab")  ; Auto-width.
ogcButtonQ := myGui.Add("Button", k_Position, "Q")
ogcButtonW := myGui.Add("Button", k_Position, "W")
ogcButtonE := myGui.Add("Button", k_Position, "E")
ogcButtonR := myGui.Add("Button", k_Position, "R")
ogcButtonT := myGui.Add("Button", k_Position, "T")
ogcButtonY := myGui.Add("Button", k_Position, "Y")
ogcButtonU := myGui.Add("Button", k_Position, "U")
ogcButtonI := myGui.Add("Button", k_Position, "I")
ogcButtonO := myGui.Add("Button", k_Position, "O")
ogcButtonP := myGui.Add("Button", k_Position, "P")
ogcButton := myGui.Add("Button", k_Position, "[")
ogcButton := myGui.Add("Button", k_Position, "]")
ogcButton := myGui.Add("Button", k_Position, "\")

ogcButtonA := myGui.Add("Button", "xs+" . k_KeyWidthHalf . " y+" . k_KeyMargin . " " . k_KeySize, "A")
ogcButtonS := myGui.Add("Button", k_Position, "S")
ogcButtonD := myGui.Add("Button", k_Position, "D")
ogcButtonF := myGui.Add("Button", k_Position, "F")
ogcButtonG := myGui.Add("Button", k_Position, "G")
ogcButtonH := myGui.Add("Button", k_Position, "H")
ogcButtonJ := myGui.Add("Button", k_Position, "J")
ogcButtonK := myGui.Add("Button", k_Position, "K")
ogcButtonL := myGui.Add("Button", k_Position, "L")
ogcButton := myGui.Add("Button", k_Position, "`;")
ogcButton := myGui.Add("Button", k_Position, "'")
ogcButtonEnter := myGui.Add("Button", "x+" . k_KeyMargin . " h" . k_KeyHeight, "Enter")  ; Auto-width.

; The first button below adds %A_Space% at the end to widen it a little,
; making the layout of keys next to it more accurately reflect a real keyboard:
ogcButtonShiftA_SpaceA_Space := myGui.Add("Button", "xm y+" . k_KeyMargin . " h" . k_KeyHeight, "Shift" . A_Space . "" . A_Space)
ogcButtonZ := myGui.Add("Button", k_Position, "Z")
ogcButtonX := myGui.Add("Button", k_Position, "X")
ogcButtonC := myGui.Add("Button", k_Position, "C")
ogcButtonV := myGui.Add("Button", k_Position, "V")
ogcButtonB := myGui.Add("Button", k_Position, "B")
ogcButtonN := myGui.Add("Button", k_Position, "N")
ogcButtonM := myGui.Add("Button", k_Position, "M")
ogcButton := myGui.Add("Button", k_Position, "``")
ogcButton := myGui.Add("Button", k_Position, ".")
ogcButton := myGui.Add("Button", k_Position, "/")

ogcButtonCtrl := myGui.Add("Button", "xm y+" . k_KeyMargin . " h" . k_KeyHeight, "Ctrl")  ; Auto-width.
ogcButtonWin := myGui.Add("Button", "h" . k_KeyHeight . " x+" . k_KeyMargin, "Win")      ; Auto-width.
ogcButtonAlt := myGui.Add("Button", "h" . k_KeyHeight . " x+" . k_KeyMargin, "Alt")      ; Auto-width.
ogcButtonSpace := myGui.Add("Button", "h" . k_KeyHeight . " x+" . k_KeyMargin . " w" . k_SpacebarWidth, "Space")


;---- Show the window:
myGui.Show()
k_IsVisible := "y"

k_ID := myGui.Hwnd
myGui.GetPos(,, &k_WindowWidth, &k_WindowHeight)
MonitorGetWorkArea(k_Monitor = "" ? MonitorGetPrimary() : k_Monitor, &k_WorkAreaLeft, &k_WorkAreaTop, &k_WorkAreaRight, &k_WorkAreaBottom)
k_WindowX := k_WorkAreaLeft + (k_WorkAreaRight - k_WorkAreaLeft - k_WindowWidth) / 2
k_WindowY := k_WorkAreaBottom - k_WindowHeight
myGui.Move(k_WindowX, k_WindowY)
WinSetAlwaysOnTop(1, k_ID)
WinSetTransColor(TransColor " 220", k_ID)

for key in StrSplit("1234567890-=QWERTYUIOP[]\ASDFGHJKL;'ZXCVBNM``,./")
    Hotkey("~*" key, k_KeyPress)

return ; End of auto-execute section.


;---- When a key is pressed by the user, click the corresponding button on-screen:

~*Backspace::HK1_Backspace()
return


; LShift and RShift are used rather than "Shift" because when used as a hotkey,
; "Shift" would default to firing upon release of the key (in older AHK versions):
~*LShift::
~*RShift::
~*LCtrl::  ; Must use Ctrl not Control to match button names.
~*RCtrl::
~*LAlt::
~*RAlt::
~*LWin::
~*RWin::HK9_RWin()
return


~*Space::
~*Enter::
~*Tab::HK14_Tab()
k_KeyPress:
k_KeyPress()
Return


k_ShowHide:
k_ShowHide()
return


GuiClose:
GuiClose()
return
k_MenuExit:
k_MenuExit()
ExitApp()

;###############  V1toV2 FUNCS  ###############
HK1_Backspace() {
global
ControlClick("Bk", "ahk_id " k_ID, , "LEFT", 1, "D")
KeyWait("Backspace")
ControlClick("Bk", "ahk_id " k_ID, , "LEFT", 1, "U")
return
}
HK9_RWin() {
global
k_ThisHotkey := SubStr(A_ThisHotkey, 3)
button := SubStr(k_ThisHotkey, 2)
if button = "Shift"
    button := k_ThisHotkey = "LShift" ? "Shift" : "Shift" A_Space A_Space
ControlClick(button, k_ID, , "Left", 1, "D")
KeyWait(k_ThisHotkey)
ControlClick(button, k_ID, , "Left", 1, "U")
return
}
HK14_Tab() {
global
k_KeyPress()
}
k_KeyPress(ThisHotkey:="") {
global
k_ThisHotkey := SubStr(A_ThisHotkey, 3)
SetTitleMatchMode(3)  ; Prevents the T and B keys from being confused with Tab and Backspace.
ControlClick(k_ThisHotkey, "ahk_id " k_ID, , "LEFT", 1, "D")
KeyWait(k_ThisHotkey)
ControlClick(k_ThisHotkey, "ahk_id " k_ID, , "LEFT", 1, "U")
Return
}
k_ShowHide(A_ThisMenuItem:="", A_ThisMenuItemPos:="", MyMenu:="", *) {
global
if (k_IsVisible = "y")
{
	myGui.Hide()
	Tray.Rename(k_MenuItemHide, k_MenuItemShow)
	k_IsVisible := "n"
}
else
{
	myGui.Show()
	Tray.Rename(k_MenuItemShow, k_MenuItemHide)
	k_IsVisible := "y"
}
return
}
GuiClose(*) {
global
k_MenuExit()
}
k_MenuExit(A_ThisMenuItem:="", A_ThisMenuItemPos:="", MyMenu:="", *) {
global
ExitApp()
}
