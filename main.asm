;============================================================
; Triad - No Booze - DYSP Stretcher
;============================================================
DEBUG 			= 1
;============================================================
;    specify output file
;============================================================
!cpu 6502

!if DEBUG { 
	!to "main.prg", cbm 
} else { 
	!to "main_release.prg", cbm 
}

SPRPTR		= $03f8
SCREEN 		= $0400 
START 		= $1000

					*=$0c00
bottomSpritesAnimation:					
					ldx data0AF0 + 8
					lda data0E00,x
					sta yposdata + 0
					
					ldx data0AF0 + 9
					lda data0E00,x
					sta yposdata + 2
					
					ldx data0AF0 + 10
					lda data0E00,x
					sta yposdata + 4
					
					ldx data0AF0 + 11
					lda data0E00,x
					sta yposdata + 6
					
					ldx data0AF0 + 12
					lda data0E00,x
					sta yposdata + 8
					
					inc data0AF0 + 8
					inc data0AF0 + 9
					inc data0AF0 + 10
					inc data0AF0 + 11
					inc data0AF0 + 12
					
.inc0B00			ldx data0B00
					stx .spr0frame + 1
					inx
					stx .spr1frame + 1
					inx
					stx .spr2frame + 1
					inx
					stx .spr3frame + 1
					inx
					stx .spr4frame + 1
				;---------------------------	
					inc .inc0B00 + 1
					inc .inc0B00 + 1
					inc .inc0B00 + 1
					inc .inc0B00 + 1
				;---------------------------	
					lda .spr0frame + 1
					cmp #$97
					bne +
				;---------------------------
					sta .spr1frame + 1
					sta .spr2frame + 1
					sta .spr3frame + 1
					sta .spr4frame + 1
+					rts
					
;-------------------------------------------------------					
; 					
;-------------------------------------------------------					

					*=START
;-------------------------------------------------------					
; Main					
;-------------------------------------------------------					
Start:				jsr ResetTextPointer
					nop
					nop
					nop
					nop
					nop
				;-----------------------
				; set irq
				;-----------------------
					sei
					lda #$7f
					sta $dc0d
					lda #$01
					sta $d01a
					lda #%00011011
					sta $d011
					lda #<IRQ_00
					sta $0314
					lda #>IRQ_00
					sta $0315
					lda #$3f
					sta $d012
				;-----------------------
				; set sprite coordinates
				;-----------------------
					ldx #$00
-					adc spritecoordinates
					sta $d000,x
					inx
					cpx #$11
					bne -
					
					lda #$ff	
					sta $d015
					
					lda #$0a
					sta $d027
					sta $d028
					sta $d029
					sta $d02a
					sta $d02b
					sta $d02c
					sta $d02d
					sta $d02e
					
					lda #$ff
					sta $d01d
				;-----------------------
				; Reset stretcher pointers
				;-----------------------
					lda #$00
					sta .inc00 + 1
					sta .adc00 + 1
					clc
					adc #$0b
					sta .inc01 + 1
					sta .adc01 + 1
					adc #$0b
					sta .inc02 + 1
					sta .adc02 + 1
					adc #$0b
					sta .inc03 + 1
					sta .adc03 + 1
					adc #$0b
					sta .inc04 + 1
					sta .adc04 + 1
					adc #$0b
					sta .inc05 + 1
					sta .adc05 + 1
					adc #$0b
					sta .inc06 + 1
					sta .adc06 + 1
					adc #$0b
					sta .inc07 + 1
					sta .adc07 + 1
					
					lda #$ff
					sta $d01c
					lda #$02
					sta $d026
					
;					lda #$00
;					sta $d020
;					sta $d021
					
				;-------------------------------	
					lda #$20
					sta scrollIndex
				;-------------------------------	
					jsr .addTable
				;-------------------------------
					jsr resetSpriteFrames
				;-------------------------------
					nop
					nop
					nop
					nop
					nop
				;-------------------------------
					lda #$07
					sta $d025
				;-------------------------------	
					jsr setupLogo
				;-------------------------------	
					ldx #$00
					lda #$c0
-					sta spriteframevalues,x
					inx
					cpx #$08
					bne -
				;-------------------------------
					ldx #$00
-					lda data0AF0,x
					sta data0AF0+8,x
					inx
					cpx #$08
					bne -
				;-------------------------------
					cli
					jmp *
					
					*=$10e0

