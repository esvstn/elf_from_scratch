# ELF Identification (e_ident)

# Offset 0x00-0x03 (Magic Number)
EI_MAG="7F 45 4C 46"            # "\x7FELF"

# Offset 0x04 (Class)
EI_CLASS="02"                   # ELF64

# Offset 0x05 (Data Encoding)
EI_DATA="01"                    # Little-endian

# Offset 0x06 (ELF Version) 
EI_VERSION="01"                 # There is only one version currently

# Offset 0x07 (OS ABI)
EI_OSABI="00"                   # Standard UNIX System V ABI

# Offset 0x08 (ABI Version)
EI_ABIVERSION="00"              # ABI version (unused for System V)

# Offset 0x09-0x0F (Unused bytes)
EI_PAD="00 00 00 00 00 00 00"

# Build ELF Identification
E_IDENT="$EI_MAG \
$EI_CLASS \
$EI_DATA \
$EI_VERSION \
$EI_OSABI \
$EI_ABIVERSION \
$EI_PAD"

# Write to file
printf "%s\n" "$E_IDENT" | tee /dev/tty | xxd -r -p > e_ident.bin
