F9::
    ; Step 1: Copy selected text
    Send ^c
    Sleep 300
    ClipWait, 1
    if (ErrorLevel) {
        MsgBox, No text copied!
        return
    }

    ; Step 2: Check if Chrome is running
    Process, Exist, chrome.exe
    if (ErrorLevel = 0)
    {
        ; Not running: launch Chrome
        Run, chrome.exe
        WinWait, ahk_exe chrome.exe, , 5
        if (ErrorLevel) {
            MsgBox, Chrome did not launch in time.
            return
        }
    }

    ; Step 3: Activate ONLY Google Chrome (not ChatGPT)
    SetTitleMatchMode, 2
    WinGet, idList, List, ahk_exe chrome.exe
    Loop, %idList%
    {
        this_id := idList%A_Index%
        WinGetTitle, winTitle, ahk_id %this_id%
        if InStr(winTitle, "ChatGPT") {
            continue  ; Skip ChatGPT desktop app window
        }
        WinActivate, ahk_id %this_id%
        WinWaitActive, ahk_id %this_id%
        break
    }

    ; Step 4: Focus address bar and paste
    Sleep 300
    Send ^l
    Sleep 100
    Send ^v
    Sleep 100
    Send {Enter}
return
