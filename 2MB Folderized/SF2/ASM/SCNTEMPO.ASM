	public	scene_tempo
	public	scene_tempo_for_demo_l

; Keep the authored chart and path cues together on the scene clock.
; At 900 units/sec a video frame adds 15 units in NTSC or 18 in PAL.
; Entries give the last scene tick of each phase and its tick cost.
scene_tempo
	dw	0	; offset zero selects the regular transfer timing
planetcannon_tempo
	dw	planetcannon_music_tick,57	; flyby
	dw	planetcannon_camera_cut_tick,50	; charge
	dw	$ffff,45			; impact
corneriafell_tempo
	dw	corneria_ground_tick,45	; space
	dw	125,55				; enter the city
	dw	corneria_flash_tick,80		; city flyby
	dw	224,74				; blast
	dw	corneria_city_cut_tick,45	; pullback
	dw	corneria_gameover_tick,58	; game over screen
	dw	$ffff,45			; fade out
final_tunnel_tempo
	dw	96,53
	dw	suisei_cut2_tick,66,suisei_cut3_tick,56,suisei_cut4_tick,66
	dw	suisei_cut4_tick+25,88,$ffff,61
final_approach_tempo
	dw	24,55,56,50,64,54,$ffff,47
ending_prelude_tempo
	dw	16,83				; final boss collapse
	dw	$80,45				; final room
	dw	$a0,55				; approach the tunnel
	dw	$ffff,60			; tunnel entrance
ending_escape_tempo
	dw	145,72				; escape through the tunnel
	dw	ces0_cut1,60			; emerge into space
	dw	255,50				; first explosion
	dw	350,59				; explosion sequence
	dw	ces0_cut2,63			; end of the explosion sequence
	dw	515,46				; dialogue and Arwing approach
	dw	ces0_cut3,56			; formation flyby
	dw	ces0_music_tick,48		; return to the carrier
	dw	1000,54				; leave the carrier
	dw	1030,49				; whiteout
	dw	$ffff,45			; handoff to credits

; Use the stock pace of the camera cuts for each model lineup.
credits_easy_tempo
	dw	99,45,344,49,599,49,794,47
	dw	1058,46,1253,48,1509,58,1764,73
	dw	2020,47,$ffff,45
credits_normal_tempo
	dw	149,45,394,50,658,53,922,46
	dw	1117,57,1373,45,1568,47,1832,45
	dw	2088,46,2244,56,$ffff,45
credits_hard_tempo
	dw	69,45,264,49,520,55,776,50
	dw	1040,49,1235,62,1491,55,1747,47
	dw	2003,52,$ffff,45

title_prologue_tempo
	dw	32,51,60h,75,107,72,139,56,169,61
	dw	title_cut2_tick,51,title_cut3_tick,60,title_cut4_tick,57
	dw	title_cut5_tick,73,title_cut6_tick,62,$ffff,58
title_logo_tempo
	IFEQ	PAL
	dw	64,47,128,52,$ffff,45
	ELSEIF
	; The PAL title runs the idle logo and menu at two video frames per tick.
	dw	48,38,128,54,153,45,180,42,$ffff,36
	ENDC
launch_tempo
	IFEQ	PAL
	dw	96,47,128,51,$ffff,45
	ELSEIF
	dw	32,36,64,46,128,52,$ffff,38
	ENDC
fleet_easy_tempo
	dw	85,95,96,74,$ffff,52
fleet_tempo
	dw	85,104,96,89,$ffff,83

; Reinforcement lineup offsets indexed by demoTaiman, plus four on Hard.
reinforcement_tempo
	dw	dragon_tempo-scene_tempo,stepup_tempo-scene_tempo
	dw	ninja_tempo-scene_tempo,crusher_tempo-scene_tempo
	dw	dragon_stepup_tempo-scene_tempo,stepup_crusher_tempo-scene_tempo
	dw	ninja_dragon_tempo-scene_tempo,crusher_ninja_tempo-scene_tempo

; Once the ships clear the camera, the stock transfer is three NTSC
; or two PAL video frames, with a small extra cost for some lineups.
reinforcement_tail_cost	equ	45-9*PAL

dragon_tempo
	dw	64,69,$ffff,reinforcement_tail_cost+2-2*PAL
