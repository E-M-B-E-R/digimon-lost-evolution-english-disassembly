; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x50D8, 0x510A, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    map_load_50            0, 0xC0, 0, 0
    op41                   0xE
    op69                   L2030
    stage_trigger_99       -1, L2208
    call_6                 L0180
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L21D4
    goto_10                L1F68
L008C:
    actor_spawn_53         0x64, L01C0, 0x12, 0x20C, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0794, 0x13, 0x20D, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0D68, 0x14, 0x20E, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L133C, 0x15, 0x20F, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1910, 0x16, 0x22B, 1, 1, 7, 2, 0, 0, 0
    ret_7
L0180:
    area_trigger_52        0, L1EE4, 1, 0
    area_trigger_52        1, L1F10, 1, 0
    area_trigger_52        2, L1F3C, 1, 0
    ret_7
L01C0:
    flag_goto_47           L01EC, 0x451, 1
    flag_goto_47           L01EC, 0x522, 0
    set_handler_55         L03CC
    run_handler_56
L01EC:
    flag_goto_47           L0228, 0x451, 1
    flag_goto_47           L0228, 0x522, 1
    flag_goto_47           L0228, 0x461, 0
    set_handler_55         L042C
    run_handler_56
L0228:
    flag_goto_47           L0264, 0x451, 1
    flag_goto_47           L0264, 0x461, 1
    flag_goto_47           L0264, 0x462, 0
    set_handler_55         L048C
    run_handler_56
L0264:
    flag_goto_47           L02A0, 0x451, 1
    flag_goto_47           L02A0, 0x462, 1
    flag_goto_47           L02A0, 0x463, 0
    set_handler_55         L04EC
    run_handler_56
L02A0:
    flag_goto_47           L02DC, 0x451, 1
    flag_goto_47           L02DC, 0x463, 1
    flag_goto_47           L02DC, 0x464, 0
    set_handler_55         L054C
    run_handler_56
L02DC:
    flag_goto_47           L0308, 0x451, 1
    flag_goto_47           L0308, 0x464, 1
    set_handler_55         L05AC
    run_handler_56
L0308:
    flag_goto_47           L0324, 0x452, 1
    set_handler_55         L060C
    run_handler_56
L0324:
    flag_goto_47           L0360, 0x453, 1
    flag_goto_47           L0360, 0x465, 0
    flag_goto_47           L0360, 0xB53, 0
    set_handler_55         L066C
    run_handler_56
L0360:
    flag_goto_47           L039C, 0x453, 1
    flag_goto_47           L039C, 0x465, 0
    flag_goto_47           L039C, 0xB53, 1
    set_handler_55         L06D4
    run_handler_56
L039C:
    flag_goto_47           L03C8, 0x453, 1
    flag_goto_47           L03C8, 0x465, 1
    set_handler_55         L0734
    run_handler_56
L03C8:
    exit_0
L03CC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE02    ;= "Strong! Fast! Beautiful! Yeaaah! Gaogamon! ......... Hah, I just felt like saying that. There's no reason in particular."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L042C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE03    ;= "You beat the Local Champion? You better head to the Colosseum. I also once planned on fighting on the Tamer Unions home turf... Thrashing and bashing around... But before that could happen... My Tamer faced a setback, and was utterly crushed..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L048C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE04    ;= "I wondered where he went... But he's in the Championship, huh? I'm glad, that's reassuring... Wait, no! That's terrible! So scary... ......... Uwaaaaaaaaaah!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L04EC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE05    ;= "I wondered where he went... But he's in the Championship, huh? I'm glad, that's reassuring... Wait, no! That's terrible! So scary... ......... Uwaaaaaaaaaah!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L054C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE06    ;= "I wondered where he went... But he's in the Championship, huh? I'm glad, that's reassuring... Wait, no! That's terrible! So scary... ......... Uwaaaaaaaaaah!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L05AC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE07    ;= "The Colosseum was attacked and the Union destroyed?! W...What?! I won't forgive this! I had always dreamed of participating at the Colosseum! Please, you've gotta help! Don't let my dream die!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L060C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xEC2    ;= "The DigiColosseum and Union are very important to us! It's a dream that we'll reach, someday! Please, ^P! Save everyone!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L066C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xFA6    ;= "You defeated the Selectors?! That's great news! But of course I knew all along you'd be able to do it!"
    textbox_close_92
    flag_set_45            0xB53
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L06D4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xFA7    ;= "While I had no doubt you'd be able to defeat the Selectors... I didn't expect you'd be able to do it so easily... You really are a Tamer beyond comparison."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0734:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xFA8    ;= "Legend Tamer, huh...? There's no longer anyone who can stand against you... It was my dream to become number one at the Colosseum... But it looks like you're the one who fufilled that dream..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0794:
    flag_goto_47           L07C0, 0x451, 1
    flag_goto_47           L07C0, 0x522, 0
    set_handler_55         L09A0
    run_handler_56
