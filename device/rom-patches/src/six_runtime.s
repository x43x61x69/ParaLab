@ Tropical/Glacier six-field runtime fixes. This helper is position-independent
@ and reuses the resident/field state swap already installed by six.s.
.syntax unified
.thumb
.text
.global _start
_start:
  .ascii "SXR1"
  .word release_slot - _start, release_resident - _start, expansion_owned - _start

@ Pair with release_resident at the new-egg paths. The stock mapping reduces
@ six field IDs to three slots; carry the bank separately in the high bits.
.thumb_func
release_slot:
  push {r4,lr}
  uxth r4,r0
  ldr r1,=0x100039D5          @ stock field-to-slot mapping
  blx r1
  subs r4,#1
  cmp r4,#2
  bls 1f
  cmp r4,#5
  it ls
  addls r0,#0x40              @ Tropical/Glacier/Forest
  pop {r4,pc}
1:adds r0,#0x80              @ Land/Water/Sky
  pop {r4,pc}

@ When releasing across banks, the native writer must see the target roster
@ and use the target bank's snapshot storage. Swap back even if it fails.
.thumb_func
release_resident:
  ldr r3,=0x10018CC9          @ stock add-resident routine
  cmp r0,#0x40
  blo 2f                      @ e.g. imported Neon represented by the live slot
  lsrs r1,r0,#7
  and r0,r0,#3
  ldr r2,=0x18001AE8          @ live bank
  ldrb r2,[r2]
  cmp r1,r2
  beq 2f
  push {r4-r6,lr}
  ldr r4,=0x18001AE8
  mov r5,r2
  ldr r6,=0x100FEEFF          @ six.s dna_swap
  ldr r2,=0x100FEC9B          @ six.s dna_init
  blx r2
  strb r1,[r4]
  blx r6
  blx r3
  strb r5,[r4]
  blx r6
  pop {r4-r6,pc}
2:bx r3

@ The three Expansion items are already available when playing the imported
@ bank. In the native bank, use the stock purchase flags and rules.
.thumb_func
expansion_owned:
  ldr r1,=0x18001AE8
  ldrb r1,[r1]
  cbz r1,1f
  movs r0,#1
  bx lr
1:ldr r1,=0x10018359
  bx r1
.ltorg
