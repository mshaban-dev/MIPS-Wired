# MIPS subset, no delay slots. Machine words in ROM.hex.
addi $8,$0,10
addi $9,$0,3
add  $10,$8,$9
sub  $11,$10,$9
sw   $11,0($0)
lw   $12,0($0)
add  $13,$12,$8
and  $14,$8,$9
or   $15,$8,$9
slt  $16,$9,$8
beq  $13,$0,check
addi $17,$0,20
check:
beq  $13,$17,target
addi $18,$0,99
sw   $9,0($0)
target:
lw   $19,0($0)
addi $20,$0,-1
slt  $21,$20,$16
done:
beq  $0,$0,done
addi $0,$0,0
addi $0,$0,0
