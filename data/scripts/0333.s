; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x238, 0x238, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    flag_test_171          L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA89, 0    ;= "Greetings, ^P! Today I'd like to introduce you to my family! ...Is what I'd like to say, however... Nobody is here yet... I'm sure they're somewhere at Proxy Island, So could you help find them and tell them to gather here. There are four family members in total. Good luck!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    op174
    branch5_5              L0234
L00A0:
    flag_test_171          L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA8A, 0    ;= "My family are all on vacation at Proxy Island. There are four of them, so make sure you find all of them."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    branch5_5              L0234
L011C:
    flag_test_171          L0234, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA8B, 0    ;= "Thanks, ^P. So you met with all of them? I'm happy you were able to find them all! Here's your reward, thanks for helping me."
    textbox_close_92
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
    op159                  0, v0, 0xA8C, 0    ;= "Next time, I hope I can gather everyone together myself!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0234:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
