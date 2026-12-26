#Requires AutoHotkey v2.0
#Include sp-table.ahk

ime := DoublePinyin(LoadFullSpTable(), Map("sp", "cn1.png", "HiraganaMode", "h.png",
    "KatakanaMode", "k.png", "CantoneseMode", "latin.png"), "CantoneseMode", 220, 1600, 158, true)
ime.returnToCantoneseCode := "oio"
ime.RegisterKeys(Map("Space", 1, "SC027", 2, ",", 3, ".", 4,
    "1", 1, "2", 2, "3", 3, "4", 4, "5", 5, "6", 6, "7", 7, "8", 8, "9", 9, "0", 10))

^7::ime.ToggleMode("HiraganaMode", true)
^8::ime.ToggleMode("KatakanaMode", true)
^9::ime.ToggleMode("CantoneseMode", true)
!'::ime.ToggleMode("sp", true)
^\:: {
    Sleep(200)
    Reload()
}

#SuspendExempt
#\:: {
    if A_IsSuspended {
        Suspend(false)
        ime.UpdateIcon()
    } else {
        ime.Clear()
        ime.HideIcon()
        Suspend(true)
    }
}
#SuspendExempt False

LShift & LButton::Send("+{LButton}")
;{{{HiraganaMode
#HotIf (ime.mode = "HiraganaMode")
:?C*:kya::きゃ
:?C*:kyu::きゅ
:?C*:kyo::きょ

:?C*:gya::ぎゃ
:?C*:gyu::ぎゅ
:?C*:gyo::ぎょ

:?C*:sha::しゃ
:?C*:shu::しゅ
:?C*:sho::しょ

:?C*:jya::じゃ
:?C*:jyu::じゅ
:?C*:jyo::じょ

:?C*:cha::ちゃ
:?C*:chu::ちゅ
:?C*:cho::ちょ

:?C*:nya::にゃ
:?C*:nyu::にゅ
:?C*:nyo::にょ

:?C*:hya::ひゃ
:?C*:hyu::ひゅ
:?C*:hyo::ひょ

:?C*:bya::びゃ
:?C*:byu::びゅ
:?C*:byo::びょ

:?C*:pya::ぴゃ
:?C*:pyu::ぴゅ
:?C*:pyo::ぴょ

:?C*:mya::みゃ
:?C*:myu::みゅ
:?C*:myo::みょ

:?C*:rya::りゃ
:?C*:ryu::りゅ
:?C*:ryo::りょ



:?C*:ka::か
:?C*:ki::き
:?C*:ku::く
:?C*:ke::け
:?C*:ko::こ

:?C*:sa::さ
:?C*:si::し
:?C*:su::す
:?C*:se::せ
:?C*:so::そ

:?C*:ta::た
:?C*:ti::ち
:?C*:tu::つ
:?C*:te::て
:?C*:to::と

:?C*:na::な
:?C*:ni::に
:?C*:nu::ぬ
:?C*:ne::ね
:?C*:no::の

:?C*:ha::は
:?C*:hi::ひ
:?C*:fu::ふ
:?C*:hu::ふ
:?C*:he::へ
:?C*:ho::ほ

:?C*:ma::ま
:?C*:mi::み
:?C*:mu::む
:?C*:me::め
:?C*:mo::も

:?C*:ra::ら
:?C*:ri::り
:?C*:ru::る
:?C*:re::れ
:?C*:ro::ろ

:?C*:ya::や
:?C*:yu::ゆ
:?C*:yo::よ

:?C*:wa::わ
:?C*:wo::を
:?C*:wo::を
:?C*:nn::ん

:?C*:ga::が
:?C*:gi::ぎ
:?C*:gu::ぐ
:?C*:ge::げ
:?C*:go::ご

:?C*:za::ざ
:?C*:ji::じ
:?C*:zi::じ
:?C*:zu::ず
:?C*:ze::ぜ
:?C*:zo::ぞ

:?C*:da::だ
:?C*:de::で
:?C*:do::ど

:?C*:ba::ば
:?C*:bi::び
:?C*:bu::ぶ
:?C*:be::べ
:?C*:bo::ぼ

:?C*:pa::ぱ
:?C*:pi::ぴ
:?C*:pu::ぷ
:?C*:pe::ぺ
:?C*:po::ぽ


:?C*:xt::っ
:?C*:xa::ぁ
:?C*:xi::ぃ
:?C*:xu::ぅ
:?C*:xe::ぇ
:?C*:xo::ぉ

:?C*:tx::っ
:?C*:ax::ぁ
:?C*:ix::ぃ
:?C*:ux::ぅ
:?C*:ex::ぇ
:?C*:ox::ぉ

:?C*:a::あ
:?C*:i::い
:?C*:u::う
:?C*:e::え
:?C*:o::お

#HotIf
;}}}

