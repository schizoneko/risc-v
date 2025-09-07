# Base + sum
addi x20, x0, 64       # base = 0x40
addi x5,  x0, 0        # sum = 0

# ---------- SET REG (không đụng MEM) ----------
addi x6,  x0, 1
addi x7,  x0, 2
addi x8,  x0, 3
addi x9,  x0, 4
addi x10, x0, 5
addi x11, x0, 6
addi x12, x0, 7
addi x13, x0, 8
addi x14, x0, 9
addi x15, x0, 10

# ---------- STORE A[0..9] = 1..10 ----------
sw   x6,  0(x20)
sw   x7,  4(x20)
sw   x8,  8(x20)
sw   x9, 12(x20)
sw   x10,16(x20)
sw   x11,20(x20)
sw   x12,24(x20)
sw   x13,28(x20)
sw   x14,32(x20)
sw   x15,36(x20)


# ---------- SUM vào x5 ----------
add  x5, x5, x6
add  x5, x5, x7
add  x5, x5, x8
add  x5, x5, x9
add  x5, x5, x10
add  x5, x5, x11
add  x5, x5, x12
add  x5, x5, x13
add  x5, x5, x14
add  x5, x5, x15

# Mirror & HALT
addi x30, x5, 0
addi x11, x0, 1
sw   x11, 0(x0)
