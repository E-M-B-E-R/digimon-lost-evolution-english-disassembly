; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x238, 0x238, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    flag_test_171          L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA74, 0    ;= "You're here, ^P. I have something to discuss. It seems someone's been doing bad things using my name... I can't stay quiet and overlook something like this. Please go to Thriller Ruins and catch that imposter!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    op174
    branch5_5              L0234
L00A0:
    flag_test_171          L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA75, 0    ;= "It seems some faker is doing evil things at Thriller Ruins... Using my name, of all people...!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    branch5_5              L0234
L011C:
    flag_test_171          L0234, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA76, 0    ;= "I see, so the faker turned out to be Merukimon... I wanted to teach them a lesson for what they did, but... It seems Merukimon is reflecting on their actions, so it's fine. I won't pursue this any further. I appreciate your help, ^P. Please take this."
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
    op159                  0, v0, 0xA77, 0    ;= "Seems like the fake me is reflecting on their actions. Thank you, ^P."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0234:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