#HotIf (ime.mode = "KatakanaMode")
;{{{ KatakanaMode定义
:?C*:uri::ウィ
:?C*:ure::ウェ
:?C*:uro::ウォ
:?C*:she::シェ
:?C*:jye::ジェ
:?C*:che::チェ
:?C*:tei::ティ
:?C*:tyu::テュ
:?C*:dei::ディ
:?C*:dyu::デュ
:?C*:tou::トゥ
:?C*:dou::ドゥ
:?C*:fa::ファ
:?C*:fi::フィ
:?C*:fe::フェ
:?C*:fo::フォ

:?C*:kya::キャ
:?C*:kyu::キュ
:?C*:kyo::キョ

:?C*:gya::ギャ
:?C*:gyu::ギュ
:?C*:gyo::ギョ

:?C*:sha::シャ
:?C*:shu::シュ
:?C*:sho::ショ

:?C*:ja::ジャ
:?C*:ju::ジュ
:?C*:jo::ジョ

:?C*:cha::チャ
:?C*:chu::チュ
:?C*:cho::チョ

:?C*:nya::ニャ
:?C*:nyu::ニュ
:?C*:nyo::ニョ

:?C*:hya::ヒャ
:?C*:hyu::ヒュ
:?C*:hyo::ヒョ

:?C*:bya::ビャ
:?C*:byu::ビュ
:?C*:byo::ビョ

:?C*:pya::ピャ
:?C*:pyu::ピュ
:?C*:pyo::ピョ

:?C*:mya::ミャ
:?C*:myu::ミュ
:?C*:myo::ミョ

:?C*:rya::リャ
:?C*:ryu::リュ
:?C*:ryo::リョ



:?C*:xke::ヶ
:?C*:xka::ヵ
:?C*:xyu::ュ
:?C*:xwa::ヮ
:?C*:xwi::ヸ

:?C*:ka::カ
:?C*:ki::キ
:?C*:ku::ク
:?C*:ke::ケ
:?C*:ko::コ

:?C*:sa::サ
:?C*:shi::シ
:?C*:si::シ
:?C*:su::ス
:?C*:se::セ
:?C*:so::ソ

:?C*:ta::タ
:?C*:chi::チ
:?C*:ti::チ
:?C*:tsu::ツ
:?C*:tu::ツ
:?C*:te::テ
:?C*:to::ト

:?C*:na::ナ
:?C*:ni::ニ
:?C*:nu::ヌ
:?C*:ne::ネ
:?C*:no::ノ

:?C*:ha::ハ
:?C*:hi::ヒ
:?C*:fu::フ
:?C*:he::ヘ
:?C*:ho::ホ

:?C*:ma::マ
:?C*:mi::ミ
:?C*:mu::ム
:?C*:me::メ
:?C*:mo::モ

:?C*:ra::ラ
:?C*:ri::リ
:?C*:ru::ル
:?C*:re::レ
:?C*:ro::ロ

:?C*:ya::ヤ
:?C*:yu::ユ
:?C*:yo::ヨ

:?C*:wa::ワ
:?C*:wi::ヰ
:?C*:we::ヱ
:?C*:wo::ヲ
:?C*:nn::ン

:?C*:ga::ガ
:?C*:gi::ギ
:?C*:gu::グ
:?C*:ge::ゲ
:?C*:go::ゴ

:?C*:za::ザ
:?C*:ji::ジ
:?C*:zi::ジ
:?C*:zu::ズ
:?C*:ze::ゼ
:?C*:zo::ゾ

:?C*:da::ダ
:?C*:di::ヂ
:?C*:du::ヅ
:?C*:de::デ
:?C*:do::ド

:?C*:ba::バ
:?C*:bi::ビ
:?C*:bu::ブ
:?C*:be::ベ
:?C*:bo::ボ

:?C*:pa::パ
:?C*:pi::ピ
:?C*:pu::プ
:?C*:pe::ペ
:?C*:po::ポ


:?C*:xa::ァ
:?C*:xi::ィ
:?C*:xu::ゥ
:?C*:xe::ェ
:?C*:xo::ォ


:?C*:ax::ァ
:?C*:ix::ィ
:?C*:ux::ゥ
:?C*:ex::ェ
:?C*:ox::ォ

:?C*:a::ア
:?C*:i::イ
:?C*:u::ウ
:?C*:e::エ
:?C*:o::オ
:?C*:-::ｰ
#HotIf
;}}}

