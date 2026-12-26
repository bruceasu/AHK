# AHK
for my ahk script

## AutoHotkey v2

安裝 AutoHotkey v2 後，直接執行 [`v2/`](v2/) 入面所需嘅腳本。原有 AutoHotkey v1 腳本放喺 [`v1/`](v1/)，v1 雙拼腳本放喺 [`v1/双拼输入法/`](v1/双拼输入法/)。

### 雙拼輸入法

由 [`v2/双拼输入法/`](v2/双拼输入法/) 揀一個入口執行。

| 入口 | 模式切換 | 候選選字 |
| --- | --- | --- |
| [`mysp.ahk`](v2/双拼输入法/mysp.ahk) | 預設粵語。 `Alt+'` 切換雙拼，`Ctrl+7`、`Ctrl+8`、`Ctrl+9` 分別切換平假名、片假名同粵語。 | `Space`、`;`、`,`、`.` 揀第 1 至 4 個候選，`1` 至 `0` 揀第 1 至 10 個。 |
| [`sp-im.ahk`](v2/双拼输入法/sp-im.ahk) | `Ctrl+Space` 切換雙拼，`Ctrl+G` 清空目前編碼。 | `Space`、`;`、`,`、`.` 或數字鍵。 |
| [`AutoHotkeyU32.ahk`](v2/双拼输入法/AutoHotkeyU32.ahk) 或 [`AutoHotkeyU32 - 副本.ahk`](v2/双拼输入法/AutoHotkeyU32%20-%20副本.ahk) | `左 Shift` 切換雙拼。 | `Space`、`,`、`.` 揀第 1 至 3 個候選。 |

輸入期間可用 `Backspace` 刪一碼，或者按 `Enter` 原樣輸出編碼。同一時間只需執行一個輸入法入口。v2 版沿用原有 [圖示](双拼输入法/)，請保留兩個目錄喺同一個專案入面。


keyboard layouts
- norman
- dvorak


Ctrl、Alt、Shift 在 AHK 怎么表示？
- WIN的符号是 #
- Ctrl 的符号是 ^
- Alt 的符号是 !
- Shift 的符号是 +


```
; IMPORTANT INFO ABOUT GETTING STARTED: Lines that start with a
; semicolon, such as this one, are comments.  They are not executed.

; This script has a special filename and path because it is automatically
; launched when you run the program directly.  Also, any text file whose
; name ends in .ahk is associated with the program, which means that it
; can be launched simply by double-clicking it.  You can have as many .ahk
; files as you want, located in any folder.  You can also run more than
; one ahk file simultaneously and each will get its own tray icon.

; SAMPLE HOTKEYS: Below are two sample hotkeys.  The first is Win+Z and it
; launches a web site in the default browser.  The second is Control+Alt+N
; and it launches a new Notepad window (or activates an existing one).  To
; try out these hotkeys, run AutoHotkey again, which will load this file.


;; Ctrl、Alt、Shift 在 AHK 怎么表示？
;; WIN的符号是 #
;; Ctrl 的符号是 ^
;; Alt 的符号是 !
;; Shift 的符号是 +
;;&	&可用在两个按键（包括鼠标按键）之间来组合它们成为一个自定义的热键。详细说明请看 下面。
;;<	使用成对按键（如Alt、Ctrl、Win）中左边的一个。例如<!a 和 !a 差不多，但是<!a是只有当按下左边的那个Alt时才会触;;发热键。此功能不支持Windows 95/98/ME。
;;>	使用成对按键（如Alt、Ctrl、Win）中右边的一个。同上，此功能不支持 Windows 95/98/ME。
;;<^>!	AltGr。如果您的键盘布局中AltGr键代替了右边的Alt键，这一系列的符号就是用来表示AltGr键的(仅支持Windows ;;NT/2k/XP或更高级版本)。例如：
;;<^>!m::MsgBox 您按了AltGr+m.
;;<^<!m::MsgBox 您按了左边的Control+左边的Alt+m.
;;*	通配符：只要包含有指定调节键的按键被按下即触发热键，经常用在 映射（Remap） 按键或按钮的时候。例如：
;;*#c::Run Calc.exe ; Win+C, Shift+Win+C, Ctrl+Win+C等等，只要有Win+C即触发热键。

;; ~	如果自定义的热键和系统/程序原有的热键相同，则这些热键同时触发。在以下的两个例子里，当用户按下鼠标右键后，自定义的热键功能和系统/程序原有的右键菜单将同时触发：
;; ~RButton::MsgBox 您按下了鼠标右键
;; ~RButton & C::MsgBox 您按下了C键和鼠标右键
;; $	此符号只有当脚本使用 Send（发送） 命令发送的按键正好包含有热键本身的时候才会用到。在不同的系统上使用$前缀运行起来会有一些变化：

```