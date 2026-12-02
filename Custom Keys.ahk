#Requires AutoHotkey v2.0
#Warn
#WinActivateForce
SendMode "Input"
SetWorkingDir A_ScriptDir

; Uncomment for debugging
; KeyHistory

; Win+Escape locks the screen (same as Win+L).
#Esc::#l

CapsLock::Esc

; Map Ctrl+Shift+W to Ctrl+W
^+w::^w

; Apple Magic Keyboard-specific bindings

; Set Win+Tab to Alt+Tab for muscle memory compatibility
; Lwin & Tab::AltTab

; Remap media keys
RAlt & F1:: {
    UserLocal := RegRead("HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Shell Folders", "Local AppData")
    Run UserLocal . "\Programs\twinkle-tray\Twinkle Tray.exe --All --Offset=-5 --Overlay"
}
RAlt & F2:: {
    UserLocal := RegRead("HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Shell Folders", "Local AppData")
    Run UserLocal . "\Programs\twinkle-tray\Twinkle Tray.exe --All --Offset=+5 --Overlay"
}

RAlt & F7::Send "{Media_Prev}"
RAlt & F8::Send "{Media_Play_Pause}"
RAlt & F9::Send "{Media_Next}"
RAlt & F10::Send "{Volume_Mute}"
RAlt & F11::Send "{Volume_Down}"
RAlt & F12::Send "{Volume_Up}"
F13::Send "{PrintScreen}"

F14::Send "{Media_Prev}"
F18::Send "{Media_Play_Pause}"
F22::Send "{Media_Next}"

; https://simshaun.medium.com/inserting-en-dash-and-em-dash-on-windows-in-any-application-using-autohotkey-1fd010f4f7eb
; Shift+Alt+Minus or Shift+Win+Minus = Em dash
+!-::Send "—"
+#-::Send "—"

#HotIf WinActive("ahk_exe WindowsTerminal.exe")
+Enter::Send "\{Enter}"
#HotIf

; Win+Alt+Q toggles the Windows power mode: Best performance (wall charger)
; <-> Best power efficiency (power bank). Fn+Q doesn't reach Windows on this
; ThinkPad without Lenovo Vantage, and Windows can't tell a power bank from
; a wall charger, so this is a manual switch.
#!q:: {
    static BestPerformance := "ded574b5-45a0-4f42-8737-46345c09c238"
    static BestEfficiency := "961cc777-2547-4f9d-8174-7d86181b8a7a"
    current := ""
    try current := RegRead("HKLM\SYSTEM\CurrentControlSet\Control\Power\User\PowerSchemes", "ActiveOverlayAcPowerScheme")
    if (current = BestPerformance) {
        target := BestEfficiency, label := "Best power efficiency"
    } else {
        target := BestPerformance, label := "Best performance"
    }
    exitCode := RunWait("powercfg /overlaysetactive " target, , "Hide")
    ToolTip(exitCode = 0 ? "Power mode: " label : "Failed to set power mode (" exitCode ")")
    SetTimer(() => ToolTip(), -2000)
}

XButton1::Send "^#{Left}"    ; Back button = Previous desktop
XButton2::Send "^#{Right}"   ; Forward button = Next desktop
