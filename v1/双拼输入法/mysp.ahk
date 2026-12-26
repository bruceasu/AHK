#Include %A_ScriptDir%\sp-table.ahk  ; 默认载入sp.ahk，可以根据需要动态加载其他码表

; 定义全局变量存储当前模式
global srf_mode := "CantoneseMode"
global icon_map := {"sp": "cn1.png", "HiraganaMode": "h.png", "KatakanaMode": "k.png", "jp": "jp.png", "CantoneseMode": "latin.png"}

; 初始化图标
UpdateIcon("CantoneseMode")

; 模式切换快捷键
^7::SwitchMode("HiraganaMode")
^8::SwitchMode("KatakanaMode")
^9::SwitchMode("CantoneseMode")
!'::SwitchMode("sp")
;}}}
;{{{Reload by Ctrl + /
^\::
sleep 200
reload
return
;}}}

#\::
  Suspend Permit
  if (A_IsSuspended) {
	Suspend Off
    if (srf_mode != "")  {
        WinSet, Transparent, 180 , srf_icon,
    }
  } else {
    ;srf_mode :=
    gosub srf_value_off
    WinSet, Transparent, 0 , srf_icon,
	Suspend On
  }
  return
  
; 切换模式和图标的函数
SwitchMode(newMode) {
    global srf_mode
    global icon_map
    if (newMode = srf_mode) {
		srf_mode :=
        srf_all_input :=
		UpdateIcon("")
		 ;;ToolTip, % "Mode: " . newMode . " Disable" , , , 13
		 btt("Mode: " . newMode . " Disable",,,13,{FontSize:14})
		  SetTimer, RemoveToolTip, 1000  
		  return
    } else {
		srf_mode := newMode
		 ; 动态加载对应的码表
	    UpdateIcon(newMode)
	    ;;ToolTip, % "Mode: " . newMode . " Enable" , , , 13
	    btt("Mode: " . newMode . " Enable",,,13,{FontSize:14})
	    SetTimer, RemoveToolTip, 1000  
	    return
    }
   
}

; 更新图标的函数
UpdateIcon(mode) {
    global icon_map
    SplashImage, % A_ScriptDir "\..\..\双拼输入法\" icon_map[mode], b X220 Y1600 ,,, srf_icon,
    WinSet, Transparent, 0 , srf_icon,
    WinSet, ExStyle, +0x20, srf_icon,
    WinSet, AlwaysOnTop, On , srf_icon,
    if (srf_mode != "")
        WinSet, Transparent, 158 , srf_icon,
    else
        WinSet, Transparent, 0 , srf_icon,
    return
    return

}

RemoveToolTip:
;; ToolTip, , , , 13
btt(,,,13)
SetTimer, RemoveToolTip, Off
Return
;{{{HiraganaMode
#If (srf_mode = "HiraganaMode")
:?C*:kya::きゃ
:?C*:kyu::きゅ
:?C*:kyo::きょ

:?C*:gya::ぎゃ
:?C*:gyu::ぎゅ
:?C*:gyo::ぎょ

:?C*:sha::しゃ
:?C*:shu::しゅ
:?C*:sho::しょ

:?C*:jya::じゃ
:?C*:jyu::じゅ
:?C*:jyo::じょ

:?C*:cha::ちゃ
:?C*:chu::ちゅ
:?C*:cho::ちょ

:?C*:nya::にゃ
:?C*:nyu::にゅ
:?C*:nyo::にょ

:?C*:hya::ひゃ
:?C*:hyu::ひゅ
:?C*:hyo::ひょ

:?C*:bya::びゃ
:?C*:byu::びゅ
:?C*:byo::びょ

:?C*:pya::ぴゃ
:?C*:pyu::ぴゅ
:?C*:pyo::ぴょ

:?C*:mya::みゃ
:?C*:myu::みゅ
:?C*:myo::みょ

:?C*:rya::りゃ
:?C*:ryu::りゅ
:?C*:ryo::りょ



:?C*:ka::か
:?C*:ki::き
:?C*:ku::く
:?C*:ke::け
:?C*:ko::こ

:?C*:sa::さ
:?C*:si::し
:?C*:su::す
:?C*:se::せ
:?C*:so::そ

:?C*:ta::た
:?C*:ti::ち
:?C*:tu::つ
:?C*:te::て
:?C*:to::と

:?C*:na::な
:?C*:ni::に
:?C*:nu::ぬ
:?C*:ne::ね
:?C*:no::の

:?C*:ha::は
:?C*:hi::ひ
:?C*:fu::ふ
:?C*:hu::ふ
:?C*:he::へ
:?C*:ho::ほ

:?C*:ma::ま
:?C*:mi::み
:?C*:mu::む
:?C*:me::め
:?C*:mo::も

:?C*:ra::ら
:?C*:ri::り
:?C*:ru::る
:?C*:re::れ
:?C*:ro::ろ

:?C*:ya::や
:?C*:yu::ゆ
:?C*:yo::よ

:?C*:wa::わ
:?C*:wo::を
:?C*:wo::を
:?C*:nn::ん

:?C*:ga::が
:?C*:gi::ぎ
:?C*:gu::ぐ
:?C*:ge::げ
:?C*:go::ご

:?C*:za::ざ
:?C*:ji::じ
:?C*:zi::じ
:?C*:zu::ず
:?C*:ze::ぜ
:?C*:zo::ぞ

:?C*:da::だ
:?C*:de::で
:?C*:do::ど

:?C*:ba::ば
:?C*:bi::び
:?C*:bu::ぶ
:?C*:be::べ
:?C*:bo::ぼ

:?C*:pa::ぱ
:?C*:pi::ぴ
:?C*:pu::ぷ
:?C*:pe::ぺ
:?C*:po::ぽ


:?C*:xt::っ
:?C*:xa::ぁ
:?C*:xi::ぃ
:?C*:xu::ぅ
:?C*:xe::ぇ
:?C*:xo::ぉ

:?C*:tx::っ
:?C*:ax::ぁ
:?C*:ix::ぃ
:?C*:ux::ぅ
:?C*:ex::ぇ
:?C*:ox::ぉ

:?C*:a::あ
:?C*:i::い
:?C*:u::う
:?C*:e::え
:?C*:o::お

#if
;}}}

