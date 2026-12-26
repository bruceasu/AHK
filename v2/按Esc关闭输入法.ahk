#Requires AutoHotkey v2.0
;; ======================================
;; 按Esc关闭输入法
;; ======================================

~esc::
{
global


Send("{ESC}")


; 下方代码可只保留一个
;
SwitchIME(0x04090409) ; 英语(美国) 美式键盘

SwitchIME(0x08040804)  ; 中文(中国) 简体中文-美式键盘


return
}

SwitchIME(dwLayout){

    HKL := DllCall("LoadKeyboardLayoutW", "Str", Format("{:08X}", dwLayout), "UInt", 1, "Ptr")

    ctl := ControlGetClassNN(ControlGetFocus("A"))

    ErrorLevel := SendMessage(0x50, 0, HKL, ctl, "A")

}
