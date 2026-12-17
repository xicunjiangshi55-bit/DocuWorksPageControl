#Requires AutoHotkey v2.0
#SingleInstance Force

; DocuWorks Viewer使用中のみ有効

#HotIf WinActive("DocuWorks")

; 「 キー：前ページ
vkDB::Send "{PgUp}"

; 」キー：次ページ
vkDD::Send "{PgDn}"

; マウスサイドボタン：前ページ
XButton1::Send "{PgUp}"

; マウスサイドボタン：次ページ
XButton2::Send "{PgDn}"

#HotIf
