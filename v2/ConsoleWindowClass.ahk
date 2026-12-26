#Requires AutoHotkey v2.0
; =====================================
; cmd 支持 ^c
; =====================================
/*
#IfWinActive ahk_class ConsoleWindowClass
^v::
send %Clipboard%
return
*/

#HotIf WinActive("ahk_class ConsoleWindowClass")

^l::Send("cls{Enter}") ;清除屏幕
^u::Send("^{Home}") ;删除当前行光标前内容
^k::Send("^{End}") ;删除当前行光标后内容
^a::Send("{Home}") ;转到行首
^e::Send("{End}") ;转到行尾
^p::Send("{Up}") ;上一个命令
^n::Send("{Down}") ;下一个命令
^b::Send("{Left}") ;转到前一个字符
^f::Send("{Right}") ;转到后一个字符
^d::Send("{Delete}") ;删除后一个字符
^v::Send(A_Clipboard) ;粘贴
!b::Send("^{Left}") ;前一个单词
!f::Send("^{Right}") ;后一个单词
Return
