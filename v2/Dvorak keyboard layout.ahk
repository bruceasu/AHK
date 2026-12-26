#Requires AutoHotkey v2.0
; Use Scroll Lock to swap keyboard layouts
; and do not let Control, Alt, or Win modifiers act on Dvorak
Loop{
   If !GetKeyState("ScrollLock", "T")
   and !GetKeyState("Control")
   and !GetKeyState("Alt")
   and !GetKeyState("LWin")
   and !GetKeyState("RWin") {
      Suspend(false)
   } else {
      Suspend(true)
   }
   Sleep(50)
}

; QWERTY to Dvorak mapping

; 用于启用Norman或者QWERTY

#SuspendExempt
#d::
{
global

  Suspend(false)
  A_IconTip := "KB - Dvorak"
  return
}

#q::
{
global

  Suspend(true)
  A_IconTip := "KB - QWERTY"
  return
}
#SuspendExempt False

;; Dvorak Keyboard Layout

-::[
=::]

q::'
w::,
e::.
r::p
t::y
y::f
u::g
i::c
o::r
p::l
[::/
]::=

;a::a
s::o
d::e
f::u
g::i
h::d
j::h
k::t
l::n
`;::s
'::-

z::`;
x::q
c::j
v::k
b::x
n::b
;m::m
,::w
.::v
/::z
