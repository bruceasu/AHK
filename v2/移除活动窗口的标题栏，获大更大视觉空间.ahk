#Requires AutoHotkey v2.0
;; 移除活动窗口的标题栏，获大更大视觉空间

!e::
{
global
biaotyic := (biaotyic ?? 0) + 1
MouseGetPos(, , &btwid)  ; 得到鼠标所在位置窗口的id及控件名称
if (biaotyic > 0)
{
WinSetStyle("-0xC00000", btwid) ; 移除活动窗口的标题栏 (WS_CAPTION).
biaotyic*=-1
}
else
{
WinSetStyle("+0xC00000", btwid) ; 恢复活动窗口的标题栏 (WS_CAPTION).
}
return
}
