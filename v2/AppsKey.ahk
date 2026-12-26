#Requires AutoHotkey v2.0
;; RWin::AppsKey ; make the right Win key behave as AppsKey
;; 这个键盘没有RWin, 一些快捷键不方便。

AppsKey::AppsKey
AppsKey & e:: 
{
global
  Send("{RWin Down}")
  Send("e")
  Send("{RWin Up}")
  return
}

AppsKey & r:: 
{
global
  Send("{RWin Down}")
  Send("r")
  Send("{RWin Up}")
  return
}

AppsKey & d:: 
{
global
  Send("{RWin Down}")
  Send("d")
  Send("{RWin Up}")
  return
}
