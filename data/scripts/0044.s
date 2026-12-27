; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3D78, 0x3DBC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    map_load_50            0, 0x30, 0, 0
    op41                   0x15
    op69                   L0CD0
    stage_trigger_99       -1, L0EA8
    call_6                 L00D0
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L0E74
    goto_10                L0C08
L008C:
    flag_goto_47           L00CC, 0x7DC, 0
    actor_spawn_53         0x258, L0874, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L00CC:
    ret_7
L00D0:
    area_trigger_52        0, L094C, 1, 0
    area_trigger_52        2, L0110, 1, 0
    area_trigger_52        0x320, L0978, 1, 0
    ret_7
L0110:
    flag_goto_47           L0174, 0x450, 1
    flag_goto_47           L0174, 0x4D2, 0
    op136                  4, 0
    if_var_goto_21         L0158, 0, -1
    set_handler_55         L0178
    run_handler_56
L0158:
    if_var_goto_21         L0174, 0x5000, -1
    set_handler_55         L04E4
    run_handler_56
L0174:
    exit_0
L0178:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_spawn_53         0x64, 0, 9, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2E1    ;= "^P... This looks like a good spot to dig a hole. But it's not like we can dig a hole, ourselves, now can we? We should find a Digimon with the 'Dig' skill. You'll need to have it in the party in order to use the skill."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x2C, 0x66, 0    ;= "Chip Forest, map 2063"
    ret_7
L04E4:
    flag_set_45            0x4D2
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_spawn_53         0x64, 0, 9, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2E2    ;= "Hey ^P... You have a Digimon with 'Dig' in your party right now, correct?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2E3    ;= "Good, then let's go.♪ If we go through this hole, we'll eventually reach the underground!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x2C, 0x64, 0    ;= "Chip Forest, map 2063"
    ret_7
L0874:
    flag_goto_47           L08A4, 0x7DC, 0
    op115                  L08A4, 0, 7, 0
    set_handler_55         L08A8
    run_handler_56
L08A4:
    exit_0
L08A8:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          2, 1    ;= "Medicine"
    say_93                 0, 0, 0x7E7    ;= "Obtained a consumable item! ^i"
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7DC
    op57
    ret_7
L094C:
    set_handler_55         L0958
    exit_0
L0958:
    call_6                 L0E58
    obj_destroy_51         0
    warp_70                0x2B, 0, 0    ;= "Chip Forest, map 2062"
L0978:
    set_handler_55         L0984
    exit_0
L0984:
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
    op136                  4, 0
    if_var_goto_21         L0B94, 0x5000, -1
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 5, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         0, -1, 0x321, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_frame_79     0, 0x21, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74B    ;= "You used the 'Dig' skill!"
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L3CAC
    op83                   0, 0
    op27                   0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op83                   0, 0
    obj_destroy_51         0
    warp_70                0x3E, 0, 0    ;= "North Cave, map 2152"
L0B94:
    if_var_goto_21         L0BFC, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74A    ;= "You do not have a Digimon with the skill 'Dig' in your party."
    textbox_close_92
    actor_place_77         0, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0BFC:
    set_handler_55         0
    ret_7
L0C08:
    op158
    op153                  0, 0
    op176
    op57
L0C20:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0CC0, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    op153                  3, 0
    if_var_goto_21         L0CA0, 0, 0
    op175                  1
    branch5_5              L0CA8
L0CA0:
    op175                  0
L0CA8:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0CC0:
    wait_frames_11         0
    jump_1                 L0C20
L0CD0:
    set_handler_55         L0CDC
    exit_0
L0CDC:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0D20, 0x77, 1
    goto_10                L0D30
L0D20:
    op57
    set_handler_55         0
    ret_7
L0D30:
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
    spawn_slot_22          0, L3D24
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0E58
    flag_goto_47           L0E30, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L0E30:
    flag_goto_47           L0E58, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L0E58:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0E74:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0EA8:
    set_handler_55         L0EB4
    exit_0
L0EB4:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1444, 0x65, 1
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
    flag_goto_47           L137C, 0x577, 1
    flag_goto_47           L137C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L137C:
    flag_goto_47           L141C, 0x453, 0
    flag_goto_47           L13B4, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L13B4:
    flag_goto_47           L13DC, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L13DC:
    flag_goto_47           L1404, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L1404:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L141C:
    flag_goto_47           L1444, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L1444:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1468:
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
    if_var_goto_21         L1554, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1554:
    if_var_goto_21         L1590, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1590:
    if_var_goto_21         L1688, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L26AC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L21B4
