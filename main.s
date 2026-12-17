	.file	"main.c"
	.text
	.globl	char_class
	.type	char_class, @function
char_class:
	leal	-65(%rdi), %eax
	cmpb	$25, %al
	jbe	.L3
	leal	-97(%rdi), %eax
	cmpb	$25, %al
	jbe	.L4
	subl	$48, %edi
	cmpb	$9, %dil
	ja	.L5
	movl	$4, %eax
	ret
.L3:
	movl	$1, %eax
	ret
.L4:
	movl	$2, %eax
	ret
.L5:
	movl	$8, %eax
	ret
	.size	char_class, .-char_class
	.globl	get_type_mask
	.type	get_type_mask, @function
get_type_mask:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	movq	%rdi, %r13
	movl	%esi, %r12d
	movl	$0, %ebx
	movl	$0, %ebp
	jmp	.L7
.L8:
	movslq	%ebx, %rax
	movsbl	0(%r13,%rax), %edi
	call	char_class
	orl	%eax, %ebp
	addl	$1, %ebx
.L7:
	cmpl	%r12d, %ebx
	jl	.L8
	movl	%ebp, %eax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	get_type_mask, .-get_type_mask
	.globl	calculate_score
	.type	calculate_score, @function
calculate_score:
	cmpl	$7, %edi
	jle	.L16
	cmpl	$11, %edi
	jg	.L17
	movl	$1, %eax
	jmp	.L11
.L16:
	movl	$0, %eax
.L11:
	testb	$1, %sil
	je	.L12
	addl	$1, %eax
.L12:
	testb	$2, %sil
	je	.L13
	addl	$1, %eax
.L13:
	testb	$4, %sil
	je	.L14
	addl	$1, %eax
.L14:
	testb	$8, %sil
	je	.L10
	addl	$1, %eax
.L10:
	ret
.L17:
	movl	$2, %eax
	jmp	.L11
	.size	calculate_score, .-calculate_score
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Weak"
.LC1:
	.string	"Moderate"
.LC2:
	.string	"Strong"
	.text
	.globl	get_rating
	.type	get_rating, @function
get_rating:
	cmpl	$7, %edi
	setle	%al
	cmpl	$3, %esi
	setle	%dl
	orb	%dl, %al
	jne	.L20
	cmpl	$5, %esi
	jg	.L21
	leaq	.LC1(%rip), %rax
	ret
.L20:
	leaq	.LC0(%rip), %rax
	ret
.L21:
	leaq	.LC2(%rip), %rax
	ret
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
	.globl	print_tips
	.type	print_tips, @function
print_tips:
	pushq	%rbx
	movl	%esi, %ebx
	cmpl	$7, %edi
	jle	.L30
	cmpl	$11, %edi
	jle	.L31
.L24:
	testb	$1, %bl
	je	.L32
.L25:
	testb	$2, %bl
	je	.L33
.L26:
	testb	$4, %bl
	je	.L34
.L27:
	testb	$8, %bl
	je	.L35
.L22:
	popq	%rbx
	ret
.L30:
	movl	$8, %esi
	leaq	.LC3(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	jmp	.L24
.L31:
	movl	$12, %esi
	leaq	.LC4(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	jmp	.L24
.L32:
	leaq	.LC5(%rip), %rdi
	call	puts@PLT
	jmp	.L25
.L33:
	leaq	.LC6(%rip), %rdi
	call	puts@PLT
	jmp	.L26
.L34:
	leaq	.LC7(%rip), %rdi
	call	puts@PLT
	jmp	.L27
.L35:
	leaq	.LC8(%rip), %rdi
	call	puts@PLT
	jmp	.L22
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
	.string	"Length    : %d\n"
.LC14:
	.string	"Uppercase : %s\n"
.LC15:
	.string	"Lowercase : %s\n"
.LC16:
	.string	"Digit     : %s\n"
.LC17:
	.string	"Special   : %s\n"
.LC18:
	.string	"Score     : %d / 6\n"
.LC19:
	.string	"Rating    : %s\n"
	.section	.rodata.str1.8
	.align 8
.LC20:
	.string	"\nTest another password? (y/n): "
	.section	.rodata.str1.1
.LC21:
	.string	"Goodbye!"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	subq	$264, %rsp
	leaq	.LC11(%rip), %rdi
	call	puts@PLT
	jmp	.L43
.L38:
	leaq	128(%rsp), %rdi
	movl	%ebp, %esi
	call	get_type_mask
	movl	%eax, %ebx
	movl	%eax, %esi
	movl	%ebp, %edi
	call	calculate_score
	movl	%eax, %r12d
	movl	%eax, %esi
	movl	%ebp, %edi
	call	get_rating
	movq	%rax, %r13
	movl	%ebp, %esi
	leaq	.LC13(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	testb	$1, %bl
	je	.L44
	leaq	.LC9(%rip), %rsi
.L39:
	leaq	.LC14(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	testb	$2, %bl
	je	.L45
	leaq	.LC9(%rip), %rsi
.L40:
	leaq	.LC15(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	testb	$4, %bl
	je	.L46
	leaq	.LC9(%rip), %rsi
.L41:
	leaq	.LC16(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	testb	$8, %bl
	je	.L47
	leaq	.LC9(%rip), %rsi
.L42:
	leaq	.LC17(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	%r12d, %esi
	leaq	.LC18(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	%r13, %rsi
	leaq	.LC19(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	%ebx, %esi
	movl	%ebp, %edi
	call	print_tips
	leaq	.LC20(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	%rsp, %rdi
	movq	stdin(%rip), %rdx
	movl	$128, %esi
	call	fgets@PLT
	testq	%rax, %rax
	je	.L37
	movzbl	(%rsp), %eax
	cmpb	$121, %al
	je	.L43
	cmpb	$89, %al
	jne	.L37
.L43:
	leaq	.LC12(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	128(%rsp), %rdi
	movq	stdin(%rip), %rdx
	movl	$128, %esi
	call	fgets@PLT
	testq	%rax, %rax
	je	.L37
	leaq	128(%rsp), %rdi
	call	strlen@PLT
	movl	%eax, %ebp
	testl	%eax, %eax
	jle	.L38
	subl	$1, %eax
	movslq	%eax, %rdx
	cmpb	$10, 128(%rsp,%rdx)
	jne	.L38
	movb	$0, 128(%rsp,%rdx)
	movl	%eax, %ebp
	jmp	.L38
.L44:
	leaq	.LC10(%rip), %rsi
	jmp	.L39
.L45:
	leaq	.LC10(%rip), %rsi
	jmp	.L40
.L46:
	leaq	.LC10(%rip), %rsi
	jmp	.L41
.L47:
	leaq	.LC10(%rip), %rsi
	jmp	.L42
.L37:
	leaq	.LC21(%rip), %rdi
	call	puts@PLT
	movl	$0, %eax
	addq	$264, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
