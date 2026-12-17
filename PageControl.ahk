
#Requires AutoHotkey v2.0
#SingleInstance Force

ShowFocusInfo() {
    hwnd := 0
    controlClass := "取得できません"

    try {
        hwnd := ControlGetFocus("A")
        if (hwnd) {
            controlClass := ControlGetClassNN(hwnd)
        } else {
            controlClass := "フォーカスなし"
        }
    }

    title := WinGetTitle("A")
    class := WinGetClass("A")

    MsgBox(
        "ウィンドウ：" title
        "`nウィンドウクラス：" class
        "`nフォーカスHWND：" hwnd
        "`nフォーカス先クラス：" controlClass,
        "DocuWorks詳細確認"
    )
}

#HotIf WinActive("DocuWorks")

vkDB::ShowFocusInfo()
vkDD::ShowFocusInfo()

#HotIf
