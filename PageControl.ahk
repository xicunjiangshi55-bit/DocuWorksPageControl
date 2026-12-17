
#Requires AutoHotkey v2.0
#SingleInstance Force

ShowFocusInfo() {
    focused := "取得できません"
    caretInfo := "取得できません"

    try {
        focused := ControlGetFocus("A")
        if (focused = "")
            focused := "フォーカス情報なし"
    }

    try {
        if CaretGetPos(&x, &y) {
            caretInfo := "取得成功  X=" x "  Y=" y
        } else {
            caretInfo := "カーソル取得失敗"
        }
    }

    title := WinGetTitle("A")
    class := WinGetClass("A")

    MsgBox(
        "ウィンドウ：" title
        "`nウィンドウクラス：" class
        "`nフォーカス：" focused
        "`n文字カーソル：" caretInfo,
        "DocuWorks入力状態の確認"
    )
}

#HotIf WinActive("DocuWorks")

vkDB::ShowFocusInfo()
vkDD::ShowFocusInfo()

; マウスサイドボタンは通常どおりページ送り
XButton1::Send "{PgUp}"
XButton2::Send "{PgDn}"

#HotIf
