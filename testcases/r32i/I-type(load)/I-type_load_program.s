    .text
    .globl _start
_start:

    # --- Khai báo các register để test ---
    addi 
    # --- STORE TESTS ---
    # Store byte (SB)
    li t1, 0xAA
    sb t1, 0(t0)      # ghi 0xAA vào byte 0
    # Store half (SH)
    li t2, 0xBEEF
    sh t2, 2(t0)      # ghi 0xBEEF vào half-word high
    # Store word (SW)
    li t3, 0xDEADBEEF
    sw t3, 4(t0)      # ghi toàn bộ word vào mem+4

    # --- LOAD TESTS ---
    # Load byte signed (LB)
    lb s0, 0(t0)      # đọc byte 0, sign extend
    # Load byte unsigned (LBU)
    lbu s1, 1(t0)     # đọc byte 1, zero extend
    # Load half signed (LH)
    lh s2, 2(t0)      # đọc half-word 2-3, sign extend
    # Load half unsigned (LHU)
    lhu s3, 2(t0)     # đọc half-word 2-3, zero extend
    # Load word (LW)
    lw s4, 4(t0)      # đọc toàn bộ word từ mem+4

    # --- STORE/LOAD mix tests ---
    # SB vào mem+5, LBU đọc lại
    li t4, 0x7F
    sb t4, 5(t0)
    lbu s5, 5(t0)

    # SH vào mem+6, LHU đọc lại
    li t5, 0xC0DE
    sh t5, 6(t0)
    lhu s6, 6(t0)

    # SW vào mem+8, LW đọc lại
    li t6, 0xFEEDFACE
    sw t6, 8(t0)
    lw s7, 8(t0)
    
done:
    beq   x0, x0, done       # loop
