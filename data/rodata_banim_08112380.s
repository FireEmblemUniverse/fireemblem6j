	.section .rodata



	.global TsaConf_BanimTmA_08112380
TsaConf_BanimTmA_08112380:	@ 0x08112380
	.incbin "fe6-base.gba", 0x112380, 0x112418 - 0x112380

	.global TsaConf_BanimTmA_08112418
TsaConf_BanimTmA_08112418:	@ 0x08112418
	.incbin "fe6-base.gba", 0x112418, 0x1124B0 - 0x112418

	.global TsaConf_BanimTmA_081124B0
TsaConf_BanimTmA_081124B0:	@ 0x081124B0
	.incbin "fe6-base.gba", 0x1124B0, 0x112548 - 0x1124B0

	.global TsaConf_BanimTmA_08112548
TsaConf_BanimTmA_08112548:	@ 0x08112548
	.incbin "fe6-base.gba", 0x112548, 0x1125E0 - 0x112548

	.global Img_081125E0
Img_081125E0: @ 081125E0
	.incbin "fe6-base.gba", 0x1125E0, (0x1127F0 - 0x1125E0) @ length: 0210

	.global Img_EfxLeftNameBox
Img_EfxLeftNameBox: @ 081127F0
	.incbin "fe6-base.gba", 0x1127F0, (0x112840 - 0x1127F0) @ length: 0050

	.global Img_EfxLeftItemBox
Img_EfxLeftItemBox: @ 08112840
	.incbin "fe6-base.gba", 0x112840, (0x1128AC - 0x112840) @ length: 006C

	.global Img_EfxRightNameBox
Img_EfxRightNameBox: @ 081128AC
	.incbin "fe6-base.gba", 0x1128AC, (0x1128FC - 0x1128AC) @ length: 0050

	.global Img_EfxRightItemBox
Img_EfxRightItemBox: @ 081128FC
	.incbin "fe6-base.gba", 0x1128FC, (0x112968 - 0x1128FC) @ length: 006C

	.global Tsa_EkrDispUP_08112968
Tsa_EkrDispUP_08112968: @ 08112968
	.incbin "fe6-base.gba", 0x112968, (0x112A1C - 0x112968) @ length: 00B4

	.global Tsa_EkrDispUP_08112A1C
Tsa_EkrDispUP_08112A1C: @ 08112A1C
	.incbin "fe6-base.gba", 0x112A1C, (0x112AD0 - 0x112A1C) @ length: 00B4

	.global gUnk_08112AD0
gUnk_08112AD0: @ 08112AD0
	.incbin "fe6-base.gba", 0x112AD0, (0x112BA4 - 0x112AD0) @ length: 00D4

	.global gUnk_08112BA4
gUnk_08112BA4: @ 08112BA4
	.incbin "fe6-base.gba", 0x112BA4, (0x112C84 - 0x112BA4) @ length: 00E0

	.global Tsa_08112C84
Tsa_08112C84: @ 08112C84
	.incbin "fe6-base.gba", 0x112C84, (0x112CD4 - 0x112C84) @ length: 0050

	.global Pal_08112CD4
Pal_08112CD4: @ 08112CD4
	.incbin "fe6-base.gba", 0x112CD4, (0x112D54 - 0x112CD4) @ length: 0080

	.global Img_EkrGaugeChar1
Img_EkrGaugeChar1: @ 08112D54
	.incbin "data/banim_ekrgauge/Img_EkrGaugeChar1.4bpp.lz"

	.global Img_EkrGaugeChar2
Img_EkrGaugeChar2: @ 08112DF4
	.incbin "data/banim_ekrgauge/Img_EkrGaugeChar2.4bpp.lz"

	.global Img_EkrGaugeUnusedNum
Img_EkrGaugeUnusedNum:
	.incbin "data/banim_ekrgauge/Img_EkrGaugeUnusedNum.4bpp"

	.global Img_EkrGaugeNum
