#Requires AutoHotkey v2.0

CoordMode("Mouse", "Screen")

AVATAR_X := 100
AVATAR_Y := 200

EQUIPMENT_X := 2000
EQUIPMENT_Y := 400

#HotIf WinActive("ahk_exe lylzz.exe")

; 点击头像框
`:: {
    Click AVATAR_X, AVATAR_Y
}

; 点击装备栏
q:: {
    Click EQUIPMENT_X, EQUIPMENT_Y
}

; 快速保存前确认，避免误覆盖存档
F5:: {
    result := MsgBox("确认要执行快速保存吗？", "快速保存确认", "OKCancel Icon!")
    if (result = "OK") {
        Send "{F5}"
    }
}

#HotIf