#if (srf_mode = "KatakanaMode")
;{{{ KatakanaMode定义
:?C*:uri::ウィ
:?C*:ure::ウェ
:?C*:uro::ウォ
:?C*:she::シェ
:?C*:jye::ジェ
:?C*:che::チェ
:?C*:tei::ティ
:?C*:tyu::テュ
:?C*:dei::ディ
:?C*:dyu::デュ
:?C*:tou::トゥ
:?C*:dou::ドゥ
:?C*:fa::ファ
:?C*:fi::フィ
:?C*:fe::フェ
:?C*:fo::フォ

:?C*:kya::キャ
:?C*:kyu::キュ
:?C*:kyo::キョ

:?C*:gya::ギャ
:?C*:gyu::ギュ
:?C*:gyo::ギョ

:?C*:sha::シャ
:?C*:shu::シュ
:?C*:sho::ショ

:?C*:ja::ジャ
:?C*:ju::ジュ
:?C*:jo::ジョ

:?C*:cha::チャ
:?C*:chu::チュ
:?C*:cho::チョ

:?C*:nya::ニャ
:?C*:nyu::ニュ
:?C*:nyo::ニョ

:?C*:hya::ヒャ
:?C*:hyu::ヒュ
:?C*:hyo::ヒョ

:?C*:bya::ビャ
:?C*:byu::ビュ
:?C*:byo::ビョ

:?C*:pya::ピャ
:?C*:pyu::ピュ
:?C*:pyo::ピョ

:?C*:mya::ミャ
:?C*:myu::ミュ
:?C*:myo::ミョ

:?C*:rya::リャ
:?C*:ryu::リュ
:?C*:ryo::リョ



:?C*:xke::ヶ
:?C*:xka::ヵ
:?C*:xyu::ュ
:?C*:xwa::ヮ
:?C*:xwi::ヸ

:?C*:ka::カ
:?C*:ki::キ
:?C*:ku::ク
:?C*:ke::ケ
:?C*:ko::コ

:?C*:sa::サ
:?C*:shi::シ
:?C*:si::シ
:?C*:su::ス
:?C*:se::セ
:?C*:so::ソ

:?C*:ta::タ
:?C*:chi::チ
:?C*:ti::チ
:?C*:tsu::ツ
:?C*:tu::ツ
:?C*:te::テ
:?C*:to::ト

:?C*:na::ナ
:?C*:ni::ニ
:?C*:nu::ヌ
:?C*:ne::ネ
:?C*:no::ノ

:?C*:ha::ハ
:?C*:hi::ヒ
:?C*:fu::フ
:?C*:he::ヘ
:?C*:ho::ホ

:?C*:ma::マ
:?C*:mi::ミ
:?C*:mu::ム
:?C*:me::メ
:?C*:mo::モ

:?C*:ra::ラ
:?C*:ri::リ
:?C*:ru::ル
:?C*:re::レ
:?C*:ro::ロ

:?C*:ya::ヤ
:?C*:yu::ユ
:?C*:yo::ヨ

:?C*:wa::ワ
:?C*:wi::ヰ
:?C*:we::ヱ
:?C*:wo::ヲ
:?C*:nn::ン

:?C*:ga::ガ
:?C*:gi::ギ
:?C*:gu::グ
:?C*:ge::ゲ
:?C*:go::ゴ

:?C*:za::ザ
:?C*:ji::ジ
:?C*:zi::ジ
:?C*:zu::ズ
:?C*:ze::ゼ
:?C*:zo::ゾ

:?C*:da::ダ
:?C*:di::ヂ
:?C*:du::ヅ
:?C*:de::デ
:?C*:do::ド

:?C*:ba::バ
:?C*:bi::ビ
:?C*:bu::ブ
:?C*:be::ベ
:?C*:bo::ボ

:?C*:pa::パ
:?C*:pi::ピ
:?C*:pu::プ
:?C*:pe::ペ
:?C*:po::ポ


:?C*:xa::ァ
:?C*:xi::ィ
:?C*:xu::ゥ
:?C*:xe::ェ
:?C*:xo::ォ


:?C*:ax::ァ
:?C*:ix::ィ
:?C*:ux::ゥ
:?C*:ex::ェ
:?C*:ox::ォ

:?C*:a::ア
:?C*:i::イ
:?C*:u::ウ
:?C*:e::エ
:?C*:o::オ
:?C*:-::ｰ
#if
;}}}

