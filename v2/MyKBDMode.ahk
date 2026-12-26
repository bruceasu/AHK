#Requires AutoHotkey v2.0
Global MyKBDMode := False
#HotIf MyKBDMode
;; My Keyboard Layout
; Cantonese Keyboard Layout
:?C*:aa::á
:?C*:`;r::r
:?C*:r::ñ
;;:?C*:ou::òu
;;:?C*:eo::ê
:?C*:`;z::z
:?C*:z::ö
;;:?C*:ei::èi
:?C*:`;v::v
:?C*:v::ü
:?C*:`;q::q
:?C*:q::ķ
:?C*:`;x::x
:?C*:x::ģ

:?C*:AA::Á
:?C*:R`;::Ñ
;;:?C*:OU::ÒU
;;:?C*:EO::Ê
:?C*:`;Z::Z
:?C*:Z::Ö
;;:?C*:EI::ÈI
:?C*:`;V::V
:?C*:V::Ü
:?C*:`;Q::Q
:?C*:Q::Ķ
:?C*:`;X::X
:?C*:X::Ģ
#HotIf

ToggleMyKbdMode() {  
    global MyKBDMode
  MyKBDMode :=!MyKBDMode
  ToolTip("MyKBDMode: " . (MyKBDMode ? "Enable" : "Disable"), , , 13)
  SetTimer(() => ToolTip(,,, 13), -1000)
  Return
}
