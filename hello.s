; Apple //e Boot Sector Hello World
; Loads at $800, execution starts at $801
; Based on official Apple II boot process documentation

.org $800           ; Boot sector loads at $800

; Apple //e ROM routines  
HOME    = $FC58     ; Clear screen (confirmed from ROM listing)
COUT    = $FDED     ; Character output routine (confirmed from ROM listing)
CROUT   = $FD8E     ; Carriage return/line feed (confirmed from ROM listing)

    .byte $01       ; Throw away byte to start real code at $801 where bootstrap ROM jumps to

boot_start:         ; Execution starts here at $801
    jsr HOME        ; Clear screen
    
    ; Set up to print our message
    ldx #0          ; Initialize index

print_loop:
    lda message,x   ; Load character from message
    beq done        ; If zero (end of string), we're done
    jsr COUT        ; Print character
    inx             ; Next character
    bne print_loop  ; Continue (assumes message < 256 chars)

done:
    jsr CROUT       ; Print newline
    
    ; Infinite loop to prevent running into garbage
hang:
    jmp hang

message:
    ; Use specific Apple II character codes (high-bit set normal text)
    .byte $C8,$C5,$CC,$CC,$CF,$A0,$D7,$CF,$D2,$CC,$C4,$A1,$00  ; "HELLO WORLD!"

; Fill the rest of the sector with zeros up to byte 256
.res $800 + 256 - *, 0