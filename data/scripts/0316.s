; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x238, 0x238, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    flag_test_171          L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0x9B4, 0    ;= "Hey, ^P, I've got a bit of a problem. Dracmon's out playing pranks again and causing trouble for everyone. They even went and doodled something on my back, yesterday! It seems like Dracmon's after something, though... Could you go to Palette Amazon and take a look? Be careful, though!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    op174
    branch5_5              L0234
L00A0:
    flag_test_171          L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0x9B5, 0    ;= "Dracmon wrote 'idiot' on my back the other day... It was a real pain, since it won't come off easy... Anyway, Dracmon's in Palette Amazon, go find them for me."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    branch5_5              L0234
L011C:
    flag_test_171          L0234, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0x9B6, 0    ;= "I see... So Dracmon wanted to Digivolve. In that case, they could have asked you for help, ^P! But looks like Dracmon won't be causing trouble for a while. And to top it off, my back's finally all clean! Thank you, ^P! Here's your reward."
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
    op159                  0, v0, 0x9B7, 0    ;= "Please keep an eye on Dracmon in case they stir up trouble again."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0234:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