spritecoordinates					
			!byte $2c, $d0 
			!byte $8d, $2d
			!byte $d0, $8d
			!byte $2e, $d0
			!byte $cc, $18
			!byte $ff, $18
			!byte $33, $18
			!byte $66, $18				
	
					*=$1100
;-------------------------------------------------------					
; IRQ 00					
;-------------------------------------------------------					
IRQ_00				jmp +
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
					nop
				;-----------------------	
+					nop
					nop
					nop
					nop
				;-----------------------	
					lda #$ff
					sta $d015
					ldy #$00
					lda #$00
					sta $d017
				;-----------------------	
				; Open Side Border
				;-----------------------	
					ldx #$00
-					dec $d016
					sta $d011,y
					inc $d016
					lda #$00
					sta $d017,y
					lda d017Table,x
					sta $d017,y
					lda d011Table,x
					nop
					inx
					cpx #$9c
					bne -
				;-----------------------	
.d016Value			lda #$1a
				 	jsr secondRowSprites	
				;-----------------------	
					lda #$01
					sta $d019
					lda #$f9
					sta $d012
				;-----------------------	
					lda #$ff
					ldx #$98
-					sta d017Table,x
					dex
					bne -
				;-----------------------	
					lda #$ff
					sta d017Table
				;-----------------------	
				; d017 stretch Sprite 0
				;-----------------------	
					ldx x_offsets + 0
					ldy #$14
-					lda d017Table,x
					and #$fe
					sta d017Table,x
					txa
.adc00				adc stretchTable,y
					tax
					dey
					bne -
				;-----------------------	
				; d017 stretch Sprite 1
				;-----------------------	
					ldx x_offsets + 1
					ldy #$14
-					lda d017Table,x
					and #$fd
					sta d017Table,x
					txa
.adc01				adc stretchTable,y
					tax
					dey
					bne -
				;-----------------------	
				; d017 stretch Sprite 2
				;-----------------------	
					ldx x_offsets + 2
					ldy #$14
-					lda d017Table,x
					and #$fb
					sta d017Table,x
					txa
.adc02				adc stretchTable,y
					tax
					dey
					bne -
				;-----------------------	
				; d017 stretch Sprite 3
				;-----------------------	
					ldx x_offsets + 3
					ldy #$14
-					lda d017Table,x
					and #$f7
					sta d017Table,x
					txa
.adc03				adc stretchTable,y
					tax
					dey
					bne -
				;-----------------------	
				; 
				;-----------------------
					lda #>IRQ_01
					sta $0315
				;-----------------------
.incAddress			lda d016Table
					sta .d016Value + 1
					inc .incAddress + 1
				;-----------------------
					jmp $ea81
					
					*=$11f8
x_offsets					
		!byte $0c,$29,$45,$50,$43,$2c,$0e,$01
		
					*=$1300
;-------------------------------------------------------					
; IRQ 01					
;-------------------------------------------------------					
IRQ_01				
					jmp +
					nop
					nop
				;-----------------------	
+					lda #$00
					sta $d011
				;-----------------------	
					ldx #$1c
-					dex
					bne -
				;-----------------------	
					lda #$0b
					sta $d011
					lda #>IRQ_00
					sta $0315
					lda #$17
					sta $d012
					lda #$01
					sta $d019
					nop
					nop
					nop
					nop
					nop
				;-----------------------	
				; d017 stretch Sprite 4
				;-----------------------	
					ldx x_offsets + 4
					ldy #$14
-					lda d017Table,x
					and #$ef
					sta d017Table,x
					txa
.adc04				adc stretchTable,y
					tax
					dey
					bne -
				;-----------------------	
				; d017 stretch Sprite 5
				;-----------------------	
					ldx x_offsets + 5
					ldy #$14
-					lda d017Table,x
					and #$df
					sta d017Table,x
					txa
.adc05				adc stretchTable,y
					tax
					dey
					bne -
				;-----------------------	
					lda #$00
					sta $d015
				;-----------------------	
				; d017 stretch Sprite 6
				;-----------------------	
					ldx x_offsets + 6
					ldy #$14
-					lda d017Table,x
					and #$bf
					sta d017Table,x
					txa
.adc06				adc stretchTable,y
					tax
					dey
					bne -
				;-----------------------	
				; d017 stretch Sprite 7
				;-----------------------	
					ldx x_offsets + 7
					ldy #$14
-					lda d017Table,x
					and #$7f
					sta d017Table,x
					txa
