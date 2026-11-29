	public	scene_tempo
	public	playerdown_tempo
	public	reinforcement_tempo,room_tempo
	public	planetcannon_tempo
	public	corneriafell_tempo
	public	final_tunnel_tempo
	public	final_approach_tempo
	public	ending_prelude_tempo
	public	ending_escape_tempo
	public	credits_easy_tempo
	public	credits_normal_tempo
	public	credits_hard_tempo
	public	title_prologue_tempo
	public	title_logo_tempo
	public	launch_tempo
	public	fleet_easy_tempo
	public	fleet_tempo
	public	dragon_tempo
	public	stepup_tempo
	public	ninja_tempo
	public	crusher_tempo
	public	dragon_stepup_tempo
	public	stepup_crusher_tempo
	public	ninja_dragon_tempo
	public	crusher_ninja_tempo
	public	carrier_approach_tempo
	public	enter_d_sen_tempo
	public	start_d_sen_tempo
	public	carrier_clear_prelude_tempo
	public	carrier_core_destruction_tempo
	public	clear_d_sen_tempo
	public	enter_chika_tempo
	public	start_chika_tempo
	public	enter_kaitei_tempo
	public	start_kaitei_tempo
	public	room_clear_prelude_tempo
	public	core_destruction_tempo
	public	sea_core_destruction_tempo
	public	clear_chika_tempo
	public	clear_kaitei_tempo

; Keep the authored chart and path cues together on the scene clock.
; At 900 units/sec a video frame adds 15 units in NTSC or 18 in PAL.
; Entries give the last scene tick of each phase and its tick cost.
scene_tempo
	dw	0	; offset zero selects the regular transfer timing
planetcannon_tempo	equ	*-scene_tempo
	dw	planetcannon_music_tick,57	; flyby
	dw	planetcannon_camera_cut_tick,50	; charge
	dw	$ffff,45			; impact
corneriafell_tempo	equ	*-scene_tempo
	dw	corneria_ground_tick,45	; space
	dw	125,55				; enter the city
	dw	corneria_flash_tick,80		; city flyby
	dw	224,74				; blast
	dw	corneria_city_cut_tick,45	; pullback
	dw	corneria_gameover_tick,58	; game over screen
	dw	$ffff,45			; fade out
final_tunnel_tempo	equ	*-scene_tempo
	dw	96,53
	dw	suisei_cut2_tick,66,suisei_cut3_tick,56,suisei_cut4_tick,66
	dw	suisei_cut4_tick+25,88,$ffff,61
final_approach_tempo	equ	*-scene_tempo
	dw	24,55,56,50,64,54,$ffff,47
ending_prelude_tempo	equ	*-scene_tempo
	dw	16,83				; final boss collapse
	dw	$80,45				; final room
	dw	$a0,55				; approach the tunnel
	dw	$ffff,60			; tunnel entrance
ending_escape_tempo	equ	*-scene_tempo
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
credits_easy_tempo	equ	*-scene_tempo
	dw	99,45,344,49,599,49,794,47
	dw	1058,46,1253,48,1509,58,1764,73
	dw	2020,47,$ffff,45
credits_normal_tempo	equ	*-scene_tempo
	dw	149,45,394,50,658,53,922,46
	dw	1117,57,1373,45,1568,47,1832,45
	dw	2088,46,2244,56,$ffff,45
credits_hard_tempo	equ	*-scene_tempo
	dw	69,45,264,49,520,55,776,50
	dw	1040,49,1235,62,1491,55,1747,47
	dw	2003,52,$ffff,45

title_prologue_tempo	equ	*-scene_tempo
	dw	32,51,60h,75,107,72,139,56,169,61
	dw	title_cut2_tick,51,title_cut3_tick,60,title_cut4_tick,57
	dw	title_cut5_tick,73,title_cut6_tick,62,$ffff,58
title_logo_tempo	equ	*-scene_tempo
	IFEQ	PAL
	dw	64,47,128,52,$ffff,45
	ELSEIF
	; The PAL title runs the idle logo and menu at two video frames per tick.
	dw	48,38,128,54,153,45,180,42,$ffff,36
	ENDC
launch_tempo	equ	*-scene_tempo
	IFEQ	PAL
	dw	96,47,128,51,$ffff,45
	ELSEIF
	dw	32,36,64,46,128,52,$ffff,38
	ENDC
