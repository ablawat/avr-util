;**********************************************************************************************;
; @description : Memory Util Source                                                            ;
;**********************************************************************************************;

;**********************************************************************************************;
; @brief    : Copies Memory Area
;
; @param    : XH:XL : 16-bit - start pointer of data source
; @param    : YH:YL : 16-bit - start pointer of data destination
; @param    : ARG0  :  8-bit - a length of data
;
; @return   : DS(Y) : memory of length ARG0
;
; @use      : TEMP0
;**********************************************************************************************;
memory_copy:    ; copy byte
                ld      TEMP0, X+       ; read byte from source pointer
                st      Y+, TEMP0       ; write byte into destination pointer

                ; check for last byte to copy
                dec     ARG0            ; decrease number of bytes
                brne    memory_copy     ; repeat when not all bytes has been copied

                ret

;**********************************************************************************************;
; @brief    : Clears Memory Area
;
; @param    : XH:XL : 16-bit - start pointer of data
; @param    : ARG0  :  8-bit - a length of data
;
; @return   : DS(X) : memory of length ARG0
;
; @use      : TEMP0
;**********************************************************************************************;
memory_clear:       ; set data to write
                    clr     TEMP0               ; clear byte

memory_clear_br1:   ; clear byte
                    st      X+, TEMP0           ; write byte at output pointer

                    ; check for last byte to clear
                    dec     ARG0                ; decrease number of bytes
                    brne    memory_clear_br1    ; repeat when not all bytes has been cleared

                    ret

;**********************************************************************************************;
; @brief    : Compares Memory Areas
;
; @param    : XH:XL : 16-bit - start pointer of first data
; @param    : YH:YL : 16-bit - start pointer of second data
; @param    : ARG0  :  8-bit - a length of data
;
; @return   : TEMP0 : comparison result
;
; @use      : TEMP1
;**********************************************************************************************;
memory_compare:     ; read bytes
                    ld      TEMP0, X+           ; read byte from first pointer
                    ld      TEMP1, Y+           ; read byte from second pointer

                    ; compare bytes
                    cpse    TEMP0, TEMP1        ; compare bytes
                    rjmp    memory_compare_br1  ; terminate when bytes are not equal

                    ; check for last byte to clear
                    dec     ARG0                ; decrease number of bytes
                    brne    memory_compare      ; repeat when not all bytes has been compared

                    ; set result to equal
                    ldi     TEMP0, 1            ; set return status
                    rjmp    memory_compare_end  ; go to end

memory_compare_br1: ; set result to not equal
                    ldi     TEMP0, 0            ; set return status

memory_compare_end: ret
