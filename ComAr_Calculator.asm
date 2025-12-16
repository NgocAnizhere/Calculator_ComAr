.data 
arM: .double 0.0
resultstr: .space 100
printsrt: .space 100
string: .space 100
ar1: .space 100
ar2: .space 100
ar3: .double
no1: .double 10.0
no2: .double 0.0
no3: .double 100000000000000000
writefile: .asciiz "calc_log.txt"
prompt0:
prompt: .asciiz "Please insert your expression:"
prompt1: .asciiz "Result: "
prompt2:.ascii "You inserted an invalid character in your expression"
newline: .ascii "\n"

.text
l.d $f2, no1  #f2=10.0
l.d $f30,no3 
batdau:
 li $v0,4
la $a0,newline
syscall

 li $v0,4
 la $a0,prompt
 syscall
 
 la $a0, string
 addi $a1, $0,100
 li $v0,8
 syscall
 
 li $t1,0
 li $t2,0
 li $t3,0 
 li $t4,0
 li $t5,0
 li $t6,0
 li $t7,0
 li $t8,0
 
# Open file for writing
li $v0, 13
la $a0, writefile
li $a1, 1
li $a2, 0
syscall
move $s1, $v0  # Store file handle

# Write the input string to the file
li $v0, 15     
move $a0, $s1   
la $a1,string
li $a2,100
syscall

# Close the file
li $v0, 16     
move $a0, $s1   
syscall
 
 #in ra xem thu
 li $v0,4
 la $a0,string
 syscall
 
 li $t1,0
 li $t2,0
 li $t3,0
 checkinvalid:
 lb $t0,string($t1)
 beq $t0,10,next
 beq $t0,'M',invalidM
 beq $t0,'.',invalidpoint
 beq $t0,'(',invalidParentheses
 addi $t1,$t1,1
 j checkinvalid
 
 checkinvalidA:  # helper invalid point
 addi $t1,$t1,1
 j checkinvalid
 
 invalidM:
 addi $t2,$t1,1
 lb $t0,string($t2)
 beq $t0,'.',invalid
 sub $t2,$t2,$t2
 sub $t2,$t1,1
 lb $t0,string($t2)
 beq $t0,'.',invalid
 addi $t1,$t1,1
 j checkinvalid
 
 invalidpoint:
 addi $t2,$t1,1
 lb $t0,string($t2)
 beq $t0,'0',checkinvalidA
 beq $t0,'1',checkinvalidA
 beq $t0,'2',checkinvalidA
 beq $t0,'3',checkinvalidA
 beq $t0,'4',checkinvalidA
 beq $t0,'5',checkinvalidA
 beq $t0,'6',checkinvalidA
 beq $t0,'7',checkinvalidA
 beq $t0,'8',checkinvalidA
 beq $t0,'9',checkinvalidA
 sub $t2,$t2,$t2
 sub $t2,$t1,1
 lb $t0,string($t2)
 beq $t0,'0',checkinvalidA
 beq $t0,'1',checkinvalidA
 beq $t0,'2',checkinvalidA
 beq $t0,'3',checkinvalidA
 beq $t0,'4',checkinvalidA
 beq $t0,'5',checkinvalidA
 beq $t0,'6',checkinvalidA
 beq $t0,'7',checkinvalidA
 beq $t0,'8',checkinvalidA
 beq $t0,'9',checkinvalidA
j invalid
 
invalidParentheses:
addi $t2,$t1,1
addi $t3,$t3,1
j invalidParentheses0

invalidParentheses01:
addi $t2,$t2,1
j invalidParentheses0

invalidParentheses0:
lb $t0,string($t2)
beq $t0,10,invalidParentheses02
beq $t0,'(',invalidParenthesesA
beq $t0,')',invalidParenthesesB
j invalidParentheses01

invalidParenthesesA:
addi $t3,$t3,1
j invalidParentheses01

invalidParenthesesB:
sub $t3,$t3,1
j invalidParentheses01

invalidParentheses02:
beq $t3,0,next
j invalid

next:
 li $t1,0
 li $t2,0
 li $t3,0 
 li $t4,0
 li $t5,0
 li $t6,0
 li $t7,0
 li $t8,0
 #xet quit
 xetchuoi:
 lb $t0,string($t1)
 beq $t0,'q',quit
 beq $t0,'u',quit
 beq $t0,'i',quit
 beq $t0,'t',printresultA
 j xetchuoiA
 quit:
 addi $t1,$t1,1
 j xetchuoi
 
 xetchuoiA:
 li $t1,0
 li $t2,0
 li $t3,0 
 li $t4,0
 li $t5,0
 li $t6,0
 li $t7,0
 li $t8,0

