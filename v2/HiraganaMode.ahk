#Requires AutoHotkey v2.0
global HiraganaMode := False
;; 有顺序依赖,长的在前
#HotIf HiraganaMode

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
:?C*:-::ー
:?C*:.::。
:?C*:,::、
:?C*:/::・
#HotIf

ToggleHiraganaMode() {
    global HiraganaMode
    HiraganaMode :=!HiraganaMode
    ToolTip("HiraganaMode: " . (HiraganaMode ? "Enable" : "Disable"), , , 13)
    SetTimer(() => ToolTip(,,, 13), -1000)
    KatakanaMode := false
    Return
}
