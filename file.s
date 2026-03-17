.data 
    tip: .space 1200
    key: .space 1200
    messg: .space 1200
    m: .space 1200
    ap: .space 1200
    poz: .space 1200
    line: .space 1200
    col: .space 1200
    newmsg: .space 1200
    codat: .space 1200

    format: .asciz "%[^\n]%*c"
    formats: .asciz "%c"
    formatn: .asciz "%ld "
    formatsir: .asciz "%s"
    aux: .byte 0

    ii: .long 1
    jj: .long 1
    j: .long 1
    N: .long 0
    i: .long 0
    msgN: .long 0
    cnt: .long 0
    cntbin: .long 0
    poz1: .long 0
    poz2: .long 0

.text
.global main
main:
    pushl $tip
    pushl $format
    call scanf
    popl %ebx
    popl %ebx

    pushl $key
    pushl $format
    call scanf
    popl %ebx
    popl %ebx

    pushl $messg
    pushl $format
    call scanf
    popl %ebx
    popl %ebx

    pushl $key
    call strlen
    popl %ebx
    movl %eax, N


    movl $60, %ecx

start_for0:

    cmpl $92, %ecx
    jg end_for0
    movb $0, ap(%ecx)
    inc %ecx
    jg start_for0

end_for0:

    movl $0, %ecx

start_for1:
    cmp N, %ecx
    jge end_for1

    movzbl key(%ecx), %eax

    cmp $'J', %eax
    jne end_if1
    mov $'I', %eax
end_if1:

    cmpb $0, ap(%eax)
    jne end_if2
    
    movb $1, ap(%eax)
    movl j, %ebx
    movb %al, m(%ebx)

    lea poz, %ebx
    movl j, %edx
    movl %edx, (%ebx, %eax, 4)
    lea line, %ebx
    movl ii, %edx
    movl %edx, (%ebx, %eax, 4)
    lea col, %ebx
    movl jj, %edx
    movl %edx, (%ebx, %eax, 4)

    incl jj
    movl jj, %ebx
    cmp $5, %ebx
    jle end_if3
    movl $1, jj
    incl ii
end_if3:
    incl j


end_if2:

    incl %ecx
    jmp start_for1

end_for1:

    movl $'A', %ecx


start_for2:
    cmpl $'Z', %ecx
    jg end_for2


    cmpl $'J', %ecx
    je end_if4

    cmpb $1, ap(%ecx)
    je end_if4

    movl j, %ebx
    movb %cl, m(%ebx)

    movl j, %edx
    movl %edx, poz(, %ecx, 4)
    movl ii, %edx
    movl %edx, line(, %ecx, 4)
    movl jj, %edx
    movl %edx, col(, %ecx, 4)

    incl jj
    cmpl $5, jj
    jle end_if5
    movl $1, jj
    incl ii
end_if5:
    incl j

end_if4:

    incl %ecx
    jmp start_for2

end_for2:

    pushl $messg
    call strlen
    popl %ebx
    movl %eax, msgN


    movl $0, %ecx
    movl $0, cnt
    movl $0, cntbin
    
start_for3:

    cmpl msgN, %ecx  
    jge end_for3

    cmpb $'J', messg(%ecx)   
    jne end_if7
    movb $'I', messg(%ecx)

end_if7:

    cmpl $1, cntbin
    jne end_if8
    
    movl cnt, %edi
    sub $1, %edi

    movb newmsg(%edi), %al

    cmpb %al, messg(%ecx)
    jne end_if8

    incl %edi
    movb $'X', newmsg(%edi)
    incl cnt
    incl cntbin  

    cmp $2, cntbin
    jne end_if8
    movl $0, cntbin

end_if8:

    cmpb $' ', messg(%ecx)
    je end_if9
    movl cnt, %edi
    movzbl messg(%ecx), %ebx 
    movb %bl, newmsg(%edi)
    incl cnt
    incl cntbin
    
    cmpl $2, cntbin
    jne end_if9
    movl $0, cntbin

