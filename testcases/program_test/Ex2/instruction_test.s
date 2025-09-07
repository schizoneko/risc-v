# Fibonacci 10 số: F0..F9 => DMEM[0x04..0x28]
addi x20, x0, 4          # base = 0x04
addi x6,  x0, 0          # f0 = 0
addi x7,  x0, 1          # f1 = 1

# F0, F1
sw   x6,  0(x20)         # [0x04] = 0
sw   x7,  4(x20)         # [0x08] = 1

# F2
add  x8,  x6, x7         # 0+1=1
sw   x8,  8(x20)
addi x6,  x7, 0          # f0=f1
addi x7,  x8, 0          # f1=next

# F3
add  x8,  x6, x7         # 1+1=2
sw   x8, 12(x20)
addi x6,  x7, 0
addi x7,  x8, 0

# F4
add  x8,  x6, x7         # 1+2=3
sw   x8, 16(x20)
addi x6,  x7, 0
addi x7,  x8, 0

# F5
add  x8,  x6, x7         # 2+3=5
sw   x8, 20(x20)
addi x6,  x7, 0
addi x7,  x8, 0

# F6
add  x8,  x6, x7         # 3+5=8
sw   x8, 24(x20)
addi x6,  x7, 0
addi x7,  x8, 0

# F7
add  x8,  x6, x7         # 5+8=13
sw   x8, 28(x20)
addi x6,  x7, 0
addi x7,  x8, 0

# F8
add  x8,  x6, x7         # 8+13=21
sw   x8, 32(x20)
addi x6,  x7, 0
addi x7,  x8, 0

# F9
add  x8,  x6, x7         # 13+21=34
sw   x8, 36(x20)         # [0x28] = 34

# Mirror & HALT
addi x30, x8, 0          # x30 = 34 để tiện so
addi x11, x0, 1
sw   x11, 0(x0)          # DMEM[0] = 1 -> HALT
