# Tools
AS      = ca65
LD      = ld65
DD      = dd

# Files
SRC     = hello.s
OBJ     = hello.o
BIN     = hello.bin
DSK     = hello.dsk
CFG     = hello.cfg

# Disk parameters
DSK_SIZE = 143360        # 35 tracks * 16 sectors * 256 bytes
SECTOR_SIZE = 256

all: $(DSK)

$(DSK): $(BIN)
	@echo "Creating blank disk image..."
	@$(DD) if=/dev/zero of=$(DSK) bs=1 count=$(DSK_SIZE)
	@echo "Writing boot sector..."
	@$(DD) if=$(BIN) of=$(DSK) bs=$(SECTOR_SIZE) count=1 seek=0 conv=notrunc
	@echo "Disk image created: $(DSK)"

$(BIN): $(OBJ) $(CFG)
	@echo "Linking..."
	@$(LD) -o $(BIN) -C $(CFG) $(OBJ)

$(OBJ): $(SRC)
	@echo "Assembling..."
	@$(AS) -o $(OBJ) $(SRC)

clean:
	@rm -f $(OBJ) $(BIN) $(DSK)