; {{{ Cantonese Keyboard Layout
;; cantonese character: ü ä à á ñ ê ģ ķ ó ò õ ö ú é è í ù û ÿ ý ø æ
#HotIf (ime.mode = "CantoneseMode")
:?C*:hz`;::ime.ToggleMode("sp", true)
:?C*:ung::ùng
:?C*:uk::ùk
:?C*:ing::ìng
:?C*:ik::ìk
:?C*:aa::á
:?C*:ng`;::ñ
:?C*:ou::òu
:?C*:eo::ê
:?C*:eu::ö
:?C*:gw::ģ
:?C*:kw::ķ
:?C*:ei::èi
:?C*:v`;::ü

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

:?C*:^ ::Send("{^}{Space}{BackSpace}")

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


:?C*:`" ::Send("+{'}{Space}{BackSpace}")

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

:?C*:' ::Send("{'}{Space}{BackSpace}")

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

:?C*:`'c::ç
:?C*:`'C::Ç
:?C*:ss\::ß
:?C*:ae\::æ
:?C*:AE\::Æ
:?C*:oe\::œ
:?C*:OE\::Œ
#HotIf
;}}}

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

#HotIf ime.mode = "sp" && !ime.candidates.Length
Space::Send("{Space}")

#HotIf ime.mode = "sp"
Space & q::SendText("◀")
Space & w::SendText("▼")
Space & e::SendText("▲")
Space & r::SendText("▶")
Space & t::SendText("☑")
Space & y::SendText("□")
Space & p::SendText("≪")
Space & a::SendText("←")
Space & s::SendText("↓")
Space & d::SendText("↑")
Space & f::SendText("→")
Space & g::SendText("✔")
Space & h::SendText("✘")
Space & z::SendText("☜")
Space & x::SendText("☟")
Space & c::SendText("☝")
Space & v::SendText("☞")
Space & n::SendText("≫")
Space & m::SendText("※")
Space & u::ime.Clear()
Space & i::Send(GetKeyState("Shift") ? "+{Up}" : "{Up}")
Space & j::Send(GetKeyState("Shift") ? "+{Left}" : "{Left}")
Space & k::Send(GetKeyState("Shift") ? "+{Down}" : "{Down}")
Space & l::Send(GetKeyState("Shift") ? "+{Right}" : "{Right}")
Space & o::SendText("|")
Space & [::Send("{PgDn}")
Space & ]::Send("{PgUp}")
#HotIf
