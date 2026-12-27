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
	.module pvclsprite7
	
	; global from external entries / code
	.globl _spr_odd
	.globl _sprites
	
	; global from this module
	.globl _spr_getentry30r
	
	.area   _CODE
		
;---------------------------------------------------------------------------------
; Here begin routines that can't be call from programs
;---------------------------------------------------------------------------------
 
;---------------------------------------------------------------------------------
; Here begin routines that can be call from programs
;---------------------------------------------------------------------------------
_spr_getentry30r:
	ld		hl,#_spr_odd  
	ld		a,(hl)
	add		a,#0x02      
	cp		#0x20        
	jr		c,spf30rv0    
	xor		a
spf30rv0:
	ld		(hl),a

	ld		c,a							; search a free sprite from _spr_odd to the end, then from 0
	ld		l,a        
	ld		h,#0x00      
	add		hl,hl      
	add		hl,hl      
	ld		de,#_sprites 
	add		hl,de      
	ld		de,#4
	ld		b,#32
spf30rv3:
	ld		a,(hl)     
	cp		#0xf0						; spr hide ?
	jr		z,spf30rv5
	add		hl,de
	inc		c          
	ld		a,c
	cp		#0x20
	jr		nz,spf30rv2
	ld		c,#0x00
	ld		hl,#_sprites
spf30rv2:
	djnz	spf30rv3

	ld		c,#0xff      
spf30rv5:
	ld		l,c        
	ret       
