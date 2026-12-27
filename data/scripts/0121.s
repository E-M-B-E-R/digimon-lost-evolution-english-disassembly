; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3C28, 0x3C78, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    map_load_50            0, 0x7D, 0, 0
    op41                   0x1D
    op69                   L0B80
    stage_trigger_99       -1, L0D58
    call_6                 L0120
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L0D24
    goto_10                L0AB8
L008C:
    flag_goto_47           L00DC, 0x701, 1
    flag_goto_47           L00DC, 0x707, 0
    actor_spawn_53         0x190, L01EC, 0x12, 0x1EE, 5, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L011C, 0x804, 0
    actor_spawn_53         0x258, L06C0, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L011C:
    ret_7
L0120:
    area_trigger_52        0, L0A08, 1, 0
    area_trigger_52        1, L0A34, 1, 0
    area_trigger_52        2, L0A60, 1, 0
    area_trigger_52        3, L0A8C, 1, 0
    area_trigger_52        4, L0798, 3, 0
    area_trigger_52        5, L0800, 3, 0
    area_trigger_52        6, L0868, 3, 0
    area_trigger_52        7, L08D0, 3, 0
    area_trigger_52        8, L0938, 3, 0
    area_trigger_52        9, L09A0, 3, 0
    ret_7
L01EC:
    flag_goto_47           L0218, 0x701, 1
    flag_goto_47           L0218, 0x702, 0
    set_handler_55         L02F8
    run_handler_56
L0218:
    flag_goto_47           L0244, 0x702, 1
    flag_goto_47           L0244, 0x703, 0
    set_handler_55         L03D4
    run_handler_56
L0244:
    flag_goto_47           L0270, 0x703, 1
    flag_goto_47           L0270, 0x704, 0
    set_handler_55         L0434
    run_handler_56
L0270:
    flag_goto_47           L029C, 0x704, 1
    flag_goto_47           L029C, 0x705, 0
    set_handler_55         L0510
    run_handler_56
L029C:
    flag_goto_47           L02C8, 0x705, 1
    flag_goto_47           L02C8, 0x706, 0
    set_handler_55         L0570
    run_handler_56
L02C8:
    flag_goto_47           L02F4, 0x706, 1
    flag_goto_47           L02F4, 0x707, 0
    set_handler_55         L0660
    run_handler_56
L02F4:
    exit_0
L02F8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1EE, 0xA36    ;= "What is it? A letter from ExTyrannomon? Let me see..."
    give_item_121          0x333, -1    ;= "Entrusted Letter A"
    say_93                 0x12, 0x1EE, 0xA38    ;= "...Oh no! I opened the letter so eagerly, I accidently tore it up! This isn't good... I can't read the contents like this... ...Oh, I know! I'll have Pandamon in Task Canyon fix the letter! I'll just write a request letter to Pandamon... Here! Take this!"
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x334, 1    ;= "Entrusted Letter B"
    say_93                 0, 0, 0xA39    ;= "Obtained a Key Item! Request Letter B"
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x702
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L03D4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1EE, 0xA3A    ;= "I'm sure Pandamon can fix this letter!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0434:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1EE, 0xA3B    ;= "Oh-ho? A reply from Pandamon has arrived! Let's see, let's see..."
    give_item_121          0x335, -1    ;= "Entrusted Letter C"
    say_93                 0x12, 0x1EE, 0xA3D    ;= "W-what the?! My hand slipped and the letter fell into a puddle! Hmmm... I can't read the letter like this... What a mess... Hey, sorry about this, but... Could you get a new letter with the same contents from Pandamon? I'll write another request letter. Here, take this."
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x336, 1    ;= "Entrusted Letter D"
    say_93                 0, 0, 0xA3E    ;= "Obtained a Key Item! Request Letter D"
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x704
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0510:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1EE, 0xA3F    ;= "I can't remember the contents... What did it say, again...?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0570:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1EE, 0xA40    ;= "Oh! ^P! Is that Pandamon's reply letter?! But it's no longer necessary! I remembered the contents of the letter I gave to ExTyrannomon! Give me a minute, I'll write a reply right away! Also, you no longer need that request letter, so I'll keep it. Here, this is my reply for ExTyrannomon."
    give_item_121          0x337, -1    ;= "Entrusted Letter E"
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x338, 1    ;= "Reply Letter"
    say_93                 0, 0, 0xA42    ;= "Obtained a Key Item! Reply Letter"
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1EE, 0xA43    ;= "Go deliver that letter to ExTyrannomon. I'm counting on you."
    textbox_close_92
    flag_set_45            0x706
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0660:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1EE, 0xA44    ;= "I'm not senile yet! I still remember! Go deliver that letter to ExTyrannomon."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L06C0:
    flag_goto_47           L06F0, 0x804, 0
    op115                  L06F0, 0, 0xC1, 0
    set_handler_55         L06F4
    run_handler_56
