; ---------------------------------------------------------------------------
; Pattern load cues
; ---------------------------------------------------------------------------
ArtLoadCues:		offsetTable
ptr_PLC_Main:			offsetTableEntry.w PLC_Main
ptr_PLC_SpecialStage:	offsetTableEntry.w PLC_SpecialStage
ptr_PLC_SSResult:		offsetTableEntry.w PLC_SSResult


plcm:	macro gfx,vram
	dc.l gfx
	dc.w (vram)*$20
	endm

; ---------------------------------------------------------------------------
; Pattern load cues - standard block 1
; ---------------------------------------------------------------------------
PLC_Main:	dc.w ((PLC_Mainend-PLC_Main-2)/6)-1
		plcm	Nem_Hud,			ArtTile_HUD						; HUD
		plcm	Nem_Lives,			ArtTile_Lives_Counter			; lives counter
;		plcm	Nem_Sparkles,		ArtTile_RingSparkles			; ring sparkles
PLC_Mainend:

; ---------------------------------------------------------------------------
; Pattern load cues - special stage
; ---------------------------------------------------------------------------
PLC_SpecialStage:	dc.w ((PLC_SpeStageend-PLC_SpecialStage-2)/6)-1
		plcm	Nem_SSBgCloud,  ArtTile_SS_Background_Clouds	; bubble and cloud background
		plcm	Nem_SSBgFish,   ArtTile_SS_Background_Fish		; bird and fish background

	if DynamicSpecialStageWalls=1	; Mercury Dynamic Special Stage Walls
		plcm	Nem_Hud,		ArtTile_SS_HUD					; HUD
		plcm	Nem_Lives,		ArtTile_SS_Lives				; lives
	else
		plcm	Nem_SSWalls,	ArtTile_SS_Wall					; walls
	endif	; Dynamic Special Stage Walls End

		plcm	Nem_Bumper,     ArtTile_SS_Bumper				; bumper
		plcm	Nem_SSGOAL,     ArtTile_SS_Goal					; GOAL block
		plcm	Nem_SSUpDown,   ArtTile_SS_Up_Down				; UP and DOWN blocks
		plcm	Nem_SSRBlock,   ArtTile_SS_R_Block				; R block
		plcm	Nem_SS1UpBlock, ArtTile_SS_Extra_Life			; 1UP block
		plcm	Nem_SSEmStars,  ArtTile_SS_Emerald_Sparkle		; emerald collection stars
		plcm	Nem_SSRedWhite, ArtTile_SS_Red_White_Block		; red and white block
		plcm	Nem_SSGhost,    ArtTile_SS_Ghost_Block			; ghost block
		plcm	Nem_SSWBlock,   ArtTile_SS_W_Block				; W block
		plcm	Nem_SSGlass,    ArtTile_SS_Glass				; glass block
		plcm	Nem_SSEmerald,  ArtTile_SS_Emerald				; emeralds
;		plcm	Nem_SSZone1,    ArtTile_SS_Zone_1				; ZONE X block
		plcm	Nem_Sparkles,	ArtTile_SS_RingSparkles			; ring sparkles
		plcm	Nem_SSCursor,	ArtTile_SS_Cursor				; Debug Mode Cursor
		plcm	Nem_SSDelete,	ArtTile_SS_Delete				; Delete Icon (Debug)
PLC_SpeStageend:

; ---------------------------------------------------------------------------
; Pattern load cues - special stage results screen
; ---------------------------------------------------------------------------
PLC_SSResult:dc.w ((PLC_SpeStResultend-PLC_SSResult-2)/6)-1
		plcm	Nem_ResultEm,  ArtTile_SS_Results_Emeralds ; emeralds
		plcm	Nem_MiniSonic, ArtTile_Mini_Sonic          ; mini Sonic
PLC_SpeStResultend:

; ---------------------------------------------------------------------------
; Pattern load cue IDs
; ---------------------------------------------------------------------------
plcid_Main:			equ (ptr_PLC_Main-ArtLoadCues)/2			; 0
plcid_SpecialStage:	equ (ptr_PLC_SpecialStage-ArtLoadCues)/2	; 1
plcid_SSResult:		equ (ptr_PLC_SSResult-ArtLoadCues)/2		; 2