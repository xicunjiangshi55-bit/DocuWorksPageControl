
#Requires AutoHotkey v2.0
#SingleInstance Force

IsTextInputFocused() {
    win := WinExist("A")
    if !win
        return true

    tid := DllCall("GetWindowThreadProcessId", "Ptr", win, "Ptr", 0, "UInt")

    size := (A_PtrSize = 8) ? 72 : 48
    buf := Buffer(size, 0)
    NumPut("UInt", size, buf, 0)

    if !DllCall("GetGUIThreadInfo", "UInt", tid, "Ptr", buf, "Int")
        return true

    focus := NumGet(buf, A_PtrSize = 8 ? 16 : 12, "Ptr")

    if !focus
        return false

    try {
        focusClass := WinGetClass(focus)
    } catch {
        return true
    }

    return StrLower(focusClass) = "richedit20w"
}

; 通常表示中のみ「」でページ送り
#HotIf WinActive("DocuWorks") && !IsTextInputFocused()

vkDB::Send "{PgUp}"
vkDD::Send "{PgDn}"

#HotIf

; マウスボタンは常にページ送り
#HotIf WinActive("DocuWorks")

XButton1::Send "{PgUp}"
XButton2::Send "{PgDn}"

#HotIf