.adc07				adc stretchTable,y
					tax
					dey
					bne -
				;-----------------------	
				; 
				;-----------------------	
					nop
					nop
					jsr moveScroller
					jsr IncrementPointersII
					jsr bottomSpritesAnimation
				;-----------------------	
					lda scrollIndex
					cmp #$1e
					bne +
				;-----------------------	
					jsr ShiftSpriteframeValues
				;-----------------------	
+					ldx #$00
-					lda spriteframevalues,x
					sta SCREEN + SPRPTR,x
					inx
					cpx #$08
					bne -
				;-----------------------	
					jsr SetSpriteYPositions
				;-----------------------	
					jmp IncrementPointersI
					
					*=$1400
;-------------------------------------------------------					
; Increment Pointers I	
;-------------------------------------------------------
IncrementPointersI					
.inc00				lda sinusTable + 5
					sta x_offsets + 0
.inc01				lda sinusTable + 5
					sta x_offsets + 1
.inc02				lda sinusTable + 5
					sta x_offsets + 2
.inc03				lda sinusTable + 5
					sta x_offsets + 3
					
					inc .inc00 + 1
					inc .inc01 + 1
					inc .inc02 + 1
					inc .inc03 + 1
					inc .adc00 + 1
					inc .adc01 + 1
					inc .adc02 + 1
					inc .adc03 + 1
					jmp $ea81

				
					*=$1480
;-------------------------------------------------------					
; Increment Pointers II					
;-------------------------------------------------------
IncrementPointersII	
.inc04				lda sinusTable + 5
					sta x_offsets + 4
.inc05				lda sinusTable + 5
					sta x_offsets + 5
.inc06				lda sinusTable + 5
					sta x_offsets + 6
.inc07				lda sinusTable + 5
					sta x_offsets + 7
					
					inc .inc04 + 1
					inc .inc05 + 1
					inc .inc06 + 1
					inc .inc07 + 1
					inc .adc04 + 1
					inc .adc05 + 1
					inc .adc06 + 1
					inc .adc07 + 1
					rts
					
					*=$16c0
resetSpriteFrames:
					lda #$3000/64
					sta SCREEN + SPRPTR + 0
					sta SCREEN + SPRPTR + 1
					sta SCREEN + SPRPTR + 2
					sta SCREEN + SPRPTR + 3
					sta SCREEN + SPRPTR + 4
					sta SCREEN + SPRPTR + 5
					sta SCREEN + SPRPTR + 6
					sta SCREEN + SPRPTR + 7
					rts
					
					*=$1880
setupLogo:			
					rts
					
					*=$1a00
;-------------------------------------------------------					
; Move Scroller					
;-------------------------------------------------------					
moveScroller:			
					ldx scrollIndex
					lda xposdata + $00,x
					sta $d000
					lda xposdata + $20,x
					sta $d002
					lda xposdata + $40,x
					sta $d004
					lda xposdata + $60,x
					sta $d006
					lda xposdata + $80,x
					sta $d008
					lda xposdata + $a0,x
					sta $d00a
					lda xposdata + $c0,x
					sta $d00c
					lda xposdata + $e0,x
					sta $d00e
					dec scrollIndex
					lda scrollIndex
					cmp #$ff
					bne +
					lda #$1f
					sta scrollIndex
					jsr switchIncPtrs
+					lda d010Table,x
					sta $d010
					lda #$c8
					sta $d016
					rts
					
					*=$1a70
;-------------------------------------------------------					
; 				
;-------------------------------------------------------					
secondRowSprites:					
					sta $d016
					lda #$00
					sta $d017
					lda #$10
					sta $d010
					lda priorityFlag
					sta $d01b
					
					lda #$3e
					sta $d000
					lda yposdata + 0
					sta $d001
					
					lda #$6e
					sta $d002
					lda yposdata + 2
					sta $d003
					
					lda #$a0
					sta $d004
					lda yposdata + 4
					sta $d005
					
					lda #$d2
					sta $d006
					lda yposdata + 6
					sta $d007

					lda #$04
					sta $d008
					lda yposdata + 8
					sta $d009
					
.spr0frame			lda #$b6
					sta SCREEN + SPRPTR + 0
.spr1frame			lda #$b7
					sta SCREEN + SPRPTR + 1
.spr2frame			lda #$b8
					sta SCREEN + SPRPTR + 2
.spr3frame			lda #$b9
					sta SCREEN + SPRPTR + 3
.spr4frame			lda #$ba
					sta SCREEN + SPRPTR + 4
					
					lda #$08
					sta $d027
					sta $d028
					sta $d029
					sta $d02a
					sta $d02b
					lda #$09
					sta $d025
					lda #$07
					sta $d026
					rts
					
					*=$1af7
