; Press F8 to send selected text to ChatGPT Desktop App
F8::
    Send ^c
    Sleep 200

    ; Try to activate ChatGPT Desktop Window by exe or class
    IfWinExist, ChatGPT ahk_class Chrome_WidgetWin_1

    {
        WinActivate
        WinWaitActive, ChatGPT ahk_class Chrome_WidgetWin_1
        Sleep 300
        Send ^v
        Sleep 100
        Send {Enter}
    }
    else
    {
        MsgBox, ChatGPT Desktop App not found!
    }
return
