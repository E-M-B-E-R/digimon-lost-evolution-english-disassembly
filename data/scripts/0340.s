; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x238, 0x238, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    flag_test_171          L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xAF5, 0    ;= "Oh! ^P! I have a request for you! There's supposedly a legendary place in Class Desert, Where you can battle against a golden-clad Digimon! To have a golden-clad body is my dream! I'd love to go, myself, but I've developed a terrible toothache! Please go and investigate this rumor in my stead!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    op174
    branch5_5              L0234
L00A0:
    flag_test_171          L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xAF6, 0    ;= "Ow ow ow... If only my toothache was gone...! Please go to Class Desert in my place, And face that golden-clad Digimon!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    branch5_5              L0234
L011C:
    flag_test_171          L0234, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xAF7, 0    ;= "Whoa, ^P! You're incredible! I can see the golden sparkling aura coming from you! I better train hard so I can challenge that Digimon, too! Here's your reward!"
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
    op159                  0, v0, 0xAF8, 0    ;= "Just imagine it... My shiny golden-clad body... Yeah! So cool! I need to train right away!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0234:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