;-------------------------------------------------------					
;
;-------------------------------------------------------					
scrollIndex
		!byte $00
		
		
					*=$1b00
;-------------------------------------------------------					
; 					
;-------------------------------------------------------					
switchIncPtrs:					
					ldy .inc00 + 1
					lda .inc01 + 1
					sta .inc00 + 1
					lda .inc02 + 1
					sta .inc01 + 1
					lda .inc03 + 1
					sta .inc02 + 1
					lda .inc04 + 1
					sta .inc03 + 1
					lda .inc05 + 1
					sta .inc04 + 1
					lda .inc06 + 1
					sta .inc05 + 1
					lda .inc07 + 1
					sta .inc06 + 1
					sty .inc07 + 1
				;-------------------------
					ldy .adc00 + 1
					
					lda .adc01 + 1
					sta .adc00 + 1
					lda .adc02 + 1
					sta .adc01 + 1
					lda .adc03 + 1
					sta .adc02 + 1
					lda .adc04 + 1
					sta .adc03 + 1
					lda .adc05 + 1
					sta .adc04 + 1
					lda .adc06 + 1
					sta .adc05 + 1
					lda .adc07 + 1
					sta .adc06 + 1
					
					sty .adc07 + 1
					rts

;-------------------------------------------------------					
; 					
;-------------------------------------------------------					
ShiftSpriteframeValues:		
					lda spriteframevalues + 1
					sta spriteframevalues + 0
					lda spriteframevalues + 2
					sta spriteframevalues + 1
					lda spriteframevalues + 3
					sta spriteframevalues + 2
					lda spriteframevalues + 4
					sta spriteframevalues + 3
					lda spriteframevalues + 5
					sta spriteframevalues + 4
					lda spriteframevalues + 6
					sta spriteframevalues + 5
					lda spriteframevalues + 7
					sta spriteframevalues + 6

					
.readtext			lda ScrollText
					cmp #$00
					bne +
				;-------------------------------
					jmp .readChar
				;-------------------------------
+					clc
					adc #$c0
					sta spriteframevalues + 7
				;-------------------------------
				; check textindex
				;-------------------------------	
.nextchar			inc .readtext + 1
					lda .readtext + 1
					cmp #$00
					bne +
				;-------------------------------	
					inc .readtext + 2
+					rts
					
					*=$1ba9
;-------------------------------------------------------					
; Reset Text Pointer					
;-------------------------------------------------------					
ResetTextPointer:
					lda #>ScrollText
					sta .readtext + 2
					lda #<ScrollText
					sta .readtext + 1
					rts
					
.readChar			lda .readtext + 1
					sta .checkchar + 1
					lda .readtext + 2
					sta .checkchar + 2
					inc .checkchar + 1
					
.checkchar			lda ScrollText
					cmp #$24
					beq +
					cmp #$25
					beq .addTable
					jmp ResetTextPointer
					
+					lda #>stretchTable
					sta .adc00 + 2
					sta .adc01 + 2
					sta .adc02 + 2
					sta .adc03 + 2
					sta .adc04 + 2
					sta .adc05 + 2
					sta .adc06 + 2
					sta .adc07 + 2
					jmp .nextchar
					
.addTable			lda #>addTable
					sta .adc00 + 2
					sta .adc01 + 2
					sta .adc02 + 2
					sta .adc03 + 2
					jmp SetNextAddPtrs
					
					*=$1d80
SetNextAddPtrs:					
					sta .adc04 + 2
					sta .adc05 + 2
					sta .adc06 + 2
					sta .adc07 + 2
					jmp .nextchar
					
					*=$1dc0
;-------------------------------------------------------					
; 					
;-------------------------------------------------------					
SetSpriteYPositions:
					ldx #$00
-					lda yposdata2,x
					sta $d001,x
					inx
					inx 
					cpx #$10
					bne -
					lda #$0a
					sta $d027
					sta $d028
					sta $d029
					sta $d02a
					sta $d02b
					lda #$07
					sta $d025
					lda #$02
					sta $d026
					rts
					
					*=$0af0
					
data0AF0			!byte $08, $06, $04, $02, $00, $00, $00, $00		

					*=$0b00
