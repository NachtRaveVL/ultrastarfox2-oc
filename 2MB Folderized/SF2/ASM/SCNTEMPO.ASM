	public	scene_tempo_for_demo_l
	extern	room_tempo,reinforcement_tempo
	extern	scene_tempo
	extern	playerdown_tempo
	extern	planetcannon_tempo
	extern	corneriafell_tempo
	extern	final_tunnel_tempo
	extern	final_approach_tempo
	extern	ending_prelude_tempo
	extern	ending_escape_tempo
	extern	credits_easy_tempo
	extern	credits_normal_tempo
	extern	credits_hard_tempo
	extern	title_prologue_tempo
	extern	title_logo_tempo
	extern	launch_tempo
	extern	fleet_easy_tempo
	extern	fleet_tempo
	extern	dragon_tempo
	extern	stepup_tempo
	extern	ninja_tempo
	extern	crusher_tempo
	extern	dragon_stepup_tempo
	extern	stepup_crusher_tempo
	extern	ninja_dragon_tempo
	extern	crusher_ninja_tempo
	extern	carrier_approach_tempo
	extern	enter_d_sen_tempo
	extern	start_d_sen_tempo
	extern	carrier_clear_prelude_tempo
	extern	carrier_core_destruction_tempo
	extern	clear_d_sen_tempo
	extern	enter_chika_tempo
	extern	start_chika_tempo
	extern	enter_kaitei_tempo
	extern	start_kaitei_tempo
	extern	room_clear_prelude_tempo
	extern	core_destruction_tempo
	extern	sea_core_destruction_tempo
	extern	clear_chika_tempo
	extern	clear_kaitei_tempo

; X is the offset of the active scene's pacing table. Zero is regular timing.
scene_tempo_for_demo_l
	a8i16
	; Preserve the player-down chart ticks through the game-over handoff.
	lda.l	kw_GameMode
	cmp	#kmode_initmission
	bne	.demo
	lda.l	p1_status
	bit	#p1_status_HP0
	beq	.demo
	ldx	#playerdown_tempo
	rtl
.demo	lda	demoNo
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
	ldx	#fleet_easy_tempo
	lda.l	Kdifficulty
	beq	.frontdone
	ldx	#fleet_tempo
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
.prologue	ldx	#title_prologue_tempo
	rtl
.logo	ldx	#title_logo_tempo
	rtl
.launch	ldx	#launch_tempo
	rtl
.story	cmp	#demo_enter_d_sen
	bcc	.special
	cmp	#demo_start_final
	bcs	.special
	jmp	.room
.special	cmp	#demo_suisei
	beq	.tunnel
	cmp	#demo_start_final
	beq	.approach
	cmp	#demo_clear_kaitei
	beq	.clear_sea
	cmp	#demo_planetcanon
	beq	.cannon
	cmp	#demo_endseq0
	beq	.escape
	cmp	#demo_credits
	beq	.credits
	cmp	#demo_destruct_enemy
	bne	.noscene
	lda.l	kw_GameMode
	cmp	#kmode_demo
	bne	.noscene
	lda.l	kw_DemoNumber
	cmp	#kdemo_corneriafelldemo
	bne	.noscene
	ldx	#corneriafell_tempo
	rtl
.noscene	jmp	.checkprelude
.tunnel	lda.l	KGameMapPtr
	cmp	#stg_ext2
	bne	.noscene
	ldx	#final_tunnel_tempo
	bra	.missiondemo
.clear_sea	ldx	#clear_kaitei_tempo
	bra	.missiondemo
.approach	ldx	#final_approach_tempo
.missiondemo	lda.l	kw_GameMode
	cmp	#kmode_initmission
	bne	.noscene
	lda	demomode
	bne	.inputlocked
	; The chart ends the camera before it unlocks player controls.
	; Only carry an already active profile through that handoff.
	a16
	txa
	cmp.l	kx_SceneTempo
	a8
	bne	.noscene
	lda.l	kw_GameFlag
	bit	#kgf_keydisable
	beq	.noscene
.inputlocked	rtl
.cannon	ldx	#planetcannon_tempo
	rtl
.escape	lda.l	kw_GameMode
	cmp	#kmode_initmission
	bne	.regular
	ldx	#ending_escape_tempo
	rtl
.credits	lda.l	kw_GameMode
	cmp	#kmode_demo
	bne	.regular
	lda.l	kw_DemoNumber
	cmp	#kdemo_endingdemo
	bne	.regular
	lda.l	Kdifficulty
	ldx	#credits_easy_tempo
	cmp	#dif_easy
	beq	.return
	ldx	#credits_normal_tempo
	cmp	#dif_normal
	beq	.return
	ldx	#credits_hard_tempo
.return	rtl
.room	sec
	sbc	#demo_enter_d_sen
	a16
	and	#$00ff
	asl	a
	tax
	lda.l	room_tempo,x
	tax
	a8
	cpx	#0
	beq	.checkprelude
	lda	demoNo
	cmp	#demo_destruct_core
	bne	.roomready
	lda	demoNoClear
	cmp	#demo_clear_d_sen
	beq	.carriercore
	cmp	#demo_clear_kaitei
	bne	.roomready
	ldx	#sea_core_destruction_tempo
	bra	.roomready
.carriercore	ldx	#carrier_core_destruction_tempo
.roomready	jmp	.missiondemo
.regular	ldx	#0
	rtl

.checkprelude	lda	demoNo
	cmp	#demo_off
	bne	.checkclear
	lda	demoNoNext
	cmp	#demo_enter_d_sen
	bne	.checkclear
	lda	demomode
	beq	.checkclear
	ldx	#carrier_approach_tempo
	bra	.inmission
.checkclear	lda	demoNoClear
	cmp	#demo_endseq0
	beq	.endprelude
	ldx	#carrier_clear_prelude_tempo
	cmp	#demo_clear_d_sen
	beq	.clearing
	ldx	#room_clear_prelude_tempo
	cmp	#demo_clear_chika
	beq	.clearing
	cmp	#demo_clear_kaitei
	bne	.regular
.clearing
	; setclearseq_l marks the stage complete before it installs the chart.
	lda.l	currentlevel
	cmp	#$ff
	bne	.regular
	bra	.inmission
.endprelude	ldx	#ending_prelude_tempo
.inmission	lda.l	kw_GameMode
	cmp	#kmode_initmission
	bne	.regular
	rtl