stepup_tempo
	dw	64,63,$ffff,reinforcement_tail_cost+3+3*PAL
ninja_tempo
	dw	64,53,$ffff,reinforcement_tail_cost+2*PAL
crusher_tempo
	dw	64,68,$ffff,reinforcement_tail_cost+1+PAL
dragon_stepup_tempo
	dw	64,75,$ffff,reinforcement_tail_cost
stepup_crusher_tempo
	dw	32,93,64,78,$ffff,reinforcement_tail_cost
ninja_dragon_tempo
	dw	64,73,80,52,$ffff,reinforcement_tail_cost+2*PAL
crusher_ninja_tempo
	dw	32,85,64,69,$ffff,reinforcement_tail_cost

; X is the offset of the active scene's pacing table. Zero is regular timing.
scene_tempo_for_demo_l
	a8i16
	lda	demoNo
	cmp	#demo_title
	beq	.prologue
	cmp	#demo_logo
	beq	.logo
	cmp	#demo_letsgo
	beq	.launch
	cmp	#demo_taiman
	bne	.story
	lda	demoTaiman
	cmp	#dt_d_sen
	bcc	.reinforcements
	ldx	#fleet_easy_tempo-scene_tempo
	lda.l	Kdifficulty
	beq	.frontdone
	ldx	#fleet_tempo-scene_tempo
.frontdone	rtl
.reinforcements	lda.l	Kdifficulty
	cmp	#dif_hard
	lda	demoTaiman
	bcc	.lineup
	ora	#4
.lineup	a16
	and	#7
	asl	a
	tax
	lda.l	reinforcement_tempo,x
	tax
	a8
	rtl
.prologue	ldx	#title_prologue_tempo-scene_tempo
	rtl
.logo	ldx	#title_logo_tempo-scene_tempo
	rtl
.launch	ldx	#launch_tempo-scene_tempo
	rtl
.story	cmp	#demo_suisei
	beq	.tunnel
	cmp	#demo_start_final
	beq	.approach
	cmp	#demo_planetcanon
	beq	.cannon
	cmp	#demo_endseq0
	beq	.escape
	cmp	#demo_credits
	beq	.credits
	cmp	#demo_destruct_enemy
	bne	.checkprelude
	lda.l	kw_GameMode
	cmp	#kmode_demo
	bne	.checkprelude
	lda.l	kw_DemoNumber
	cmp	#kdemo_corneriafelldemo
	bne	.checkprelude
	ldx	#corneriafell_tempo-scene_tempo
	rtl
.tunnel	lda.l	KGameMapPtr
	cmp	#stg_ext2
	bne	.checkprelude
	ldx	#final_tunnel_tempo-scene_tempo
	bra	.missiondemo
.approach	ldx	#final_approach_tempo-scene_tempo
.missiondemo	lda.l	kw_GameMode
	cmp	#kmode_initmission
	bne	.checkprelude
	lda	demomode
	bne	.inputlocked
	; The chart ends the camera before it unlocks player controls.
	; Only carry an already active profile through that handoff.
	a16
	txa
	cmp.l	kx_SceneTempo
	a8
	bne	.checkprelude
	lda.l	kw_GameFlag
	bit	#kgf_keydisable
	beq	.checkprelude
.inputlocked	rtl
.cannon	ldx	#planetcannon_tempo-scene_tempo
	rtl
.escape	lda.l	kw_GameMode
	cmp	#kmode_initmission
	bne	.regular
	ldx	#ending_escape_tempo-scene_tempo
	rtl
.credits	lda.l	kw_GameMode
	cmp	#kmode_demo
	bne	.regular
	lda.l	kw_DemoNumber
	cmp	#kdemo_endingdemo
	bne	.regular
	lda.l	Kdifficulty
	ldx	#credits_easy_tempo-scene_tempo
	cmp	#dif_easy
	beq	.return
	ldx	#credits_normal_tempo-scene_tempo
	cmp	#dif_normal
	beq	.return
	ldx	#credits_hard_tempo-scene_tempo
.return	rtl
.checkprelude	lda	demoNoClear
	cmp	#demo_endseq0
	bne	.regular
	lda.l	kw_GameMode
	cmp	#kmode_initmission
	bne	.regular
	ldx	#ending_prelude_tempo-scene_tempo
	rtl
.regular	ldx	#0
	rtl