L07C0:
    flag_goto_47           L07FC, 0x451, 1
    flag_goto_47           L07FC, 0x522, 1
    flag_goto_47           L07FC, 0x461, 0
    set_handler_55         L0A00
    run_handler_56
L07FC:
    flag_goto_47           L0838, 0x451, 1
    flag_goto_47           L0838, 0x461, 1
    flag_goto_47           L0838, 0x462, 0
    set_handler_55         L0A60
    run_handler_56
L0838:
    flag_goto_47           L0874, 0x451, 1
    flag_goto_47           L0874, 0x462, 1
    flag_goto_47           L0874, 0x463, 0
    set_handler_55         L0AC0
    run_handler_56
L0874:
    flag_goto_47           L08B0, 0x451, 1
    flag_goto_47           L08B0, 0x463, 1
    flag_goto_47           L08B0, 0x464, 0
    set_handler_55         L0B20
    run_handler_56
L08B0:
    flag_goto_47           L08DC, 0x451, 1
    flag_goto_47           L08DC, 0x464, 1
    set_handler_55         L0B80
    run_handler_56
L08DC:
    flag_goto_47           L08F8, 0x452, 1
    set_handler_55         L0BE0
    run_handler_56
L08F8:
    flag_goto_47           L0934, 0x453, 1
    flag_goto_47           L0934, 0x465, 0
    flag_goto_47           L0934, 0xB54, 0
    set_handler_55         L0C40
    run_handler_56
L0934:
    flag_goto_47           L0970, 0x453, 1
    flag_goto_47           L0970, 0x465, 0
    flag_goto_47           L0970, 0xB54, 1
    set_handler_55         L0CA8
    run_handler_56
L0970:
    flag_goto_47           L099C, 0x453, 1
    flag_goto_47           L099C, 0x465, 1
    set_handler_55         L0D08
    run_handler_56
L099C:
    exit_0
L09A0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE08    ;= "Did you enter this city with that foolishly smiling face and think... 'Oh, this place seems nice, I can lower my guard here!'...? Guys like you just end up scurrying home, eyes full of tears!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0A00:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE09    ;= "The Local Champion lost...? I can't believe it... And by the brat with that cheeky smile, too?! I may have underestimated you..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0A60:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE0A    ;= "Bronze, huh? Well, you defeated the Champion, so it shouldn't have been difficult."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0AC0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE0B    ;= "Silver, huh? Well, you defeated the Champion, so it shouldn't have been difficult."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0B20:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE0C    ;= "Gold Tamer?! ........ That's pretty incredible... I'm honestly not sure what to think right now..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0B80:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE0D    ;= "I heard a rumor that you were going to fight the Selectors? You're gonna save all those kidnapped by them, too? Why are you being so foolish? It all seems so crazy... ...But you're determined, and we know you have crazy skills. While I'm totally uncool, your coolness is off the charts! Go, ^P! Defeat those Selectors!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0BE0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xEC3    ;= "I see, so you're finally going to fight the Selectors... ...You really are cool. Too cool, it's becoming tedious. Go on, ^P! Teach them a lesson!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0C40:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xFA9    ;= "I heard the rumors, you defeated the Selectors, right? Plus by the sounds of it, you saved all those who'd been kidnapped too. You truly are a real-deal savior. You're so cool, its depressing for losers like us..."
    textbox_close_92
    flag_set_45            0xB54
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0CA8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xFAA    ;= "Oh yeah, I forgot to say... Thank you for saving the Digital World. Please ignore my monotone voice."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D08:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xFAB    ;= "I heard you'd become a Legend Tamer. Not that I had intended on making a comment or anything... ......... ......... Must be nice..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D68:
    flag_goto_47           L0D94, 0x451, 1
    flag_goto_47           L0D94, 0x522, 0
    set_handler_55         L0F74
    run_handler_56
L0D94:
    flag_goto_47           L0DD0, 0x451, 1
    flag_goto_47           L0DD0, 0x522, 1
    flag_goto_47           L0DD0, 0x461, 0
    set_handler_55         L0FD4
    run_handler_56
