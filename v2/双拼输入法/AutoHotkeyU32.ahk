#Requires AutoHotkey v2.0
#Include sp.ahk

ime := DoublePinyin(LoadSpTable(), Map("sp", "cn1.png"), "", 220, 400, 180)
ime.RegisterKeys(Map("Space", 1, ",", 2, ".", 3), true, "SC027")

LShift & LButton::Send("+{LButton}")

#HotIf ime.code = ""
LShift::ime.ToggleMode("sp")
#HotIf ime.mode = "sp" && !ime.candidates.Length
,::SendText("，")
.::SendText("。")
#HotIf ime.mode = "sp"
+SC027::SendText("：")
+'::Send("“”{Left}")
#HotIf WinActive(A_ScriptName)
~^s:: {
    Sleep(200)
    Reload()
}
#HotIf
