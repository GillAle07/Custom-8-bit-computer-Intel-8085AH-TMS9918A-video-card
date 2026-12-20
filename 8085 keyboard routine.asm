;init
LXI H, 22h; random setup stuff for testing
SHLD 4000h
LXI H, 35h
SHLD 4001h
LXI H, 55h
SHLD 4002h
LXI H, 4000h
SHLD 0000h
JMP loop

getChar:
LHLD 00h; current place in keyboard buffer
XCHG; exchange d&e pair with h&l pair
MVI B, 00h

;ffffh (add into the ROM to select peripheral memory)

LDAX D; load the content of the keyboard buffer specified by the d&e register pair
CMP B; checks if there something in the buffer
JC movChar ;if there is a character in the keyboard buffer
JMP loop

movChar:
STA 0001h; where the current key press is stored (for now until the VDP code is ready)
MVI A, 0000h; clears accumulator
STAX D; clears the specific place in the keyboard buffer
XCHG
INX H; increments for next keyboard buffer location
SHLD 0000h; stores it back in the memory location
MVI B, 00h

;ffffh (add into the ROM to select peripheral memory)

XCHG
LDAX D; load the content of the keyboard buffer specified by the d&e register pair
CMP B; checks if there something in the buffer
JZ reset; resets the current keyboard buffer location
JMP loop; goes back to main loop

reset: ; resets the memory location that stores the current memory location of the keyboard buffer
LXI H, 4000h
SHLD 0000h
JMP loop

loop:
LXI H, 0000h
LXI D, 0000h
LXI B, 0000h
MVI A, 0000h
JMP getChar
