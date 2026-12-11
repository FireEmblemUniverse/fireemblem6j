	.section .rodata

	.global Img_LimitViewSquares
Img_LimitViewSquares: @ 08308B98
	.incbin "fe6-base.gba", 0x308B98, (0x308E98 - 0x308B98) @ length: 0300

	.global Pal_LimitViewBlue
Pal_LimitViewBlue: @ 08308E98
	.incbin "fe6-base.gba", 0x308E98, (0x308EF8 - 0x308E98) @ length: 0060

	.global Pal_LimitViewRed
Pal_LimitViewRed: @ 08308EF8
	.incbin "fe6-base.gba", 0x308EF8, (0x308F58 - 0x308EF8) @ length: 0060

	.global Pal_LimitViewGreen
Pal_LimitViewGreen: @ 08308F58
	.incbin "fe6-base.gba", 0x308F58, (0x308FB8 - 0x308F58) @ length: 0060

	.global Img_MovePath
Img_MovePath: @ 08308FB8
	.incbin "fe6-base.gba", 0x308FB8, (0x3091F0 - 0x308FB8) @ length: 0238

	.global Pal_MovePath
Pal_MovePath: @ 083091F0
	.incbin "fe6-base.gba", 0x3091F0, (0x309210 - 0x3091F0) @ length: 0020

	.global Img_StatusHealEffect
Img_StatusHealEffect: @ 08309210
	.incbin "fe6-base.gba", 0x309210, (0x309298 - 0x309210) @ length: 0088

	.global Pal_StatusHealEffect
Pal_StatusHealEffect: @ 08309298
	.incbin "fe6-base.gba", 0x309298, (0x3092B8 - 0x309298) @ length: 0020

	.global Tsa_StatusHealEffect
Tsa_StatusHealEffect: @ 083092B8
	.incbin "fe6-base.gba", 0x3092B8, (0x3092CC - 0x3092B8) @ length: 0014

	.global Img_PlayRankTimeOBJ
Img_PlayRankTimeOBJ: @ 083092CC
	.incbin "fe6-base.gba", 0x3092CC, (0x3093EC - 0x3092CC) @ length: 0120

	.global Tsa_StatusScreen_FactionInfoFrame
Tsa_StatusScreen_FactionInfoFrame: @ 083093EC
	.incbin "fe6-base.gba", 0x3093EC, (0x3093F8 - 0x3093EC) @ length: 000C

	.global Tsa_StatusScreen_PlaytimeFrame
Tsa_StatusScreen_PlaytimeFrame: @ 083093F8
	.incbin "fe6-base.gba", 0x3093F8, (0x309408 - 0x3093F8) @ length: 0010

	.global Tsa_StatusScreen_ExtraMapInfoBg
Tsa_StatusScreen_ExtraMapInfoBg: @ 08309408
	.incbin "fe6-base.gba", 0x309408, (0x309474 - 0x309408) @ length: 006C

	.global Pal_ChapterTitleBG1
Pal_ChapterTitleBG1: @ 08309474
	.incbin "data/chaptertitle/Img_ChapterTitleBG1.gbapal", 0, 0x20
	.incbin "data/chaptertitle/Img_ChapterTitleBG1_unselected.gbapal", 0, 0x20
	.incbin "data/chaptertitle/Img_ChapterTitleBG1_hard.gbapal", 0, 0x20
	.incbin "data/chaptertitle/Img_ChapterTitleBG1_unused.gbapal", 0, 0x20

	.global Pal_ChapterTitleText
Pal_ChapterTitleText: @ 083094F4
	.incbin "data/chaptertitle/Pal_ChapterTitleText1.gbapal", 0, 0x20
	.incbin "data/chaptertitle/Pal_ChapterTitleText2.gbapal", 0, 0x20
	.incbin "data/chaptertitle/Pal_ChapterTitleText3.gbapal", 0, 0x20
	.incbin "data/chaptertitle/Pal_ChapterTitleText4.gbapal", 0, 0x20

	.global Img_ChapterIntroMotif
Img_ChapterIntroMotif: @ 08309574
	.incbin "fe6-base.gba", 0x309574, (0x30A574 - 0x309574) @ length: 1000

	.global Tm_ChapterIntroMotif
Tm_ChapterIntroMotif: @ 0830A574
	.incbin "fe6-base.gba", 0x30A574, (0x30A770 - 0x30A574) @ length: 01FC

	.global Pal_ChapterIntroMotif
