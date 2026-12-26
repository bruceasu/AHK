#Requires AutoHotkey v2.0
#Warn Unreachable, Off
;Windows 10 虚拟桌面自动切换
;Windows 10 的新功能：虚拟桌面，不过切换的快捷键太麻烦，
;Ctrl + Win + 方向键，需要三根手指头，遇到紧急情况（你懂的）根本来不及，
;所以用 AutoHotKey 改了一下，双击 Ctrl 向右切换，三击 Ctrl 向左切换。

global ctrl_presses := 0
Persistent

$ctrl::HK1_ctrl()
return
Keyctrl:
Keyctrl()
return
singleClick:
singleClick()
return
doubleClick:
doubleClick()
return
trebleClick:
trebleClick()
return
V1toV2_GblCode_001:
V1toV2_GblCode_001()
return
singleClick2:
singleClick2()
return
doubleClick2:
doubleClick2()
return

;###############  V1toV2 FUNCS  ###############
HK1_ctrl() {
global
if (ctrl_presses > 0) ; SetTimer 已经启动，所以我们记录按键。
{
ctrl_presses += 1
return
}
;否则，这是新一系列按键的首次按键。将计数设为 1 并启动定时器：
ctrl_presses := 1
SetTimer(Keyctrl,-500) ;在 500 毫秒内等待更多的按键。
return
}
Keyctrl() {
global
SetTimer(Keyctrl,0)
if (ctrl_presses = 1) ;该键已按过一次。
{
singleClick()
}
else if (ctrl_presses = 2) ;该键已按过两次。
{
doubleClick()
}
else if (ctrl_presses = 3)
{
trebleClick()
}
;不论上面哪个动作被触发，将计数复位以备下一系列的按键：
ctrl_presses := 0
return
}
singleClick() {
global
Send("{ctrl}")
return
}
doubleClick() {
global
Send("#^{left}")
return
}
trebleClick() {
global
Send("#^{right}")
return
}
V1toV2_GblCode_001() {
global
;不论上面哪个动作被触发，将计数复位以备下一系列的按键：
SPACE_presses := 0
return
}
singleClick2() {
global
Send("{SPACE}")
return
}
doubleClick2() {
global
Send("{enter}")
return
}
