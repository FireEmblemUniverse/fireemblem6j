	.section .rodata

	@ water in plain
	.global Img_MapAsset01_Anims
Img_MapAsset01_Anims: @ 082563F4
	.incbin "data/mapassets/MapAsset01_Anims.4bpp"

	@ water in plain, winter
	.global Img_MapAsset09_Anims
Img_MapAsset09_Anims: @ 082563F4
	.incbin "data/mapassets/MapAsset09_Anims.4bpp"

	@ fire in bern
	.global Img_MapAsset11_Anims
Img_MapAsset11_Anims: @ 082763F4
	.incbin "data/mapassets/MapAsset11_Anims.4bpp"

	.global Img_MapAsset4C_Anims
Img_MapAsset4C_Anims: @ 08277BF4
	.incbin "data/mapassets/MapAsset4C_Anims.4bpp"

	.global Pal_TilesetAnim_085C7A1C_0
Pal_TilesetAnim_085C7A1C_0: @ 08279BF4
	.incbin "fe6-base.gba", 0x279BF4, (0x279BFC - 0x279BF4) @ length: 0008

	.global Pal_TilesetAnim_085C7A1C_2
Pal_TilesetAnim_085C7A1C_2: @ 08279BFC
	.incbin "fe6-base.gba", 0x279BFC, (0x279C04 - 0x279BFC) @ length: 0008

	.global Pal_TilesetAnim_085C7A1C_3
Pal_TilesetAnim_085C7A1C_3: @ 08279C04
	.incbin "fe6-base.gba", 0x279C04, (0x279C0C - 0x279C04) @ length: 0008

	.global Pal_TilesetAnim_085C7A1C_4
Pal_TilesetAnim_085C7A1C_4: @ 08279C0C
	.incbin "fe6-base.gba", 0x279C0C, (0x279C14 - 0x279C0C) @ length: 0008

	.global Pal_TilesetAnim_085C7A1C_5
Pal_TilesetAnim_085C7A1C_5: @ 08279C14
	.incbin "fe6-base.gba", 0x279C14, (0x279C1C - 0x279C14) @ length: 0008

	.global Pal_TilesetAnim_085C7A1C_6
Pal_TilesetAnim_085C7A1C_6: @ 08279C1C
	.incbin "fe6-base.gba", 0x279C1C, (0x279C24 - 0x279C1C) @ length: 0008

	.global Pal_TilesetAnim_085C7A1C_7
Pal_TilesetAnim_085C7A1C_7: @ 08279C24
	.incbin "fe6-base.gba", 0x279C24, (0x279C2E - 0x279C24) @ length: 000A

	.global Pal_TilesetAnim_085C7A64_0
Pal_TilesetAnim_085C7A64_0: @ 08279C2E
	.incbin "fe6-base.gba", 0x279C2E, (0x279C34 - 0x279C2E) @ length: 0006

	.global Pal_TilesetAnim_085C7A64_1
Pal_TilesetAnim_085C7A64_1: @ 08279C34
	.incbin "fe6-base.gba", 0x279C34, (0x279C3A - 0x279C34) @ length: 0006

	.global Pal_TilesetAnim_085C7A64_2
Pal_TilesetAnim_085C7A64_2: @ 08279C3A
	.incbin "fe6-base.gba", 0x279C3A, (0x279C40 - 0x279C3A) @ length: 0006

	.global Pal_TilesetAnim_085C7A64_3
Pal_TilesetAnim_085C7A64_3: @ 08279C40
	.incbin "fe6-base.gba", 0x279C40, (0x279C46 - 0x279C40) @ length: 0006

	.global Pal_TilesetAnim_085C7A64_4
Pal_TilesetAnim_085C7A64_4: @ 08279C46
	.incbin "fe6-base.gba", 0x279C46, (0x279C4E - 0x279C46) @ length: 0008

	.global Pal_TilesetAnim_085C7A64_5
Pal_TilesetAnim_085C7A64_5: @ 08279C4E
	.incbin "fe6-base.gba", 0x279C4E, (0x279C54 - 0x279C4E) @ length: 0006

	.global Pal_TilesetAnim_085C7A64_6
Pal_TilesetAnim_085C7A64_6: @ 08279C54
	.incbin "fe6-base.gba", 0x279C54, (0x279C5A - 0x279C54) @ length: 0006

	.global Pal_TilesetAnim_085C7A64_7
Pal_TilesetAnim_085C7A64_7: @ 08279C5A
	.incbin "fe6-base.gba", 0x279C5A, (0x279C60 - 0x279C5A) @ length: 0006

	.global Pal_TilesetAnim_085C7A64_8
Pal_TilesetAnim_085C7A64_8: @ 08279C60
	.incbin "fe6-base.gba", 0x279C60, (0x279C66 - 0x279C60) @ length: 0006

	.global Pal_TilesetAnim_085C7A64_9
