#Requires AutoHotkey v2.0

; Create GUI
MyGui := Gui("+AlwaysOnTop -Caption +ToolWindow +E0x20")
MyGui.BackColor := "000000"
WinSetTransColor("000000", MyGui)
MyGui.SetFont("s10 cWhite", "Segoe UI")
FreqText := MyGui.Add("Text", "w120", "Loading...")

; Position at top-right
MyGui.Show("x" . (A_ScreenWidth - 140) . " y10 NoActivate")

; Update function
UpdateFrequency() {
    global FreqText
    try {
        wmi := ComObject("WbemScripting.SWbemLocator")
        service := wmi.ConnectServer()
        processors := service.ExecQuery("SELECT CurrentClockSpeed FROM Win32_Processor")

        for processor in processors {
            freq := Round(processor.CurrentClockSpeed / 1000, 1)
            FreqText.Value := freq . " GHz"
            break
        }
    }
}

; Initial update and set timer
UpdateFrequency()
SetTimer(UpdateFrequency, 1000)