L0DD0:
    flag_goto_47           L0E0C, 0x451, 1
    flag_goto_47           L0E0C, 0x461, 1
    flag_goto_47           L0E0C, 0x462, 0
    set_handler_55         L1034
    run_handler_56
L0E0C:
    flag_goto_47           L0E48, 0x451, 1
    flag_goto_47           L0E48, 0x462, 1
    flag_goto_47           L0E48, 0x463, 0
    set_handler_55         L1094
    run_handler_56
L0E48:
    flag_goto_47           L0E84, 0x451, 1
    flag_goto_47           L0E84, 0x463, 1
    flag_goto_47           L0E84, 0x464, 0
    set_handler_55         L10F4
    run_handler_56
L0E84:
    flag_goto_47           L0EB0, 0x451, 1
    flag_goto_47           L0EB0, 0x464, 1
    set_handler_55         L1154
    run_handler_56
L0EB0:
    flag_goto_47           L0ECC, 0x452, 1
    set_handler_55         L11B4
    run_handler_56
L0ECC:
    flag_goto_47           L0F08, 0x453, 1
    flag_goto_47           L0F08, 0x465, 0
    flag_goto_47           L0F08, 0xB55, 0
    set_handler_55         L1214
    run_handler_56
L0F08:
    flag_goto_47           L0F44, 0x453, 1
    flag_goto_47           L0F44, 0x465, 0
    flag_goto_47           L0F44, 0xB55, 1
    set_handler_55         L127C
    run_handler_56
L0F44:
    flag_goto_47           L0F70, 0x453, 1
    flag_goto_47           L0F70, 0x465, 1
    set_handler_55         L12DC
    run_handler_56
L0F70:
    exit_0
L0F74:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE0E    ;= "Hmph, another incompetent Tamer has gotten lost, huh? There's no way you can win and continue forward... So just hurry and leave! You can't stay in this city!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0FD4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE0F    ;= "What? You defeated the Local Champion? Then the next Champion is a nonchalant character like you?? No? I guess not, huh... It's WaruSeadramon?! Isn't that somehow worse?!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1034:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE10    ;= "Are you polishing your skills at the DigiColosseum...? I see... So that's why you and your Digimon have gotten stronger..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1094:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE11    ;= "The ones who stop here, and the ones who move onto the Colosseum, The difference in strength is supposedly very small, but... That 'small' has an enormous meaning."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L10F4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE12    ;= "Saying you're a Gold Tamer is like a sick joke, you know... Even if my Tamer has a change of heart now... They still wouldn't be able to catch up with you, no matter what."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1154:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE13    ;= "I see... I shouldn't say this, but I feel a little relieved. I realized that things won't always go your way, Even if you become the strongest Tamer in the Digital World. Despite that, you're gonna go fight the Selectors, right? That's precisely why you are the best."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L11B4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xEC4    ;= "So the strongest Tamer in the Digital World is going... You might actually be able to win against them. No! I'm sure you will! You're the World Champion!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1214:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xFAC    ;= "So you actually defeated the Selectors. I'd heard the rumors but didn't fully believe them until now. But isn't it a little odd you somehow defeated them alone? ...It isn't that weird? I guess if you say so... After all, you are the best Tamer in the Digital World."
    textbox_close_92
    flag_set_45            0xB55
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L127C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xFAD    ;= "Well, that's good. Really great. Wonderful. Everyone returned safe and sound, the bad guys have been defeated. ...And yet, why do I feel so uneasy...?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L12DC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xFAE    ;= "You're a Legend Tamer? That's incredible, but... Aren't you a little young to become a legend...?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L133C:
    flag_goto_47           L1368, 0x451, 1
    flag_goto_47           L1368, 0x522, 0
    set_handler_55         L1548
    run_handler_56
L1368:
    flag_goto_47           L13A4, 0x451, 1
    flag_goto_47           L13A4, 0x522, 1
    flag_goto_47           L13A4, 0x461, 0
    set_handler_55         L15A8
    run_handler_56
L13A4:
    flag_goto_47           L13E0, 0x451, 1
    flag_goto_47           L13E0, 0x461, 1
    flag_goto_47           L13E0, 0x462, 0
    set_handler_55         L1608
    run_handler_56
L13E0:
    flag_goto_47           L141C, 0x451, 1
    flag_goto_47           L141C, 0x462, 1
    flag_goto_47           L141C, 0x463, 0
    set_handler_55         L1668
    run_handler_56
