; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x244, 0x244, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    flag_test_171          L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA95, 0    ;= "^P... This has become quite the problem. I just received a love letter from Mummymon... But I don't like him back... Why don't I like him? Because he's just so dry! I can't stand those kinds of people! I really can't! So I've got a favor to ask! Please go to Graphics Board Central and say sorry to him for me..."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    op174
    branch5_5              L0240
L00A0:
    flag_test_171          L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA96, 0    ;= "If only he weren't so dry... Mummymon's waiting over at Graphics Board Central."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    branch5_5              L0240
L011C:
    flag_test_171          L0240, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA97, 0    ;= "Welcome back, ^P! A petition from Mummymon...? Ummm... I guess I'll take it... For now, I'll just tell him to start by exchanging letters...! Thank you, ^P! Here's your reward, as promised. If I run into any other issues, I'll be sure to come to you!"
    textbox_close_92
    give_item_121          0x33F, -1    ;= "Petition"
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
    op159                  0, v0, 0xA99, 0    ;= "But I really can't stand the idea of being so dry... Without moisture, I just can't survive!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0240:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
