# Local Variables:
# compile-command: "gcc -c large_arithmetic_expr.s -o large_arithmetic_expr.o && ld -o a.out large_arithmetic_expr.o"
# End:
.intel_syntax noprefix
.global _start

.data
	
.section .rodata

.text
#BEGIN#########################################################################
_start:
	mov edi, 42 # First argument
	call main # Basically: main(42)
	mov rdi, rax # This doesn't seem to put the value of rax into rdi
	mov rax, 60 # Syscall number for exit()
	syscall
#END###########################################################################

#BEGIN#########################################################################
main:
	mov r8, 5
	push r8
	mov r8, 4
	mov r9, 3
	imul r9, r8
	pop r8
	add r9, r8
	mov r8, r9
	mov r9, 2
	add r9, r8
	mov r8, r9
	mov r9, 1
	add r9, r8
	mov rax, r9
	ret
#END###########################################################################