L1688:
    set_handler_55         0
    ret_7
L1694:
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
    if_var_goto_21         L1780, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1780:
    if_var_goto_21         L1950, 0x5000, -1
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
    spawn_slot_22          0, L26EC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1920, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L18F8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L18F8:
    flag_goto_47           L1920, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L1920:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L21B4
L1950:
    set_handler_55         0
    ret_7
L195C:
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
    if_var_goto_21         L1A48, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1A48:
    if_var_goto_21         L1C18, 0x5000, -1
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
    spawn_slot_22          0, L272C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1BE8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1BC0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L1BC0:
    flag_goto_47           L1BE8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L1BE8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L21B4
L1C18:
    set_handler_55         0
    ret_7
L1C24:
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
    if_var_goto_21         L1D10, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1D10:
    if_var_goto_21         L1EE0, 0x5000, -1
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
    spawn_slot_22          0, L276C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1EB0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1E88, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L1E88:
    flag_goto_47           L1EB0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L1EB0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L21B4
L1EE0:
    set_handler_55         0
    ret_7
L1EEC:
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
    if_var_goto_21         L1FD8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1FD8:
    if_var_goto_21         L21A8, 0x5000, -1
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
    spawn_slot_22          0, L276C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2178, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2150, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2150:
    flag_goto_47           L2178, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2178:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L21B4
L21A8:
    set_handler_55         0
    ret_7
L21B4:
    op19                   1, 0
    op97
    if_var_goto_21         L21EC, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L21EC:
    if_var_goto_21         L2214, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2214:
    op153                  0, 0
    if_var_goto_21         L2260, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2260:
    if_var_goto_21         L22C0, 1, 0
    flag_goto_47           L2298, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2298:
    flag_goto_47           L22C0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L22C0:
    if_var_goto_21         L22E8, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L22E8:
    if_var_goto_21         L2310, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L2310:
    if_var_goto_21         L2338, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L2338:
    if_var_goto_21         L2360, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L2360:
    if_var_goto_21         L2388, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L2388:
    if_var_goto_21         L23B0, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L23B0:
    if_var_goto_21         L23D8, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L23D8:
    if_var_goto_21         L2400, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L2400:
    if_var_goto_21         L2428, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L2428:
    if_var_goto_21         L2450, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L2450:
    if_var_goto_21         L2478, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L2478:
    if_var_goto_21         L24A0, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L24A0:
    if_var_goto_21         L24C8, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L24C8:
    if_var_goto_21         L24F0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L24F0:
    if_var_goto_21         L2518, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L2518:
    if_var_goto_21         L2540, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L2540:
    if_var_goto_21         L2568, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L2568:
    if_var_goto_21         L2590, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L2590:
    if_var_goto_21         L25B8, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L25B8:
    if_var_goto_21         L25E0, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L25E0:
    if_var_goto_21         L2608, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L2608:
    if_var_goto_21         L2630, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L2630:
    if_var_goto_21         L2658, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L2658:
    if_var_goto_21         L2680, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L2680:
    if_var_goto_21         L26A8, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L26A8:
    ret_7
L26AC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L26EC:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L272C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L276C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L27AC:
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
L2884:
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
L295C:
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
L2A34:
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
L2B0C:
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
L2BE4:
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
L2CBC:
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
L2D94:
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
L2E6C:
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
L2F44:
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
L301C:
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
L30F4:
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
L31CC:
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
L3360:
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
L34F4:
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
    spawn_slot_22          0, L35F0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L35F0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L362C:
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
    spawn_slot_22          0, L3728
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3728:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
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
    spawn_slot_22          0, L39CC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L39CC:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3A08:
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
    spawn_slot_22          0, L3C70
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3C70:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3CAC:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3CE8:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3D24:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3D74:
    exit_0
.data
.points  ; id, x, y
    .point 802, 560, 72
    .point 801, 512, 96
    .point 800, 536, 84
    .point 600, 192, 80
    .point 103, 608, 96
    .point 102, 640, 112
    .point 101, 544, 80
    .point 100, 560, 72
    .point 2, 560, 72
    .point 1, 536, 84
    .point 0, 672, 304
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 800,  512, 80,  528, 72,  560, 88,  544, 96
    .area 2,  592, 104,  624, 88,  640, 96,  608, 112
    .area 1,  544, 96,  512, 80,  528, 72,  560, 88
    .area 0,  752, 328,  721, 344,  688, 328,  720, 312
