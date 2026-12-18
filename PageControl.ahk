
#Requires AutoHotkey v2.0
#SingleInstance Force

ShowFocusInfo() {
    win := WinExist("A")
    tid := DllCall("GetWindowThreadProcessId", "Ptr", win, "Ptr", 0, "UInt")

    size := (A_PtrSize = 8) ? 72 : 48
    buf := Buffer(size, 0)
    NumPut("UInt", size, buf, 0)

    result := DllCall("GetGUIThreadInfo", "UInt", tid, "Ptr", buf, "Int")

    if !result {
        MsgBox("取得失敗")
        return
    }

    focus := NumGet(buf, A_PtrSize = 8 ? 16 : 12, "Ptr")
    caret := NumGet(buf, A_PtrSize = 8 ? 48 : 28, "Ptr")

    focusClass := "なし"
    caretClass := "なし"

    if focus {
        try {
            focusClass := WinGetClass(focus)
        } catch {
            focusClass := "取得失敗"
        }
    }

    if caret {
        try {
            caretClass := WinGetClass(caret)
        } catch {
            caretClass := "取得失敗"
        }
    }

    MsgBox(
        "フォーカスHWND：" focus
        "`nフォーカスクラス：" focusClass
        "`n文字カーソルHWND：" caret
        "`n文字カーソルクラス：" caretClass
    )
}

#HotIf WinActive("DocuWorks")
vkDB::ShowFocusInfo()
vkDD::ShowFocusInfo()
#HotIf
