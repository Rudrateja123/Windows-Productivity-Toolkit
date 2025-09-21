#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
; =================================================================================
;                      Windows-Productivity-Toolkit
; =================================================================================
; This single script contains a collection of shortcuts, productivity tools,
; and UI enhancements for Windows power users.
;
; To activate, save this file and double-click it. An 'H' icon will appear
; in your system tray.
; Place a shortcut to this file in your Startup folder
; (`Win+Alt+S`) to run it automatically when your computer starts.
;
; Legend for Hotkeys;
; # = Win Key      ! = Alt Key      ^ = Ctrl Key      + = Shift Key
; ~ = Pass-through (hotkey doesn't block the key's native function)
; ::text:: = Hotstring (text replacement)
; =================================================================================

; --- Script Initializations (Auto-Execute Section) ---
OnClipboardChange("ClipboardChangeHandler") ; Register the function to monitor clipboard changes
global ClipHistory := {} ; Initialize an empty object to store clipboard history
global ClipHistoryIndex := 1
global PasteIndex := 0
return ; End of the auto-execute section


; =================================================================================
;                      1. Personal Information Hotstrings
; =================================================================================
; --- Academic Details ---
; Type 'fname' and press space to get your full name.
::fname::[Your Full Name]

; Type 'clg' and press space to get your college name.
::clg::[Your College Name]

; Type 'nclg' and press space to get your college academy name.
::nclg::[Your Academy Name]

; Type 'rlno' and press space to get your roll number.
::rlno::[Your Roll Number]

; --- Contact Details ---
; Type 'eml1' and press space for your primary email.
::eml1::[your-primary-email@example.com]

; Type 'eml2' and press space for your secondary email.
::eml2::[your-secondary-email@example.com]

; Type 'ph1' and press space for your primary phone number.
::ph1::[Your Primary Phone]

; Type 'ph2' and press space for your secondary phone number.
::ph2::[Your Secondary Phone]

; --- Addresses ---
; Type 'haddr' and press space for your home address.
::haddr::[Your Home Address]

; Type 'oaddr' and press space for your office address.
::oaddr::[Your Office/Work Address]


; =================================================================================
;                      2. Website & App Shortcuts
; =================================================================================
; --- Websites ---
; Press Win+Alt+C to open ChatGPT.
#!c::Run, https://chat.openai.com/

; Press Win+Alt+G to open Gemini AI.
#!g::Run, https://gemini.google.com/

; Press Win+Alt+E to open Gmail.
#!e::Run, https://mail.google.com/

; Press Win+Alt+H to open your GitHub.
#!h::Run, https://github.com/[Your-GitHub-Username]/

; --- System & Folders ---
; Press Win+Alt+S to open the Windows startup folder.
#!s::Run, shell:startup

; --- Applications ---
; Press Win+Alt+V to launch VS Code.
#!v::Run, "C:\Users\[Your-Username]\AppData\Local\Programs\Microsoft VS Code\Code.exe"


