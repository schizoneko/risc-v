# ===== Merge Sort 5 phần tử (ascending) — unrolled, không tag/nhãn =====
# A[0..4] giữ trong x6..x10 (điền dữ liệu mẫu bên dưới). Kết quả ghi DMEM[0x04..0x14].
addi x20, x0, 4          # base = 0x04 (tránh HALT@0)

# --- Dữ liệu mẫu (đổi tùy ý) ---
addi x6,  x0, 7
addi x7,  x0, 3
addi x8,  x0, 9
addi x9,  x0, 1
addi x10, x0, 5

# --- Macro CS(a,b) branchless: hoán đổi nếu a>b ---
# t0=x28, t1=x29, t2=x27
# slt t0,b,a ; m = -t0 ; t=(a^b)&m ; a^=t ; b^=t

# B1) Sort từng cặp (run size = 1 -> 2)
# CS(x6,x7)
slt  x28, x7, x6
sub  x29, x0,  x28
xor  x27, x6,  x7
and  x27, x27, x29
xor  x6,  x6,  x27
xor  x7,  x7,  x27

# CS(x8,x9)
slt  x28, x9,  x8
sub  x29, x0,  x28
xor  x27, x8,  x9
and  x27, x27, x29
xor  x8,  x8,  x27
xor  x9,  x9,  x27

# B2) Merge hai cặp đã sort -> 4 phần tử (odd-even merge)
# CS(x6,x8)
slt  x28, x8,  x6
sub  x29, x0,  x28
xor  x27, x6,  x8
and  x27, x27, x29
xor  x6,  x6,  x27
xor  x8,  x8,  x27

# CS(x7,x9)
slt  x28, x9,  x7
sub  x29, x0,  x28
xor  x27, x7,  x9
and  x27, x27, x29
xor  x7,  x7,  x27
xor  x9,  x9,  x27

# CS(x7,x8)
slt  x28, x8,  x7
sub  x29, x0,  x28
xor  x27, x7,  x8
and  x27, x27, x29
xor  x7,  x7,  x27
xor  x8,  x8,  x27

# B3) Chèn phần tử thứ 5 (x10) vào dãy 4 phần tử đã sort
# CS(x9,x10)
slt  x28, x10, x9
sub  x29, x0,  x28
xor  x27, x9,  x10
and  x27, x27, x29
xor  x9,  x9,  x27
xor  x10, x10, x27

# CS(x8,x9)
slt  x28, x9,  x8
sub  x29, x0,  x28
xor  x27, x8,  x9
and  x27, x27, x29
xor  x8,  x8,  x27
xor  x9,  x9,  x27

# CS(x7,x8)
slt  x28, x8,  x7
sub  x29, x0,  x28
xor  x27, x7,  x8
and  x27, x27, x29
xor  x7,  x7,  x27
xor  x8,  x8,  x27

# CS(x6,x7)
slt  x28, x7,  x6
sub  x29, x0,  x28
xor  x27, x6,  x7
and  x27, x27, x29
xor  x6,  x6,  x27
xor  x7,  x7,  x27

# --- Store kết quả đã sort về DMEM[0x04..0x14] ---
sw   x6,  0(x20)     # nhỏ nhất
sw   x7,  4(x20)
sw   x8,  8(x20)
sw   x9, 12(x20)
sw   x10,16(x20)     # lớn nhất

# Mirror & HALT
addi x30, x10, 0     # x30 = max sau sort
addi x11, x0, 1
sw   x11, 0(x0)      # HALT @ DMEM[0]
