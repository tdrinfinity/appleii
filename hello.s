; Apple //e Boot Sector Hello World
; Minimal 256-byte boot sector that displays "HELLO WORLD!" without DOS
; Assemble with ca65 or similar 6502 assembler
.org $800           ; Boot sector loads at $0800
    .byte $01       ; Throw away byte because the ROM starts reading at $801
; Apple //e ROM routines
HOME    = $FC58     ; Clear screen (confirmed from ROM listing)
COUT    = $FDED     ; Character output routine (confirmed from ROM listing)
CROUT   = $FD8E     ; Carriage return/line feed (confirmed from ROM listing)
boot_start:
    ; Clear the screen
    jsr HOME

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
    .byte "HELLO WORLD!", 0
; Fill the rest of the sector with zeros up to byte 256
.res $800 + 256 - *, 0