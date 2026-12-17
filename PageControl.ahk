
#Requires AutoHotkey v2.0
#SingleInstance Force

ShowFocusInfo() {
    win := WinExist("A")
    tid := DllCall("GetWindowThreadProcessId", "Ptr", win, "Ptr", 0, "UInt")

    size := (A_PtrSize = 8) ? 72 : 48
    buf := Buffer(size, 0)
    NumPut("UInt", size, buf, 0)

    result := DllCall("GetGUIThreadInfo", "UInt", tid, "Ptr", buf, "Int")

    if (!result) {
        MsgBox("GUI情報を取得できませんでした。")
        return
    }

    focus := NumGet(buf, 8, "Ptr")
    caret := NumGet(buf, A_PtrSize = 8 ? 48 : 28, "Ptr")
    flags := NumGet(buf, 4, "UInt")

    try {
        caretClass := caret ? WinGetClass(caret) : "なし"
    } catch {
        caretClass := "取得失敗"
    }

    MsgBox(
        "GUI flags：" flags
        "`nフォーカスHWND：" focus
        "`n文字カーソルHWND：" caret
        "`n文字カーソルのクラス：" caretClass,
        "DocuWorksカーソル詳細"
    )
}

#HotIf WinActive("DocuWorks")
vkDB::ShowFocusInfo()
vkDD::ShowFocusInfo()
#HotIf
