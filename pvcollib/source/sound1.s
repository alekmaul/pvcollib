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
	.module pvclsound1
	

	; global from external entries / code
	.globl _snd_table

	; global from this module
	.globl _snd_stopplay
	
	.area _CODE
    
;---------------------------------------------------------------------------------
; Here begin routines that can't be call from programs
;---------------------------------------------------------------------------------


;---------------------------------------------------------------------------------
; Here begin routines that can be call from programs
;---------------------------------------------------------------------------------
_snd_stopplay:
    pop     bc
    pop     de
    push    de
    push    bc

    ld      c,e   						; c = song#
    ld      l,e
    ld      h,#0
    add     hl,hl
    add     hl,hl
    ld      de,#_snd_table-2   			; calcul the right sound slot
    add     hl,de

    ld      e,(hl)           			; get the sound slot addr.
    inc	hl
    ld      d,(hl)

    ld      a,(de)           			; get the song# currently in the sound slot
    and     #0x3f

    cp	c                				; compare with the song# we are looking for
    ret	nz            					; if not the same song# -> do nothing

    ld      a,#0xff
    ld      (de),a
    ret
