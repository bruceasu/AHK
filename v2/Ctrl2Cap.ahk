#Requires AutoHotkey v2.0
; To remap the Caps Lock key to Ctrl save the following to a file named script.ahk. Then execute the script with AutoHotKey by double clicking it. See the  AHK2EXE documentation to learn how to make scripts into stand alone executables.

#HotIf WinActive("emacs")
+CapsLock::CapsLock
CapsLock::Ctrl
#HotIf