Img_EkrGaugeNum: @ 08113024
	.incbin "data/banim_ekrgauge/Img_EkrGaugeNum.4bpp"

	.global Pal_EkrGaugeChar
Pal_EkrGaugeChar: @ 081131A4
	.incbin "data/banim_ekrgauge/Img_EkrGaugeChar1.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeChar1_Pal2.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeChar1_Pal3.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeChar1_Pal4.gbapal", 0, 0x20

	.global Img_EkrGaugeHpBar
Img_EkrGaugeHpBar: @ 08113224
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBar.4bpp"

	.global Pal_EkrGaugeHpBar1
Pal_EkrGaugeHpBar1: @ 08113424
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBar.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBar.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBar.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBar.gbapal", 0, 0x20

	.global Pal_EkrGaugeHpBar2
Pal_EkrGaugeHpBar2: @ 081134A4
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBar.gbapal", 0, 0x20

	.global Pal_EkrGaugeHpBar3
Pal_EkrGaugeHpBar3: @ 081134C4
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBarFlashing.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBarFlashing.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBarFlashing.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBarFlashing.gbapal", 0, 0x20
	.incbin "data/banim_ekrgauge/Img_EkrGaugeHpBarFlashing.gbapal", 0, 0x20

	.global Pal_BanimUnitFlashing
Pal_BanimUnitFlashing: @ 08113564
	.incbin "fe6-base.gba", 0x113564, (0x113584 - 0x113564) @ length: 0020

	.global Img_EkrExpBar
Img_EkrExpBar: @ 08113584
	.incbin "fe6-base.gba", 0x113584, (0x113884 - 0x113584) @ length: 0300

	.global Img_EkrExpBarChange
Img_EkrExpBarChange: @ 08113884
	.incbin "fe6-base.gba", 0x113884, (0x113B84 - 0x113884) @ length: 0300

	.global Img_BarNumfx
Img_BarNumfx: @ 08113B84
	.incbin "fe6-base.gba", 0x113B84, (0x113CE4 - 0x113B84) @ length: 0160

	.global Tsa_EkrExpBar
Tsa_EkrExpBar: @ 08113CE4
	.incbin "fe6-base.gba", 0x113CE4, (0x113D50 - 0x113CE4) @ length: 006C

	.global Pal_EkrExpBar
Pal_EkrExpBar: @ 08113D50
	.incbin "fe6-base.gba", 0x113D50, (0x113D70 - 0x113D50) @ length: 0020

	.global gUnk_08113D70
gUnk_08113D70: @ 08113D70
	.incbin "fe6-base.gba", 0x113D70, (0x113F98 - 0x113D70) @ length: 0228

	.global Pal_08113F98
Pal_08113F98: @ 08113F98
	.incbin "fe6-base.gba", 0x113F98, (0x113FB8 - 0x113F98) @ length: 0020

	.global Pal_08113FB8
Pal_08113FB8: @ 08113FB8
	.incbin "fe6-base.gba", 0x113FB8, (0x113FD8 - 0x113FB8) @ length: 0020

	.global Pal_08113FD8
Pal_08113FD8: @ 08113FD8
	.incbin "fe6-base.gba", 0x113FD8, (0x113FF8 - 0x113FD8) @ length: 0020

	.global Img_BanimArcherFBallistaIntro
Img_BanimArcherFBallistaIntro: @ 08113FF8
	.incbin "fe6-base.gba", 0x113FF8, (0x11446C - 0x113FF8) @ length: 0474

	.global Img_BanimArcherMBallistaIntro
Img_BanimArcherMBallistaIntro: @ 0811446C
	.incbin "fe6-base.gba", 0x11446C, (0x11490C - 0x11446C) @ length: 04A0

	.global Img_BanimSnipperFBallistaIntro
