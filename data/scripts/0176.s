; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3AD4, 0x3B36, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    map_load_50            0, 0xB4, 0, 0
    op41                   0x1B
    op69                   L0A2C
    stage_trigger_99       -1, L0C04
    call_6                 L0120
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L0BD0
    goto_10                L0964
L008C:
    flag_goto_47           L00DC, 0x78F, 1
    flag_goto_47           L00DC, 0x791, 0
    actor_spawn_53         0x190, L01EC, 0x12, 0x215, 5, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L011C, 0x81F, 0
    actor_spawn_53         0x258, L030C, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L011C:
    ret_7
L0120:
    area_trigger_52        0, L0650, 1, 0
    area_trigger_52        1, L067C, 1, 0
    area_trigger_52        2, L06A8, 1, 0
    area_trigger_52        3, L03E0, 3, 0
    area_trigger_52        4, L0448, 3, 0
    area_trigger_52        5, L04B0, 3, 0
    area_trigger_52        6, L0518, 3, 0
    area_trigger_52        7, L0580, 3, 0
    area_trigger_52        8, L05E8, 3, 0
    area_trigger_52        0x320, L06D4, 1, 0
    ret_7
L01EC:
    flag_goto_47           L0218, 0x78F, 1
    flag_goto_47           L0218, 0x790, 0
    set_handler_55         L0238
    run_handler_56
L0218:
    flag_goto_47           L0234, 0x790, 1
    set_handler_55         L02AC
    run_handler_56
L0234:
    exit_0
L0238:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x215, 0xAE2    ;= "Uwaaaaah! Where is ittttttt?! Come on! Where is it?! Yesterday while I was out practicing my kicks... I ended up getting hit by a falling star, bam! It broke my precious helmet... I've been looking for all the pieces, But I haven't managed to find all of them, yet... They look like... JUST LIKE WHAT YOU'VE GOT! What? You'll give them back to me? Whoa! Thank you so much! I owe you big time!"
    textbox_close_92
    give_item_121          0x345, -1    ;= "??? Shard"
    flag_set_45            0x790
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L02AC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x215, 0xAE4    ;= "Boy am I glad I wrote my name on my helmet! You look frustrated! But I'm totally satisfied!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L030C:
    flag_goto_47           L033C, 0x81F, 0
    op115                  L033C, 0, 0xC1, 0
    set_handler_55         L0340
    run_handler_56
L033C:
    exit_0
L0340:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    op122                  0xBB8
    say_93                 0, 0, 0x7F1    ;= "Obtained ^b bits!"
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x81F
    op57
    ret_7
L03E0:
    set_handler_55         L03F0
    run_handler_56
    exit_0
L03F0:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2508
    ret_7
L0448:
    set_handler_55         L0458
    run_handler_56
    exit_0
L0458:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2790
    ret_7
L04B0:
    set_handler_55         L04C0
    run_handler_56
    exit_0
L04C0:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2868
    ret_7
L0518:
    set_handler_55         L0528
    run_handler_56
    exit_0
L0528:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2940
    ret_7
L0580:
    set_handler_55         L0590
    run_handler_56
    exit_0
L0590:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 7, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2508
    ret_7
L05E8:
    set_handler_55         L05F8
    run_handler_56
    exit_0
L05F8:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2790
    ret_7
L0650:
    set_handler_55         L065C
    exit_0
L065C:
    call_6                 L0BB4
    obj_destroy_51         0
    warp_70                0xB9, 2, 0    ;= "Proxy Island, map 2411"
L067C:
    set_handler_55         L0688
    exit_0
L0688:
    call_6                 L0BB4
    obj_destroy_51         0
    warp_70                0xAF, 3, 0    ;= "Proxy Island, map 2401"
L06A8:
    set_handler_55         L06B4
    exit_0
L06B4:
    call_6                 L0BB4
    obj_destroy_51         0
    warp_70                0xAF, 2, 0    ;= "Proxy Island, map 2401"
L06D4:
    set_handler_55         L06E0
    exit_0
L06E0:
    op58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x320, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op136                  5, 0
    if_var_goto_21         L08F0, 0x5000, -1
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 5, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         0, -1, 0x321, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_frame_79     0, 0x21, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74F    ;= "You used the 'Dive' skill!"
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L3A44
    op83                   0, 0
    op27                   0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op83                   0, 0
    obj_destroy_51         0
    warp_70                0xDE, 0, 0    ;= "Graphics Board Marine, map 2501"
L08F0:
    if_var_goto_21         L0958, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74E    ;= "You do not have a Digimon with the skill 'Dive' in your party."
    textbox_close_92
    actor_place_77         0, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0958:
    set_handler_55         0
    ret_7
L0964:
    op158
    op153                  0, 0
    op176
    op57
L097C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0A1C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    op153                  3, 0
    if_var_goto_21         L09FC, 0, 0
    op175                  1
    branch5_5              L0A04
L09FC:
    op175                  0
L0A04:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0A1C:
    wait_frames_11         0
    jump_1                 L097C
L0A2C:
    set_handler_55         L0A38
    exit_0
L0A38:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0A7C, 0x77, 1
    goto_10                L0A8C
L0A7C:
    op57
    set_handler_55         0
    ret_7
L0A8C:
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
    spawn_slot_22          0, L3A80
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0BB4
    flag_goto_47           L0B8C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L0B8C:
    flag_goto_47           L0BB4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L0BB4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0BD0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0C04:
    set_handler_55         L0C10
    exit_0
