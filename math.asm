;**********************************************************************************************;
; @description : Mathematics Util Source                                                       ;
;**********************************************************************************************;

;**********************************************************************************************;
; @brief    : Multiplies 16-Bit Integer by 8-Bit Integer
;
; @param    : ARG[1:0] : 16-bit - multiplicand
; @param    : ARG2     :  8-bit - multiplier
;
; @return   : TEMP[2:1:0] : 24-bit result
;
; @use      : RESH:RESL
;**********************************************************************************************;
math_multiply:  ; set result
                clr     TEMP2                   ; clear the most significant byte

                ; multiply multiplicand low byte
                mul     ARG0, ARG2

                ; add value to result
                movw    TEMP1:TEMP0, RESH:RESL  ; copy register pair

                ; multiply multiplicand high byte
                mul     ARG1, ARG2

                ; add value to result
                add     TEMP1, RESL             ; add low byte
                adc     TEMP2, RESH             ; add high byte

                ret
