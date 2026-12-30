	.file	"merge.c"
	.text
	.globl	merge
	.type	merge, @function
merge:
.LFB0:
	.cfi_startproc
	endbr64
	testq	%rcx, %rcx
	jle	.L11
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %r10
	movq	%rsi, %r9
	movq	%rdx, %r11
	movq	%rcx, %r8
	movl	$0, %ecx
	movl	$0, %edx
	movl	$0, %eax
.L3:
	movq	(%r10,%rax,8), %rdi
	movq	(%r9,%rdx,8), %rsi
	addq	$1, %rcx
	movq	%rcx, %rbp
	cmpq	%rsi, %rdi
	movq	%rsi, %rbx
	cmovle	%rdi, %rbx
	movq	%rbx, -8(%r11,%rcx,8)
	setle	%bl
	movzbl	%bl, %ebx
	addq	%rbx, %rax
	cmpq	%rsi, %rdi
	setg	%sil
	movzbl	%sil, %esi
	addq	%rsi, %rdx
	cmpq	%rdx, %rax
	movq	%rdx, %rsi
	cmovge	%rax, %rsi
	cmpq	%r8, %rsi
	jl	.L3
	cmpq	%rax, %r8
	jle	.L4
	movq	%rax, %rdi
	subq	%rax, %rcx
	leaq	(%r11,%rcx,8), %rsi
	.p2align 5
.L5:
	addq	$1, %rax
	movq	-8(%r10,%rax,8), %rcx
	movq	%rcx, -8(%rsi,%rax,8)
	cmpq	%rax, %r8
	jne	.L5
	leaq	(%rax,%rbp), %rcx
	subq	%rdi, %rcx
.L4:
	cmpq	%rdx, %r8
	jle	.L1
	subq	%rdx, %rcx
	leaq	(%r11,%rcx,8), %rcx
	.p2align 5
.L6:
	addq	$1, %rdx
	movq	-8(%r9,%rdx,8), %rax
	movq	%rax, -8(%rcx,%rdx,8)
	cmpq	%rdx, %r8
	jne	.L6
.L1:
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L11:
	.cfi_restore 3
	.cfi_restore 6
	ret
	.cfi_endproc
.LFE0:
	.size	merge, .-merge
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$0, %eax
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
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