end_if9:

    inc %ecx
    jmp start_for3

end_for3:

    cmpl $1, cntbin
    jne end_if10
    movl cnt, %edi
    movb $'X', newmsg(%edi)
    incl cnt
    incl cntbin
    cmp $2, cntbin
    jne end_if10
    movl $0, cntbin

end_if10:


#practic aici incepe codarea
movl $0, %ebx
cmpb $'c', tip(%ebx)
jne start_decodare

movl $0, %ecx

start_for4:
    cmpl cnt, %ecx
    jge end_for4    

    movl %ecx, %edi
    addl $1, %edi

    movzbl newmsg(%ecx), %eax
    movzbl newmsg(%edi), %edx

    movl line(,%eax, 4), %ebx
    cmpl %ebx, line(,%edx, 4) 
    jne end_if13
    
    #poz para
    movl poz(,%eax, 4), %ebx
    movl %ebx, poz1
    inc poz1

    movl poz1, %ebx

start_while1:
    cmp $5, %ebx
    jl end_while1

    sub $5, %ebx
    jmp start_while1
end_while1:

    cmp $1, %ebx
    jne end_if11
    subl $5, poz1

end_if11:

    movl poz1, %eax
    movzbl m(%eax), %ebx
    movb %bl, codat(%ecx)


    #poz impara now
    movl poz(,%edx, 4), %ebx
    movl %ebx, poz1
    inc poz1
    inc %ebx
start_while2:
    cmp $5, %ebx
    jl end_while2

    sub $5, %ebx
    jmp start_while2
end_while2: 

    cmp $1, %ebx
    jne end_if12
    sub $5, poz1
end_if12:

    mov poz1, %ebx
    movzbl m(%ebx), %eax
    movb %al, codat(%edi)
    jmp end_if17 #un fel de continue


end_if13:
    movzbl newmsg(%ecx), %eax
    movzbl newmsg(%edi), %edx

    movl col(,%eax, 4), %ebx
    cmpl %ebx, col(,%edx, 4)
    jne end_if14

    movl poz(, %eax, 4), %ebx
    movl %ebx, poz1
    addl $5, poz1
    cmpl $25, poz1
    jle end_if15
    movl col(, %eax, 4), %ebx
    movl %ebx, poz1
end_if15:

    movl poz1, %ebx
    movzbl m(%ebx), %eax
    movb %al, codat(%ecx)

    movl poz(, %edx,4), %ebx
    movl %ebx, poz1
    addl $5, poz1
    cmpl $25, poz1
    jle end_if16
    movl col(, %edx, 4), %ebx
    movl %ebx, poz1
end_if16:
    movl poz1, %ebx
    movb m(%ebx), %al
    movb %al, codat(%edi)

    jmp end_if17 #un fel de continue


end_if14:

    #i -> ecx
    #i + 1 -> edi (parca)

    movzbl newmsg(%ecx), %eax
    movzbl newmsg(%edi), %ebx

    movl poz(,%eax, 4), %edx
    subl col(, %eax, 4), %edx
    addl col(, %ebx, 4), %edx

    movzbl m(%edx), %ebx
    movb %bl, codat(%ecx)

    movzbl newmsg(%edi), %ebx
    movl poz(, %ebx, 4), %edx
    subl col(, %ebx, 4), %edx
    addl col(, %eax, 4), %edx

    movzbl m(%edx), %ebx
    movb %bl, codat(%edi)

    #aici am ramas
end_if17:
    addl $2, %ecx
    jmp start_for4



end_for4:
jmp afisari

#aici e decodarea
start_decodare:

#de aici e decodarea

movl $0, %ecx

