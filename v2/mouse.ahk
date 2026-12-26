#Requires AutoHotkey v2.0
#Warn Unreachable, Off
; RAlt 是热键，e d s f 是方向

CoordMode("Mouse", "Screen")
count := 0


RAlt::SetTimer(WatchKeyboard,10)
RAlt up::SetTimer(WatchKeyboard, 0)

#HotIf GetKeyState("RAlt","p")

*a::LButton
*r::RButton
+r::+RButton

*q::AppsKey

*i::WheelUp
*k::WheelDown
*j::WheelLeft
*l::WheelRight
*m::HK11_m()
return
*p::Volume_Up
*SC027::Volume_Down

; *a::return
*b::return
*c::return
*d::return
*e::return
*f::return
*g::return
*h::return
; *i::return
; *j::return
; *k::return
; *l::return
; *m::return
*n::return
*o::return
; *p::return
; *q::return
; *r::return
*s::return
*t::return
*u::return
*v::return
*w::return
*x::return
*y::return
*z::return
*1::HK31__1()
Return
*2::HK32__2()
Return
*3::HK33__3()
Return
*4::HK34__4()
Return
*5::return
*6::return
*7::return
*8::return
*9::return
*0::return
#HotIf

;###############  V1toV2 FUNCS  ###############
WatchKeyboard() {
global
MouseNeedsToBeMoved := false  ; Set default.
if(count < 2500){
    count +=30
}
; V1toV2: Removed SetFormat, float, 03
up:=GetKeyState("e","p")
down:=GetKeyState("d","p")
Left:=GetKeyState("s","p")
right:=GetKeyState("f","p")
RState := GetKeyState("RAlt","p")
if(!RState)
{
    return
}
if(Right)
{
    MouseNeedsToBeMoved := true
    DeltaX := 1
}
else if(Left)
{
    MouseNeedsToBeMoved := true
    DeltaX := -1
}
else
    DeltaX := 0
if (up)
{
    MouseNeedsToBeMoved := true
    DeltaY := -1
}
else if (Down)
{
    MouseNeedsToBeMoved := true
    DeltaY := 1
}
else
    DeltaY := 0
if MouseNeedsToBeMoved
{
    MouseGetPos(&xpos, &ypos)
    DllCall("SetCursorPos", "int", xpos + DeltaX * sqrt(count), "int", ypos + DeltaY * sqrt(count)) 
    ; SetMouseDelay, -1  ; Makes movement smoother.
    ; MouseMove, DeltaX * sqrt(count) , DeltaY * sqrt(count), 0, R
}else{
    count := 0
}
return
}
HK11_m() {
    global
    CoordMode("Mouse", "Window")
    MouseGetPos(&rX, &rY)
    WinGetPos(&wX, &wY, &wWidth, &wHeight, "A")
    If (Abs(wHeight/2-rY) <2 && Abs(wWidth/2 - rX)<2){
        mc := MonitorGetCount()
        If(mc > 1) {

            MonitorGetWorkArea(1, &Mon1Left, &Mon1Top, &Mon1Right, &Mon1Bottom)
            MonitorGetWorkArea(2, &Mon2Left, &Mon2Top, &Mon2Right, &Mon2Bottom)
            midle := (wX + wX+wWidth)/2
            ; ToolTip,midle %midle%     wx %wX%     wWidth %wWidth%       m1l %Mon1Left%      m1r %Mon1Right%      m2l %Mon2Left%      m2R %Mon2Right%  
            If ( midle > Mon1Left && midle < Mon1Right){
                ; ToolTip,2
                DllCall("SetCursorPos", "int", (Mon2Left+Mon2Right)/2, "int", (Mon2Top+Mon2Bottom)/2)
            }else{
                ; ToolTip,1
                DllCall("SetCursorPos", "int", (Mon1Left+Mon1Right)/2, "int", (Mon1Top+Mon1Bottom)/2)
            }
        }Else{
            ; ToolTip,%wHeight%     %wWidth%
            MouseMove(wWidth/2, 10, 0)
        }
    }Else{
        MouseMove(wWidth/2-rX, wHeight/2-rY, 0, "r")
    }
    MouseGetPos(, , &id, &control)
    WinActivate("ahk_id  " id)
    CoordMode("Mouse", "Screen")
return
}
HK31__1() {
    global
    mc := MonitorGetCount()
    if(mc >=1){
        MonitorGetWorkArea(1, &MonLeft, &MonTop, &MonRight, &MonBottom)
        DllCall("SetCursorPos", "int", (MonLeft+MonRight)/2, "int", (MonTop+MonBottom)/2)
        MouseGetPos(, , &id, &control)
        WinActivate("ahk_id  " id)
    }
Return
}
HK32__2() {
    global
    mc := MonitorGetCount()
    if(mc >=2){
        MonitorGetWorkArea(2, &MonLeft, &MonTop, &MonRight, &MonBottom)
        DllCall("SetCursorPos", "int", (MonLeft+MonRight)/2, "int", (MonTop+MonBottom)/2)
        MouseGetPos(, , &id, &control)
        WinActivate("ahk_id  " id)
    }
Return
}
HK33__3() {
    global
    mc := MonitorGetCount()
    if(mc >=3){
        MonitorGetWorkArea(3, &MonLeft, &MonTop, &MonRight, &MonBottom)
        DllCall("SetCursorPos", "int", (MonLeft+MonRight)/2, "int", (MonTop+MonBottom)/2)
        MouseGetPos(, , &id, &control)
        WinActivate("ahk_id  " id)
    }
Return
}
HK34__4() {
    global
    mc := MonitorGetCount()
    if(mc >=4){
        MonitorGetWorkArea(4, &MonLeft, &MonTop, &MonRight, &MonBottom)
        DllCall("SetCursorPos", "int", (MonLeft+MonRight)/2, "int", (MonTop+MonBottom)/2)
        MouseGetPos(, , &id, &control)
        WinActivate("ahk_id  " id)
    }
Return
}
