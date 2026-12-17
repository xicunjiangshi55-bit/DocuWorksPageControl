#Requires AutoHotkey v2.0
#SingleInstance Force

; 対象ウィンドウ(DocuWorks Viewer)
; プロセス名が違う場合は Window Spy で確認して書き換えてください
IsDocuWorks() {
    try
        return InStr(WinGetProcessName("A"), "dw", false) = 1
    catch
        return false
}

; 文字入力中か判定
IsTyping() {
    try {
        cls := ControlGetClassNN(ControlGetFocus("A"))
        if InStr(cls, "Edit")
            return true
    }
    ; キャレットが表示されている = 文字入力中
    if (A_CaretX != "")
        return true
    return false
}

; 手動ON/OFF切り替え(保険): Pauseキー
global enabled := true
Pause:: {
    global enabled
    enabled := !enabled
    ToolTip enabled ? "ページ送り: ON" : "ページ送り: OFF"
    SetTimer () => ToolTip(), -1000
}

#HotIf enabled && IsDocuWorks() && !IsTyping()
vkDB::PgUp          ; 「
vkDD::PgDn          ; 」
XButton1::PgUp      ; マウス戻るボタン
XButton2::PgDn      ; マウス進むボタン
#HotIf
