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
	.module pvclscore2
	

	; global from external entries / code

	; global from this module
	.globl _sys_scocmp
	
	.area _CODE
    
;---------------------------------------------------------------------------------
; Here begin routines that can't be call from programs
;---------------------------------------------------------------------------------


;---------------------------------------------------------------------------------
; Here begin routines that can be call from programs
;---------------------------------------------------------------------------------
_sys_scocmp:
	pop bc
	pop de									; de = sco1
	pop hl									; hl = sco2
	push hl
	push de
	push bc

	inc hl
	inc hl
	inc hl
	inc de
	inc de
	inc de									; compare high word, most significant byte first
	ld a,(de)
	cp (hl)
	jr c,_sclow1
	jr nz,_sclow2
	dec de
	dec hl
	ld a,(de)
	cp (hl)
	jr c,_sclow1
	jr nz,_sclow2

	dec de									; high words are equal, compare low word
	dec hl
	ld a,(de)
	cp (hl)
	jr nz,_sclow1
	dec de
	dec hl
	ld a,(de)
	cp (hl)
	jr nz,_sclow1

	ld hl,#0x00FF
	ret

_sclow2:
	ld hl,#0x0000
	ret
_sclow1:
	ld hl,#0x0001
	ret
