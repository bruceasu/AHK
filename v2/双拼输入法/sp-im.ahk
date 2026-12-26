#Requires AutoHotkey v2.0
#Include sp-table.ahk

ime := DoublePinyin(LoadFullSpTable(), Map("sp", "cn1.png"), "", 0, 1300, 158, true)
ime.RegisterKeys(Map("Space", 1, "SC027", 2, ",", 3, ".", 4,
    "1", 1, "2", 2, "3", 3, "4", 4, "5", 5, "6", 6, "7", 7, "8", 8, "9", 9, "0", 10))

LShift & LButton::Send("+{LButton}")
^Space::ime.ToggleMode("sp")
^g::ime.Clear()
^+\:: {
    Sleep(200)
    Reload()
}

#SuspendExempt
^\:: {
    if A_IsSuspended
        Suspend(false)
    else {
        ime.SetMode("")
        Suspend(true)
    }
}
#SuspendExempt False

#HotIf ime.mode = "sp" && !ime.candidates.Length
,::SendText("，")
.::SendText("。")

#HotIf ime.mode = "sp"
/::SendText("、")
+/::SendText("？")
[::SendText("「")
]::SendText("」")
+[::SendText("『")
+]::SendText("』")
\::SendText("・")
+\::SendText("々")
+SC027::SendText("：")
+'::Send("“”{Left}")
+1::SendText("！")
+2::SendText("―")
+6::SendText("……")
+7::SendText("——")
+8::SendText("＊")
+9::SendText("【")
+0::SendText("】")
-::SendText("ー")
+-::SendText("－")
+SC029::SendText("～")
+,::SendText("《")
+.::SendText("》")
#HotIf

#HotIf WinActive(A_ScriptName)
~^s:: {
    Sleep(200)
    Reload()
}
#HotIf
