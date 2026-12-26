#Requires AutoHotkey v2.0

global DeadKeyMode := false
#HotIf DeadKeyMode

;; cantonese character: ü ä à á ñ ê ģ ķ ó ò õ ö ú é è í ù û ÿ ý ø æ

#o::Send("{ò}")
#a::Send("{á}")
#n::Send("{ñ}")
#v::Send("{ü}")
#u::Send("{ù}")
#k::Send("{ķ}")
#g::Send("{ģ}")
#e::Send("{è}")
#i::Send("{í}")
#f::Send("{ö}")
#j::Send("{ê}")
:?C*:``a::à
:?C*:``i::ì
:?C*:``e::è
:?C*:``o::ò
:?C*:``u::ù
:?C*:``A::À
:?C*:``I::Ì
:?C*:``E::È
:?C*:``O::Ò
:?C*:``U::Ù
:?C*:``y::ỳ
:?C*:``Y::Ỳ

:?C*:^ :: ; Turn ^{Space} into neutral ^, else ^ will be used in next vowel.
{
global
    Send("{^}{Space}{BackSpace}")
Return
}

:?C*:^a::â
:?C*:^i::î
:?C*:^e::ê
:?C*:^o::ô
:?C*:^u::û
:?C*:^A::Â
:?C*:^I::Î
:?C*:^E::Ê
:?C*:^O::Ô
:?C*:^U::Û


:?C*:`" :: ; Turn "{Space} into neutral ", else " will be used in next vowel.
{
global
    Send("+{'}{Space}{BackSpace}")
Return
}

:?C*:`"a::ä
:?C*:`"i::ï
:?C*:`"e::ë
:?C*:`"o::ö
:?C*:`"u::ü
:?C*:`"A::Ä
:?C*:`"I::Ï
:?C*:`"E::Ë
:?C*:`"O::Ö
:?C*:`"U::Ü
:?C*:`"y::ÿ
:?C*:`"Y::Ÿ

:?C*:' :: ; Turn '{Space} into neutral ', else ' will be used in next vowel.
{
global
    Send("{'}{Space}{BackSpace}")
Return
}

:?C*:`'a::á
:?C*:`'i::í
:?C*:`'e::é
:?C*:`'o::ó
:?C*:`'u::ú
:?C*:`'A::Á
:?C*:`'I::Í
:?C*:`'E::É
:?C*:`'O::Ó
:?C*:`'U::Ú
:?C*:`'y::ý
:?C*:`'Y::Ý

:?C*:ng`;::ñ
:?C*:NG`;::Ñ
:?C*:c`;::ç
:?C*:C`;::Ç
:?C*:ss`;::ß
:?C*:ae`;::æ
:?C*:AE`;::Æ
:?C*:oe`;::œ
:?C*:OE`;::Œ
:?C*:eo`;::ø
:?C*:EO`;::Ø
:?C*:g`;::ģ
:?C*:G`;::Ģ
:?C*:k`;::ķ 
:?C*:K`;::Ķ 

#HotIf

ToggleDeadKeyMode()
{
    global DeadKeyMode
  DeadKeyMode :=!DeadKeyMode
  ToolTip("DeadKeyMode: " . (DeadKeyMode ? "Enable" : "Disable"), , , 13)
  SetTimer(() => ToolTip(,,, 13), -1000)
  Return 
}
