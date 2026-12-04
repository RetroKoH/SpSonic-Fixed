; ---------------------------------------------------------------------------
; Object - buzz bomber missile vanishing (unused)
; ---------------------------------------------------------------------------

MissileDissolve:
		_move.l	#MDis_Animate,obAddr(a0)
		move.l	#Map_MisDissolve,obMap(a0)
		move.w	#make_art_tile(ArtTile_Missile_Disolve,0,0),obGfx(a0)
		move.b	#4,obRender(a0)
		move.w	#priority1,obPriority(a0)	; RetroKoH/Devon S3K+ Priority Manager
		clr.b	obColType(a0)
		move.b	#$C,obDispWid(a0)
		move.b	#9,obTimeFrame(a0)
		clr.b	obFrame(a0)
		move.w	#sfx_A5,d0
		jsr		(QueueSound2).w				; play sound
; ---------------------------------------------------------------------------

MDis_Animate:
		subq.b	#1,obTimeFrame(a0)			; subtract 1 from frame duration
		bpl.w	DisplaySprite
		move.b	#9,obTimeFrame(a0)			; set frame duration to 9 frames
		addq.b	#1,obFrame(a0)				; next frame
		cmpi.b	#4,obFrame(a0)				; has animation completed?
		beq.w	DeleteObject				; if yes, branch
		bra.w	DisplaySprite
; ===========================================================================

; ---------------------------------------------------------------------------
; Object - explosion from a destroyed enemy or monitor
; ---------------------------------------------------------------------------
; OST Constants
obEnemy_Combo:			equ objoff_3E		; 2 bytes | number of enemies broken in a row (0-$A)
; ---------------------------------------------------------------------------

ExplosionItem:
		_move.l	#ExItem_Animate,obAddr(a0)
		move.l	#Map_ExplodeItem,obMap(a0)
		move.w	#make_art_tile(ArtTile_Explosion,0,0),obGfx(a0)
		move.b	#4,obRender(a0)
		move.w	#priority1,obPriority(a0)	; RetroKoH/Devon S3K+ Priority Manager
		clr.b	obColType(a0)
		move.b	#$C,obDispWid(a0)
		move.b	#7,obTimeFrame(a0)			; set frame duration to 7 frames
		clr.b	obFrame(a0)
		move.w	#sfx_BreakItem,d0
		jsr		(QueueSound2).w				; play breaking enemy sound
; ---------------------------------------------------------------------------

ExItem_Animate:
		subq.b	#1,obTimeFrame(a0)			; subtract 1 from frame duration
		bpl.w	DisplaySprite
		move.b	#7,obTimeFrame(a0)			; set frame duration to 7 frames
		addq.b	#1,obFrame(a0)				; next frame
		cmpi.b	#5,obFrame(a0)				; is the final frame (05) displayed?
		beq.w	DeleteObject				; if yes, branch
		bra.w	DisplaySprite
; ===========================================================================

; ---------------------------------------------------------------------------
; Object - explosion from a destroyed boss, bomb or cannonball
; ---------------------------------------------------------------------------

ExplosionBomb:
		_move.l	#ExItem_Animate,obAddr(a0)
		move.l	#Map_ExplodeBomb,obMap(a0)
		move.w	#make_art_tile(ArtTile_Explosion,0,0),obGfx(a0)
		move.b	#4,obRender(a0)
		move.w	#priority1,obPriority(a0)	; RetroKoH/Devon S3K+ Priority Manager
		clr.b	obColType(a0)
		move.b	#$C,obDispWid(a0)
		move.b	#7,obTimeFrame(a0)
		clr.b	obFrame(a0)
		move.w	#sfx_Bomb,d0
		jmp		(QueueSound2).w				; play exploding bomb sound
; ===========================================================================