toar1:
lb $t0,string($t1)
beq $t0,10,outstring
beq $t0,'+',xetdau
beq $t0,'-',xetdauam
beq $t0,'*',xetdau
beq $t0,'/',xetdau
beq $t0,'^',xetdau
beq $t0,'!',xetdauluythua
beq $t0,'(',ngoactrai
beq $t0,')',ngoacphai
beq $t0,'0',toar1A
beq $t0,'1',toar1A
beq $t0,'2',toar1A
beq $t0,'3',toar1A
beq $t0,'4',toar1A
beq $t0,'5',toar1A
beq $t0,'6',toar1A
beq $t0,'7',toar1A
beq $t0,'8',toar1A
beq $t0,'9',toar1A
beq $t0,'M',toar1A
beq $t0,'.',toar1A
j invalid

toar1A:
sb $t0,ar1($t2)
addi $t1,$t1,1
addi $t2,$t2,1
j toar1

invalid:
li $v0,4
la $a0,newline
syscall
 
li $v0,4
la $a0,prompt2
syscall

li $v0,10
syscall


ngoactrai:
add $t8,$0,$t4
sb $t0,ar2($t4)
addi $t4,$t4,1
addi $t7,$t7,1
addi $t1,$t1,1
j toar1

ngoacphai:
sub $t5,$t4,1
lb $t0,ar2($t5)
beq $t0,'(',ngoacphaiA
beq $t8,-3,ngoacphaiB #tranh ' ' cho !
sb $t3,ar1($t2)
addi $t2,$t2,1
#beq $t5,0,ngoacphaiA
j ngoacphaiB
ngoacphaiB:
sb $t0,ar1($t2)
addi $t2,$t2,1
sub $t4,$t4,1
sub $t7,$t7,1
sub $t8,$t8,$t8
sub $t8,$0,1
j ngoacphai
ngoacphaiA:
sub $t8,$t8,1
sub $t4,$t4,1
sub $t7,$t7,1
addi $t1,$t1,1
j toar1

xetdauluythua:
sub $t8,$t8,$t8
sub $t8,$0,3 
j xetdau0

xetdauam:
subi $t5,$t1,1
lb $t6,string($t5)
beq $t6,'-',xetdaukhonguutien
beq $t6,'*',xetdaukhonguutien
beq $t6,'/',xetdaukhonguutien
beq $t6,'^',xetdaukhonguutien
j xetdau
xetdaukhonguutien:
sb $t0,ar2($t4)
addi $t4,$t4,1
addi $t7,$t7,1
sub $t6,$t6,$t6
li $t6,'0'
sb $t6,ar1($t2)
addi $t2,$t2,1
li $t3,' '
sb $t3,ar1($t2)
addi $t2,$t2,1
addi $t1,$t1,1
j toar1
xetdau:
beq $t8,-2,xetdau0
beq $t8,-1,xetdau1
beq $t8,-3,xetdau1  #luy thua
j xetdau0
xetdau0:
li $t3,' '
sb $t3,ar1($t2)
addi $t2,$t2,1
j xetdau1
xetdau1:
bne $t7,0,dauuutien #kt xem co dau nao trong mang ko
sb $t0,ar2($t4)
addi $t4,$t4,1
addi $t7,$t7,1 #t7 la bien dem cho mang chua dau (+,*..)
addi $t1,$t1,1
j toar1
# dau uu tien
dauuutien:
addi $t7,$t7,1
addi $t4,$t4,1
beq $t0,'+',uutien1
beq $t0,'*',uutien2
beq $t0,'-',uutien1
beq $t0,'/',uutien2
beq $t0,'^',uutien3
beq $t0,'!',uutien4
dauuutienA:
beq $t7,1,dauuutienAa
beq $t0,'+',uutien1
beq $t0,'*',uutien2A
beq $t0,'-',uutien1
beq $t0,'/',uutien2A
beq $t0,'^',uutien3
beq $t0,'!',uutien4

dauuutienAa:
addi $t1,$t1,1
j toar1

uutien1:
sub $t5,$t4,2
lb $t6,ar2($t5)
beq $t6,'+',indauA
beq $t6,'-',indauA
beq $t6,'*',indauA
beq $t6,'/',indauA
beq $t6,'^',indauA
beq $t6,'!',indauA1
sub $t4,$t4,1
sb $t0,ar2($t4)
addi $t4,$t4,1
addi $t1,$t1,1
j toar1

uutien2:
subi $t5,$t4,2 
lb $t6,ar2($t5)
beq $t6,'*',indauB
beq $t6,'/',indauB
beq $t6,'^',indauB
beq $t6,'!',indauB1
sub $t4,$t4,1
sb $t0,ar2($t4)
addi $t4,$t4,1
addi $t1,$t1,1
j toar1
uutien2A:
subi $t5,$t4,2 
lb $t6,ar2($t5)
beq $t6,'*',indauB
beq $t6,'/',indauB
beq $t6,'^',indauB
beq $t6,'!',indauB1
addi $t1,$t1,1
j toar1
uutien3:
subi $t5,$t4,2
lb $t6,ar2($t5)
beq $t6,'^',indauB
beq $t6,'!',indauB1
sub $t4,$t4,1
sb $t0,ar2($t4)
addi $t4,$t4,1
addi $t1,$t1,1
j toar1

