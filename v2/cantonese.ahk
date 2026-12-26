#Requires AutoHotkey v2.0
#Warn Unreachable, Off
#SingleInstance force
A_MaxHotkeysPerInterval := 100
#UseHook
ProcessSetPriority("Realtime")
SetKeyDelay(-1)

Tray := A_TrayMenu
Tray.Delete() ; V1toV2: Will simulate v1 NoStandard, only when placed immediately after menu ini
A_IconTip := "键盘布局 - Cantonese"
Tray.Add("切换 (&Q)", MenuSuspend)
Tray.Add("退出 (&E)", MenuExit)
Tray.Default := "切换 (&Q)"
Tray.ClickCount := 1
Suspend(false)


return

MenuExit:
MenuExit()
  ExitApp()

MenuSuspend:
MenuSuspend()
  return

;#（Win 徽标键） !（Alt） ^（Ctrl） +（Shift） <>（左右区域） <^>!（AltGr） UP（抬起）

>!a::ä
+>!a::Ä

>!e::ê
+>!e::Ê

<!n::ñ
+<!n::Ñ

>!v::ü
+>!v::Ü

<!o::ö
+<!o::Ö

<!i::î
<!+i::Î

<!u::û
<!+u::Û


#SuspendExempt
#!s::HK15_s()
#SuspendExempt False
  return

  

;###############  V1toV2 FUNCS  ###############
MenuExit(A_ThisMenuItem:="", A_ThisMenuItemPos:="", MyMenu:="", *) {
  global
  ExitApp()
}
MenuSuspend(A_ThisMenuItem:="", A_ThisMenuItemPos:="", MyMenu:="", *) {
  global

  if (A_IsSuspended) {
    Suspend(false)
    A_IconTip := "键盘布局 - Cantonese"
  } else {
    Suspend(true)
    A_IconTip := "键盘布局 - QWERTY"
  }
  return
}
HK15_s() {
  global

  if (A_IsSuspended) {
    Suspend(false)
    A_IconTip := "键盘布局 - Cantonese"
  } else {
    Suspend(true)
    A_IconTip := "键盘布局 - QWERTY"
  }
  return
}