; {{{ Cantonese Keyboard Layout
;; cantonese character: ü ä à á ñ ê ģ ķ ó ò õ ö ú é è í ù û ÿ ý ø æ
#If (srf_mode = "CantoneseMode")
:?C*:hz`;::
    SwitchMode("sp")
    return
:?C*:ung::ùng
:?C*:uk::ùk
:?C*:ing::ìng
:?C*:ik::ìk
:?C*:aa::á
:?C*:ng`;::ñ
:?C*:ou::òu
:?C*:eo::ê
:?C*:eu::ö
:?C*:gw::ģ
:?C*:kw::ķ
:?C*:ei::èi
:?C*:v`;::ü

:?C*:``a::à
:?C*:``i::ì
:?C*:``e::è
:?C*:``o::ò
:?C*:``u::ù
:?C*:``A::À
:?C*:``I::Ì
:?C*:``E::È
:?C*:``O::Ò
:?C*:``U::Ù

:?C*:^ :: ; Turn ^{Space} into neutral ^, else ^ will be used in next vowel.
    Send, {^}{Space}{BackSpace}
Return

:?C*:^a::â
:?C*:^i::î
:?C*:^e::ê
:?C*:^o::ô
:?C*:^u::û
:?C*:^A::Â
:?C*:^I::Î
:?C*:^E::Ê
:?C*:^O::Ô
:?C*:^U::Û


:?C*:`" :: ; Turn "{Space} into neutral ", else " will be used in next vowel.
    Send, +{'}{Space}{BackSpace}
Return

:?C*:`"a::ä
:?C*:`"i::ï
:?C*:`"e::ë
:?C*:`"o::ö
:?C*:`"u::ü
:?C*:`"A::Ä
:?C*:`"I::Ï
:?C*:`"E::Ë
:?C*:`"O::Ö
:?C*:`"U::Ü

:?C*:' :: ; Turn '{Space} into neutral ', else ' will be used in next vowel.
    Send, {'}{Space}{BackSpace}
Return

:?C*:`'a::á
:?C*:`'i::í
:?C*:`'e::é
:?C*:`'o::ó
:?C*:`'u::ú
:?C*:`'A::Á
:?C*:`'I::Í
:?C*:`'E::É
:?C*:`'O::Ó
:?C*:`'U::Ú

:?C*:`'c::ç
:?C*:`'C::Ç
:?C*:ss\::ß
:?C*:ae\::æ
:?C*:AE\::Æ
:?C*:oe\::œ
:?C*:OE\::Œ
#If

#If
;}}}
;;;{{{ 透明窗口srf_icon
;;SplashImage, cn1.png,b X220 Y400 ,,,srf_icon,  ;创建一个图片窗口
;;WinSet, Transparent, 0 , srf_icon,    ;窗口完全透明
;;WinSet, ExStyle, +0x20, srf_icon,     ;允许鼠标穿透
;;WinSet, AlwaysOnTop, On , srf_icon,   ;窗口置顶
;;;}}}

lshift & Lbutton::send +{Lbutton}                                         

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

;{{{ srf_for_select_array0模式 空格、逗号、句号 定义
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

;; esc::gosub srf_value_off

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
#if (srf_mode = "sp")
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
if (srf_all_input = "oio") {
    gosub srf_value_off
    SwitchMode("CantoneseMode")
    return
}
gosub srf_tooltip
return
;}}}

#if (srf_mode = "sp")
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
space::space
space::Send {space}
; upper row
space & q::◀
space & w::▼
space & e::▲
space & r::▶
space & t::☑
space & y::□
space & u::gosub srf_value_off 
space & i::
if GetKeyState("Shift") = 1
    Send +{Up}
else
    Send {Up}
return
space & o::Send {|}
space & p::≪
space & [::send {PgDn}
space & ]::send {PgUp}

;; home row
space & a::←
space & s::↓
space & d::↑
space & f::→ 
space & g::✔
space & h::✘
space & j::
if GetKeyState("Shift") = 1
    Send, +{Left}
else
    Send, {Left}
return
space & k::
if GetKeyState("Shift") = 1
    Send, +{Down}
else
    Send, {Down}
return
space & l::
if GetKeyState("Shift") = 1
    Send, +{Right}
else
    Send, {Right}
return
space & z::☜
space & x::☟
space & c::☝
space & v::☞
space & n::≫
space & m::※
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
;tooltip, % srf_all_input . "`n" . %srf_all_input%, A_CaretX + 10 , A_CaretY + 20, 16         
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

