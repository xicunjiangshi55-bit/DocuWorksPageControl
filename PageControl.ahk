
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

    caret := NumGet(buf, A_PtrSize = 8 ? 48 : 28, "Ptr")

    return !caret
}

#HotIf WinActive("DocuWorks") && !IsTextInputFocused()

vkDB::Send "{PgUp}"
vkDD::Send "{PgDn}"

XButton1::Send "{PgUp}"
XButton2::Send "{PgDn}"

#HotIf