; =================================================================================
;                      3. Context-Aware Tools
; =================================================================================
; --- Popup Dictionary ---
; Select a word and press Alt+D to get its definition.
!d::
    ClipSaved := ClipboardAll
    Clipboard := ""
    SendInput, ^c
    ClipWait, 0.5 ; Increased wait time for more reliability
    if (ErrorLevel) {
        MsgBox, Failed to copy text. Please try again.
        Clipboard := ClipSaved
        return
    }
    word := Trim(Clipboard)
    if (word = "") {
        MsgBox, No word selected.
        Clipboard := ClipSaved
        return
    }
    url := "https://api.dictionaryapi.dev/api/v2/entries/en/" . word
    http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
    http.Open("GET", url, false)
    http.Send()
    response := http.ResponseText
    pos := InStr(response, """definition"":""")
    if (!pos) {
        MsgBox, No definition found for "%word%".
        Clipboard := ClipSaved
        return
    }
    def := SubStr(response, pos+14)
    def := SubStr(def, 1, InStr(def, """")-1)
    
    MouseGetPos, xpos, ypos
    
    Gui, Destroy
    Gui, +AlwaysOnTop -Caption +ToolWindow
    Gui, Margin, 10, 10
    Gui, Add, Text, w400 wrap, % word ": " def
    ypos -= 50
    Gui, Show, x%xpos% y%ypos% NoActivate, DictionaryPopup
    
    MouseGetPos, startX, startY
    SetTimer, CheckMouse, 100
    return


; --- Universal Text Case Converter ---
; Select text and press Ctrl+Alt+U to cycle through: lowercase -> Title Case -> UPPERCASE.
^!u::
    ClipSaved := ClipboardAll
    Clipboard := ""
    Send, ^c
    ClipWait, 0.5
    if (ErrorLevel) {
        Clipboard := ClipSaved
        return
    }

    text := Clipboard
    if (text = "") {
        Clipboard := ClipSaved
        return
    }

    new := CycleCase(text)   ; call our function

    ; Replace selection
    Clipboard := new
    ClipWait, 0.5
    Send, ^v

    ; Reselect pasted text
    len := StrLen(new)
    if (len > 0) {
        SendInput, {Shift Down}{Left %len%}{Shift Up}
    }

    Sleep, 100
    Clipboard := ClipSaved
return


;-------------------------
; Function: CycleCase
;-------------------------
CycleCase(str) {
    static state := 0  ; remembered across calls: 0=lower, 1=title, 2=upper

    if (state = 0) {
        StringLower, out, str
        state := 1
    } else if (state = 1) {
        StringLower, tmp, str
        StringUpper, out, tmp, T
        state := 2
    } else {
        StringUpper, out, str
        state := 0
    }
    return out
}


; --- Character & Word Count Tool ---
; Select text and press Ctrl+Alt+I to see word/character count.
^!i::
    ClipSaved := ClipboardAll
    Clipboard := ""
    SendInput, ^c
    ClipWait, 0.2
    if (ErrorLevel) {
        Clipboard := ClipSaved
        return
    }
    
    wordCount := 0
    if (Clipboard != "") {
        Loop, Parse, Clipboard, %A_Space%`n`r%A_Tab%
            wordCount += 1
    }
    
    charCount := StrLen(Clipboard)
    
    ToolTip, % "Words: " . wordCount . "`nChars: " . charCount
    SetTimer, RemoveToolTip, -2500
    
    Clipboard := ClipSaved
return


; =================================================================================
;                      4. Developer & Power User Tools
; =================================================================================
; --- Open Terminal in Current Folder ---
; In File Explorer, press Ctrl+Alt+T to open a terminal in the current path.
^!t::
    ; This hotkey only works when a File Explorer window is active.
    if WinActive("ahk_class CabinetWClass") or WinActive("ahk_class ExploreWClass")
    {
        ; This is a more reliable method using COM to get the path directly
        for window in ComObjCreate("Shell.Application").Windows
        {
            if (window.HWND = WinExist("A"))
            {
                path := window.Document.Folder.Self.Path
                break
            }
        }
        Run, cmd.exe, %path%
    }
return

; --- Temporary On-Screen Sticky Note ---
; Press Win+Alt+N to show or hide a temporary note.
#!n::
    global stickyNoteVisible
    if (stickyNoteVisible)
    {
        Gui, Sticky:Hide
        stickyNoteVisible := false
    }
    else
    {
        if WinExist("Temporary Sticky Note")
        {
             Gui, Sticky:Show
        }
        else
        {
             Gui, Sticky:+AlwaysOnTop -Caption +ToolWindow +Resize
             Gui, Sticky:Color, FFFFB0
             Gui, Sticky:Font, s12, Segoe UI
             Gui, Sticky:Add, Edit, w300 h200 vStickyNoteContent,
             Gui, Sticky:Show,, Temporary Sticky Note
        }
        stickyNoteVisible := true
    }
return

; =================================================================================
;                      5. Custom Launchers & Menus
; =================================================================================
; --- Personalized Quick-Launch Menu ---
; Press Win+Space to open your custom quick-launch menu.
#Space::
    Menu, QuickLaunchMenu, Add, VS Code, MenuHandler
    Menu, QuickLaunchMenu, Add, WindHawk, MenuHandler
    Menu, QuickLaunchMenu, Add, PowerToys, MenuHandler
    Menu, QuickLaunchMenu, Add  ; This is the correct way to add a separator line.
    Menu, QuickLaunchMenu, Add, Documents Folder, MenuHandler
    Menu, QuickLaunchMenu, Add, Downloads Folder, MenuHandler
    Menu, QuickLaunchMenu, Show
return

MenuHandler:
    if (A_ThisMenuItem = "VS Code")
        Run, "C:\Users\[Your-Username]\AppData\Local\Programs\Microsoft VS Code\Code.exe"
    else if (A_ThisMenuItem = "WindHawk")
        Run, C:\Program Files\Windhawk\windhawk.exe ; <-- NOTE: Change this path if yours is different
    else if (A_ThisMenuItem = "PowerToys")
        Run, C:\Users\[Your-Username]\AppData\Local\PowerToys\PowerToys.exe ; <-- NOTE: Change this path if yours is different
    else if (A_ThisMenuItem = "Documents Folder")
        Run, C:\Users\[Your-Username]\Documents\ ; <-- NOTE: Change this path
    else if (A_ThisMenuItem = "Downloads Folder")
        Run, C:\Users\[Your-Username]\Downloads\ ; <-- NOTE: Change this path
return

; --- Project Launcher ---
; Press Win+Alt+1 to launch the Decentralized Grid Authentication project.
#!1::
    ; --- Customize this section for your project ---
    projectPath := "C:\path\to\your\project"
    devUrl := "http://localhost:3000/"

    ; 1. Open a new terminal and start the dev server
    ; The '/k' switch keeps the terminal window open after the command runs
    Run, cmd.exe /k cd /d "%projectPath%" && npm run dev

    ; 2. Wait for the server to initialize (e.g., 8 seconds).
    ; Adjust this value based on how long your project takes to start.
    Sleep, 8000 

    ; 3. Open the project URL in your default browser
    Run, %devUrl%
return


; =================================================================================
;                      6. System State Toggles
; =================================================================================
; --- "Focus Mode" Toggle ---
; Press Win+Alt+F to toggle Focus Mode on or off.
#!f::
    global focusModeOn
    focusModeOn := !focusModeOn
    if (focusModeOn) {
        ToolTip, Focus Mode: ON
        Process, Close, mspaint.exe      ; <-- Add distracting app names here
        Process, Close, notepad.exe      ; <-- Add more as needed
        SoundSet, 1, , MUTE             ; Mute system sounds
    } else {
        ToolTip, Focus Mode: OFF
        SoundSet, 0 , , MUTE             ; Unmute system sounds
    }
    SetTimer, RemoveToolTip, -1500
return

; --- Master "Suspend Hotkeys" Toggle ---
; Press Win+Esc to pause or resume all hotkeys in this script.
#Esc::
    Suspend, Toggle
    if (A_IsSuspended)
        ToolTip, All Hotkeys: PAUSED
    else
        ToolTip, All Hotkeys: RESUMED
    SetTimer, RemoveToolTip, -1500
return


; =================================================================================
;                      7. UI & Feedback Enhancements
; =================================================================================
; Press Ctrl+C to see a "Copied" confirmation.
~^c::
    ToolTip, Copied
    SetTimer, RemoveToolTip, -1000
return

; Press Ctrl+S to see a "Saved" confirmation.
~^s::
    ToolTip, Saved
    SetTimer, RemoveToolTip, -1000
return

; Press the CapsLock key to see a status confirmation.
~Capslock::
    KeyWait, Capslock
    ToolTip, % "Caps Lock: " (GetKeyState("Capslock", "T") ? "ON" : "OFF")
    SetTimer, RemoveToolTip, -1500
return

; Press the Mute key to see a status confirmation.
~Volume_Mute::
    Sleep, 150
    SoundGet, isMuted,, MUTE
    ToolTip, % "Sound: " (isMuted = "On" ? "Muted" : "ON")
    SetTimer, RemoveToolTip, -1500
return

; --- System Uptime Checker ---
; Press Win+Alt+U to check system uptime.
#!u::
    uptime := A_TickCount
    days := uptime // 86400000
    hours := Mod(uptime, 86400000) // 3600000
    mins := Mod(uptime, 3600000) // 60000
    MsgBox, 64, System Uptime, % "Your system has been running for:`n`n" . days . " days, " . hours . " hours, " . mins . " minutes."
return


; =================================================================================
;                      8. Advanced Clipboard Tools
; =================================================================================

; --- Clipboard Cycler ---
; Press Ctrl+Alt+V to cycle through and paste previous clipboard items in the order they were copied.
; -future



; =================================================================================
;                      9. Command Palette
; =================================================================================
; --- Command Palette ---
; Press Ctrl+Shift+P to open the command palette.
^+p::
    ; Define the list of all commands for the palette
    global CommandList := { "Dictionary Lookup (Alt+D)": "Dictionary"
                        , "Convert Text Case (Ctrl+Alt+U)": "CaseConverter"
                        , "Count Words/Chars (Ctrl+Alt+I)": "WordCount"
                        , "Open Terminal Here (Ctrl+Alt+T)": "Terminal"
                        , "Show Sticky Note (Win+Alt+N)": "Sticky"
                        , "Launch Project 1 (Win+Alt+1)": "Project1"
                        , "Toggle Focus Mode (Win+Alt+F)": "Focus"
                        , "Suspend Hotkeys (Win+Esc)": "Suspend"
                        , "Check System Uptime (Win+Alt+U)": "Uptime"
                        , "Open Startup Folder (Win+Alt+S)": "Startup"
                        , "Open ChatGPT (Win+Alt+C)": "ChatGPT"
                        , "Open Gemini (Win+Alt+G)": "Gemini"
                        , "Open Gmail (Win+Alt+E)": "Gmail"
                        , "Open GitHub (Win+Alt+H)": "GitHub"
                        , "Launch VS Code (Win+Alt+V)": "VSCode" }

    Gui, Palette:Destroy
    Gui, Palette:+Owner
    Gui, Palette:Font, s12, Segoe UI
    Gui, Palette:Add, Edit, w400 vPaletteInput gFilterCommands,
    Gui, Palette:Add, ListView, w400 r10 vPaletteLV gPaletteSubmit, Command
    
    ; Initial population of the list
    GoSub, FilterCommands

    Gui, Palette:Show, , Command Palette
    GuiControl, Focus, PaletteInput
return

FilterCommands:
    GuiControlGet, text,, PaletteInput
    LV_Delete()
    for name, label in CommandList
        ; If the search box is empty OR the command contains the search text...
        if (text = "" or InStr(name, text))
            LV_Add("", name)
    LV_Modify(1, "Select")
return

PaletteGuiEscape:
    Gui, Palette:Destroy
return

PaletteGuiClose:
    Gui, Palette:Destroy
return

PaletteSubmit:
    ; This runs on DoubleClick or when Enter is pressed from the ListView
    if (A_GuiEvent = "DoubleClick" or A_GuiEvent = "Normal")
    {
        GuiControlGet, selected,, PaletteLV
        SubmitPaletteSelection(selected)
    }
return

; This makes the Enter key work from the Edit control
#IfWinActive, Command Palette
    Enter::
        LV_GetText(selected, LV_GetNext()) ; Get currently selected item
        SubmitPaletteSelection(selected)
    return
#IfWinActive

SubmitPaletteSelection(selected)
{
    global CommandList
    Gui, Palette:Destroy
    
    label := CommandList[selected]
    if (label)
        GoSub, %label%
}


; =================================================================================
;                      10. Universal Subroutines
; =================================================================================
; --- Labels for Command Palette execution ---
Dictionary:
    SendInput, !d
return
CaseConverter:
    SendInput, ^!u
return
WordCount:
    SendInput, ^!i
return
Terminal:
    SendInput, ^!t
return
Sticky:
    SendInput, #!n
return
Project1:
    GoSub, #!1
return
Focus:
    SendInput, #!f
return
Suspend:
    SendInput, #Esc
return
Uptime:
    SendInput, #!u
return
Startup:
    SendInput, #!s
return
ChatGPT:
    Run, https://chat.openai.com/
return
Gemini:
    Run, https://gemini.google.com/
return
Gmail:
    Run, https://mail.google.com/
return
GitHub:
    Run, https://github.com/[Your-GitHub-Username]/
return
VSCode:
    Run, "C:\Users\[Your-Username]\AppData\Local\Programs\Microsoft VS Code\Code.exe"
return

; This function automatically runs when the clipboard content changes.
ClipboardChangeHandler(type) {
    if (type = 0) ; Ignore changes caused by the script itself
        return
        
    lastSavedIndex := ClipHistoryIndex - 1
    if (lastSavedIndex = 0)
        lastSavedIndex := 10
        
    if (Clipboard = ClipHistory[lastSavedIndex])
        return

    ClipHistory[ClipHistoryIndex] := Clipboard
    ClipHistoryIndex := Mod(ClipHistoryIndex, 10) + 1
    
    ; Reset the cycler's position whenever a new item is copied.
    PasteIndex := 0
return
}

; This subroutine closes the dictionary and translate popups.
CheckMouse:
    MouseGetPos, cX, cY
    if (cX!=startX or cY!=startY or GetKeyState("LButton","P") or GetKeyState("RButton","P"))
    {
        Gui, Destroy
        SetTimer, CheckMouse, Off
        Clipboard := ClipSaved
    }
return

; This subroutine removes all feedback tooltips.
RemoveToolTip:
    ToolTip
return

; This function decodes Unicode escape sequences (e.g., \u0927) from API responses.
Decode_JSON_U_Notation(ByRef str) {
    Loop {
        if (!RegExMatch(str, "i)\\u([0-9a-f]{4})", match, A_Index=1?1:match.Pos(0)+1))
            break
        str := StrReplace(str, match.Value(0), Chr(Format("0x{}", match.Value(1))))
    }
    return str
}