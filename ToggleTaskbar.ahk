#t::  ; Win + T hotkey
    ; Find the taskbar window
    DetectHiddenWindows, On
    Taskbar := WinExist("ahk_class Shell_TrayWnd")

    ; Check current visibility
    WinGet, Style, Style, ahk_id %Taskbar%
    
    if (Style & 0x10000000)  ; WS_VISIBLE flag
    {
        ; Hide taskbar
        WinHide, ahk_id %Taskbar%
        ; Also hide the Start button
        WinHide, Start ahk_class Button
    }
    else
    {
        ; Show taskbar
        WinShow, ahk_id %Taskbar%
        ; Show the Start button
        WinShow, Start ahk_class Button
    }
return