L0C10:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L11A0, 0x65, 1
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
    flag_goto_47           L10D8, 0x577, 1
    flag_goto_47           L10D8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L10D8:
    flag_goto_47           L1178, 0x453, 0
    flag_goto_47           L1110, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L1110:
    flag_goto_47           L1138, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L1138:
    flag_goto_47           L1160, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L1160:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1178:
    flag_goto_47           L11A0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L11A0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L11C4:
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
    if_var_goto_21         L12B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L12B0:
    if_var_goto_21         L12EC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L12EC:
    if_var_goto_21         L13E4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2408
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1F10
L13E4:
    set_handler_55         0
    ret_7
L13F0:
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
    if_var_goto_21         L14DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L14DC:
    if_var_goto_21         L16AC, 0x5000, -1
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
    spawn_slot_22          0, L2448
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L167C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1654, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L1654:
    flag_goto_47           L167C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L167C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F10
L16AC:
    set_handler_55         0
    ret_7
L16B8:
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
    if_var_goto_21         L17A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L17A4:
    if_var_goto_21         L1974, 0x5000, -1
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
    spawn_slot_22          0, L2488
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1944, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L191C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L191C:
    flag_goto_47           L1944, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L1944:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F10
L1974:
    set_handler_55         0
    ret_7
L1980:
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
    if_var_goto_21         L1A6C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1A6C:
    if_var_goto_21         L1C3C, 0x5000, -1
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
    spawn_slot_22          0, L24C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1C0C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1BE4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L1BE4:
    flag_goto_47           L1C0C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L1C0C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F10
L1C3C:
    set_handler_55         0
    ret_7
L1C48:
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
    if_var_goto_21         L1D34, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1D34:
    if_var_goto_21         L1F04, 0x5000, -1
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
    spawn_slot_22          0, L24C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1ED4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1EAC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L1EAC:
    flag_goto_47           L1ED4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L1ED4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F10
L1F04:
    set_handler_55         0
    ret_7
L1F10:
    op19                   1, 0
    op97
    if_var_goto_21         L1F48, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1F48:
    if_var_goto_21         L1F70, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1F70:
    op153                  0, 0
    if_var_goto_21         L1FBC, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1FBC:
    if_var_goto_21         L201C, 1, 0
    flag_goto_47           L1FF4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L1FF4:
    flag_goto_47           L201C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L201C:
    if_var_goto_21         L2044, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L2044:
    if_var_goto_21         L206C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L206C:
    if_var_goto_21         L2094, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L2094:
    if_var_goto_21         L20BC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L20BC:
    if_var_goto_21         L20E4, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L20E4:
    if_var_goto_21         L210C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L210C:
    if_var_goto_21         L2134, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L2134:
    if_var_goto_21         L215C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L215C:
    if_var_goto_21         L2184, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L2184:
    if_var_goto_21         L21AC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L21AC:
    if_var_goto_21         L21D4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L21D4:
    if_var_goto_21         L21FC, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L21FC:
    if_var_goto_21         L2224, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L2224:
    if_var_goto_21         L224C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L224C:
    if_var_goto_21         L2274, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L2274:
    if_var_goto_21         L229C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L229C:
    if_var_goto_21         L22C4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L22C4:
    if_var_goto_21         L22EC, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L22EC:
    if_var_goto_21         L2314, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L2314:
    if_var_goto_21         L233C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L233C:
    if_var_goto_21         L2364, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L2364:
    if_var_goto_21         L238C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L238C:
    if_var_goto_21         L23B4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L23B4:
    if_var_goto_21         L23DC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L23DC:
    if_var_goto_21         L2404, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L2404:
    ret_7
L2408:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2448:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2488:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L24C8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2508:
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
L25E0:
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
L26B8:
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
L2790:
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
L2868:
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
L2940:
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
L2A18:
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
L2AF0:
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
L2BC8:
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
L2CA0:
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
L2D78:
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
L2E50:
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
L2F28:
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
L30BC:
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
L3250:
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
    spawn_slot_22          0, L334C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L334C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3388:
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
    spawn_slot_22          0, L3484
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3484:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L34C0:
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
    spawn_slot_22          0, L3728
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3728:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3764:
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
    spawn_slot_22          0, L39CC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L39CC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3A08:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3A44:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3A80:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3AD0:
    exit_0
.data
.points  ; id, x, y
    .point 802, 608, 288
    .point 801, 560, 312
    .point 800, 584, 300
    .point 400, 624, 440
    .point 600, 512, 96
    .point 0, 368, 72
    .point 1, 672, 576
    .point 2, 464, 696
    .point 3, 624, 256
    .point 4, 640, 200
    .point 5, 304, 352
    .point 6, 320, 312
    .point 7, 192, 312
    .point 8, 208, 256
    .point 9, 584, 300
    .point 10, 608, 288
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 800,  560, 296,  576, 288,  608, 304,  592, 312
    .area 0,  448, 48,  417, 64,  384, 48,  416, 32
    .area 1,  752, 600,  721, 616,  688, 600,  720, 584
    .area 2,  544, 720,  513, 736,  480, 720,  512, 704
    .area 3,  624, 248,  640, 256,  624, 264,  608, 256
    .area 4,  640, 192,  656, 200,  640, 208,  624, 200
    .area 5,  304, 344,  320, 352,  304, 360,  288, 352
    .area 6,  320, 304,  336, 312,  320, 320,  304, 312
    .area 7,  192, 304,  208, 312,  192, 320,  176, 312
    .area 8,  208, 248,  224, 256,  208, 264,  192, 256
    .area 9,  560, 296,  576, 288,  608, 304,  592, 312
