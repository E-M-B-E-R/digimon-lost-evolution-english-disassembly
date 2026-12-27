; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x244, 0x244, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    flag_test_171          L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xAB0, 0    ;= "Hey, ^P, what do you think about beauty? Beauty Shampoo is common knowledge these days. But lately, it seems Beauty Soap is also becoming popular... It seems it can be found deep within Task Canyon. ...I'm sure you know what I'm getting at, don't you? Please bring me the Beauty Soap as soon as you can."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    op174
    branch5_5              L0240
L00A0:
    flag_test_171          L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xAB1, 0    ;= "Beauty Soap is used to help give you smoother skin. It seems to be somewhere deep in Task Canyon."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    branch5_5              L0240
L011C:
    flag_test_171          L0240, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xAB2, 0    ;= "Welcome back. That's the Beauty Soap, isn't it? What a beautiful color... Now my skin'll be even smoother... Hehehe... Thank you so much, ^P. Here is my thanks, please take it."
    textbox_close_92
    give_item_121          0x341, -1    ;= "Beauty Soap"
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_frame_79     v0, 0, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xAB4, 0    ;= "If you pay more attention to your appearance, I'm sure even you'll become more lovely, ^P!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0240:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