data0B00					
		!byte $98, $98, $98, $98, $98, $98, $98, $98
		!byte $98, $98, $98, $98, $98, $98, $98, $98
		!byte $9d, $9d, $9d, $9d, $9d, $9d, $9d, $9d
		!byte $9d, $9d, $9d, $9d, $9d, $9d, $9d, $9d
		!byte $a2, $a2, $a2, $a2, $a2, $a2, $a2, $a2
		!byte $a2, $a2, $a2, $a2, $a2, $a2, $a2, $a2
		!byte $a7, $a7, $a7, $a7, $a7, $a7, $a7, $a7
		!byte $a7, $a7, $a7, $a7, $a7, $a7, $a7, $a7
		!byte $97, $97, $97, $97, $97, $97, $97, $97
		!byte $97, $97, $97, $97, $97, $97, $97, $97
		!byte $ac, $ac, $ac, $ac, $ac, $ac, $ac, $ac
		!byte $ac, $ac, $ac, $ac, $ac, $ac, $ac, $ac
		!byte $b1, $b1, $b1, $b1, $b1, $b1, $b1, $b1
		!byte $b1, $b1, $b1, $b1, $b1, $b1, $b1, $b1
		!byte $b6, $b6, $b6, $b6, $b6, $b6, $b6, $b6
		!byte $b6, $b6, $b6, $b6, $b6, $b6, $b6, $b6
		!byte $bb, $bb, $bb, $bb, $bb, $bb, $bb, $bb
		!byte $bb, $bb, $bb, $bb, $bb, $bb, $bb, $bb
		!byte $b6, $b6, $b6, $b6, $b6, $b6, $b6, $b6
		!byte $b6, $b6, $b6, $b6, $b6, $b6, $b6, $b6
		!byte $b1, $b1, $b1, $b1, $b1, $b1, $b1, $b1
		!byte $b1, $b1, $b1, $b1, $b1, $b1, $b1, $b1
		!byte $ac, $ac, $ac, $ac, $ac, $ac, $ac, $ac
		!byte $ac, $ac, $ac, $ac, $ac, $ac, $ac, $ac
		!byte $97, $97, $97, $97, $97, $97, $97, $97
		!byte $97, $97, $97, $97, $97, $97, $97, $97
		!byte $a7, $a7, $a7, $a7, $a7, $a7, $a7, $a7
		!byte $a7, $a7, $a7, $a7, $a7, $a7, $a7, $a7
		!byte $a2, $a2, $a2, $a2, $a2, $a2, $a2, $a2
		!byte $a2, $a2, $a2, $a2, $a2, $a2, $a2, $a2
		!byte $9d, $9d, $9d, $9d, $9d, $9d, $9d, $9d
		!byte $9d, $9d, $9d, $9d, $9d, $9d, $9d, $9d	
		
					*=$0e00
data0E00
		!byte $da, $dc, $de, $e1, $e3, $e5, $e7, $e9
		!byte $eb, $ed, $ef, $f1, $f2, $f4, $f5, $f6
		!byte $f7, $f8, $f9, $f9, $f9, $f9, $f9, $f9
		!byte $f9, $f8, $f8, $f7, $f6, $f5, $f3, $f2
		!byte $f0, $ee, $ed, $eb, $e9, $e6, $e4, $e2
		!byte $e0, $dd, $db, $d9, $d6, $d4, $d2, $cf
		!byte $cd, $cb, $c9, $c7, $c5, $c3, $c2, $c0
		!byte $bf, $be, $bd, $bc, $bb, $ba, $ba, $ba
		!byte $ba, $ba, $ba, $ba, $bb, $bc, $bd, $be
		!byte $bf, $c0, $c2, $c3, $c5, $c7, $c9, $cb
		!byte $cd, $cf, $d2, $d4, $d6, $d9, $db, $dd
		!byte $e0, $e2, $e4, $e6, $e9, $eb, $ed, $ee
		!byte $f0, $f2, $f3, $f5, $f6, $f7, $f8, $f8
		!byte $f9, $f9, $f9, $f9, $f9, $f9, $f9, $f8
		!byte $f7, $f6, $f5, $f4, $f2, $f1, $ef, $ed
		!byte $eb, $e9, $e7, $e5, $e3, $e1, $de, $dc
		!byte $d9, $d7, $d5, $d2, $d0, $ce, $cc, $ca
		!byte $c8, $c6, $c4, $c2, $c1, $bf, $be, $bd
		!byte $bc, $bb, $ba, $ba, $ba, $ba, $ba, $ba
		!byte $ba, $bb, $bb, $bc, $bd, $be, $c0, $c1
		!byte $c3, $c5, $c6, $c8, $ca, $cd, $cf, $d1
		!byte $d3, $d6, $d8, $da, $dd, $df, $e1, $e4
		!byte $e6, $e8, $ea, $ec, $ee, $f0, $f1, $f3
		!byte $f4, $f5, $f6, $f7, $f8, $f9, $f9, $f9
		!byte $f9, $f9, $f9, $f9, $f8, $f7, $f6, $f5
		!byte $f4, $f3, $f1, $f0, $ee, $ec, $ea, $e8
		!byte $e6, $e4, $e1, $df, $dd, $da, $d8, $d6
		!byte $d3, $d1, $cf, $cd, $ca, $c8, $c6, $c5
		!byte $c3, $c1, $c0, $be, $bd, $bc, $bb, $bb
		!byte $ba, $ba, $ba, $ba, $ba, $ba, $ba, $bb
		!byte $bc, $bd, $be, $bf, $c1, $c2, $c4, $c6
		!byte $c8, $ca, $cc, $ce, $d0, $d2, $d5, $d7					
						
					*=$0f00
