; ---------------------------------------------------------------------------
; When debug mode is currently in use
; ---------------------------------------------------------------------------

DebugMode_SS:
	; LavaGaming Object Routine Optimization
		tst.b	(v_debuguse).w
		bne.w	Debug_SS_Action
	; Object Routine Optimization End

Debug_SS_Main:	; Routine 0
		addq.b	#2,(v_debuguse).w
		moveq	#0,d0
		move.w	d0,obVelX(a0)
		move.w	d0,obVelY(a0)
		move.w	d0,obInertia(a0)
		move.w	d0,(v_ssrotate).w			; stop special stage rotating
		move.w	d0,(v_ssangle).w			; make special stage "upright"
		lea		(DebugList_Special).l,a2	; load special list for Special Stage
		move.w	(a2)+,d6
		cmp.b	(v_debugitem).w,d6			; have you gone past the last item?
		bhi.s	.noreset					; if not, branch
		move.b	d0,(v_debugitem).w			; back to start of list

	.noreset:
		bsr.w	Debug_ShowItem
		move.b	#12,(v_debugxspeed).w
		move.b	#1,(v_debugyspeed).w

Debug_SS_Action:	; Routine 2
		lea		(DebugList_Special).l,a2
		move.w	(a2)+,d6
		bsr.w	Debug_SpecialControl		; need slightly different operation for Special Stages
		jmp		(DisplaySprite).l

; ||||||||||||||| S U B	R O U T	I N E |||||||||||||||||||||||||||||||||||||||


Debug_SpecialControl:
		moveq	#0,d4
		move.w	#1,d1
		move.b	(v_jpadpressed_actual).w,d4
		andi.w	#btnDir,d4				; is up/down/left/right	pressed?
		bne.s	.dirpressed				; if yes, branch

		move.b	(v_jpadheld_actual).w,d0
		andi.w	#btnDir,d0				; is up/down/left/right	held?
		bne.s	.dirheld				; if yes, branch

		move.b	#15,(v_debugxspeed).w
		move.b	#15,(v_debugyspeed).w
		bra.w	.chgitem
; ===========================================================================

	.dirheld:
		subq.b	#1,(v_debugxspeed).w
		bne.s	.skipdir
		move.b	#1,(v_debugxspeed).w
		addq.b	#1,(v_debugyspeed).w
		bne.s	.dirpressed
		move.b	#-1,(v_debugyspeed).w

	.dirpressed:
		move.b	(v_jpadheld_actual).w,d4

	.skipdir:
		moveq	#0,d1
		move.b	(v_debugyspeed).w,d1
		addq.w	#1,d1
		swap	d1
		asr.l	#4,d1
		move.l	obY(a0),d2
		move.l	obX(a0),d3
		btst	#bitUp,d4			; is up	being pressed?
		beq.s	.notup				; if not, branch
		sub.l	d1,d2
		bcc.s	.notup
		moveq	#0,d2

	.notup:
		btst	#bitDn,d4			; is down being	pressed?
		beq.s	.notdown			; if not, branch
		add.l	d1,d2
		cmpi.l	#$7FF0000,d2
		blo.s	.notdown
		move.l	#$7FF0000,d2

	.notdown:
		btst	#bitL,d4
		beq.s	.notleft
		sub.l	d1,d3
		bcc.s	.notleft
		moveq	#0,d3

	.notleft:
		btst	#bitR,d4
		beq.s	.notright
		add.l	d1,d3

	.notright:
		move.l	d2,obY(a0)
		move.l	d3,obX(a0)

	.chgitem:
		btst	#bitA,(v_jpadheld_actual).w	; is button A pressed?
		beq.s	.createitem				; if not, branch
		btst	#bitC,(v_jpadpressed_actual).w	; is button C pressed?
		beq.s	.nextitem				; if not, branch
		subq.b	#1,(v_debugitem).w		; go back 1 item
		bcc.s	.display
		add.b	d6,(v_debugitem).w
		bra.s	.display
; ===========================================================================

	.nextitem:
		btst	#bitA,(v_jpadpressed_actual).w	; is button A pressed?
		beq.s	.createitem				; if not, branch
		addq.b	#1,(v_debugitem).w		; go forwards 1 item
		cmp.b	(v_debugitem).w,d6
		bhi.s	.display
		clr.b	(v_debugitem).w			; loop back to first item

	.display:
		bra.w	Debug_ShowItem
; ===========================================================================

	.createitem:
		btst	#bitC,(v_jpadpressed_actual).w		; is button C pressed?
		beq.s	.backtonormal				; if not, branch

; place new block at our current location
		move.b	(v_debugitem).w,d0
		lsl.b	#3,d0						; multiply by 8
		lea		(v_ssbuffer1&$FFFFFF).l,a1
		moveq	#0,d2
		move.w	obY(a0),d2
		addi.w	#$50,d2
		divu.w	#$18,d2
		mulu.w	#$80,d2
		adda.l	d2,a1						; use y-position to get address
		moveq	#0,d2
		move.w	obX(a0),d2
		addi.w	#$20,d2
		divu.w	#$18,d2
		adda.w	d2,a1						; use x-position to get address

	; If last entry, instead set (a1) to 00
		move.b	(a2,d0.w),(a1)				; Place block

	.stayindebug:
		rts

	.backtonormal:
	; RetroKoH Debug Mode Fix
		btst	#bitB,(v_jpadpressed_actual).w				; is button B pressed?
		beq.s	.stayindebug						; if not, branch
		clr.w	(v_debuguse).w						; deactivate debug mode

	if (ShieldsMode|DropDashEnabled)
		jsr		(Reset_Sonic_Position_Array).l
	endif

		clr.w	(v_ssangle).w

	if S4SpecialStages
		move.w	#$100,(v_ssrotate).w				; set new stage rotation speed
	else
		move.w	#$40,(v_ssrotate).w					; set new stage rotation speed
	endif

		lea		(v_player).w,a1
		move.l	#Map_Sonic,obMap(a1)
		move.w	#ArtTile_Sonic,obGfx(a1)
		move.b	#aniID_Roll,obAnim(a1)
		move.b	#maskAir+maskSpin,obStatus(a1)		; Set spin and in air bits. all other bits clear.
		moveq	#0,d0
		move.w	d0,obX+2(a1)
		move.w	d0,obY+2(a1)
		move.w	d0,obVelX(a1)
		move.w	d0,obVelY(a1)
		move.w	d0,obInertia(a1)

	if HUDInSpecialStage
		jsr		(Hud_Base_SS).l						; reload basic HUD gfx	-- RetroKoH Debug Mode Improvement
		move.b	#1,(f_ringcount).w					; update ring counter
		move.b	#1,(f_scorecount).w					; update score counter
		jmp		(HUD_Update_SS.updatetime).l		; directly update timer
	else
		rts
	endif
; End of function Debug_SpecialControl
; ===========================================================================

Debug_ShowItem:
		moveq	#0,d0
		move.b	(v_debugitem).w,d0
		lsl.w	#3,d0
		move.l	(a2,d0.w),obMap(a0)		; load mappings for item
		move.w	6(a2,d0.w),obGfx(a0)	; load VRAM setting for item
		move.b	5(a2,d0.w),obFrame(a0)	; load frame number for item
		rts	
; End of function Debug_ShowItem
; ===========================================================================