uutien4:
subi $t5,$t4,2
lb $t6,ar2($t5)
beq $t6,'!',indauB1
sub $t4,$t4,1
sb $t0,ar2($t4)
addi $t4,$t4,1
addi $t1,$t1,1
j toar1

uutien1a:
subi $t5,$t5,1
lb $t6,ar2($t5)
beq $t6,'+',indauA
beq $t6,'-',indauA
beq $t6,'*',indauA
beq $t6,'/',indauA
beq $t6,'^',indauA
beq $t6,'!',indauA1
addi $t1,$t1,1
j toar1
uutien1b:
subi $t5,$t5,1
lb $t6,ar2($t5)
beq $t6,'*',indauB
beq $t6,'/',indauB
beq $t6,'^',indauB
beq $t6,'!',indauB1
addi $t1,$t1,1
j toar1

indauA:
 sb $t6,ar1($t2)
 addi $t2,$t2,1 
 sb $t0,ar2($t5)
 subi $t7,$t7,1 
 subi $t4,$t4,1 #chú ý
 sb $t3,ar1($t2)
 addi $t2,$t2,1
 bne $t5,0,uutien1a
 addi $t1,$t1,1
 j toar1
 #cho luy thua
 indauA1:
 sub $t8,$t8,$t8
 sb $t6,ar1($t2)
 addi $t2,$t2,1 
 sb $t0,ar2($t5)
 subi $t7,$t7,1 
 subi $t4,$t4,1 #chú ý
 sb $t3,ar1($t2)
 addi $t2,$t2,1
 bne $t5,0,uutien1a
 addi $t1,$t1,1
 j toar1
 
 indauB:
 sb $t6,ar1($t2)
 addi $t2,$t2,1 
 sb $t0,ar2($t5)
 subi $t7,$t7,1 
 subi $t4,$t4,1 #chú ý
 sb $t3,ar1($t2)
 addi $t2,$t2,1
 bne $t5,0,uutien1b
 addi $t1,$t1,1
 j toar1
 #cho luy thua
  indauB1:
  sub $t8,$t8,$t8
 sb $t6,ar1($t2)
 addi $t2,$t2,1 
 sb $t0,ar2($t5)
 subi $t7,$t7,1 
 subi $t4,$t4,1 #chú ý
 sb $t3,ar1($t2)
 addi $t2,$t2,1
 bne $t5,0,uutien1b
 addi $t1,$t1,1
 j toar1
outstring:
sub $t3,$t3,$t3
beq $t7,0,print
subi $t7,$t7,1
j outstr

outstringA:
sub $t5,$t5,1
beq $t7,0,outstr
subi $t7,$t7,1
j outstrA

outstr:
subi $t5,$t4,1
subi $t4,$t4,1
j outstrA

outstrA:
beq $t8,-2,outstrA1
beq $t8,-1,outstrB
beq $t8,-3,outstrB
j outstrA1
outstrA1:
li $t3,' '
sb $t3,ar1($t2)
addi $t2,$t2,1
j outstrB
outstrB:
sub $t8,$t8,$t8
lb $t0,ar2($t5)
sb $t0,ar1($t2)
addi $t2,$t2,1
bne $t7,0,outstringA
sub $t3,$t3,$t3
j print 

print:
lb $t0,ar1($t3)
beq $t0,0,resettrckhitinhtoan
add $a0,$0,$t0
li $v0,11
syscall
sub $t1,$t1,$t1
addi $t3,$t3,1
j print

#exit:
#li $v0,10
#syscall

resettrckhitinhtoan:
sub $t1,$t1,$t1
sub $t2,$t2,$t2
sub $t3,$t3,$t3
sub $t4,$t4,$t4 #con tro cho ar3           
l.d $f4, no2  # f4 = 0.0
sub.d $f4,$f4,$f4
j tinhtoan

tinhtoan:
lb $t0,ar1($t3)
li $t1,0
sb $t1,ar1($t3)  #sau khi lay ra thi thay vao bang so khong
sub $t1,$t1,$t1
beq $t0,0,result
beq $t0,'M',lastcal
beq $t0,'.',daucham
beq $t0,' ',daucach
beq $t0,'+',addition
beq $t0,'-',subtraction
beq $t0,'*',multiplication
beq $t0,'/',division
beq $t0,'^',mu
beq $t0,'!',tinhluythua
sub $t0,$t0,48
mtc1 $t0,$f6
cvt.d.w $f6,$f6
mul.d $f4,$f4,$f2
add.d $f4,$f4,$f6
addi $t3,$t3,1
j tinhtoan

