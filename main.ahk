#Requires AutoHotkey v2.0

CoordMode("Mouse", "Screen")

AVATAR_POS := [100, 200]
EQUIPMENT_POS := [2000, 400]
FAST_FORWARD_POS := [1500, 1500]
SAVE_POS := [1280, 800]
LOAD_POS := [1280, 900]
CHARACTER_1_POS := [500, 1400]
CHARACTER_X_STEP := 150
SIDEBAR_1_POS := [200, 400]
SIDEBAR_Y_STEP := 100
SCREEN_CENTER_POS := [1280, 800]

#F12::Reload

#HotIf WinActive("ahk_exe lylzz.exe")

; 点击头像框
`:: {
    Click AVATAR_POS[1], AVATAR_POS[2]
}

; 点击装备栏
q:: {
    Click EQUIPMENT_POS[1], EQUIPMENT_POS[2]
}

; 点击快进按钮
k:: {
    Click FAST_FORWARD_POS[1], FAST_FORWARD_POS[2]
    Sleep 100
    MouseMove SCREEN_CENTER_POS[1], SCREEN_CENTER_POS[2]
}

; 点击存档
o:: {
    Send "{Esc}"
    Sleep 500
    Click SAVE_POS[1], SAVE_POS[2]
}

; 点击读档
p:: {
    Send "{Esc}"
    Sleep 500
    Click LOAD_POS[1], LOAD_POS[2]
}

; 点击人物1-9
1::ClickCharacter(1)
2::ClickCharacter(2)
3::ClickCharacter(3)
4::ClickCharacter(4)
5::ClickCharacter(5)
6::ClickCharacter(6)
7::ClickCharacter(7)
8::ClickCharacter(8)
9::ClickCharacter(9)

; 点击侧边1-9
!1::ClickSidebar(1)
!2::ClickSidebar(2)
!3::ClickSidebar(3)
!4::ClickSidebar(4)
!5::ClickSidebar(5)
!6::ClickSidebar(6)
!7::ClickSidebar(7)
!8::ClickSidebar(8)
!9::ClickSidebar(9)

; 快速保存前确认，避免误覆盖存档
F5:: {
    result := MsgBox("确认要执行快速保存吗？", "快速保存确认", "OKCancel Icon!")
    if (result = "OK") {
        Send "{F5}"
    }
}

#HotIf

ClickCharacter(index) {
    x := CHARACTER_1_POS[1] + (index - 1) * CHARACTER_X_STEP
    y := CHARACTER_1_POS[2]
    Click x, y
}

ClickSidebar(index) {
    x := SIDEBAR_1_POS[1]
    y := SIDEBAR_1_POS[2] + (index - 1) * SIDEBAR_Y_STEP
    Click x, y
}