start_for24:
    cmpl cnt, %ecx
    jge end_for24    

    movl %ecx, %edi
    addl $1, %edi

    movzbl newmsg(%ecx), %eax
    movzbl newmsg(%edi), %edx

    movl line(,%eax, 4), %ebx
    cmpl %ebx, line(,%edx, 4) 
    jne end_if213
    
    #poz para
    movl poz(,%eax, 4), %ebx
    movl %ebx, poz1
    sub $1, poz1

    movl poz1, %ebx

start_while21:
    cmp $5, %ebx
    jl end_while21

    sub $5, %ebx
    jmp start_while21
end_while21:

    cmp $0, %ebx
    jne end_if211
    addl $5, poz1

end_if211:

    movl poz1, %eax
    movzbl m(%eax), %ebx
    movb %bl, codat(%ecx)


    #poz impara now
    movl poz(,%edx, 4), %ebx
    movl %ebx, poz1
    subl $1, poz1
    subl $1, %ebx
start_while22:
    cmp $5, %ebx
    jl end_while22

    sub $5, %ebx
    jmp start_while22
end_while22: 

    cmp $0, %ebx
    jne end_if212
    addl $5, poz1
end_if212:

    mov poz1, %ebx
    movzbl m(%ebx), %eax
    movb %al, codat(%edi)
    jmp end_if217 #un fel de continue


end_if213:
    movzbl newmsg(%ecx), %eax
    movzbl newmsg(%edi), %edx

    movl col(,%eax, 4), %ebx
    cmpl %ebx, col(,%edx, 4)
    jne end_if214

    movl poz(, %eax, 4), %ebx
    movl %ebx, poz1
    subl $5, poz1
    cmpl $0, poz1
    jg end_if215
    movl col(, %eax, 4), %ebx
    addl $20, %ebx
    movl %ebx, poz1
end_if215:

    movl poz1, %ebx
    movzbl m(%ebx), %eax
    movb %al, codat(%ecx)

    movl poz(, %edx,4), %ebx
    movl %ebx, poz1
    subl $5, poz1
    cmpl $0, poz1
    jg end_if216
    movl col(, %edx, 4), %ebx
    addl $20, %ebx
    movl %ebx, poz1
end_if216:
    movl poz1, %ebx
    movb m(%ebx), %al
    movb %al, codat(%edi)

    jmp end_if217 #un fel de continue


end_if214:

    #i -> ecx
    #i + 1 -> edi (parca)

    movzbl newmsg(%ecx), %eax
    movzbl newmsg(%edi), %ebx

    movl poz(,%eax, 4), %edx
    subl col(, %eax, 4), %edx
    addl col(, %ebx, 4), %edx

    movzbl m(%edx), %ebx
    movb %bl, codat(%ecx)

    movzbl newmsg(%edi), %ebx
    movl poz(, %ebx, 4), %edx
    subl col(, %ebx, 4), %edx
    addl col(, %eax, 4), %edx

    movzbl m(%edx), %ebx
    movb %bl, codat(%edi)

    #aici am ramas
end_if217:
    addl $2, %ecx
    jmp start_for24



end_for24:

#pana aici e decodarea

afisari:
#afisare mat
    movl $1, %edi
    movl $1, i

start_dfor:  
    cmpl $25, %edi  
    jg end_dfor

    pushl m(%edi)
    pushl $formats
    call printf

    popl %ebx   
    popl %ebx

    cmp $5, i
    jne end_if6

    pushl $'\n'
    pushl $formats
    call printf

    popl %ebx   
    popl %ebx

    movl $0, i

end_if6:

    incl %edi
    incl i
    jmp start_dfor

end_dfor:



    mov $0, %edi
start_final:
    cmp cnt, %edi
    jge final
    pushl codat(%edi)
    pushl $formats
    call printf
    popl %ebx
    popl %ebx  
    inc %edi
    jmp start_final
final:


    pushl $0
    call fflush
    popl %ebx


    movl $1, %eax
    xorl %ebx, %ebx
    int $0x80