L141C:
    flag_goto_47           L1458, 0x451, 1
    flag_goto_47           L1458, 0x463, 1
    flag_goto_47           L1458, 0x464, 0
    set_handler_55         L16C8
    run_handler_56
L1458:
    flag_goto_47           L1484, 0x451, 1
    flag_goto_47           L1484, 0x464, 1
    set_handler_55         L1728
    run_handler_56
L1484:
    flag_goto_47           L14A0, 0x452, 1
    set_handler_55         L1788
    run_handler_56
L14A0:
    flag_goto_47           L14DC, 0x453, 1
    flag_goto_47           L14DC, 0x465, 0
    flag_goto_47           L14DC, 0xB56, 0
    set_handler_55         L17E8
    run_handler_56
L14DC:
    flag_goto_47           L1518, 0x453, 1
    flag_goto_47           L1518, 0x465, 0
    flag_goto_47           L1518, 0xB56, 1
    set_handler_55         L1850
    run_handler_56
L1518:
    flag_goto_47           L1544, 0x453, 1
    flag_goto_47           L1544, 0x465, 1
    set_handler_55         L18B0
    run_handler_56
L1544:
    exit_0
L1548:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE14    ;= "Argh, it's so chilly and depressing here... I'm so tired of this, I should just go to West City... ......... I guess I will return there, since it's not like I can go forward."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L15A8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE15    ;= "You beat the Local Champion?! Yeah! Good job! Meanwhile I've just been rotting in this depressing city. So just hearing someone got destroyed makes me feel better♪"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1608:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE16    ;= "Rank up...? What the heck is that? What I like to hear are stories of people getting taken down! Not your boring success stories!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1668:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE17    ;= "Rank up...? What the heck is that? What I like to hear are stories of people getting taken down! Not your boring success stories!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L16C8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE18    ;= "Rank up...? What the heck is that? What I like to hear are stories of people getting taken down! Not your boring success stories!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1728:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE19    ;= "...What? The DigiColosseum was attacked?! While I like to hear about people getting taken down... I don't like something like that! That's not something to laugh over! You said you'd become a Platinum Tamer, right?! So go! Go on and get rid of those Selectors!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1788:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xEC5    ;= "I love hearing your stories about defeating others. If you're able to defeat the Selectors, then... I'll be glad to hear your success story, okay?!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L17E8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xFAF    ;= "...You defeated the Selectors? You actually did it?! I love hearing stories about others getting beat up! Even better when the bad guy is really annoying!"
    textbox_close_92
    flag_set_45            0xB56
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1850:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xFB0    ;= "Alright, I'll praise you from the bottom of my heart. Thank you, ^P."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L18B0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xFB1    ;= "You ranked up?! To Legend Tamer?! I don't really like hearing others' success stories, but... I'll make an exception for you! Even though its a little annoying... Well, whatever. You did great out there!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1910:
    flag_goto_47           L193C, 0x451, 1
    flag_goto_47           L193C, 0x522, 0
    set_handler_55         L1B1C
    run_handler_56
L193C:
    flag_goto_47           L1978, 0x451, 1
    flag_goto_47           L1978, 0x522, 1
    flag_goto_47           L1978, 0x461, 0
    set_handler_55         L1B7C
    run_handler_56
L1978:
    flag_goto_47           L19B4, 0x451, 1
    flag_goto_47           L19B4, 0x461, 1
    flag_goto_47           L19B4, 0x462, 0
    set_handler_55         L1BDC
    run_handler_56
L19B4:
    flag_goto_47           L19F0, 0x451, 1
    flag_goto_47           L19F0, 0x462, 1
    flag_goto_47           L19F0, 0x463, 0
    set_handler_55         L1C3C
    run_handler_56
L19F0:
    flag_goto_47           L1A2C, 0x451, 1
    flag_goto_47           L1A2C, 0x463, 1
    flag_goto_47           L1A2C, 0x464, 0
    set_handler_55         L1C9C
    run_handler_56
L1A2C:
    flag_goto_47           L1A58, 0x451, 1
    flag_goto_47           L1A58, 0x464, 1
    set_handler_55         L1CFC
    run_handler_56
L1A58:
    flag_goto_47           L1A74, 0x452, 1
    set_handler_55         L1D5C
    run_handler_56