Pal_ChapterIntroMotif: @ 0830A770
	.incbin "fe6-base.gba", 0x30A770, (0x30A790 - 0x30A770) @ length: 0020

	.global Img_ChapterIntroFog
Img_ChapterIntroFog: @ 0830A790
	.incbin "data/chaptertitle/Img_ChapterIntroFog.4bpp.lz"

	.global Pal_ChapterIntroFog
Pal_ChapterIntroFog: @ 0830C414
	.incbin "data/chaptertitle/Img_ChapterIntroFog.gbapal", 0, 0x20

	@ seems a image?
	.incbin "fe6-base.gba", 0x30C434, (0x30C804 - 0x30C434) @ length: 03F0

	.global Img_ChapterTitleBG1
Img_ChapterTitleBG1: @ 0830C804
	@ .incbin "data/chaptertitle/Img_ChapterTitleBG1.4bpp.lz"
	.incbin "data/chaptertitle/Img_ChapterTitleBG1_crop.4bpp.lz"

	.global Img_ChapterTitleBG2
Img_ChapterTitleBG2: @ 0830CFE0
	.incbin "fe6-base.gba", 0x30CFE0, (0x30D4F0 - 0x30CFE0) @ length: 0510

	.global Tsa_ChapterTitleFxDefaultBG
Tsa_ChapterTitleFxDefaultBG: @ 0830D4F0
	.incbin "fe6-base.gba", 0x30D4F0, (0x30D5E4 - 0x30D4F0) @ length: 00F4

	.global Pal_ChapterTitleBG2
Pal_ChapterTitleBG2: @ 0830D5E4
	.incbin "fe6-base.gba", 0x30D5E4, (0x30D604 - 0x30D5E4) @ length: 0020

	.global Img_GameOverText
Img_GameOverText: @ 0830D604
	.incbin "fe6-base.gba", 0x30D604, (0x30D93C - 0x30D604) @ length: 0338

	.global Pal_GameOverText
Pal_GameOverText: @ 0830D93C
	.incbin "fe6-base.gba", 0x30D93C, (0x30D95C - 0x30D93C) @ length: 0020

	.global Pal_Unk_0830D95C
Pal_Unk_0830D95C: @ 0830D95C
	.incbin "fe6-base.gba", 0x30D95C, (0x30D97C - 0x30D95C) @ length: 0020

	.global Tsa_Unk_0830D97C
Tsa_Unk_0830D97C: @ 0830D97C
	.incbin "fe6-base.gba", 0x30D97C, (0x30D9C0 - 0x30D97C) @ length: B038

	.global Img_ChapterTitle_Ch1
Img_ChapterTitle_Ch1:	@ 0x30D9C0
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch1.4bpp.lz"

	.global Img_ChapterTitle_Ch2
Img_ChapterTitle_Ch2:	@ 0x30DDBC
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch2.4bpp.lz"

	.global Img_ChapterTitle_Ch3
Img_ChapterTitle_Ch3:	@ 0x30E1DC
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch3.4bpp.lz"

	.global Img_ChapterTitle_Ch4
Img_ChapterTitle_Ch4:	@ 0x30E640
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch4.4bpp.lz"

	.global Img_ChapterTitle_Ch5
Img_ChapterTitle_Ch5:	@ 0x30EA4C
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch5.4bpp.lz"

	.global Img_ChapterTitle_Ch6
Img_ChapterTitle_Ch6:	@ 0x30EDC8
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch6.4bpp.lz"

	.global Img_ChapterTitle_Ch7
Img_ChapterTitle_Ch7:	@ 0x30F250
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch7.4bpp.lz"

	.global Img_ChapterTitle_Ch8
Img_ChapterTitle_Ch8:	@ 0x30F6C4
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch8.4bpp.lz"

	.global Img_ChapterTitle_Ch8X
Img_ChapterTitle_Ch8X:	@ 0x30F9B8
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch8X.4bpp.lz"

	.global Img_ChapterTitle_Ch9
Img_ChapterTitle_Ch9:	@ 0x30FE60
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch9.4bpp.lz"

	.global Img_ChapterTitle_Ch10A
Img_ChapterTitle_Ch10A:	@ 0x3102CC
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch10A.4bpp.lz"

	.global Img_ChapterTitle_Ch11A
Img_ChapterTitle_Ch11A:	@ 0x3107A8
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch11A.4bpp.lz"

	.global Img_ChapterTitle_Ch10B
Img_ChapterTitle_Ch10B:	@ 0x310BBC
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch10B.4bpp.lz"

	.global Img_ChapterTitle_Ch11B
