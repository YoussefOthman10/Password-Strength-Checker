	.file	"main.c"
	.text
	.p2align 4
	.globl	char_class
	.type	char_class, @function
char_class:
.LFB37:
	.cfi_startproc
	endbr64
	leal	-65(%rdi), %edx
	movl	$1, %eax
	cmpb	$25, %dl
	jbe	.L1
	leal	-97(%rdi), %edx
	movl	$2, %eax
	cmpb	$25, %dl
	jbe	.L1
	subl	$48, %edi
	cmpb	$10, %dil
	sbbl	%eax, %eax
	andl	$-4, %eax
	addl	$8, %eax
.L1:
	ret
	.cfi_endproc
.LFE37:
	.size	char_class, .-char_class
	.p2align 4
	.globl	get_type_mask
	.type	get_type_mask, @function
get_type_mask:
.LFB38:
	.cfi_startproc
	endbr64
	testl	%esi, %esi
	jle	.L11
	movslq	%esi, %rsi
	xorl	%ecx, %ecx
	leaq	(%rdi,%rsi), %r8
	.p2align 4,,10
	.p2align 3
.L10:
	movzbl	(%rdi), %edx
	movl	$1, %eax
	leal	-65(%rdx), %esi
	cmpb	$25, %sil
	jbe	.L9
	leal	-97(%rdx), %esi
	movl	$2, %eax
	cmpb	$25, %sil
	jbe	.L9
	subl	$48, %edx
	cmpb	$10, %dl
	sbbl	%eax, %eax
	andl	$-4, %eax
	addl	$8, %eax
.L9:
	addq	$1, %rdi
	orl	%eax, %ecx
	cmpq	%rdi, %r8
	jne	.L10
	movl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	xorl	%ecx, %ecx
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE38:
	.size	get_type_mask, .-get_type_mask
	.p2align 4
	.globl	calculate_score
	.type	calculate_score, @function
calculate_score:
.LFB39:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	cmpl	$7, %edi
	jle	.L17
	xorl	%eax, %eax
	cmpl	$11, %edi
	setg	%al
	addl	$1, %eax
.L17:
	movl	%esi, %edx
	andl	$1, %edx
	cmpl	$1, %edx
	movl	%esi, %edx
	sbbl	$-1, %eax
	andl	$2, %edx
	cmpl	$1, %edx
	movl	%esi, %edx
	sbbl	$-1, %eax
	andl	$4, %edx
	cmpl	$1, %edx
	sbbl	$-1, %eax
	andl	$8, %esi
	cmpl	$1, %esi
	sbbl	$-1, %eax
	ret
	.cfi_endproc
.LFE39:
	.size	calculate_score, .-calculate_score
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Weak"
.LC1:
	.string	"Moderate"
.LC2:
	.string	"Strong"
	.text
	.p2align 4
	.globl	get_rating
	.type	get_rating, @function
get_rating:
.LFB40:
	.cfi_startproc
	endbr64
	cmpl	$7, %edi
	jle	.L34
	cmpl	$3, %esi
	jle	.L34
	cmpl	$5, %esi
	leaq	.LC1(%rip), %rdx
	leaq	.LC2(%rip), %rax
	cmovle	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L34:
	leaq	.LC0(%rip), %rax
	ret
	.cfi_endproc
.LFE40:
	.size	get_rating, .-get_rating
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC3:
	.string	"  Tip: use at least %d characters.\n"
	.align 8
.LC4:
	.string	"  Tip: %d or more characters is even better.\n"
	.align 8
.LC5:
	.string	"  Tip: add an uppercase letter."
	.align 8
.LC6:
	.string	"  Tip: add a lowercase letter."
	.section	.rodata.str1.1
.LC7:
	.string	"  Tip: add a digit."
	.section	.rodata.str1.8
	.align 8
.LC8:
	.string	"  Tip: add a special character (like ! @ # $)."
	.text
	.p2align 4
	.globl	print_tips
	.type	print_tips, @function
print_tips:
.LFB41:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	%esi, %ebx
	cmpl	$7, %edi
	jle	.L44
	cmpl	$11, %edi
	jle	.L45
.L38:
	testb	$1, %bl
	je	.L46
.L39:
	testb	$2, %bl
	je	.L47
.L40:
	testb	$4, %bl
	je	.L48
.L41:
	andl	$8, %ebx
	je	.L49
.L36:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L45:
	.cfi_restore_state
	xorl	%eax, %eax
	movl	$12, %edx
	movl	$2, %edi
	leaq	.LC4(%rip), %rsi
	call	__printf_chk@PLT
	testb	$1, %bl
	jne	.L39
.L46:
	leaq	.LC5(%rip), %rdi
	call	puts@PLT
	testb	$2, %bl
	jne	.L40
.L47:
	leaq	.LC6(%rip), %rdi
	call	puts@PLT
	testb	$4, %bl
	jne	.L41
.L48:
	leaq	.LC7(%rip), %rdi
	call	puts@PLT
	andl	$8, %ebx
	jne	.L36
.L49:
	leaq	.LC8(%rip), %rdi
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	puts@PLT
	.p2align 4,,10
	.p2align 3
