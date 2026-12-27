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
;   Code by Amy Purple, last updated in 2013
;---------------------------------------------------------------------------------
	.module pvclconsole1_1

	; global from external entries / code
	.globl _joypad_1
	.globl _joypad_2

	; global from this module
	.globl _sys_pause_delay

	.area  _CODE

;---------------------------------------------------------------------------------
; Here begin routines that can't be call from programs
;---------------------------------------------------------------------------------
_sys_pause_delay:
	pop	af
	pop	de
	push	de
	push	af
	ld	a,(0x73c4)
	ld	c,a
	ld	b,#1
	push	bc									; keep vdp_reg #1 in stack
	or	#0x20
	ld	c,a
	call	0x1fd9								; enable nmi to update joypad_1 and joypad_2
	ld	hl,#_joypad_2
csp1:
	ld	a,(_joypad_1)
	or	(hl)
	and	#0xf0
	jr	nz,csp2
	halt				                        ; Wait one refresh
	dec	de				                        ; decrease counter
	ld	a,e
	or	d
	jr	nz,csp1		                        ; if time is up -> goto end
csp2:
	pop	bc
	jp	0x1fd9									; set back the vdp_reg #1 value