fleet_easy_tempo	equ	*-scene_tempo
	dw	85,95,96,74,$ffff,52
fleet_tempo	equ	*-scene_tempo
	dw	85,104,96,89,$ffff,83

; Reinforcement lineup offsets indexed by demoTaiman, plus four on Hard.
reinforcement_tempo
	dw	dragon_tempo,stepup_tempo
	dw	ninja_tempo,crusher_tempo
	dw	dragon_stepup_tempo,stepup_crusher_tempo
	dw	ninja_dragon_tempo,crusher_ninja_tempo

; Once the ships clear the camera, the stock transfer is three NTSC
; or two PAL video frames, with a small extra cost for some lineups.
reinforcement_tail_cost	equ	45-9*PAL

dragon_tempo	equ	*-scene_tempo
	dw	64,69,$ffff,reinforcement_tail_cost+2-2*PAL
stepup_tempo	equ	*-scene_tempo
	dw	64,63,$ffff,reinforcement_tail_cost+3+3*PAL
ninja_tempo	equ	*-scene_tempo
	dw	64,53,$ffff,reinforcement_tail_cost+2*PAL
crusher_tempo	equ	*-scene_tempo
	dw	64,68,$ffff,reinforcement_tail_cost+1+PAL
dragon_stepup_tempo	equ	*-scene_tempo
	dw	64,75,$ffff,reinforcement_tail_cost
stepup_crusher_tempo	equ	*-scene_tempo
	dw	32,93,64,78,$ffff,reinforcement_tail_cost
ninja_dragon_tempo	equ	*-scene_tempo
	dw	64,73,80,52,$ffff,reinforcement_tail_cost+2*PAL
crusher_ninja_tempo	equ	*-scene_tempo
	dw	32,85,64,69,$ffff,reinforcement_tail_cost

; Timed camera cuts, interiors, and the return-to-map animations.
; The table covers demo_enter_d_sen through demo_start_d_sen.
room_tempo
	dw	enter_d_sen_tempo,0,enter_chika_tempo
	dw	clear_d_sen_tempo,clear_chika_tempo,core_destruction_tempo
	dw	0,enter_kaitei_tempo
	dw	start_chika_tempo,start_kaitei_tempo,start_d_sen_tempo

carrier_approach_tempo	equ	*-scene_tempo
	dw	36,67+PAL,70,76+2*PAL,$ffff,84
enter_d_sen_tempo	equ	*-scene_tempo
	dw	$ffff,52
start_d_sen_tempo	equ	*-scene_tempo
	dw	$ffff,86-2*PAL
carrier_clear_prelude_tempo	equ	*-scene_tempo
	dw	$ffff,81
carrier_core_destruction_tempo	equ	*-scene_tempo
	dw	$ffff,45-5*PAL
clear_d_sen_tempo	equ	*-scene_tempo
	dw	72,51,90,60+5*PAL,112,45,$ffff,45-9*PAL

enter_chika_tempo	equ	*-scene_tempo
	dw	20,48,32,52+3*PAL,$ffff,47+3*PAL
start_chika_tempo	equ	*-scene_tempo
	dw	$ffff,96
enter_kaitei_tempo	equ	*-scene_tempo
	dw	$ffff,46
start_kaitei_tempo	equ	*-scene_tempo
	dw	$ffff,76-4*PAL
room_clear_prelude_tempo	equ	*-scene_tempo
	dw	$ffff,70
core_destruction_tempo	equ	*-scene_tempo
	dw	14,46,80,52+2*PAL,$ffff,50
sea_core_destruction_tempo	equ	*-scene_tempo
	dw	20,70+4*PAL,56,77+4*PAL,$ffff,76
clear_chika_tempo	equ	*-scene_tempo
	dw	72,55+2*PAL,90,64,112,45-5*PAL,$ffff,45-9*PAL
clear_kaitei_tempo	equ	*-scene_tempo
	dw	20,58+3*PAL,72,66+2*PAL,90,69+3*PAL,112,53,128,45
	dw	$ffff,45-9*PAL

; Five NTSC video frames per tick matches the stock player-down pace.
playerdown_tempo	equ	*-scene_tempo
	dw	$ffff,75