Img_ChapterTitle_Ch11B:	@ 0x311094
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch11B.4bpp.lz"

	.global Img_ChapterTitle_Ch12
Img_ChapterTitle_Ch12:	@ 0x3114AC
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch12.4bpp.lz"

	.global Img_ChapterTitle_Ch12X
Img_ChapterTitle_Ch12X:	@ 0x311890
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch12X.4bpp.lz"

	.global Img_ChapterTitle_Ch13
Img_ChapterTitle_Ch13:	@ 0x311D54
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch13.4bpp.lz"

	.global Img_ChapterTitle_Ch14
Img_ChapterTitle_Ch14:	@ 0x312158
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch14.4bpp.lz"

	.global Img_ChapterTitle_Ch14X
Img_ChapterTitle_Ch14X:	@ 0x3124FC
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch14X.4bpp.lz"

	.global Img_ChapterTitle_Ch15
Img_ChapterTitle_Ch15:	@ 0x3129A0
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch15.4bpp.lz"

	.global Img_ChapterTitle_Ch16
Img_ChapterTitle_Ch16:	@ 0x312D20
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch16.4bpp.lz"

	.global Img_ChapterTitle_Ch16X
Img_ChapterTitle_Ch16X:	@ 0x313104
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch16X.4bpp.lz"

	.global Img_ChapterTitle_Ch17I
Img_ChapterTitle_Ch17I:	@ 0x3135C0
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch17I.4bpp.lz"

	.global Img_ChapterTitle_Ch18I
Img_ChapterTitle_Ch18I:	@ 0x31394C
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch18I.4bpp.lz"

	.global Img_ChapterTitle_Ch19I
Img_ChapterTitle_Ch19I:	@ 0x313D38
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch19I.4bpp.lz"

	.global Img_ChapterTitle_Ch20I
Img_ChapterTitle_Ch20I:	@ 0x3140C8
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch20I.4bpp.lz"

	.global Img_ChapterTitle_Ch20XI
Img_ChapterTitle_Ch20XI:	@ 0x3144E4
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch20XI.4bpp.lz"

	.global Img_ChapterTitle_Ch17S
Img_ChapterTitle_Ch17S:	@ 0x3149C8
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch17S.4bpp.lz"

	.global Img_ChapterTitle_Ch18S
Img_ChapterTitle_Ch18S:	@ 0x314E14
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch18S.4bpp.lz"

	.global Img_ChapterTitle_Ch19S
Img_ChapterTitle_Ch19S:	@ 0x3151E8
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch19S.4bpp.lz"

	.global Img_ChapterTitle_Ch20S
Img_ChapterTitle_Ch20S:	@ 0x31569C
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch20S.4bpp.lz"

	.global Img_ChapterTitle_Ch20XS
Img_ChapterTitle_Ch20XS:	@ 0x315AC0
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch20XS.4bpp.lz"

	.global Img_ChapterTitle_Ch21
Img_ChapterTitle_Ch21:	@ 0x315F88
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch21.4bpp.lz"

	.global Img_ChapterTitle_Ch21X
Img_ChapterTitle_Ch21X:	@ 0x316354
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch21X.4bpp.lz"

	.global Img_ChapterTitle_Ch22
Img_ChapterTitle_Ch22:	@ 0x3167EC
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch22.4bpp.lz"

	.global Img_ChapterTitle_Ch23
Img_ChapterTitle_Ch23:	@ 0x316C00
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch23.4bpp.lz"

	.global Img_ChapterTitle_Ch24
Img_ChapterTitle_Ch24:	@ 0x317014
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch24.4bpp.lz"

	.global Img_ChapterTitle_Final
Img_ChapterTitle_Final:	@ 0x317484
	.incbin "data/chaptertitle/Img_ChapterTitle_Final.4bpp.lz"

	.global Img_ChapterTitle_NoData
Img_ChapterTitle_NoData:	@ 0x317858
	.incbin "data/chaptertitle/Img_ChapterTitle_NoData.4bpp.lz"

	.global Img_ChapterTitle_Tutorial
Img_ChapterTitle_Tutorial:	@ 0x317AA4
	.incbin "data/chaptertitle/Img_ChapterTitle_Tutorial.4bpp.lz"

	.global Img_ChapterTitle_Epilogue
Img_ChapterTitle_Epilogue:	@ 0x317D94
	.incbin "data/chaptertitle/Img_ChapterTitle_Epilogue.4bpp.lz"

	.global Img_ChapterTitle_EpilogueStar