L1A74:
    flag_goto_47           L1AB0, 0x453, 1
    flag_goto_47           L1AB0, 0x465, 0
    flag_goto_47           L1AB0, 0xB57, 0
    set_handler_55         L1DBC
    run_handler_56
L1AB0:
    flag_goto_47           L1AEC, 0x453, 1
    flag_goto_47           L1AEC, 0x465, 0
    flag_goto_47           L1AEC, 0xB57, 1
    set_handler_55         L1E24
    run_handler_56
L1AEC:
    flag_goto_47           L1B18, 0x453, 1
    flag_goto_47           L1B18, 0x465, 1
    set_handler_55         L1E84
    run_handler_56
L1B18:
    exit_0
L1B1C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1A    ;= "Don't you think everyone here has deteriorated in skill? Being unable to reach the place so close to you... It's more painful than giving up on things you never wished for. I'm talking about us here, by the way♪ Just thinking that we could be like this forever, It makes me want to scream... .......... Hyaaaaaaaaah!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1B7C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1B    ;= "I see... So you can already escape this city...? Hehehehehe...♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1BDC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1C    ;= "If we store up our frustration too much... It'll feel kinda good, won't it? Hehehehehe...♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1C3C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1D    ;= "If we store up our frustration too much... It'll feel kinda good, won't it? Hehehehehe...♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1C9C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1E    ;= "If we store up our frustration too much... It'll feel kinda good, won't it? Hehehehehe...♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1CFC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1F    ;= "So you're off to fight the Selectors with everyone's hopes riding on you. As for me? I'll just be here counting leaves. Hehehehehe...♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1D5C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xEC6    ;= "Whenever I look at you, I can't help but feel a little disillusioned. If you're really going to fight the Selectors to protect the world, Then my pathetic frustration is just pointless chatter... Ahahahahaha... Well, good luck♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1DBC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xFB2    ;= "Oh, if it isn't our savior. They say you saved the world? That you infiltrated the Selectors base all on your own, Destroyed the Erasers, and took out the Selectors with ease. Not to mention you took back all the kidnapped Tamers, And repaired the Digital World with ease... The more I hear it, the more it sounds like some ridiculous joke. ...Hm? Half are just rumors? Then that means... Half of that is actually true...?"
    textbox_close_92
    flag_set_45            0xB57
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1E24:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xFB3    ;= "At any rate, I must thank you. For everything you've done, from the bottom of my heart, thank you. That's if... I still have a heart somewhere inside me... eh?"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1E84:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xFB4    ;= "Finally... that is to say, At last... that is to say, After all... that is to say, Right now... that is to say, You've become a Legend Tamer. Congratulations, ^P. There's no doubt about it, you're the best Tamer out there."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1EE4:
    set_handler_55         L1EF0
    exit_0
L1EF0:
    call_6                 L21B8
    obj_destroy_51         0
    warp_70                0xBF, 0, 0    ;= "North City, map 2417"
L1F10:
    set_handler_55         L1F1C
    exit_0
L1F1C:
    call_6                 L21B8
    obj_destroy_51         0
    warp_70                0xBB, 0, 0    ;= "North City, map 2413"
L1F3C:
    set_handler_55         L1F48
    exit_0
L1F48:
    call_6                 L21B8
    obj_destroy_51         0
    warp_70                0xB6, 0, 0    ;= "Proxy Island, map 2408"
L1F68:
    op158
    op153                  0, 0
    op176
    op57
L1F80:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2020, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    op153                  3, 0
    if_var_goto_21         L2000, 0, 0
    op175                  1
    branch5_5              L2008
L2000:
    op175                  0
L2008:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2020:
    wait_frames_11         0
    jump_1                 L1F80
L2030:
    set_handler_55         L203C
    exit_0
L203C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2080, 0x77, 1
    goto_10                L2090
L2080:
    op57
    set_handler_55         0
    ret_7
L2090:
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
    spawn_slot_22          0, L5084
    wait_frames_11         0x5A
    op26                   0
    call_6                 L21B8
    flag_goto_47           L2190, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2190:
    flag_goto_47           L21B8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L21B8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L21D4:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2208:
    set_handler_55         L2214
    exit_0
L2214:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L27A4, 0x65, 1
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
    flag_goto_47           L26DC, 0x577, 1
    flag_goto_47           L26DC, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L26DC:
    flag_goto_47           L277C, 0x453, 0
    flag_goto_47           L2714, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L2714:
    flag_goto_47           L273C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L273C:
    flag_goto_47           L2764, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L2764:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L277C:
    flag_goto_47           L27A4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L27A4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L27C8:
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
    if_var_goto_21         L28B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L28B4:
    if_var_goto_21         L28F0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L28F0:
    if_var_goto_21         L29E8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3A0C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3514
