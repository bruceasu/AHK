#Include %A_ScriptDir%\sp-table.ahk

;{{{ 透明窗口srf_icon
SplashImage, %A_ScriptDir%\..\..\双拼输入法\cn.png, b X0 Y1300 ,,,srf_icon,  ;创建一个图片窗口
WinSet, Transparent, 0 , srf_icon,    ;窗口完全透明
WinSet, ExStyle, +0x20, srf_icon,     ;允许鼠标穿透
WinSet, AlwaysOnTop, On , srf_icon,   ;窗口置顶
;}}}

lshift & Lbutton::send +{Lbutton}
;{{{ Ctrl+SPANCE 切换模式
;; Lshift键切换模式
;;Lshift::
^SPACE::
srf_mode := !srf_mode
if  srf_mode
    WinSet, Transparent, 158 , srf_icon,
else
    WinSet, Transparent, 0 , srf_icon,
return
;}}}
;{{{Reload by Ctrl + |
^+\::
sleep 200
reload
return
;}}}

;{{{ Ctrl+g clear input
^g::
gosub srf_value_off
return
;}}}
^\::
  Suspend Permit
  if (A_IsSuspended) {
	Suspend Off
  } else {
	Suspend On
    gosub srf_value_off
     WinSet, TransColor, FF0000  0 , srf_icon,
     srf_mode =
  }
  return

;{{{ StrLen(srf_all_input)=4   模式
#if StrLen(srf_all_input)=4
a::
b::
c::
d::
e::
f::
g::
h::
i::
j::
k::
l::
m::
n::
o::
p::
q::
r::
s::
t::
u::
v::
w::
x::
y::
z::
send %srf_for_select_array1%
gosub srf_value_off
srf_all_input := srf_all_input .A_ThisHotkey
gosub srf_tooltip
return
#if
;}}}

;{{{ srf_for_select_array0模式 空格、分號、逗号、句号 定义
#if srf_for_select_array0
space::srf_select(1)
`;::srf_select(2)
,::srf_select(3)
.::srf_select(4)
1::srf_select(1)
2::srf_select(2)
3::srf_select(3)
4::srf_select(4)
5::srf_select(5)
6::srf_select(6)
7::srf_select(7)
8::srf_select(8)
9::srf_select(9)
0::srf_select(10)
#if
;}}}

;{{{ srf_all_input模式 backspace键、esc键、enter键、Lshift键 定义
#if srf_all_input
;{{{ backspace定义
backspace::
  srf_all_input := SubStr(srf_all_input, 1, -1)
  if srf_all_input =
    gosub srf_value_off
  else
    gosub srf_tooltip
return
;}}}


enter::
  send %srf_all_input%
  gosub srf_value_off
return

Lshift::
  send %srf_all_input%
  gosub srf_value_off
  WinSet, TransColor, FF0000  0 , srf_icon,
  srf_mode =
return

#if
;}}}

;{{{ srf_mode模式 a-z键、esc键、中文符号 定义
#if srf_mode
;{{{ a-z定义
a::
b::
c::
d::
e::
f::
g::
h::
i::
j::
k::
l::
m::
n::
o::
p::
q::
r::
s::
t::
u::
v::
w::
x::
y::
z::
srf_all_input := srf_all_input . A_ThisHotkey
gosub srf_tooltip
return
;}}}

,::send {，}
.::send {。}

/::、
?::？
[::「
]::」
+[::『
+]::』
\::・
+\::々
+;::send {：}
+'::send {“}{”}{left}
+1::！
+2::―
+6::send {…}{…}
+7::send ——
+8::＊
+9::【
+0::】
-::send ー
+-=－
+`::～
+<::《
+>::》

#if
;}}}

;{{{ 函数 srf_select
srf_select(list_num)
{
    global
    sendinput % srf_for_select_array%list_num%
    gosub srf_value_off
}
;}}}

;;btt()
;; btt("This is an example")
;;
;;CoordMode, ToolTip, Screen
;;btt("This is`tBeautifulToolTip`nCoordMode = Screen`nWhichToolTip = 2",500,500,2, {FontSize:20})
;;btt(,,,2)

;{{{ 标签srf_tooltip
srf_tooltip:
var := %srf_all_input%

; 将字符串拆分为数组
StringSplit, items, var, %A_Space%

newVar := ""
Loop, %items0%  ; items0 存储的是拆分后数组的长度
{
    newVar .= A_Index ". " items%A_Index% "`n"
}

;; tooltip, % srf_all_input . "`n" . %srf_all_input%, A_CaretX + 10 , A_CaretY + 20, 16
;;tooltip, % "┏`n┃ " . srf_all_input . " ≫ " . newVar . "`n┗"  , A_CaretX + 10 , A_CaretY + 20, 16
output:=% srf_all_input . "`n" . newVar
btt(output, A_CaretX + 10 , A_CaretY + 20, 16, {FontSize:20,Font:"Microsoft YaHei"})
StringSplit, srf_for_select_array, %srf_all_input%, %A_Space%, %A_Space%

if (StrLen(srf_all_input)=4 and %srf_all_input%="") ; 四码时， 如果无候选，则自动清空编码
	gosub srf_value_off
else if (StrLen(srf_all_input)=4 and srf_for_select_array0=1) ;四码时，如果候选唯一，则自动上屏
{
	send %srf_for_select_array1%
	gosub, srf_value_off
}
return
;}}}

;{{{ 标签 srf_value_off
srf_value_off:
srf_for_select_array0=
;;tooltip, , , ,16
btt(,,,16)
srf_all_input=
return
;}}}

;{{{ 自动reload
#IfWinActive,AutoHotkeyU32.ahk
~^s::
sleep 200
reload
return
#IfWinActive
;}}}