.L44:
	.cfi_restore_state
	movl	$8, %edx
	leaq	.LC3(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L38
	.cfi_endproc
.LFE41:
	.size	print_tips, .-print_tips
	.section	.rodata.str1.1
.LC9:
	.string	"Yes"
.LC10:
	.string	"No"
	.section	.rodata.str1.8
	.align 8
.LC11:
	.string	"=== Password Strength Checker ==="
	.section	.rodata.str1.1
.LC12:
	.string	"\nEnter a password: "
.LC13:
	.string	"Goodbye!"
.LC14:
	.string	"Length    : %d\n"
.LC15:
	.string	"Uppercase : %s\n"
.LC16:
	.string	"Lowercase : %s\n"
.LC17:
	.string	"Digit     : %s\n"
.LC18:
	.string	"Special   : %s\n"
.LC19:
	.string	"Score     : %d / 6\n"
.LC20:
	.string	"Rating    : %s\n"
	.section	.rodata.str1.8
	.align 8
.LC21:
	.string	"\nTest another password? (y/n): "
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB42:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC11(%rip), %rdi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC10(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC9(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$312, %rsp
	.cfi_def_cfa_offset 368
	movq	%fs:40, %rax
	movq	%rax, 296(%rsp)
	xorl	%eax, %eax
	leaq	32(%rsp), %r15
	call	puts@PLT
	.p2align 4,,10
	.p2align 3
.L62:
	leaq	.LC12(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	stdin(%rip), %rdx
	movl	$128, %esi
	movq	%r15, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	je	.L61
	movq	%r15, %rdi
	call	strlen@PLT
	testq	%rax, %rax
	je	.L52
	movl	%eax, %ebp
	subl	$1, %eax
	movslq	%eax, %rdx
	cmpb	$10, 32(%rsp,%rdx)
	je	.L87
.L53:
	movslq	%ebp, %rdi
	movq	%r15, %rcx
	xorl	%r12d, %r12d
	addq	%r15, %rdi
	.p2align 4,,10
	.p2align 3
.L55:
	movzbl	(%rcx), %edx
	movl	$1, %eax
	leal	-65(%rdx), %esi
	cmpb	$25, %sil
	jbe	.L54
	leal	-97(%rdx), %esi
	movl	$2, %eax
	cmpb	$25, %sil
	jbe	.L54
	subl	$48, %edx
	cmpb	$10, %dl
	sbbl	%eax, %eax
	andl	$-4, %eax
	addl	$8, %eax
.L54:
	addq	$1, %rcx
	orl	%eax, %r12d
	cmpq	%rcx, %rdi
	jne	.L55
	movl	%r12d, %esi
	movl	%ebp, %edi
	call	calculate_score
	movl	%eax, %ebx
	movl	%r12d, %eax
	andl	$1, %eax
	movl	%eax, 28(%rsp)
	movl	%r12d, %eax
	andl	$2, %eax
	movl	%eax, 16(%rsp)
	movl	%r12d, %eax
	andl	$4, %eax
	movl	%eax, 24(%rsp)
	movl	%r12d, %eax
	andl	$8, %eax
	movl	%eax, 20(%rsp)
	cmpl	$7, %ebp
	jle	.L67
	cmpl	$3, %ebx
	jle	.L67
	cmpl	$5, %ebx
	leaq	.LC2(%rip), %rdx
	leaq	.LC1(%rip), %rax
	cmovg	%rdx, %rax
	movq	%rax, 8(%rsp)
.L56:
	movl	%ebp, %edx
	leaq	.LC14(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	28(%rsp), %esi
	movq	%r13, %rdx
	testl	%esi, %esi
	cmove	%r14, %rdx
.L57:
	leaq	.LC15(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	16(%rsp), %eax
	movq	%r13, %rdx
	leaq	.LC16(%rip), %rsi
	movl	$2, %edi
	testl	%eax, %eax
	cmove	%r14, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	24(%rsp), %edx
	movl	$2, %edi
	leaq	.LC17(%rip), %rsi
	testl	%edx, %edx
	movq	%r13, %rdx
	cmove	%r14, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	20(%rsp), %ecx
	movq	%r13, %rdx
	leaq	.LC18(%rip), %rsi
	movl	$2, %edi
	testl	%ecx, %ecx
	cmove	%r14, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	%ebx, %edx
	leaq	.LC19(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	8(%rsp), %rdx
	leaq	.LC20(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	%r12d, %esi
	movl	%ebp, %edi
	call	print_tips
	leaq	.LC21(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	stdin(%rip), %rdx
	movl	$128, %esi
	leaq	160(%rsp), %rdi
	call	fgets@PLT
	testq	%rax, %rax
	je	.L61
	movzbl	160(%rsp), %eax
	andl	$-33, %eax
	cmpb	$89, %al
	je	.L62
.L61:
	leaq	.LC13(%rip), %rdi
	call	puts@PLT
	movq	296(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L88
	addq	$312, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L52:
	.cfi_restore_state
	xorl	%esi, %esi
	xorl	%edi, %edi
	xorl	%ebp, %ebp
	xorl	%r12d, %r12d
	call	calculate_score
	xorl	%edx, %edx
	movl	$2, %edi
	leaq	.LC14(%rip), %rsi
	movl	%eax, %ebx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	.LC0(%rip), %rax
	movq	%r14, %rdx
	movl	$0, 20(%rsp)
	movl	$0, 24(%rsp)
	movl	$0, 16(%rsp)
	movq	%rax, 8(%rsp)
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L87:
	movb	$0, 32(%rsp,%rdx)
	testl	%eax, %eax
	je	.L52
	movl	%eax, %ebp
	jmp	.L53
.L67:
	leaq	.LC0(%rip), %rax
	movq	%rax, 8(%rsp)
	jmp	.L56
.L88:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE42:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