L06F0:
    exit_0
L06F4:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x399, 1    ;= "Task Canyon Card"
    say_93                 0, 0, 0x7F0    ;= "Obtained a key item! ^i"
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x804
    op57
    ret_7
L0798:
    set_handler_55         L07A8
    run_handler_56
    exit_0
L07A8:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2D1C
    ret_7
L0800:
    set_handler_55         L0810
    run_handler_56
    exit_0
L0810:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2FA4
    ret_7
L0868:
    set_handler_55         L0878
    run_handler_56
    exit_0
L0878:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2ECC
    ret_7
L08D0:
    set_handler_55         L08E0
    run_handler_56
    exit_0
L08E0:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 7, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2DF4
    ret_7
L0938:
    set_handler_55         L0948
    run_handler_56
    exit_0
L0948:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2ECC
    ret_7
L09A0:
    set_handler_55         L09B0
    run_handler_56
    exit_0
L09B0:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 9, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2DF4
    ret_7
L0A08:
    set_handler_55         L0A14
    exit_0
L0A14:
    call_6                 L0D08
    obj_destroy_51         0
    warp_70                0x7A, 1, 0    ;= "Task Canyon, map 2344"
L0A34:
    set_handler_55         L0A40
    exit_0
L0A40:
    call_6                 L0D08
    obj_destroy_51         0
    warp_70                0x78, 3, 0    ;= "Task Canyon, map 2342"
L0A60:
    set_handler_55         L0A6C
    exit_0
L0A6C:
    call_6                 L0D08
    obj_destroy_51         0
    warp_70                0x78, 2, 0    ;= "Task Canyon, map 2342"
L0A8C:
    set_handler_55         L0A98
    exit_0
L0A98:
    call_6                 L0D08
    obj_destroy_51         0
    warp_70                0x7C, 0, 0    ;= "Task Canyon, map 2346"
L0AB8:
    op158
    op153                  0, 0
    op176
    op57
L0AD0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0B70, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    op153                  3, 0
    if_var_goto_21         L0B50, 0, 0
    op175                  1
    branch5_5              L0B58
L0B50:
    op175                  0
L0B58:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0B70:
    wait_frames_11         0
    jump_1                 L0AD0
L0B80:
    set_handler_55         L0B8C
    exit_0
L0B8C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0BD0, 0x77, 1
    goto_10                L0BE0
L0BD0:
    op57
    set_handler_55         0
    ret_7
L0BE0:
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    spawn_slot_22          0, L3BD4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0D08
    flag_goto_47           L0CE0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L0CE0:
    flag_goto_47           L0D08, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L0D08:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0D24:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0D58:
    set_handler_55         L0D64
    exit_0
L0D64:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L12F4, 0x65, 1
    draw_68                1, 0, 0x10, 0
    op126
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    actor_set_frame_79     0, 0x35, -1, 0
    actor_show_134         0, 0, 0
    screen_fade_86         0, 1, 0x10
    spawn_task_109
    wait_frames_11         0x1E
    sound_play_43          0x8A
    sound_wait_44          0x8A
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                0, 0, -1, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    draw_68                1, 0, -1, 0
    flag_set_45            0x68
    flag_goto_47           L122C, 0x577, 1
    flag_goto_47           L122C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L122C:
    flag_goto_47           L12CC, 0x453, 0
    flag_goto_47           L1264, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L1264:
    flag_goto_47           L128C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L128C:
    flag_goto_47           L12B4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L12B4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L12CC:
    flag_goto_47           L12F4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L12F4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1318:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L1404, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1404:
    if_var_goto_21         L1440, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1440:
    if_var_goto_21         L1538, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L255C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2064
L1538:
    set_handler_55         0
    ret_7
L1544:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L1630, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1630:
    if_var_goto_21         L1800, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x1F2, 0x28, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x170, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L259C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L17D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L17A8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L17A8:
    flag_goto_47           L17D0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L17D0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2064
L1800:
    set_handler_55         0
    ret_7
L180C:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L18F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L18F8:
    if_var_goto_21         L1AC8, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x140, 0x10, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x92, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L25DC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1A98, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1A70, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L1A70:
    flag_goto_47           L1A98, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L1A98:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2064
L1AC8:
    set_handler_55         0
    ret_7
