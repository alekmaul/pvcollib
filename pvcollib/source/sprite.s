;---------------------------------------------------------------------------------
;
;	Copyright (C) 2018-2026
;		Alekmaul 
;
;	This software is provided 'as-is', without any express or implied
;	warranty.  In no event will the authors be held liable for any
;	damages arising from the use of this software.
;
;	Permission is granted to anyone to use this software for any
;	purpose, including commercial applications, and to alter it and
;	redistribute it freely, subject to the following restrictions:
;
;	1.	The origin of this software must not be misrepresented; you
;		must not claim that you wrote the original software. If you use
;		this software in a product, an acknowledgment in the product
;		documentation would be appreciated but is not required.
;	2.	Altered source versions must be plainly marked as such, and
;		must not be misrepresented as being the original software.
;	3.	This notice may not be removed or altered from any source
;		distribution.
;
;---------------------------------------------------------------------------------
	.module pvclsprite
	
	; global from external entries / code
	
	; global from this module
	.globl _spr_enable
	.globl _spr_clear
	
	.area	_DATA
_spr_enable::
	.ds    1
	
_spr_order::
	.ds    1

_spr_odd::
	.ds    1

_sprites::
	.ds    4*32
	
	.area   _CODE
		
;---------------------------------------------------------------------------------
; Here begin routines that can't be call from programs
;---------------------------------------------------------------------------------
 
;---------------------------------------------------------------------------------
; Here begin routines that can be call from programs
;---------------------------------------------------------------------------------
_spr_clear:
	ld		hl,#_sprites
	ld		de,#4						; 4 bytes per sprite definition
	ld		b,#32
spcv0:
	ld		(hl),#0xCF					; SPHIDE
	add		hl,de
	djnz	spcv0

	xor		a
	ld		(_spr_odd),a
	
	ld		bc,#0x0180   				; MAXSPRITE4 (0x80 bytes, with the high byte patch of vdp_putvram)
	ld		de,#0x1f00  				; sprgen
	ld		hl,#_sprites 				; adr sprites
	jp		0x1fdf						; put really sprites on vram (BIOS write vram)