d016Table					
		!byte $1c, $1c, $1d, $1e, $1f, $1f, $1f, $1f
		!byte $1f, $1f, $1e, $1d, $1c, $1b, $1a, $19
		!byte $19, $18, $18, $18, $18, $18, $18, $19
		!byte $1a, $1b, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1d, $1e, $1f, $1f, $1f, $1f
		!byte $1f, $1f, $1e, $1d, $1c, $1b, $1a, $19
		!byte $19, $18, $18, $18, $18, $18, $18, $19
		!byte $1a, $1b, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c
		!byte $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c					
					
					*=$1500
sinusTable					
		!byte $29, $2b, $2e, $31, $34, $37, $3a, $3c
		!byte $3f, $41, $43, $45, $47, $49, $4b, $4c
		!byte $4d, $4e, $4f, $50, $50, $50, $50, $50
		!byte $50, $4f, $4e, $4d, $4c, $4a, $49, $47
		!byte $45, $43, $40, $3e, $3b, $39, $36, $33
		!byte $30, $2d, $2a, $28, $25, $22, $1f, $1c
		!byte $19, $17, $14, $11, $0f, $0d, $0b, $09
		!byte $07, $06, $04, $03, $02, $01, $01, $01
		!byte $01, $01, $01, $01, $02, $03, $04, $06
		!byte $07, $09, $0b, $0d, $0f, $11, $14, $17
		!byte $19, $1c, $1f, $22, $25, $28, $2a, $2d
		!byte $30, $33, $36, $39, $3b, $3e, $40, $43
		!byte $45, $47, $49, $4a, $4c, $4d, $4e, $4f
		!byte $50, $50, $50, $50, $50, $50, $4f, $4e
		!byte $4d, $4c, $4b, $49, $47, $45, $43, $41
		!byte $3f, $3c, $3a, $37, $34, $31, $2e, $2b
		!byte $28, $26, $23, $20, $1d, $1a, $17, $15
		!byte $12, $10, $0e, $0c, $0a, $08, $06, $05
		!byte $04, $03, $02, $01, $01, $01, $01, $01
		!byte $01, $02, $03, $04, $05, $07, $08, $0a
		!byte $0c, $0e, $11, $13, $16, $18, $1b, $1e
		!byte $21, $24, $27, $29, $2c, $2f, $32, $35
		!byte $38, $3a, $3d, $40, $42, $44, $46, $48
		!byte $4a, $4b, $4d, $4e, $4f, $50, $50, $50
		!byte $50, $50, $50, $50, $4f, $4e, $4d, $4b
		!byte $4a, $48, $46, $44, $42, $40, $3d, $3a
		!byte $38, $35, $32, $2f, $2c, $29, $27, $24
		!byte $21, $1e, $1b, $18, $16, $13, $11, $0e
		!byte $0c, $0a, $08, $07, $05, $04, $03, $02
		!byte $01, $01, $01, $01, $01, $01, $02, $03
		!byte $04, $05, $06, $08, $0a, $0c, $0e, $10
		!byte $12, $15, $17, $1a, $1d, $20, $23, $26					
					
					*=$1600
d017Table

					*=$1700
