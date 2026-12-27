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
	.module pvclconsole

	; global from external entries / code

	; global from this module
	.globl _sys_random
	.globl _sys_randbyte

	.area   _CODE

;---------------------------------------------------------------------------------
; Here begin routines that can be call from programs
;---------------------------------------------------------------------------------
_sys_random:
	call    #0x1ffd
	ld      a,r
	xor     l
	ld      l,a
	ret

_sys_randbyte:
	pop	hl
	pop	de
	push	de
	push	hl									; E = A, D = B
	ld	a,d
	sub	e
	jr	nc,rnd1								; B>=A : D = B-A, E = MIN
	ld	a,e									; B<A : D = A-B-1 (carry set), E = MIN = B
	sbc	a,d
	ld	e,d
rnd1:
	ld	d,a									; D = MAX-MIN, E = MIN
	ld	c,#0xff								; build AND_MASK in C
rnd2:
	add	a,a
	jr	c,rnd3
	srl	c
	jr	nz,rnd2
rnd3:
	push	de
	push	bc
	call	_sys_random   						; Coleco Random Function
	pop	bc
	pop	de
	ld	a,l									; apply AND_MASK
	and	c
	ld	l,a
	ld	a,d
	sub	l
	jr	c,rnd3								; if random number > MAX-MIN then retry
	ld	a,l
	add	a,e									; L = random_number between [MIN,MAX]
	ld	l,a
	ret
