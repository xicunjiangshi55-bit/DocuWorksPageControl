
#Requires AutoHotkey v2.0
#SingleInstance Force

; DocuWorksで文字入力欄にフォーカスがある場合は
; 「」「」キーを横取りしない

IsTextInputFocused() {
    try {
        focused := ControlGetFocus("A")
        if (focused = "")
            return false

        ; 標準的な文字入力コントロール
        return InStr(focused, "Edit")
            || InStr(focused, "RichEdit")
    } catch {
        return false
    }
}

; ページ送りキー
#HotIf WinActive("DocuWorks") && !IsTextInputFocused()

vkDB::Send "{PgUp}"
vkDD::Send "{PgDn}"

#HotIf

; マウスサイドボタン
#HotIf WinActive("DocuWorks")

XButton1::Send "{PgUp}"
XButton2::Send "{PgDn}"

#HotIf
