#Requires AutoHotkey v2.0
#Warn Unreachable, Off
; ==============================================
; windows音量调整脚本（ToolTip版）
; ==============================================
; alt+左/右：音量最小/最大
; alt+上/下：音量±5
; ctrl+alt+上/下：音量±1（用得较少）
CoordMode("ToolTip", "Screen")

^!Up::   ;音量+1
^!Down:: ;音量-1
!Up::    ;音量+5
!Down::HK4_Down()  ;音量-5
Return

!Left::  ;静音
!Right::HK6_Right() ;音量最大
hyl_VolumeMinMax:
hyl_VolumeMinMax()
Return

hyf_SoundSetWaveVolume(mode, n)
{ ;mode为"+"或"-"
    soundSave := SoundGetVolume()
    soundSave := Round(soundSave)
    If (n = 5 && (numMod := Mod(Floor(soundSave), 5))) ;调整到5的倍数
        soundSave -= numMod
    If (mode = "+")
    {
        soundNow := Floor(soundSave) + n
        If (soundNow > 100)
        {
            hyf_tooltip("音量+  100", 1, 0, A_ScreenWidth-1, A_ScreenHeight)
            Return
        }
    }
    Else
    {
        soundNow := Floor(soundSave) - n
        If (soundNow < 0)
        {
            hyf_tooltip("音量-  0", 1, 0, A_ScreenWidth-1, A_ScreenHeight)
            Return
        }
    }
    SoundSetVolume(soundNow)
    hyf_tooltip("音量" . mode . "  " . soundNow, 1, 0, A_ScreenWidth-1, A_ScreenHeight)
    Return
}

hyf_tooltip(str, t := 1, ExitScript := 0, x := "", y := "")  ;提示t秒并自动消失
{
    t *= 1000
    ToolTip(str, x, y)
    SetTimer(hyf_removeToolTip, -t)
    If ExitScript
    {
        myGui := Gui()
        Try myGui.Destroy()
        Exit()
    }
}

hyf_removeToolTip() ;清除ToolTip
{
    ToolTip()
}

;###############  V1toV2 FUNCS  ###############
HK4_Down() {
global
soundAdd := InStr(A_ThisHotkey, "^") ? 1 : 5
If InStr(A_ThisHotkey, "Up")
    hyf_SoundSetWaveVolume("+", soundAdd)
Else
    hyf_SoundSetWaveVolume("-", soundAdd)
Return
}
HK6_Right() {
global
hyl_VolumeMinMax()
}
hyl_VolumeMinMax() {
global
soundAdd := InStr(A_ThisHotkey, "Left") ? 0 : 100
SoundSetVolume(soundAdd)
hyf_tooltip("音量  " . soundAdd, 1, 0, A_ScreenWidth-1, A_ScreenHeight)
Return
}
