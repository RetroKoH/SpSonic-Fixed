; ---------------------------------------------------------------------------
; Palette pointers
; ---------------------------------------------------------------------------

palp:	macro desinationPaletteLine,sourceAddress
	dc.l sourceAddress
	dc.w v_palette+desinationPaletteLine*$10*2,(sourceAddress_end-sourceAddress)/4-1
	endm

PalPointers:

; palette address, RAM address, colours
ptr_Pal_Sonic:		palp	0,Pal_Sonic			; 0 - Sonic
ptr_Pal_Special:	palp	0,Pal_Special		; 1 - special stage
ptr_Pal_SSResult:	palp	0,Pal_SSResult		; 2 - special stage results
ptr_Pal_Continue:	palp	0,Pal_Continue		; 3 - special stage results continue
			even

palid_Sonic:		equ (ptr_Pal_Sonic-PalPointers)/8
palid_Special:		equ (ptr_Pal_Special-PalPointers)/8
palid_SSResult:		equ (ptr_Pal_SSResult-PalPointers)/8
palid_Continue:		equ (ptr_Pal_Continue-PalPointers)/8