lastcal:
sub $t8,$t8,$t8
l.d $f28,arM($t8)
add.d $f4,$f4,$f28
addi $t3,$t3,1
j tinhtoan

daucach:
s.d $f4,ar3($t4)
addi $t4,$t4,8
addi $t3,$t3,1
sub.d $f4,$f4,$f4
j tinhtoan

daucham:
sub.d $f22,$f8,$f8
add.d $f20,$f2,$f22 # f20 = 10 + 0
j dauchamA
dauchamA:
addi $t3,$t3,1
lb $t0,ar1($t3)
beq $t0,' ',daucach
beq $t0,0,result
sub $t0,$t0,48
mtc1 $t0,$f22
cvt.d.w $f22,$f22
div.d $f22,$f22,$f20
add.d $f4,$f4,$f22
mul.d $f20,$f20,$f2
j dauchamA

addition:
sub $t5,$t4,8
l.d $f8,ar3($t5)
sub $t4,$t4,8
sub $t5,$t5,8
l.d $f10,ar3($t5)
sub $t4,$t4,8
add.d $f10,$f10,$f8 #cong 
add.d $f4,$f10,$f4
#s.d $f10,ar3($t4)
#add $t4,$t4,8
addi $t3,$t3,1
j tinhtoan

subtraction:
sub $t5,$t4,8
l.d $f8,ar3($t5)
sub $t4,$t4,8
sub $t5,$t5,8
l.d $f10,ar3($t5)
sub $t4,$t4,8
sub.d $f10,$f10,$f8 #tru
add.d $f4,$f10,$f4
addi $t3,$t3,1
j tinhtoan

multiplication:
sub $t5,$t4,8
l.d $f8,ar3($t5)
sub $t4,$t4,8
sub $t5,$t5,8
l.d $f10,ar3($t5)
sub $t4,$t4,8
mul.d $f10,$f10,$f8 #nhan
add.d $f4,$f10,$f4
addi $t3,$t3,1
j tinhtoan

division:
sub $t5,$t4,8
l.d $f8,ar3($t5)
sub $t4,$t4,8
sub $t5,$t5,8
l.d $f10,ar3($t5)
sub $t4,$t4,8
div.d $f10,$f10,$f8 #chia
add.d $f4,$f10,$f4
addi $t3,$t3,1
j tinhtoan

mu:
sub $t5,$t4,8
l.d $f8,ar3($t5)
sub $t4,$t4,8
sub $t5,$t5,8
l.d $f10,ar3($t5)
sub $t4,$t4,8
j tinhmu

muA:
add.d $f4,$f10,$f4
addi $t3,$t3,1
j tinhtoan

tinhmu:
sub.d $f4,$f4,$f4
div.d $f16,$f2,$f2  # f2=10 -> # f16=1.0
add.d $f18,$f16,$f16 # f18 = 2
c.eq.d $f8,$f4
bc1t mukhong
c.eq.d $f8,$f16
bc1t  muA
add.d $f14,$f10,$f4  # f14 = f10
j tinhmuA
tinhmuA:
mul.d $f10,$f10,$f14
c.eq.d $f18,$f8
bc1t muA
add.d $f18,$f18,$f16
j tinhmuA

mukhong:
div.d $f10,$f10,$f10  # mu=0 thi f10 = 1
j muA

tinhluythua:
sub $t5,$t4,8
l.d $f8,ar3($t5)
sub $t4,$t4,8
sub.d $f4,$f4,$f4
div.d $f16,$f2,$f2  # f2=10 -> # f16=1.0
sub.d $f18,$f8,$f16 # f18 = f8 -1
j tinhluythuaA

tinhluythuaA:
c.eq.d $f18,$f4
bc1t  tinhluythuaB
mul.d $f8,$f8,$f18
sub.d $f18,$f18,$f16
j tinhluythuaA

tinhluythuaB:
add.d $f4,$f8,$f4
addi $t3,$t3,1
j tinhtoan

result:
s.d $f4,ar3($t4)
addi $t4,$t4,8
j printresult

printresult:
sub $t3,$t3,$t3
l.d $f4,ar3($t3)
s.d $f4,arM($t3)
li $v0,4
la $a0,newline
syscall

li $v0,4
la $a0,prompt1
syscall

mov.d $f12,$f4
li $v0,3
syscall  

j batdau

#in ketqua khi nhap 'quit'
printresultA:
sub $t3,$t3,$t3
l.d $f4,ar3($t3)

li $v0,4
la $a0,newline
syscall

li $v0,4
la $a0,prompt1
syscall

mov.d $f12,$f4
li $v0,3
syscall 

