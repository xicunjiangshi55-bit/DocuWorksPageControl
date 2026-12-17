#Requires AutoHotkey v2.0
#SingleInstance Force

global enabled := true

IsDocuWorks() {
    try
        return InStr(WinGetProcessName("A"), "dw", false) = 1
    catch
        return false
}

IsTyping() {
    try {
        cls := ControlGetClassNN(ControlGetFocus("A"))
        if InStr(cls, "Edit")
            return true
    }
    try {
        if (A_CaretX != "")
            return true
    }
    return false
}

ToggleEnabled(*) {
    global enabled
    enabled := !enabled
    ToolTip(enabled ? "ページ送り: ON" : "ページ送り: OFF")
    SetTimer(() => ToolTip(), -1000)
}
Hotkey("Pause", ToggleEnabled)

IsActive() {
    global enabled
    return enabled && IsDocuWorks() && !IsTyping()
}

#HotIf IsActive()
vkDB::PgUp
vkDD::PgDn
XButton1::PgUp
XButton2::PgDn
#HotIf
