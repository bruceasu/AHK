#Requires AutoHotkey v2.0
; 用于启用Norman或者QWERTY

#SuspendExempt
#n::
{
global

  Suspend(false)
  A_IconTip := "KB - Norman"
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

;; Norman Keyboard Layout

e::d
r::f
t::k
y::j
i::r
o::l
p::`;

d::e
f::t
h::y
j::n
k::i
l::o
`;::h

n::p
