# ===== Selection/Network sort 5 phần tử (ascending) — branchless, tuyến tính =====
# A[0..4] = x6..x10. Kết quả lưu DMEM[0x04..0x14]. Không dùng nhãn/nhảy.

addi x20, x0, 4          # base = 0x04 (tránh HALT@0)

# Dữ liệu mẫu (đổi tùy ý)
addi x6,  x0, 7
addi x7,  x0, 3
addi x8,  x0, 9
addi x9,  x0, 1
addi x10, x0, 5

# ---- Macro CS(a,b): hoán đổi a,b nếu a > b, không cần branch ----
# slt t0,b,a ; m=-t0 ; t=(a^b)&m ; a^=t ; b^=t
# Dùng t0=x28, t1=x29, t2=x27

# (a,b) = (x6,x7)
slt  x28, x7, x6
sub  x29, x0, x28
xor  x27, x6, x7
and  x27, x27, x29
xor  x6,  x6, x27
xor  x7,  x7, x27

# (d,e) = (x9,x10)
slt  x28, x10, x9
sub  x29, x0,  x28
xor  x27, x9,  x10
and  x27, x27, x29
xor  x9,  x9,  x27
xor  x10, x10, x27

# (c,e) = (x8,x10)
slt  x28, x10, x8
sub  x29, x0,  x28
xor  x27, x8,  x10
and  x27, x27, x29
xor  x8,  x8,  x27
xor  x10, x10, x27

# (c,d) = (x8,x9)
slt  x28, x9,  x8
sub  x29, x0,  x28
xor  x27, x8,  x9
and  x27, x27, x29
xor  x8,  x8,  x27
xor  x9,  x9,  x27

# (b,e) = (x7,x10)
slt  x28, x10, x7
sub  x29, x0,  x28
xor  x27, x7,  x10
and  x27, x27, x29
xor  x7,  x7,  x27
xor  x10, x10, x27

# (a,d) = (x6,x9)
slt  x28, x9,  x6
sub  x29, x0,  x28
xor  x27, x6,  x9
and  x27, x27, x29
xor  x6,  x6,  x27
xor  x9,  x9,  x27

# (a,c) = (x6,x8)
slt  x28, x8,  x6
sub  x29, x0,  x28
xor  x27, x6,  x8
and  x27, x27, x29
xor  x6,  x6,  x27
xor  x8,  x8,  x27

# (b,d) = (x7,x9)
slt  x28, x9,  x7
sub  x29, x0,  x28
xor  x27, x7,  x9
and  x27, x27, x29
xor  x7,  x7,  x27
xor  x9,  x9,  x27

# (b,c) = (x7,x8)
slt  x28, x8,  x7
sub  x29, x0,  x28
xor  x27, x7,  x8
and  x27, x27, x29
xor  x7,  x7,  x27
xor  x8,  x8,  x27

# ---- Store kết quả đã sort về DMEM[0x04..0x14] ----
sw   x6,  0(x20)     # nhỏ nhất
sw   x7,  4(x20)
sw   x8,  8(x20)
sw   x9, 12(x20)
sw   x10,16(x20)     # lớn nhất

# Mirror & HALT
addi x30, x10, 0     # x30 = max sau sort
addi x11, x0, 1
sw   x11, 0(x0)      # HALT @ DMEM[0]
