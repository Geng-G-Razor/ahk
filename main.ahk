#Requires AutoHotkey v2.0

CoordMode("Mouse", "Screen")

; 头像框
AVATAR_POS := [100, 200]

; 装备栏
EQUIPMENT_POS := [2000, 400]

; 快进按钮
FAST_FORWARD_POS := [1500, 1500]

; 存档
SAVE_POS := [1280, 800]

; 读档
LOAD_POS := [1280, 900]

; 底部人物栏第1个角色
CHARACTER_1_POS := [500, 1400]
CHARACTER_X_STEP := 150

; 左侧边栏第1个角色
SIDEBAR_1_POS := [200, 400]
SIDEBAR_Y_STEP := 100

; 屏幕中心点(2560 x 1600)
SCREEN_CENTER_POS := [1280, 800]

#F12::Reload

#HotIf WinActive("ahk_exe lylzz.exe")

`:: {
    ClickPos(AVATAR_POS)
}

q:: {
    ClickPos(EQUIPMENT_POS)
}

k:: {
    ClickPos(FAST_FORWARD_POS)
    Sleep 100
    MouseMove SCREEN_CENTER_POS[1], SCREEN_CENTER_POS[2]
}

o:: {
    Send "{Esc}"
    Sleep 500
    ClickPos(SAVE_POS)
}

p:: {
    Send "{Esc}"
    Sleep 500
    ClickPos(LOAD_POS)
}

1::ClickCharacter(1)
2::ClickCharacter(2)
3::ClickCharacter(3)
4::ClickCharacter(4)
5::ClickCharacter(5)
6::ClickCharacter(6)
7::ClickCharacter(7)
8::ClickCharacter(8)
9::ClickCharacter(9)

!1::ClickSidebar(1)
!2::ClickSidebar(2)
!3::ClickSidebar(3)
!4::ClickSidebar(4)
!5::ClickSidebar(5)
!6::ClickSidebar(6)
!7::ClickSidebar(7)
!8::ClickSidebar(8)
!9::ClickSidebar(9)

F5:: {
    result := MsgBox("确认要执行快速保存吗？", "快速保存确认", "OKCancel Icon!")
    if (result = "OK") {
        Send "{F5}"
    }
}

#HotIf

ClickPos(pos) {
    Click pos[1], pos[2]
}

ClickCharacter(index) {
    x := CHARACTER_1_POS[1] + (index - 1) * CHARACTER_X_STEP
    y := CHARACTER_1_POS[2]
    ClickPos([x, y])
}

ClickSidebar(index) {
    x := SIDEBAR_1_POS[1]
    y := SIDEBAR_1_POS[2] + (index - 1) * SIDEBAR_Y_STEP
    ClickPos([x, y])
}
