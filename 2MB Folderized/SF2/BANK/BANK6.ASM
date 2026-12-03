	include	INC\header.inc
	include	INC\strathdr.inc
	include	INC\marioi.inc
	include	INC\shmacs.inc
	include	INC\bgmacs.inc
;------------------------------------------------------------------
	bank	6,rom_bank_base
	incfile	STRAT\tstrats.asm
	incfile	INC\players.inc
	incfile	ASM\player.asm
	incfile	ASM\kplayer.asm
	incfile	ASM\tplayer.asm
	incfile	ASM\gakki.asm

	bankend	6

	bank	36,rom_bank_base
	incfile	ASM\egdata.asm
	incfile	ASM\config.asm
	bankend	36

	include	INC\tail.inc



