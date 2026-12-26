#Requires AutoHotkey v2.0

global KatakanaMode := False
#HotIf KatakanaMode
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

:?C*:xtu::ッ
:?C*:xtsu::ッ
:?C*:xya::ャ
:?C*:xyu::ュ
:?C*:xyo::ョ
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
:?C*:-::ー
:?C*:.::。
:?C*:,::、
:?C*:/::・

#HotIf


ToggleKatanaMode()
{
    global KatakanaMode
    KatakanaMode := !KatakanaMode
    ToolTip("KatakanaMode: " . (KatakanaMode ? "Enable" : "Disable"), , , 13)
    SetTimer(() => ToolTip(,,, 13), -1000)
    HiraganaMode := false
    Return 
}