Img_BanimSnipperFBallistaIntro: @ 0811490C
	.incbin "fe6-base.gba", 0x11490C, (0x114D80 - 0x11490C) @ length: 0474

	.global Img_LevelUpFrame
Img_LevelUpFrame: @ 08114D80
	.incbin "fe6-base.gba", 0x114D80, (0x114FCC - 0x114D80) @ length: 024C

	.global Tm_LevelUpFrame
Tm_LevelUpFrame: @ 08114FCC
	.incbin "fe6-base.gba", 0x114FCC, (0x1150C8 - 0x114FCC) @ length: 00FC

	.global Pal_LevelUpFrame
Pal_LevelUpFrame: @ 081150C8
	.incbin "fe6-base.gba", 0x1150C8, (0x1150E8 - 0x1150C8) @ length: 0020

	.global Img_LvupApfx
Img_LvupApfx: @ 081150E8
	.incbin "fe6-base.gba", 0x1150E8, (0x1152FC - 0x1150E8) @ length: 0214

	.global Pal_LvupApfx
Pal_LvupApfx: @ 081152FC
	.incbin "fe6-base.gba", 0x1152FC, (0x11531C - 0x1152FC) @ length: 0020

	.global Img_EkrPopup
Img_EkrPopup: @ 0811531C
	.incbin "fe6-base.gba", 0x11531C, (0x115378 - 0x11531C) @ length: 005C

	.global Img_EkrUnkPopup
Img_EkrUnkPopup: @ 08115378
	.incbin "fe6-base.gba", 0x115378, (0x115478 - 0x115378) @ length: 0100

	.global Pal_EkrPopup
Pal_EkrPopup: @ 08115478
	.incbin "fe6-base.gba", 0x115478, (0x115498 - 0x115478) @ length: 0020

	.global Tsa_EkrPopup
Tsa_EkrPopup: @ 08115498
	.incbin "fe6-base.gba", 0x115498, (0x115524 - 0x115498) @ length: 008C

	.global Img_ArenaBattleBg
Img_ArenaBattleBg: @ 08115524
	.incbin "fe6-base.gba", 0x115524, (0x117B90 - 0x115524) @ length: 266C

	.global Tsa_ArenaBattleBg
Tsa_ArenaBattleBg: @ 08117B90
	.incbin "fe6-base.gba", 0x117B90, (0x118330 - 0x117B90) @ length: 07A0

	.global Pal_ArenaBattleBg_A
Pal_ArenaBattleBg_A:
	.incbin "fe6-base.gba", 0x118330, 0x80

	.global Pal_ArenaBattleBg_B
Pal_ArenaBattleBg_B:
	.incbin "fe6-base.gba", 0x1183B0, 0x80

	.global Pal_ArenaBattleBg_C
Pal_ArenaBattleBg_C:
	.incbin "fe6-base.gba", 0x118430, 0x80

	.global Img_EkrBaseKaiten1
Img_EkrBaseKaiten1:
	.incbin "fe6-base.gba", 0x1184B0, (0x1189B4 - 0x1184B0)

	.global Img_EkrBaseKaiten2
Img_EkrBaseKaiten2:
	.incbin "fe6-base.gba", 0x1189B4, (0x118E40 - 0x1189B4)

	.global Img_EkrBaseKaiten3
Img_EkrBaseKaiten3:
	.incbin "fe6-base.gba", 0x118E40, (0x119298 - 0x118E40)

	.global Img_EkrBaseKaiten4
Img_EkrBaseKaiten4:
	.incbin "fe6-base.gba", 0x119298, (0x1197CC - 0x119298)

	.global Img_EkrBaseKaiten5
Img_EkrBaseKaiten5:
	.incbin "fe6-base.gba", 0x1197CC, (0x119CD8 - 0x1197CC)

	.global Pal_EkrBaseKaiten
Pal_EkrBaseKaiten: @ 08119CD8
	.incbin "fe6-base.gba", 0x119CD8, (0x119CDC - 0x119CD8) @ length: 0004
