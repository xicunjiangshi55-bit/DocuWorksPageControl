
#Requires AutoHotkey v2.0
#SingleInstance Force

ShowFocusInfo() {
    hwnd := 0
    className := "取得できません"
    classNN := "取得できません"

    try {
        hwnd := ControlGetFocus("A")
    } catch {
        hwnd := 0
    }

    if (hwnd) {
        try {
            className := WinGetClass(hwnd)
        } catch {
            className := "取得失敗"
        }

        try {
            classNN := ControlGetClassNN(hwnd)
        } catch {
            classNN := "取得失敗"
        }
    } else {
        className := "フォーカスなし"
        classNN := "フォーカスなし"
    }

    MsgBox(
        "フォーカスHWND：" hwnd
        "`nウィンドウクラス：" WinGetClass("A")
        "`nフォーカス先クラス：" className
        "`nフォーカス先ClassNN：" classNN,
        "DocuWorks詳細確認"
    )
}

#HotIf WinActive("DocuWorks")

vkDB::ShowFocusInfo()
vkDD::ShowFocusInfo()

#HotIf
