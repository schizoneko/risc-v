# init vài thanh ghi
addi x8,  x0, 0
addi x9,  x0, 0
addi x10, x0, 0
addi x11, x0, 0
addi x12, x0, 0
addi x13, x0, 0
addi x14, x0, 0
addi x5,  x0, 0
addi x6,  x0, 0
addi x7,  x0, 0
addi x0,  x0, 0

# bật global interrupt
csrrs x8,  mstatus, x0
csrrsi x0, mstatus, 8
addi  x0,  x0, 0
csrrs x9,  mstatus, x0

# bật external interrupt (MEIE bit 11)
addi  x5,  x0, 0x800
csrrs x0,  mie, x5
addi  x0,  x0, 0
csrrs x10, mie, x0

# test ghi/đọc mscratch
addi  x6,  x0, 165
csrrw x11, mscratch, x6
addi  x0,  x0, 0
csrrs x12, mscratch, x0

# test clear/set MIE
csrrci x0, mstatus, 8
csrrsi x0, mstatus, 8

# đọc misa
csrrs x15, misa, x0

# test mcause
addi  x6,  x0, 11
csrrw x13, mcause, x6
addi  x0,  x0, 0
csrrs x14, mcause, x0

# set mepc (giả handler addr)
auipc x7, 0
addi  x7, x7, 20
csrrw x0, mepc, x7
addi  x0, x0, 0

# quay về từ handler
mret
addi  x30, x0, 123   # chỉ để check sau mret

# filler để kết thúc file
addi  x0, x0, 0
addi  x0, x0, 0
addi  x0, x0, 0
