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
	.module pvclscore3
	

	; global from external entries / code
	.globl utoa_hlde

	; global from this module
	.globl _sys_scostr
	
	.area _DATA

sco_data:
	.ds    10
	
	.area _CODE
    
;---------------------------------------------------------------------------------
; Here begin routines that can't be call from programs
;---------------------------------------------------------------------------------


;---------------------------------------------------------------------------------
; Here begin routines that can be call from programs
;---------------------------------------------------------------------------------
_sys_scostr:
	pop de
	pop hl
	pop bc
	push bc
	push hl
	push de
	
	push bc

	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	
	push hl
	ex de,hl								; hl = low word
	ld de,#sco_data+4
	call utoa_hlde
	pop hl

	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl								; hl = high word
	ld de,#sco_data
	call utoa_hlde
	
	xor a									; also clears carry
	ld (sco_data+9),a
	
	pop bc
	ld hl,#sco_data+9
	sbc hl,bc
	
	ret
