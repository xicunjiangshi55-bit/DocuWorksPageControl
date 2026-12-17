
#Requires AutoHotkey v2.0
#SingleInstance Force

#HotIf WinActive("DocuWorks")

vkDB::Send "{PgUp}"
vkDD::Send "{PgDn}"

XButton1::Send "{PgUp}"
XButton2::Send "{PgDn}"

#HotIf
