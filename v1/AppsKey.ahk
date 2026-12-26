;; RWin::AppsKey ; make the right Win key behave as AppsKey
;; 这个键盘没有RWin, 一些快捷键不方便。
AppsKey::AppsKey
AppsKey & e:: 
  send {RWin Down}
  send e
  send {RWin Up}
  return
AppsKey & r:: 
  send {RWin Down}
  send r
  send {RWin Up}
  return
AppsKey & d:: 
  send {RWin Down}
  send d
  send {RWin Up}
  return