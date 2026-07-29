# ELF Header (Elf64_Ehdr)

# Read generated ELF Identification from file
E_IDENT=$(<e_ident.hex)

# Offset 0x10-0x11 (Object File Type)
E_TYPE="02 00"                  # ET_EXEC

# Offset 0x12-0x13 (Machine Architecture)
E_MACHINE="3E 00"               # AMD x86-64

# Offset 0x14-0x17 (Object File Version)
E_VERSION="01 00 00 00"         # EV_CURRENT

# Offset 0x18-0x1F (Entry Point Address)
E_POINT="00 00 00 00 00 00 00 00"

# Offset 0x20-0x27 (Program Header Offset)
E_PHOFF="00 00 00 00 00 00 00 00"

# Offset 0x28-0x2F (Section Header Offset)
E_SHOFF="00 00 00 00 00 00 00 00"

# Offset 0x30-0x33 (Processor-Specific Flags)
E_FLAGS="00 00 00 00"           # Not used for x86_64

# Offset 0x34-0x35 (ELF Header Size)
E_EHSIZE="40 00"                # Always 64 bytes for ELF64

# Offset 0x36-0x37 (Program Header Entry Size)
E_PHENTSIZE="38 00"             # Always 56 bytes for ELF64

# Offset 0x38-0x39 (Program Header Entry Count)
E_PHNUM="00 00"

# Offset 0x3A-0x3B (Section Header Entry Size)
E_SHENTSIZE="40 00"             # Always 64 bytes for ELF64

# Offset 0x3C-0x3D (Section Header Entry Count)
E_SHNUM="00 00"

# Offset 0x3E-0x3F (Section Header String Table Index)
E_SHSTRNDX="00 00"

# Build ELF Header
printf -v ELF_HEADER "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n" \
    "$E_IDENT" \
    "$E_TYPE" \
    "$E_MACHINE" \
    "$E_VERSION" \
    "$E_POINT" \
    "$E_PHOFF" \
    "$E_SHOFF" \
    "$E_FLAGS" \
    "$E_EHSIZE" \
    "$E_PHENTSIZE" \
    "$E_PHNUM" \
    "$E_SHENTSIZE" \
    "$E_SHNUM" \
    "$E_SHSTRNDX"

printf "%s\n" "$ELF_HEADER" > elf_header.hex