L29E8:
    set_handler_55         0
    ret_7
L29F4:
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
    if_var_goto_21         L2AE0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2AE0:
    if_var_goto_21         L2CB0, 0x5000, -1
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
    spawn_slot_22          0, L3A4C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2C80, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2C58, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2C58:
    flag_goto_47           L2C80, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2C80:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3514
L2CB0:
    set_handler_55         0
    ret_7
L2CBC:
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
    if_var_goto_21         L2DA8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2DA8:
    if_var_goto_21         L2F78, 0x5000, -1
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
    spawn_slot_22          0, L3A8C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2F48, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2F20, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2F20:
    flag_goto_47           L2F48, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2F48:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3514
L2F78:
    set_handler_55         0
    ret_7
L2F84:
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
    if_var_goto_21         L3070, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3070:
    if_var_goto_21         L3240, 0x5000, -1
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
    spawn_slot_22          0, L3ACC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3210, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L31E8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L31E8:
    flag_goto_47           L3210, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3210:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3514
L3240:
    set_handler_55         0
    ret_7
L324C:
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
    if_var_goto_21         L3338, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3338:
    if_var_goto_21         L3508, 0x5000, -1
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
    spawn_slot_22          0, L3ACC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L34D8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L34B0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L34B0:
    flag_goto_47           L34D8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L34D8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3514
L3508:
    set_handler_55         0
    ret_7
L3514:
    op19                   1, 0
    op97
    if_var_goto_21         L354C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L354C:
    if_var_goto_21         L3574, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3574:
    op153                  0, 0
    if_var_goto_21         L35C0, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L35C0:
    if_var_goto_21         L3620, 1, 0
    flag_goto_47           L35F8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L35F8:
    flag_goto_47           L3620, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3620:
    if_var_goto_21         L3648, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3648:
    if_var_goto_21         L3670, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L3670:
    if_var_goto_21         L3698, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L3698:
    if_var_goto_21         L36C0, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L36C0:
    if_var_goto_21         L36E8, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L36E8:
    if_var_goto_21         L3710, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L3710:
    if_var_goto_21         L3738, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L3738:
    if_var_goto_21         L3760, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L3760:
    if_var_goto_21         L3788, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L3788:
    if_var_goto_21         L37B0, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L37B0:
    if_var_goto_21         L37D8, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L37D8:
    if_var_goto_21         L3800, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L3800:
    if_var_goto_21         L3828, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L3828:
    if_var_goto_21         L3850, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L3850:
    if_var_goto_21         L3878, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L3878:
    if_var_goto_21         L38A0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L38A0:
    if_var_goto_21         L38C8, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L38C8:
    if_var_goto_21         L38F0, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L38F0:
    if_var_goto_21         L3918, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L3918:
    if_var_goto_21         L3940, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L3940:
    if_var_goto_21         L3968, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L3968:
    if_var_goto_21         L3990, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L3990:
    if_var_goto_21         L39B8, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L39B8:
    if_var_goto_21         L39E0, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L39E0:
    if_var_goto_21         L3A08, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L3A08:
    ret_7
L3A0C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A4C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A8C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3ACC:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3B0C:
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
L3BE4:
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
L3CBC:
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
L3D94:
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
L3E6C:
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
L3F44:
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
L401C:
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
L40F4:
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
L41CC:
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
L42A4:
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
L437C:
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
L4454:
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
L452C:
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
L46C0:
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
L4854:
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
    spawn_slot_22          0, L4950
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4950:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L498C:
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
    spawn_slot_22          0, L4A88
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4A88:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4AC4:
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
    spawn_slot_22          0, L4D2C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4D2C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4D68:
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
    spawn_slot_22          0, L4FD0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4FD0:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L500C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5048:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5084:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L50D4:
    exit_0
.data
.points  ; id, x, y
    .point 104, 384, 560
    .point 103, 176, 488
    .point 102, 320, 352
    .point 101, 528, 328
    .point 100, 512, 128
    .point 0, 656, 152
    .point 1, 512, 688
    .point 2, 112, 600
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  656, 120,  688, 104,  752, 136,  720, 152
    .area 1,  608, 704,  544, 736,  512, 720,  576, 688
    .area 2,  16, 616,  48, 600,  112, 632,  80, 648