stretchTable					
		!byte $03, $03, $03, $03, $03, $04, $04, $04
		!byte $04, $04, $04, $04, $04, $04, $04, $04
		!byte $04, $04, $04, $04, $04, $04, $03, $03
		!byte $03, $03, $02, $02, $02, $02, $01, $01
		!byte $01, $01, $01, $01, $01, $01, $01, $01
		!byte $01, $01, $01, $01, $01, $01, $01, $02
		!byte $02, $02, $02, $02, $03, $03, $03, $03
		!byte $04, $04, $04, $04, $04, $04, $04, $04
		!byte $04, $04, $04, $04, $04, $04, $04, $04
		!byte $04, $03, $03, $03, $03, $02, $02, $02
		!byte $02, $02, $01, $01, $01, $01, $01, $01
		!byte $01, $01, $01, $01, $01, $01, $01, $01
		!byte $01, $01, $01, $02, $02, $02, $02, $03
		!byte $03, $03, $03, $04, $04, $04, $04, $04
		!byte $04, $04, $04, $04, $04, $04, $04, $04
		!byte $04, $04, $04, $04, $03, $03, $03, $03
		!byte $02, $02, $02, $02, $02, $01, $01, $01
		!byte $01, $01, $01, $01, $01, $01, $01, $01
		!byte $01, $01, $01, $01, $01, $01, $02, $02
		!byte $02, $02, $03, $03, $03, $03, $04, $04
		!byte $04, $04, $04, $04, $04, $04, $04, $04
		!byte $04, $04, $04, $04, $04, $04, $04, $03
		!byte $03, $03, $03, $03, $02, $02, $02, $02
		!byte $01, $01, $01, $01, $01, $01, $01, $01
		!byte $01, $01, $01, $01, $01, $01, $01, $01
		!byte $01, $02, $02, $02, $02, $03, $03, $03
		!byte $03, $03, $04, $04, $04, $04, $04, $04
		!byte $04, $04, $04, $04, $04, $04, $04, $04
		!byte $04, $04, $04, $03, $03, $03, $03, $02
		!byte $02, $02, $02, $01, $01, $01, $01, $01
		!byte $01, $01, $01, $01, $01, $01, $01, $01
		!byte $01, $01, $01, $01, $02, $02, $02, $02
		
					*=$1800
					
		!byte $03, $03, $03, $03, $03, $04, $04, $04
		!byte $04, $04, $04, $04, $04, $04, $04, $04
		!byte $04, $04, $04, $04, $04, $04, $03, $03
		!byte $03, $03, $02, $02, $02, $02, $01, $01
		!byte $01, $01, $01, $01, $01, $01, $01, $01
		!byte $01, $01, $01, $01, $01, $01, $01, $02
		!byte $02, $02, $02, $02, $03, $03, $03, $03			

					*=$18f8
spriteframevalues					
		!byte $00,$00,$00,$00,$00,$00,$00,$00
					
					*=$1900
d011Table					
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $8d, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $18, $19, $1a, $1b, $1c, $1d, $1e, $1f
		!byte $1f, $1f, $1f					
					
					*=$19ff
priorityFlag
		!byte $00
		
					
					*=$1c00
xposdata					
				!byte $bb, $bb, $bb, $bb, $bb, $bb, $bb, $bb
				!byte $bb, $bb, $bc, $bc, $bc, $bd, $bd, $bd
				!byte $be, $be, $bf, $bf, $c0, $c1, $c1, $c2
				!byte $c3, $c3, $c4, $c5, $c6, $c7, $c8, $c9
				!byte $ca, $cb, $cc, $cd, $ce, $cf, $d0, $d1
				!byte $d2, $d4, $d5, $d6, $d7, $d9, $da, $dc
				!byte $dd, $df, $e0, $e2, $e3, $e5, $e6, $e8
				!byte $ea, $eb, $ed, $ef, $f0, $f2, $f4, $f6
				!byte $01, $03, $05, $06, $08, $0a, $0c, $0e
				!byte $10, $12, $15, $17, $19, $1b, $1d, $1f
				!byte $22, $24, $26, $28, $2b, $2d, $2f, $31
				!byte $34, $36, $39, $3b, $3d, $40, $42, $45
				!byte $47, $4a, $4c, $4f, $51, $54, $56, $59
				!byte $5b, $5e, $60, $63, $66, $68, $6b, $6d
				!byte $70, $73, $75, $78, $7b, $7d, $80, $83
				!byte $85, $88, $8b, $8d, $90, $93, $96, $98
				!byte $9b, $9e, $a0, $a3, $a6, $a8, $ab, $ae
				!byte $b1, $b3, $b6, $b9, $bb, $be, $c1, $c3
				!byte $c6, $c9, $cb, $ce, $d1, $d3, $d6, $d8
				!byte $db, $de, $e0, $e3, $e5, $e8, $ea, $ed
				!byte $ef, $f2, $f4, $f7, $f9, $fc, $fe, $02
				!byte $04, $07, $09, $0b, $0e, $10, $12, $15
				!byte $17, $19, $1b, $1e, $20, $22, $24, $26
				!byte $29, $2b, $2d, $2f, $31, $33, $35, $37
				!byte $39, $3b, $3d, $3f, $40, $42, $44, $46
				!byte $48, $49, $4b, $4d, $4e, $50, $52, $53
				!byte $55, $56, $58, $59, $5b, $5c, $5e, $5f
				!byte $60, $62, $63, $64, $65, $67, $68, $69
				!byte $6a, $6b, $6c, $6d, $6e, $6f, $70, $71
				!byte $72, $72, $73, $74, $75, $75, $76, $77
				!byte $77, $78, $78, $79, $79, $7a, $7a, $7b
				!byte $7b, $7b, $7c, $7c, $7c, $7c, $7c, $7c
				
					*=$1d00
