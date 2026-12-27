; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x238, 0x238, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    flag_test_171          L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA53, 0    ;= "^P, it seems like Dracmon's at it again... Seems they've stolen DigiPlates from various Digimon... Could you look into this problem? Sorry for bothering you. Dracmon should be at Access Glacier. Thank you!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    op174
    branch5_5              L0234
L00A0:
    flag_test_171          L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA54, 0    ;= "Luckily, my DigiPlate hasn't been stolen. Apparently the Devil Species are being targeted, in particular. Hurry to Access Glacier and teach Dracmon a lesson."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    branch5_5              L0234
L011C:
    flag_test_171          L0234, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA55, 0    ;= "So Dracmon is just really obsessed with Digivolving... Hmmm... I wonder if they're okay? I have a bad feeling... But for now, you really helped out! Thank you! Here's an expression of my gratitude, your reward!"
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
    op159                  0, v0, 0xA56, 0    ;= "We don't have to be obsessed with Digivolving, right? Hmmm..."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0234:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