L1AD4:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L1BC0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1BC0:
    if_var_goto_21         L1D90, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x1E6, 0x18, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x150, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L261C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1D60, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L1D38:
    flag_goto_47           L1D60, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L1D60:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2064
L1D90:
    set_handler_55         0
    ret_7
L1D9C:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L1E88, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1E88:
    if_var_goto_21         L2058, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x1C0, 0x30, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x150, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L261C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2028, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2000, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2000:
    flag_goto_47           L2028, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2028:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2064
L2058:
    set_handler_55         0
    ret_7
L2064:
    op19                   1, 0
    op97
    if_var_goto_21         L209C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L209C:
    if_var_goto_21         L20C4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L20C4:
    op153                  0, 0
    if_var_goto_21         L2110, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2110:
    if_var_goto_21         L2170, 1, 0
    flag_goto_47           L2148, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2148:
    flag_goto_47           L2170, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2170:
    if_var_goto_21         L2198, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L2198:
    if_var_goto_21         L21C0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L21C0:
    if_var_goto_21         L21E8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L21E8:
    if_var_goto_21         L2210, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L2210:
    if_var_goto_21         L2238, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L2238:
    if_var_goto_21         L2260, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L2260:
    if_var_goto_21         L2288, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L2288:
    if_var_goto_21         L22B0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L22B0:
    if_var_goto_21         L22D8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L22D8:
    if_var_goto_21         L2300, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L2300:
    if_var_goto_21         L2328, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L2328:
    if_var_goto_21         L2350, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L2350:
    if_var_goto_21         L2378, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L2378:
    if_var_goto_21         L23A0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L23A0:
    if_var_goto_21         L23C8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L23C8:
    if_var_goto_21         L23F0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L23F0:
    if_var_goto_21         L2418, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L2418:
    if_var_goto_21         L2440, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L2440:
    if_var_goto_21         L2468, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L2468:
    if_var_goto_21         L2490, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L2490:
    if_var_goto_21         L24B8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L24B8:
    if_var_goto_21         L24E0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L24E0:
    if_var_goto_21         L2508, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L2508:
    if_var_goto_21         L2530, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L2530:
    if_var_goto_21         L2558, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L2558:
    ret_7
L255C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L259C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L25DC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L261C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L265C:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2734:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L280C:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L28E4:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L29BC:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -32, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2A94:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x20, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2B6C:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -64, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2C44:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x40, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2D1C:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2DF4:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2ECC:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2FA4:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L307C:
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2C, -1, 0
    op80                   0, 0
    actor_show_134         0, 0, 0
    sound_play_43          0x1C
    actor_move_rel_76      0, -1, 8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    sound_play_43          0x72
    actor_set_frame_79     0, 0x2F, 1, 0
    op80                   0, 0
    actor_move_rel_76      0, -1, 0x10, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L3210:
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2D, -1, 0
    op80                   0, 0
    actor_show_134         0, 0, 0
    sound_play_43          0x1C
    actor_move_rel_76      0, -1, -8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, -8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    sound_play_43          0x72
    actor_set_frame_79     0, 0x30, 1, 0
    op80                   0, 0
    actor_move_rel_76      0, -1, -16, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L33A4:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L34A0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L34A0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L34DC:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x385, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L35D8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L35D8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3614:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    spawn_slot_22          0, L387C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L387C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L38B8:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x385, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    spawn_slot_22          0, L3B20
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3B20:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3B5C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3B98:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3BD4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3C24:
    exit_0
.data
.points  ; id, x, y
    .point 400, 256, 88
    .point 601, 352, 72
    .point 600, 496, 176
    .point 0, 160, 72
    .point 1, 544, 72
    .point 2, 672, 200
    .point 3, 160, 312
    .point 4, 528, 296
    .point 5, 544, 240
    .point 6, 448, 320
    .point 7, 432, 264
    .point 8, 352, 288
    .point 9, 336, 232
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  144, 48,  113, 64,  80, 48,  112, 32
    .area 1,  624, 48,  593, 64,  560, 48,  592, 32
    .area 2,  752, 176,  721, 192,  688, 176,  720, 160
    .area 3,  144, 336,  113, 352,  80, 336,  112, 320
    .area 4,  528, 288,  544, 296,  528, 304,  512, 296
    .area 5,  544, 232,  560, 240,  544, 248,  528, 240
    .area 6,  448, 312,  464, 320,  448, 328,  432, 320
    .area 7,  432, 256,  448, 264,  432, 272,  416, 264
    .area 8,  352, 280,  368, 288,  352, 296,  336, 288
    .area 9,  336, 224,  352, 232,  336, 240,  320, 232
