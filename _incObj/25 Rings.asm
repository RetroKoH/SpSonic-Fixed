; ---------------------------------------------------------------------------
; Object 25 - Rings (Only seen in Debug Mode)
; ---------------------------------------------------------------------------

Rings:
		rts
; ===========================================================================

CollectRing:
	; RetroKoH Ring Count Cap
		cmpi.w	#999,(v_rings).w					; is Sonic already at the ring cap?
		beq.s	.playsnd         					; if yes, branch

		add.w	d0,(v_rings).w	 					; add to rings
		ori.b	#1,(f_ringcount).w					; update the rings counter

		cmpi.w	#999,(v_rings).w					; is Sonic now past the ring cap?
		bcs.s	.nocap         						; if not, branch
		move.w	#999,(v_rings).w
		bra.s	.playsnd 
	; Ring Count Cap End

	.nocap:
	if RingsLives
	; All-new implementation by TheBlad786 (Allows for 3 lives instead of 2)
		moveq	#6,d0
		and.b	(v_lifecount).w,d0
		move.w	.table(pc,d0.w),d0					; get next ring requirement for lives
		bmi.s	.playsnd							; if no more lives can be obtained, branch

		cmp.w	(v_rings).w,d0						; do you have enough rings for an extra life?
		bhi.s	.playsnd							; if not, branch
		addq.b	#2,(v_lifecount).w					; set next rings bonus

	; Mercury Lives Over/Underflow Fix
		cmpi.b	#99,(v_lives).w						; are lives at max?
		beq.s	.playbgm							; if yes, branch
		addq.b	#1,(v_lives).w						; add 1 to number of lives
		addq.b	#1,(f_lifecount).w					; update the lives counter

	.playbgm:
	; Lives Over/Underflow Fix End

		if ~~AmbienceMode
			move.w	#bgm_ExtraLife,d0				; play extra life music
			jmp	(QueueSound1).w
		endif
	endif

	.playsnd:
		move.w	#sfx_Ring,d0	 					; play ring sound
		jmp	(QueueSound2).w
; End of function CollectRing

	if RingsLives
	.table:
		dc.w 1*RingsLivesFactor						; first extra life
		dc.w 2*RingsLivesFactor						; second extra life
		dc.w 3*RingsLivesFactor						; third extra life
		dc.w -1										; no more can be obtained
	endif
; ===========================================================================