Pal_TilesetAnim_085C7A64_9: @ 08279C66
	.incbin "fe6-base.gba", 0x279C66, (0x279C6E - 0x279C66) @ length: 0008

	.global Pal_TilesetAnim_085C7A64_10
Pal_TilesetAnim_085C7A64_10: @ 08279C6E
	.incbin "fe6-base.gba", 0x279C6E, (0x279C74 - 0x279C6E) @ length: 0006

	.global Pal_TilesetAnim_085C7A64_11
Pal_TilesetAnim_085C7A64_11: @ 08279C74
	.incbin "fe6-base.gba", 0x279C74, (0x279C7C - 0x279C74) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_0
Pal_TilesetAnim_085C7ADC_0: @ 08279C7C
	.incbin "fe6-base.gba", 0x279C7C, (0x279C84 - 0x279C7C) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_1
Pal_TilesetAnim_085C7ADC_1: @ 08279C84
	.incbin "fe6-base.gba", 0x279C84, (0x279C8C - 0x279C84) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_2
Pal_TilesetAnim_085C7ADC_2: @ 08279C8C
	.incbin "fe6-base.gba", 0x279C8C, (0x279C94 - 0x279C8C) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_3
Pal_TilesetAnim_085C7ADC_3: @ 08279C94
	.incbin "fe6-base.gba", 0x279C94, (0x279C9C - 0x279C94) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_4
Pal_TilesetAnim_085C7ADC_4: @ 08279C9C
	.incbin "fe6-base.gba", 0x279C9C, (0x279CA4 - 0x279C9C) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_5
Pal_TilesetAnim_085C7ADC_5: @ 08279CA4
	.incbin "fe6-base.gba", 0x279CA4, (0x279CAC - 0x279CA4) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_6
Pal_TilesetAnim_085C7ADC_6: @ 08279CAC
	.incbin "fe6-base.gba", 0x279CAC, (0x279CB4 - 0x279CAC) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_7
Pal_TilesetAnim_085C7ADC_7: @ 08279CB4
	.incbin "fe6-base.gba", 0x279CB4, (0x279CBC - 0x279CB4) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_8
Pal_TilesetAnim_085C7ADC_8: @ 08279CBC
	.incbin "fe6-base.gba", 0x279CBC, (0x279CC4 - 0x279CBC) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_9
Pal_TilesetAnim_085C7ADC_9: @ 08279CC4
	.incbin "fe6-base.gba", 0x279CC4, (0x279CCC - 0x279CC4) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_10
Pal_TilesetAnim_085C7ADC_10: @ 08279CCC
	.incbin "fe6-base.gba", 0x279CCC, (0x279CD4 - 0x279CCC) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_11
Pal_TilesetAnim_085C7ADC_11: @ 08279CD4
	.incbin "fe6-base.gba", 0x279CD4, (0x279CDC - 0x279CD4) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_12
Pal_TilesetAnim_085C7ADC_12: @ 08279CDC
	.incbin "fe6-base.gba", 0x279CDC, (0x279CE4 - 0x279CDC) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_13
Pal_TilesetAnim_085C7ADC_13: @ 08279CE4
	.incbin "fe6-base.gba", 0x279CE4, (0x279CEC - 0x279CE4) @ length: 0008

	.global Pal_TilesetAnim_085C7ADC_14
Pal_TilesetAnim_085C7ADC_14: @ 08279CEC
	.incbin "fe6-base.gba", 0x279CEC, (0x279CF4 - 0x279CEC) @ length: 0008

	.global Pal_TilesetAnim_085C7B5C_0
Pal_TilesetAnim_085C7B5C_0: @ 08279CF4
	.incbin "fe6-base.gba", 0x279CF4, (0x279CFC - 0x279CF4) @ length: 0008

	.global Pal_TilesetAnim_085C7B5C_1
Pal_TilesetAnim_085C7B5C_1: @ 08279CFC
	.incbin "fe6-base.gba", 0x279CFC, (0x279D04 - 0x279CFC) @ length: 0008

	.global Pal_TilesetAnim_085C7B5C_2
Pal_TilesetAnim_085C7B5C_2: @ 08279D04
	.incbin "fe6-base.gba", 0x279D04, (0x279D0C - 0x279D04) @ length: 0008

	.global Pal_TilesetAnim_085C7B5C_3
Pal_TilesetAnim_085C7B5C_3: @ 08279D0C
	.incbin "fe6-base.gba", 0x279D0C, (0x279D14 - 0x279D0C) @ length: 0008

	.global Pal_TilesetAnim_085C7B5C_4
Pal_TilesetAnim_085C7B5C_4: @ 08279D14
	.incbin "fe6-base.gba", 0x279D14, (0x279D1C - 0x279D14) @ length: 0008

	.global Pal_TilesetAnim_085C7B5C_5
Pal_TilesetAnim_085C7B5C_5: @ 08279D1C
	.incbin "fe6-base.gba", 0x279D1C, (0x279D24 - 0x279D1C) @ length: 0008
