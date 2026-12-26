#Requires AutoHotkey v2.0
;; 任意窗口透明化

!t::
{
global
MouseGetPos(, , &MouseWin)
Transparent := WinGetTransparent("ahk_id " MouseWin)
;ToolTip Translucency:`t"%Transparent%"`nTransColor:`t%TransColor%
if (Transparent != "")
WinSetTransColor("Off", "ahk_id " MouseWin)
;关闭透明
else
{
MouseGetPos(&MouseX, &MouseY, &MouseWin)
MouseRGB := PixelGetColor(MouseX, MouseY)
; 似乎有必要首先关闭任何现有的透明度:
WinSetTransColor("Off", "ahk_id " MouseWin)
WinSetTransColor(MouseRGB " 192", "ahk_id " MouseWin)
}
return
}
