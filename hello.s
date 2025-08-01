; hello.s - Apple II boot sector "HELLO WORLD"
.segment "BOOT"

.org $0800

start:  ldx #0
loop:   lda message,x
        beq done
        sta $0400,x
        inx
        bne loop
done:   jmp done

message:
        .byte 'H','E','L','L','O',',',' ','W','O','R','L','D',0
