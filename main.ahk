#Requires AutoHotkey v2.0

CoordMode("Mouse", "Screen")

#HotIf WinActive("ahk_exe lylzz.exe")

; 点击头像框
`:: {
    Click(100, 200)
}

; 点击装备栏
q:: {
    Click(2000, 400)
}

; 快速保存前确认，避免误覆盖存档
F5:: {
    result := MsgBox("确认要执行快速保存吗？", "快速保存确认", "OKCancel Icon!")
    if (result = "OK") {
        Send("{F5}")
    }
}

#HotIf
