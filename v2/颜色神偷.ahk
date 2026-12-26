#Requires AutoHotkey v2.0

#c::
{
global
MouseGetPos(&mouseX, &mouseY)
        ; 获得鼠标所在坐标，把鼠标的 X 坐标赋值给变量 mouseX ，同理 mouseY
color := PixelGetColor(mouseX, mouseY)
        ; 调用 PixelGetColor 函数，获得鼠标所在坐标的 RGB 值，并赋值给 color
color := SubStr(color, -1*(6))
        ; 截取 color（第二个 color） 右边的 6 个字符，因为获得的值是这样的：#RRGGBB，一般我们只需要 RRGGBB 部分。把截取到的值再赋给 color（第一个 color）。
A_Clipboard := color
        ; 把 color 的值发送到剪贴板
return
}
