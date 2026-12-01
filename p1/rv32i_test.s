    lui x1, 0xFEDCC         # pc = 0x1000, x1 = 0xFEDCC000
    addi x1, x1, 0xA98      # pc = 0x1004, x1 = 0xFEDCBA98
    srli x2, x1, 4          # pc = 0x1008, x2 = 0x0FEDCBA9
    srai x3, x1, 4          # pc = 0x100C, x3 = 0xFFEDCBA9
    xori x4, x3, -1         # pc = 0x1010, x4 = 0x00123456
    addi x5, x0, 2          # pc = 0x1014, x5 = 0x00000002
    add x6, x5, x4          # pc = 0x1018, x6 = 0x00123458
    sub x7, x6, x4          # pc = 0x101C, x7 = 0x00000002
    sll x8, x4, x5          # pc = 0x1020, x8 = 0x0048D158
    ori x9, x8, 7           # pc = 0x1024, x9 = 0x0048D15F
    auipc x10, 0x12345      # pc = 0x1028, x10 = 0x12346028
    slt x11, x3, x4         # pc = 0x102C, x11 = 0x00000001
    sltu x12, x3, x4        # pc = 0x1030, x12 = 0x00000000
    jal x13, 0x28           # pc = 0x1034, x13 = 0x00001038
    addi x15, x0, 10        # pc = 0x0138, x15 = 0x0000000A
    beq x15, x0, 12         # pc = 0x103C
    addi x15, x15, -1       # pc = 0x1040
    jal x16, -8             # pc = 0x1044, x16 = 0x00001048
    bltu x3, x4, 8          # pc = 0x1048
    blt x3, x4, 20          # pc = 0x104C
                            # pc = 0x1050
                            # pc = 0x1054
                            # pc = 0x1058
    jalr x14, 0(x13)        # pc = 0x105C, x14 = 0x00001060
    addi x17, x0, 0xC0      # pc = 0x1060, x17 = 0x000000C0
    sb x17, -4(x0)          # pc = 0x1064
    sb x17, -3(x0)          # pc = 0x1068
    sb x17, -2(x0)          # pc = 0x106C
    sb x17, -1(x0)          # pc = 0x1070
    lw x18, -4(x0)          # pc = 0x1070, x18 = 0xC0C0C0C0
    lw x19, -12(x0)         # pc = 0x1074, x19 = micros
    lh x20, -4(x0)          # pc = 0x1078, x20 = 0xFFFFC0C0
    lhu x21, -4(x0)         # pc = 0x107C, x21 = 0x0000C0C0
    lb x22, -4(x0)          # pc = 0x1080, x22 = 0xFFFFFFC0
    lbu x23, -4(x0)         # pc = 0x1084, x23 = 0x000000C0

    xor x4 x3 x3            # pc = 0x1088, x4  = 0x00000000
    addi x24, x0, -20       # pc = 0x108C  x24 = 0xFFFFFFEC
    addi x25, x0, 3         # pc = 0x1090  x25 = 0x00000003
    slti  x5, x24, 0        # pc = 0x1094  x5 = 1 (signed -20 < 0)
    sltiu x6, x24, 3        # pc = 0x1098  x6 = 0 (unsigned FFFFFFEC > 3)
    andi  x7, x24, 0x00F    # pc = 0x109C  x7 = 0x0000000C
    slli  x8, x25, 2        # pc = 0x10A0  x8 = 0x0000000C
    srl   x9, x8, x25       # pc = 0x10A4  x9 = 0x00000001
    sra   x10, x24, x25     # pc = 0x10A8  x10 = 0xFFFFFFFD
    and   x11, x8, x9       # pc = 0x10AC  x11 = 0x00000000

    addi  x26, x0, 0x100    # pc = 0x10B0  x26 = 0x00000100
    lui   x27, 0x12345      # pc = 0x10B4  x27 = 0x12345000
    addi  x27, x27, 0x678   # pc = 0x10B8  x27 = 0x12345678

    sw x27, 0(x26)          # pc = 0x10BC  Memory[0x100] = 0x12345678
    sh x25, 4(x26)          # pc = 0x10C0  Memory[0x104] = 0x00000003

    bne  x24, x25, 8        # pc = 0x10C4  TAKEN: x24 != x25
    addi x12, x0, 99        # pc = 0x10C8 
    addi x12, x0, 12        # pc = 0x10CC  x12 = 12
    bge  x25, x24, 8        # pc = 0x10D0  
    addi x13, x0, 99        # pc = 0x10D4  
    addi x13, x0, 13        # pc = 0x10D8  x13 = 13
    bgeu x24, x25, 8        # pc = 0x10DC  
    addi x14, x0, 99        # pc = 0x10E0  
    addi x14, x0, 14        # pc = 0x10E4  x14 = 14
    bgeu x25, x24, 8        # pc = 0x10E8  
    addi x15, x0, 15        # pc = 0x10EC  x15 = 15

    fence iorw, iorw        

    lw  x16, 0(x26)         # pc = 0x10F4  x16 = 0x12345678
    lhu x17, 4(x26)         # pc = 0x10F8  x17 = 0x00000003