Img_ChapterTitle_EpilogueStar:	@ 0x318040
	.incbin "data/chaptertitle/Img_ChapterTitle_EpilogueStar.4bpp.lz"

	.global Img_ChapterTitle_EpilogueTwoStars
Img_ChapterTitle_EpilogueTwoStars:	@ 0x31833C
	.incbin "data/chaptertitle/Img_ChapterTitle_EpilogueTwoStars.4bpp.lz"

	.global Img_ChapterTitle_TrialMap
Img_ChapterTitle_TrialMap:	@ 0x318658
	.incbin "data/chaptertitle/Img_ChapterTitle_TrialMap.4bpp.lz"

	.global Img_MapUiElements
Img_MapUiElements: @ 083189B4
	.incbin "fe6-base.gba", 0x3189B4, (0x31906C - 0x3189B4) @ length: 06B8

	.global Pal_UnitMapUiFrame_Blue
Pal_UnitMapUiFrame_Blue: @ 0831906C
	.incbin "fe6-base.gba", 0x31906C, (0x31908C - 0x31906C) @ length: 0020

	.global Pal_UnitMapUiFrame_Red
Pal_UnitMapUiFrame_Red: @ 0831908C
	.incbin "fe6-base.gba", 0x31908C, (0x3190AC - 0x31908C) @ length: 0020

	.global Pal_UnitMapUiFrame_Green
Pal_UnitMapUiFrame_Green: @ 083190AC
	.incbin "fe6-base.gba", 0x3190AC, (0x3190CC - 0x3190AC) @ length: 0020

	.global Tsa_TerrainMapUi_Frame
Tsa_TerrainMapUi_Frame: @ 083190CC
	.incbin "fe6-base.gba", 0x3190CC, (0x319124 - 0x3190CC) @ length: 0058

	.global Tsa_UnitMapUi_Frame
Tsa_UnitMapUi_Frame: @ 08319124
	.incbin "fe6-base.gba", 0x319124, (0x3191B8 - 0x319124) @ length: ????

	.global Tsa_UnitBurstMapUi_Frame0
Tsa_UnitBurstMapUi_Frame0: @ 083191B8
	.incbin "fe6-base.gba", 0x3191B8, (0x31920C - 0x3191B8) @ length: ????

	.global Tsa_UnitBurstMapUi_Frame1
Tsa_UnitBurstMapUi_Frame1: @ 0831920C
	.incbin "fe6-base.gba", 0x31920C, (0x319260 - 0x31920C) @ length: ????

	.global Tsa_UnitBurstMapUi_Frame2
Tsa_UnitBurstMapUi_Frame2: @ 08319260
	.incbin "fe6-base.gba", 0x319260, (0x3192B4 - 0x319260) @ length: ????

	.global Tsa_UnitBurstMapUi_Frame3
Tsa_UnitBurstMapUi_Frame3: @ 083192B4
	.incbin "fe6-base.gba", 0x3192B4, (0x319308 - 0x3192B4) @ length: ????

	.global Tsa_UnitBurstMapUi_Frame4
Tsa_UnitBurstMapUi_Frame4: @ 08319308
	.incbin "fe6-base.gba", 0x319308, (0x31935C - 0x319308) @ length: ????

	.global Tsa_UnitBurstMapUi_Frame5
Tsa_UnitBurstMapUi_Frame5: @ 0831935C
	.incbin "fe6-base.gba", 0x31935C, (0x3193B0 - 0x31935C) @ length: ????

	.global Tsa_TerrainMapUi_Labels
Tsa_TerrainMapUi_Labels: @ 083193B0
	.incbin "fe6-base.gba", 0x3193B0, (0x3193BC - 0x3193B0) @ length: 000C

	.global Tsa_TerrainMapUi_BallistaLabels
Tsa_TerrainMapUi_BallistaLabels: @ 083193BC
	.incbin "fe6-base.gba", 0x3193BC, (0x3193C4 - 0x3193BC) @ length: 0008

	.global Tsa_TerrainMapUi_ObstacleLabels
Tsa_TerrainMapUi_ObstacleLabels: @ 083193C4
	.incbin "fe6-base.gba", 0x3193C4, (0x3193D0 - 0x3193C4) @ length: 000C

	.global Tsa_TerrainMapUi_ObstacleFullHp
Tsa_TerrainMapUi_ObstacleFullHp: @ 083193D0
	.incbin "fe6-base.gba", 0x3193D0, (0x3193EC - 0x3193D0) @ length: 001C
