#Requires AutoHotkey v2.0
;; ======================================
;; 按Esc关闭输入法
;; ======================================
;~esc::
	;Send, {ESC}
	; 下方代码可只保留一个
	;
	;SwitchIME(0x04090409) ; 英语(美国) 美式键盘
	;SwitchIME(0x08040804)  ; 中文(中国) 简体中文-美式键盘
;return

SwitchIME(dwLayout){
    HKL := DllCall("LoadKeyboardLayoutW", "Str", Format("{:08X}", dwLayout), "UInt", 1, "Ptr")
    ctl := ControlGetClassNN(ControlGetFocus("A"))
    ErrorLevel := SendMessage(0x50, 0, HKL, ctl, "A")
}

IME_GET(WinTitle:="")
;-----------------------------------------------------------
; IMEの状態の取得
;    対象： AHK v1.0.34以降
;   WinTitle : 対象Window (省略時:アクティブウィンドウ)
;   戻り値  1:ON 0:OFF
;-----------------------------------------------------------
{
    if (WinTitle = "")
        WinTitle := "A"
    hWnd := WinGetID(WinTitle)
    DefaultIMEWnd := DllCall("imm32\ImmGetDefaultIMEWnd", "Ptr", hWnd, "Ptr")
 
    ;Message : WM_IME_CONTROL  wParam:IMC_GETOPENSTATUS
    DetectSave := A_DetectHiddenWindows
    DetectHiddenWindows(true)
    ErrorLevel := SendMessage(0x283, 0x005, 0, , "ahk_id " DefaultIMEWnd)
    DetectHiddenWindows(DetectSave)
    Return ErrorLevel
}