d010Table
				!byte $c3, $c3, $c3, $c3, $c3, $c3, $c3, $e3
				!byte $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
				!byte $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
				!byte $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3	

					*=$1e00
addTable
!set i = 0
!for set1e00, i, 382 {
			!byte $02
	}
				
					*=$2541
yposdata					
		!byte $be, $6e 
		!byte $c0, $a0  
		!byte $c3, $d2 
		!byte $c7, $04 
		!byte $cb, $00
					
					*=$2561
yposdata2					
		!byte $18, $33, $18, $66, $18, $99, $18, $cc
		!byte $18, $ff, $18, $33, $18, $66, $18, $c1
		
					*=$25c0
!bin "guranspr.prg",,2		
					
					*=$3000
!bin "alphabet.prg",,2		
					
					*=$4000
ScrollText		
		!byte $20, $20, $20, $20, $20, $20, $09, $20
		!byte $0c, $09, $0b, $05, $20, $0d, $19, $20
		!byte $04, $19, $13, $10, $2e, $20, $20, $20
		!byte $20, $20, $20, $20, $00, $24, $02, $15
		!byte $14, $20, $09, $20, $0c, $0f, $16, $05
		!byte $20, $14, $08, $09, $13, $20, $0d, $15
		!byte $0c, $14, $09, $20, $05, $18, $10, $01
		!byte $0e, $13, $09, $0f, $0e, $20, $04, $19
		!byte $13, $10, $2e, $2e, $2e, $20, $0d, $01
		!byte $04, $05, $20, $02, $19, $20, $07, $15
		!byte $12, $01, $0e, $20, $0f, $06, $20, $14
		!byte $12, $09, $01, $04, $20, $09, $0e, $20
		!byte $31, $39, $38, $39, $2e, $2e, $2e, $20
		!byte $20, $20, $09, $06, $20, $19, $0f, $15
		!byte $20, $04, $0f, $0e, $27, $14, $20, $0c
		!byte $09, $0b, $05, $20, $14, $08, $09, $13
		!byte $20, $0d, $15, $13, $09, $03, $20, $14
		!byte $08, $05, $0e, $20, $10, $12, $05, $13
		!byte $13, $20, $14, $08, $05, $20, $0c, $05
		!byte $06, $14, $20, $01, $12, $12, $0f, $17
		!byte $2e, $2e, $2e, $20, $19, $0f, $0f, $0f
		!byte $0f, $20, $02, $0c, $01, $0a, $2e, $2e
		!byte $2e, $20, $20, $09, $14, $27, $13, $20
		!byte $10, $13, $19, $03, $08, $0f, $20, $09
		!byte $0e, $20, $03, $0f, $0e, $14, $12, $0f
		!byte $0c, $0c, $2e, $2e, $2e, $20, $02, $0f
		!byte $02, $20, $0c, $0f, $16, $05, $13, $20
		!byte $05, $0c, $12, $09, $03, $2e, $2e, $2e
		!byte $20, $0f, $08, $08, $08, $20, $13, $0f
		!byte $12, $12, $19, $20, $09, $20, $0d, $05
		!byte $01, $0e, $20, $2e, $2e, $2e, $20, $05
		!byte $0c, $12, $09, $03, $20, $0c, $0f, $16
		!byte $05, $13, $20, $02, $0f, $02, $2e, $2e
		!byte $00, $25, $20, $00, $00