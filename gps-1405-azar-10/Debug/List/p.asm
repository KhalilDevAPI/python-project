
;CodeVisionAVR C Compiler V3.14 Advanced
;(C) Copyright 1998-2014 Pavel Haiduc, HP InfoTech s.r.l.
;http://www.hpinfotech.com

;Build configuration    : Debug
;Chip type              : ATmega64
;Program type           : Application
;Clock frequency        : 8.000000 MHz
;Memory model           : Small
;Optimize for           : Size
;(s)printf features     : int, width
;(s)scanf features      : int, width
;External RAM size      : 0
;Data Stack size        : 1024 byte(s)
;Heap size              : 0 byte(s)
;Promote 'char' to 'int': Yes
;'char' is unsigned     : Yes
;8 bit enums            : Yes
;Global 'const' stored in FLASH: Yes
;Enhanced function parameter passing: Yes
;Enhanced core instructions: On
;Automatic register allocation for global variables: On
;Smart register allocation: On

	#define _MODEL_SMALL_

	#pragma AVRPART ADMIN PART_NAME ATmega64
	#pragma AVRPART MEMORY PROG_FLASH 65536
	#pragma AVRPART MEMORY EEPROM 2048
	#pragma AVRPART MEMORY INT_SRAM SIZE 4096
	#pragma AVRPART MEMORY INT_SRAM START_ADDR 0x100

	#define CALL_SUPPORTED 1

	.LISTMAC
	.EQU UDRE=0x5
	.EQU RXC=0x7
	.EQU USR=0xB
	.EQU UDR=0xC
	.EQU SPSR=0xE
	.EQU SPDR=0xF
	.EQU EERE=0x0
	.EQU EEWE=0x1
	.EQU EEMWE=0x2
	.EQU EECR=0x1C
	.EQU EEDR=0x1D
	.EQU EEARL=0x1E
	.EQU EEARH=0x1F
	.EQU WDTCR=0x21
	.EQU MCUCR=0x35
	.EQU SPL=0x3D
	.EQU SPH=0x3E
	.EQU SREG=0x3F
	.EQU XMCRA=0x6D
	.EQU XMCRB=0x6C

	.DEF R0X0=R0
	.DEF R0X1=R1
	.DEF R0X2=R2
	.DEF R0X3=R3
	.DEF R0X4=R4
	.DEF R0X5=R5
	.DEF R0X6=R6
	.DEF R0X7=R7
	.DEF R0X8=R8
	.DEF R0X9=R9
	.DEF R0XA=R10
	.DEF R0XB=R11
	.DEF R0XC=R12
	.DEF R0XD=R13
	.DEF R0XE=R14
	.DEF R0XF=R15
	.DEF R0X10=R16
	.DEF R0X11=R17
	.DEF R0X12=R18
	.DEF R0X13=R19
	.DEF R0X14=R20
	.DEF R0X15=R21
	.DEF R0X16=R22
	.DEF R0X17=R23
	.DEF R0X18=R24
	.DEF R0X19=R25
	.DEF R0X1A=R26
	.DEF R0X1B=R27
	.DEF R0X1C=R28
	.DEF R0X1D=R29
	.DEF R0X1E=R30
	.DEF R0X1F=R31

	.EQU __SRAM_START=0x0100
	.EQU __SRAM_END=0x10FF
	.EQU __DSTACK_SIZE=0x0400
	.EQU __HEAP_SIZE=0x0000
	.EQU __CLEAR_SRAM_SIZE=__SRAM_END-__SRAM_START+1

	.MACRO __CPD1N
	CPI  R30,LOW(@0)
	LDI  R26,HIGH(@0)
	CPC  R31,R26
	LDI  R26,BYTE3(@0)
	CPC  R22,R26
	LDI  R26,BYTE4(@0)
	CPC  R23,R26
	.ENDM

	.MACRO __CPD2N
	CPI  R26,LOW(@0)
	LDI  R30,HIGH(@0)
	CPC  R27,R30
	LDI  R30,BYTE3(@0)
	CPC  R24,R30
	LDI  R30,BYTE4(@0)
	CPC  R25,R30
	.ENDM

	.MACRO __CPWRR
	CP   R@0,R@2
	CPC  R@1,R@3
	.ENDM

	.MACRO __CPWRN
	CPI  R@0,LOW(@2)
	LDI  R30,HIGH(@2)
	CPC  R@1,R30
	.ENDM

	.MACRO __ADDB1MN
	SUBI R30,LOW(-@0-(@1))
	.ENDM

	.MACRO __ADDB2MN
	SUBI R26,LOW(-@0-(@1))
	.ENDM

	.MACRO __ADDW1MN
	SUBI R30,LOW(-@0-(@1))
	SBCI R31,HIGH(-@0-(@1))
	.ENDM

	.MACRO __ADDW2MN
	SUBI R26,LOW(-@0-(@1))
	SBCI R27,HIGH(-@0-(@1))
	.ENDM

	.MACRO __ADDW1FN
	SUBI R30,LOW(-2*@0-(@1))
	SBCI R31,HIGH(-2*@0-(@1))
	.ENDM

	.MACRO __ADDD1FN
	SUBI R30,LOW(-2*@0-(@1))
	SBCI R31,HIGH(-2*@0-(@1))
	SBCI R22,BYTE3(-2*@0-(@1))
	.ENDM

	.MACRO __ADDD1N
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	SBCI R22,BYTE3(-@0)
	SBCI R23,BYTE4(-@0)
	.ENDM

	.MACRO __ADDD2N
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	SBCI R24,BYTE3(-@0)
	SBCI R25,BYTE4(-@0)
	.ENDM

	.MACRO __SUBD1N
	SUBI R30,LOW(@0)
	SBCI R31,HIGH(@0)
	SBCI R22,BYTE3(@0)
	SBCI R23,BYTE4(@0)
	.ENDM

	.MACRO __SUBD2N
	SUBI R26,LOW(@0)
	SBCI R27,HIGH(@0)
	SBCI R24,BYTE3(@0)
	SBCI R25,BYTE4(@0)
	.ENDM

	.MACRO __ANDBMNN
	LDS  R30,@0+(@1)
	ANDI R30,LOW(@2)
	STS  @0+(@1),R30
	.ENDM

	.MACRO __ANDWMNN
	LDS  R30,@0+(@1)
	ANDI R30,LOW(@2)
	STS  @0+(@1),R30
	LDS  R30,@0+(@1)+1
	ANDI R30,HIGH(@2)
	STS  @0+(@1)+1,R30
	.ENDM

	.MACRO __ANDD1N
	ANDI R30,LOW(@0)
	ANDI R31,HIGH(@0)
	ANDI R22,BYTE3(@0)
	ANDI R23,BYTE4(@0)
	.ENDM

	.MACRO __ANDD2N
	ANDI R26,LOW(@0)
	ANDI R27,HIGH(@0)
	ANDI R24,BYTE3(@0)
	ANDI R25,BYTE4(@0)
	.ENDM

	.MACRO __ORBMNN
	LDS  R30,@0+(@1)
	ORI  R30,LOW(@2)
	STS  @0+(@1),R30
	.ENDM

	.MACRO __ORWMNN
	LDS  R30,@0+(@1)
	ORI  R30,LOW(@2)
	STS  @0+(@1),R30
	LDS  R30,@0+(@1)+1
	ORI  R30,HIGH(@2)
	STS  @0+(@1)+1,R30
	.ENDM

	.MACRO __ORD1N
	ORI  R30,LOW(@0)
	ORI  R31,HIGH(@0)
	ORI  R22,BYTE3(@0)
	ORI  R23,BYTE4(@0)
	.ENDM

	.MACRO __ORD2N
	ORI  R26,LOW(@0)
	ORI  R27,HIGH(@0)
	ORI  R24,BYTE3(@0)
	ORI  R25,BYTE4(@0)
	.ENDM

	.MACRO __DELAY_USB
	LDI  R24,LOW(@0)
__DELAY_USB_LOOP:
	DEC  R24
	BRNE __DELAY_USB_LOOP
	.ENDM

	.MACRO __DELAY_USW
	LDI  R24,LOW(@0)
	LDI  R25,HIGH(@0)
__DELAY_USW_LOOP:
	SBIW R24,1
	BRNE __DELAY_USW_LOOP
	.ENDM

	.MACRO __GETD1S
	LDD  R30,Y+@0
	LDD  R31,Y+@0+1
	LDD  R22,Y+@0+2
	LDD  R23,Y+@0+3
	.ENDM

	.MACRO __GETD2S
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	LDD  R24,Y+@0+2
	LDD  R25,Y+@0+3
	.ENDM

	.MACRO __PUTD1S
	STD  Y+@0,R30
	STD  Y+@0+1,R31
	STD  Y+@0+2,R22
	STD  Y+@0+3,R23
	.ENDM

	.MACRO __PUTD2S
	STD  Y+@0,R26
	STD  Y+@0+1,R27
	STD  Y+@0+2,R24
	STD  Y+@0+3,R25
	.ENDM

	.MACRO __PUTDZ2
	STD  Z+@0,R26
	STD  Z+@0+1,R27
	STD  Z+@0+2,R24
	STD  Z+@0+3,R25
	.ENDM

	.MACRO __CLRD1S
	STD  Y+@0,R30
	STD  Y+@0+1,R30
	STD  Y+@0+2,R30
	STD  Y+@0+3,R30
	.ENDM

	.MACRO __POINTB1MN
	LDI  R30,LOW(@0+(@1))
	.ENDM

	.MACRO __POINTW1MN
	LDI  R30,LOW(@0+(@1))
	LDI  R31,HIGH(@0+(@1))
	.ENDM

	.MACRO __POINTD1M
	LDI  R30,LOW(@0)
	LDI  R31,HIGH(@0)
	LDI  R22,BYTE3(@0)
	LDI  R23,BYTE4(@0)
	.ENDM

	.MACRO __POINTW1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	.ENDM

	.MACRO __POINTD1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	LDI  R22,BYTE3(2*@0+(@1))
	LDI  R23,BYTE4(2*@0+(@1))
	.ENDM

	.MACRO __POINTB2MN
	LDI  R26,LOW(@0+(@1))
	.ENDM

	.MACRO __POINTW2MN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	.ENDM

	.MACRO __POINTW2FN
	LDI  R26,LOW(2*@0+(@1))
	LDI  R27,HIGH(2*@0+(@1))
	.ENDM

	.MACRO __POINTD2FN
	LDI  R26,LOW(2*@0+(@1))
	LDI  R27,HIGH(2*@0+(@1))
	LDI  R24,BYTE3(2*@0+(@1))
	LDI  R25,BYTE4(2*@0+(@1))
	.ENDM

	.MACRO __POINTBRM
	LDI  R@0,LOW(@1)
	.ENDM

	.MACRO __POINTWRM
	LDI  R@0,LOW(@2)
	LDI  R@1,HIGH(@2)
	.ENDM

	.MACRO __POINTBRMN
	LDI  R@0,LOW(@1+(@2))
	.ENDM

	.MACRO __POINTWRMN
	LDI  R@0,LOW(@2+(@3))
	LDI  R@1,HIGH(@2+(@3))
	.ENDM

	.MACRO __POINTWRFN
	LDI  R@0,LOW(@2*2+(@3))
	LDI  R@1,HIGH(@2*2+(@3))
	.ENDM

	.MACRO __GETD1N
	LDI  R30,LOW(@0)
	LDI  R31,HIGH(@0)
	LDI  R22,BYTE3(@0)
	LDI  R23,BYTE4(@0)
	.ENDM

	.MACRO __GETD2N
	LDI  R26,LOW(@0)
	LDI  R27,HIGH(@0)
	LDI  R24,BYTE3(@0)
	LDI  R25,BYTE4(@0)
	.ENDM

	.MACRO __GETB1MN
	LDS  R30,@0+(@1)
	.ENDM

	.MACRO __GETB1HMN
	LDS  R31,@0+(@1)
	.ENDM

	.MACRO __GETW1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	.ENDM

	.MACRO __GETD1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	LDS  R22,@0+(@1)+2
	LDS  R23,@0+(@1)+3
	.ENDM

	.MACRO __GETBRMN
	LDS  R@0,@1+(@2)
	.ENDM

	.MACRO __GETWRMN
	LDS  R@0,@2+(@3)
	LDS  R@1,@2+(@3)+1
	.ENDM

	.MACRO __GETWRZ
	LDD  R@0,Z+@2
	LDD  R@1,Z+@2+1
	.ENDM

	.MACRO __GETD2Z
	LDD  R26,Z+@0
	LDD  R27,Z+@0+1
	LDD  R24,Z+@0+2
	LDD  R25,Z+@0+3
	.ENDM

	.MACRO __GETB2MN
	LDS  R26,@0+(@1)
	.ENDM

	.MACRO __GETW2MN
	LDS  R26,@0+(@1)
	LDS  R27,@0+(@1)+1
	.ENDM

	.MACRO __GETD2MN
	LDS  R26,@0+(@1)
	LDS  R27,@0+(@1)+1
	LDS  R24,@0+(@1)+2
	LDS  R25,@0+(@1)+3
	.ENDM

	.MACRO __PUTB1MN
	STS  @0+(@1),R30
	.ENDM

	.MACRO __PUTW1MN
	STS  @0+(@1),R30
	STS  @0+(@1)+1,R31
	.ENDM

	.MACRO __PUTD1MN
	STS  @0+(@1),R30
	STS  @0+(@1)+1,R31
	STS  @0+(@1)+2,R22
	STS  @0+(@1)+3,R23
	.ENDM

	.MACRO __PUTB1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRB
	.ENDM

	.MACRO __PUTW1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRW
	.ENDM

	.MACRO __PUTD1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRD
	.ENDM

	.MACRO __PUTBR0MN
	STS  @0+(@1),R0
	.ENDM

	.MACRO __PUTBMRN
	STS  @0+(@1),R@2
	.ENDM

	.MACRO __PUTWMRN
	STS  @0+(@1),R@2
	STS  @0+(@1)+1,R@3
	.ENDM

	.MACRO __PUTBZR
	STD  Z+@1,R@0
	.ENDM

	.MACRO __PUTWZR
	STD  Z+@2,R@0
	STD  Z+@2+1,R@1
	.ENDM

	.MACRO __GETW1R
	MOV  R30,R@0
	MOV  R31,R@1
	.ENDM

	.MACRO __GETW2R
	MOV  R26,R@0
	MOV  R27,R@1
	.ENDM

	.MACRO __GETWRN
	LDI  R@0,LOW(@2)
	LDI  R@1,HIGH(@2)
	.ENDM

	.MACRO __PUTW1R
	MOV  R@0,R30
	MOV  R@1,R31
	.ENDM

	.MACRO __PUTW2R
	MOV  R@0,R26
	MOV  R@1,R27
	.ENDM

	.MACRO __ADDWRN
	SUBI R@0,LOW(-@2)
	SBCI R@1,HIGH(-@2)
	.ENDM

	.MACRO __ADDWRR
	ADD  R@0,R@2
	ADC  R@1,R@3
	.ENDM

	.MACRO __SUBWRN
	SUBI R@0,LOW(@2)
	SBCI R@1,HIGH(@2)
	.ENDM

	.MACRO __SUBWRR
	SUB  R@0,R@2
	SBC  R@1,R@3
	.ENDM

	.MACRO __ANDWRN
	ANDI R@0,LOW(@2)
	ANDI R@1,HIGH(@2)
	.ENDM

	.MACRO __ANDWRR
	AND  R@0,R@2
	AND  R@1,R@3
	.ENDM

	.MACRO __ORWRN
	ORI  R@0,LOW(@2)
	ORI  R@1,HIGH(@2)
	.ENDM

	.MACRO __ORWRR
	OR   R@0,R@2
	OR   R@1,R@3
	.ENDM

	.MACRO __EORWRR
	EOR  R@0,R@2
	EOR  R@1,R@3
	.ENDM

	.MACRO __GETWRS
	LDD  R@0,Y+@2
	LDD  R@1,Y+@2+1
	.ENDM

	.MACRO __PUTBSR
	STD  Y+@1,R@0
	.ENDM

	.MACRO __PUTWSR
	STD  Y+@2,R@0
	STD  Y+@2+1,R@1
	.ENDM

	.MACRO __MOVEWRR
	MOV  R@0,R@2
	MOV  R@1,R@3
	.ENDM

	.MACRO __INWR
	IN   R@0,@2
	IN   R@1,@2+1
	.ENDM

	.MACRO __OUTWR
	OUT  @2+1,R@1
	OUT  @2,R@0
	.ENDM

	.MACRO __CALL1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	ICALL
	.ENDM

	.MACRO __CALL1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	CALL __GETW1PF
	ICALL
	.ENDM

	.MACRO __CALL2EN
	PUSH R26
	PUSH R27
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMRDW
	POP  R27
	POP  R26
	ICALL
	.ENDM

	.MACRO __CALL2EX
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	CALL __EEPROMRDD
	ICALL
	.ENDM

	.MACRO __GETW1STACK
	IN   R30,SPL
	IN   R31,SPH
	ADIW R30,@0+1
	LD   R0,Z+
	LD   R31,Z
	MOV  R30,R0
	.ENDM

	.MACRO __GETD1STACK
	IN   R30,SPL
	IN   R31,SPH
	ADIW R30,@0+1
	LD   R0,Z+
	LD   R1,Z+
	LD   R22,Z
	MOVW R30,R0
	.ENDM

	.MACRO __NBST
	BST  R@0,@1
	IN   R30,SREG
	LDI  R31,0x40
	EOR  R30,R31
	OUT  SREG,R30
	.ENDM


	.MACRO __PUTB1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RNS
	MOVW R26,R@0
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RNS
	MOVW R26,R@0
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RNS
	MOVW R26,R@0
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	CALL __PUTDP1
	.ENDM


	.MACRO __GETB1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R30,Z
	.ENDM

	.MACRO __GETB1HSX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R31,Z
	.ENDM

	.MACRO __GETW1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R0,Z+
	LD   R31,Z
	MOV  R30,R0
	.ENDM

	.MACRO __GETD1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R0,Z+
	LD   R1,Z+
	LD   R22,Z+
	LD   R23,Z
	MOVW R30,R0
	.ENDM

	.MACRO __GETB2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R26,X
	.ENDM

	.MACRO __GETW2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	.ENDM

	.MACRO __GETD2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R1,X+
	LD   R24,X+
	LD   R25,X
	MOVW R26,R0
	.ENDM

	.MACRO __GETBRSX
	MOVW R30,R28
	SUBI R30,LOW(-@1)
	SBCI R31,HIGH(-@1)
	LD   R@0,Z
	.ENDM

	.MACRO __GETWRSX
	MOVW R30,R28
	SUBI R30,LOW(-@2)
	SBCI R31,HIGH(-@2)
	LD   R@0,Z+
	LD   R@1,Z
	.ENDM

	.MACRO __GETBRSX2
	MOVW R26,R28
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	LD   R@0,X
	.ENDM

	.MACRO __GETWRSX2
	MOVW R26,R28
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	LD   R@0,X+
	LD   R@1,X
	.ENDM

	.MACRO __LSLW8SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R31,Z
	CLR  R30
	.ENDM

	.MACRO __PUTB1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X+,R31
	ST   X+,R22
	ST   X,R23
	.ENDM

	.MACRO __CLRW1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X,R30
	.ENDM

	.MACRO __CLRD1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X+,R30
	ST   X+,R30
	ST   X,R30
	.ENDM

	.MACRO __PUTB2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z,R26
	.ENDM

	.MACRO __PUTW2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z+,R26
	ST   Z,R27
	.ENDM

	.MACRO __PUTD2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z+,R26
	ST   Z+,R27
	ST   Z+,R24
	ST   Z,R25
	.ENDM

	.MACRO __PUTBSRX
	MOVW R30,R28
	SUBI R30,LOW(-@1)
	SBCI R31,HIGH(-@1)
	ST   Z,R@0
	.ENDM

	.MACRO __PUTWSRX
	MOVW R30,R28
	SUBI R30,LOW(-@2)
	SBCI R31,HIGH(-@2)
	ST   Z+,R@0
	ST   Z,R@1
	.ENDM

	.MACRO __PUTB1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X+,R31
	ST   X+,R22
	ST   X,R23
	.ENDM

	.MACRO __MULBRR
	MULS R@0,R@1
	MOVW R30,R0
	.ENDM

	.MACRO __MULBRRU
	MUL  R@0,R@1
	MOVW R30,R0
	.ENDM

	.MACRO __MULBRR0
	MULS R@0,R@1
	.ENDM

	.MACRO __MULBRRU0
	MUL  R@0,R@1
	.ENDM

	.MACRO __MULBNWRU
	LDI  R26,@2
	MUL  R26,R@0
	MOVW R30,R0
	MUL  R26,R@1
	ADD  R31,R0
	.ENDM

;NAME DEFINITIONS FOR GLOBAL VARIABLES ALLOCATED TO REGISTERS
	.DEF _gps_index=R5
	.DEF _gps_ready=R4
	.DEF _tick=R6
	.DEF _tick_msb=R7
	.DEF _pin=R8
	.DEF _pin_msb=R9
	.DEF _cnt_key=R10
	.DEF _cnt_key_msb=R11
	.DEF _len=R12
	.DEF _len_msb=R13

	.CSEG
	.ORG 0x00

;START OF CODE MARKER
__START_OF_CODE:

;INTERRUPT VECTORS
	JMP  __RESET
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  _timer0_ovf_isr
	JMP  0x00
	JMP  _usart0_rx_isr
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  _usart1_rx_isr
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00

_tbl10_G101:
	.DB  0x10,0x27,0xE8,0x3,0x64,0x0,0xA,0x0
	.DB  0x1,0x0
_tbl16_G101:
	.DB  0x0,0x10,0x0,0x1,0x10,0x0,0x1,0x0

;REGISTER BIT VARIABLES INITIALIZATION
__REG_BIT_VARS:
	.DW  0x0000

;GLOBAL REGISTER VARIABLES INITIALIZATION
__REG_VARS:
	.DB  0x0,0x0

_0x3:
	.DB  0x64
_0x4:
	.DB  0x24,0x47,0x50,0x56,0x54,0x47
_0x5:
	.DB  0x39,0x38,0x39,0x31,0x30,0x30,0x30,0x31
	.DB  0x38,0x31,0x32,0x35,0x22
_0x6:
	.DB  0x24,0x47,0x50,0x52,0x4D,0x43
_0x7:
	.DB  0x39,0x38,0x39,0x31,0x39,0x39,0x35,0x33
	.DB  0x31,0x31,0x35,0x38,0x22
_0x8:
	.DB  0x68,0x74,0x74,0x70,0x3A,0x2F,0x2F,0x6D
	.DB  0x61,0x70,0x73,0x2E,0x67,0x6F,0x6F,0x67
	.DB  0x6C,0x65,0x2E,0x63,0x6F,0x6D,0x2F,0x6D
	.DB  0x61,0x70,0x73,0x3F,0x71,0x3D
_0x9:
	.DB  0x24,0x47,0x50,0x56,0x54,0x47,0x2C,0x2C
	.DB  0x54,0x2C,0x2C,0x4D,0x2C,0x30,0x2E,0x31
	.DB  0x31,0x35,0x2C,0x4E,0x2C,0x31,0x38,0x30
	.DB  0x2C,0x4B,0x2C,0x41,0x2A,0x32,0x31
_0xA:
	.DB  0x24,0x47,0x50,0x52,0x4D,0x43,0x2C,0x31
	.DB  0x34,0x35,0x36,0x34,0x31,0x2E,0x30,0x30
	.DB  0x2C,0x41,0x2C,0x33,0x35,0x34,0x32,0x2E
	.DB  0x39,0x39,0x37,0x31,0x31,0x2C,0x4E,0x2C
	.DB  0x30,0x35,0x31,0x32,0x38,0x2E,0x31,0x33
	.DB  0x36,0x32,0x34,0x2C,0x45,0x2C,0x30,0x2E
	.DB  0x32,0x34,0x37,0x2C,0x2C,0x30,0x39,0x30
	.DB  0x34,0x32,0x30,0x2C,0x2C,0x2C,0x44,0x2A
	.DB  0x37,0x33
_0xB:
	.DB  0x41,0x54,0xA,0xD
_0xC:
	.DB  0x41,0x54,0x2B,0x49,0x50,0x52,0x3D,0x39
	.DB  0x36,0x30,0x30,0xA,0xD
_0xD:
	.DB  0x41,0x54,0x45,0x30,0xA,0xD
_0xE:
	.DB  0x41,0x54,0x2B,0x43,0x4D,0x47,0x46,0x3D
	.DB  0x31,0xA,0xD
_0xF:
	.DB  0x41,0x54,0x41,0xA,0xD
_0x10:
	.DB  0x41,0x54,0x2B,0x43,0x4D,0x47,0x53,0x3D
	.DB  0x22
_0x11:
	.DB  0x41,0x54,0x44,0x2B,0x39,0x38,0x39,0x31
	.DB  0x39,0x39,0x35,0x33,0x31,0x31,0x35,0x38
	.DB  0x3B,0xA,0xD
_0x12:
	.DB  0x41,0x54,0x48,0xA,0xD
_0x13:
	.DB  0x20,0x44,0x41,0x4E,0x47,0x45,0x52,0x20
	.DB  0x47,0x41,0x53,0x20
_0x14:
	.DB  0x41,0x54,0x2B,0x43,0x53,0x4D,0x50,0x3D
	.DB  0x34,0x39,0x2C,0x31,0x36,0x37,0x2C,0x30
	.DB  0x2C,0x38,0xA,0xD
_0x15:
	.DB  0x41,0x54,0x2B,0x43,0x53,0x43,0x53,0x3D
	.DB  0x22,0x48,0x45,0x58,0x22,0xA,0xD
_0x16:
	.DB  0x30,0x36,0x32,0x65,0x30,0x36,0x33,0x37
	.DB  0x30,0x36,0x33,0x31,0x30,0x30,0x32,0x30
	.DB  0x30,0x36,0x34,0x36,0x30,0x36,0x33,0x34
	.DB  0x30,0x36,0x32,0x41,0x30,0x30,0x32,0x30
	.DB  0x30,0x36,0x41,0x46,0x30,0x36,0x32,0x37
	.DB  0x30,0x36,0x33,0x32
_0x17:
	.DB  0x41,0x54,0x26,0x46,0xA,0xD
_0x18:
	.DB  0x41,0x54,0x2B,0x53,0x41,0x50,0x42,0x52
	.DB  0x3D,0x33,0x2C,0x31,0x2C,0x22,0x43,0x6F
	.DB  0x6E,0x74,0x79,0x70,0x65,0x22,0x2C,0x22
	.DB  0x47,0x50,0x52,0x53,0x22,0xA,0xD
_0x19:
	.DB  0x41,0x54,0x2B,0x53,0x41,0x50,0x42,0x52
	.DB  0x3D,0x33,0x2C,0x31,0x2C,0x22,0x41,0x50
	.DB  0x4E,0x22,0x2C,0x22,0x6D,0x74,0x69,0x6E
	.DB  0x65,0x74,0x22,0xA,0xD
_0x1A:
	.DB  0x41,0x54,0x2B,0x53,0x41,0x50,0x42,0x52
	.DB  0x3D,0x31,0x2C,0x31,0xA,0xD
_0x1B:
	.DB  0x41,0x54,0x2B,0x53,0x41,0x50,0x42,0x52
	.DB  0x3D,0x32,0x2C,0x31,0xA,0xD
_0x1C:
	.DB  0x41,0x54,0x2B,0x48,0x54,0x54,0x50,0x49
	.DB  0x4E,0x49,0x54,0xA,0xD
_0x1D:
	.DB  0x41,0x54,0x2B,0x48,0x54,0x54,0x50,0x50
	.DB  0x41,0x52,0x41,0x3D,0x22,0x43,0x49,0x44
	.DB  0x22,0x2C,0x31,0xA,0xD
_0x1E:
	.DB  0x41,0x54,0x2B,0x48,0x54,0x54,0x50,0x50
	.DB  0x41,0x52,0x41,0x3D,0x22,0x55,0x52,0x4C
	.DB  0x22,0x2C,0x22,0x77,0x77,0x77,0x2E,0x63
	.DB  0x61,0x72,0x63,0x6F,0x6E,0x74,0x72,0x6F
	.DB  0x6C,0x2E,0x69,0x72,0x2F,0x69,0x6E,0x64
	.DB  0x65,0x78,0x2E,0x70,0x68,0x70,0x3F,0x64
	.DB  0x61,0x74,0x61,0x31,0x3D,0x33,0x35,0x2E
	.DB  0x36,0x35,0x39,0x38,0x31,0x32,0x33,0x26
	.DB  0x64,0x61,0x74,0x61,0x32,0x3D,0x35,0x31
	.DB  0x2E,0x33,0x32,0x36,0x35,0x39,0x38,0x22
_0x1F:
	.DB  0x77,0x77,0x77,0x2E,0x63,0x61,0x72,0x63
	.DB  0x6F,0x6E,0x74,0x72,0x6F,0x6C,0x2E,0x69
	.DB  0x72,0x2F,0x69,0x6E,0x64,0x65,0x78,0x2E
	.DB  0x70,0x68,0x70,0x3F,0x64,0x61,0x74,0x61
	.DB  0x31,0x3D
_0x20:
	.DB  0x26,0x64,0x61,0x74,0x61,0x32,0x3D
_0x21:
	.DB  0x41,0x54,0x2B,0x48,0x54,0x54,0x50,0x41
	.DB  0x43,0x54,0x49,0x4F,0x4E,0x3D,0x30,0xA
	.DB  0xD
_0x22:
	.DB  0x41,0x54,0x2B,0x53,0x41,0x50,0x42,0x52
	.DB  0x3D,0x30,0x2C,0x31,0xA,0xD
_0x23:
	.DB  0x41,0x54,0x2B,0x48,0x54,0x54,0x50,0x54
	.DB  0x45,0x52,0x4D,0xA,0xD
_0x0:
	.DB  0x64,0x61,0x74,0x61,0x3D,0x3D,0x25,0x66
	.DB  0x0

__GLOBAL_INI_TBL:
	.DW  0x01
	.DW  0x02
	.DW  __REG_BIT_VARS*2

	.DW  0x02
	.DW  0x04
	.DW  __REG_VARS*2

_0xFFFFFFFF:
	.DW  0

#define __GLOBAL_INI_TBL_PRESENT 1

__RESET:
	CLI
	CLR  R30
	OUT  EECR,R30

;INTERRUPT VECTORS ARE PLACED
;AT THE START OF FLASH
	LDI  R31,1
	OUT  MCUCR,R31
	OUT  MCUCR,R30
	STS  XMCRB,R30

;CLEAR R2-R14
	LDI  R24,(14-2)+1
	LDI  R26,2
	CLR  R27
__CLEAR_REG:
	ST   X+,R30
	DEC  R24
	BRNE __CLEAR_REG

;CLEAR SRAM
	LDI  R24,LOW(__CLEAR_SRAM_SIZE)
	LDI  R25,HIGH(__CLEAR_SRAM_SIZE)
	LDI  R26,LOW(__SRAM_START)
	LDI  R27,HIGH(__SRAM_START)
__CLEAR_SRAM:
	ST   X+,R30
	SBIW R24,1
	BRNE __CLEAR_SRAM

;GLOBAL VARIABLES INITIALIZATION
	LDI  R30,LOW(__GLOBAL_INI_TBL*2)
	LDI  R31,HIGH(__GLOBAL_INI_TBL*2)
__GLOBAL_INI_NEXT:
	LPM  R24,Z+
	LPM  R25,Z+
	SBIW R24,0
	BREQ __GLOBAL_INI_END
	LPM  R26,Z+
	LPM  R27,Z+
	LPM  R0,Z+
	LPM  R1,Z+
	MOVW R22,R30
	MOVW R30,R0
__GLOBAL_INI_LOOP:
	LPM  R0,Z+
	ST   X+,R0
	SBIW R24,1
	BRNE __GLOBAL_INI_LOOP
	MOVW R30,R22
	RJMP __GLOBAL_INI_NEXT
__GLOBAL_INI_END:

;HARDWARE STACK POINTER INITIALIZATION
	LDI  R30,LOW(__SRAM_END-__HEAP_SIZE)
	OUT  SPL,R30
	LDI  R30,HIGH(__SRAM_END-__HEAP_SIZE)
	OUT  SPH,R30

;DATA STACK POINTER INITIALIZATION
	LDI  R28,LOW(__SRAM_START+__DSTACK_SIZE)
	LDI  R29,HIGH(__SRAM_START+__DSTACK_SIZE)

	JMP  _main

	.ESEG
	.ORG 0

	.DSEG
	.ORG 0x500

	.CSEG
;/*******************************************************
;
;
;
;Chip type               : ATmega64
;Program type            : Application
;AVR Core Clock frequency: 8.000000 MHz
;Memory model            : Small
;External RAM size       : 0
;Data Stack size         : 1024
;*******************************************************/
;#include <mega64.h>
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x20
	.EQU __sm_mask=0x1C
	.EQU __sm_powerdown=0x10
	.EQU __sm_powersave=0x18
	.EQU __sm_standby=0x14
	.EQU __sm_ext_standby=0x1C
	.EQU __sm_adc_noise_red=0x08
	.SET power_ctrl_reg=mcucr
	#endif
;
;#include <string.h>
;#include <stdio.h>
;#define full  1
;#define GPS_BUFFER_SIZE 100
;
;char gps_buffer[GPS_BUFFER_SIZE];
;char  gps_index = 0;
;char gps_ready = 0;
;
;
;unsigned int tick,pin,cnt_key,len;
;
;
;char data[30],lcd[50];
;
;
;unsigned char key,code,val_tel[12],stat=100,c,j,anten=0,noanten,se,flag_send;

	.DSEG
;
;
;char gps[100],flag=0;
;
;char speed[]={"$GPVTG"};
;unsigned int i;
;char valu[20],lati[20],flag_uart,val_speed[20];
;char sms_data[30],temp[11];
;char tell[]={"989100018125\""};
;char  *rmc,gprmc[]={"$GPRMC"};
;char tell2[]={"989199531158\""};
;char link_map[]={"http://maps.google.com/maps?q="};
;char *gll,*gvt;
;char data_speed[]={"$GPVTG,,T,,M,0.115,N,180,K,A*21"};
;char gps_fack[]={"$GPRMC,145641.00,A,3542.99711,N,05128.13624,E,0.247,,090420,,,D*73"};
;char at[]={"AT\n\r"},baur_rate[]={"AT+IPR=9600\n\r"},
;echo[]={"ATE0\n\r"},cmgf[]={"AT+CMGF=1\n\r"},answer[]={"ATA\n\r"},
;cmgs[]={"AT+CMGS=\""},call[]={"ATD+989199531158;\n\r"}, endcall[]={"ATH\n\r"},
;text[]={" DANGER GAS "},csmp[]={"AT+CSMP=49,167,0,8\n\r"},cscs[]={"AT+CSCS=\"HEX\"\n\r"},
;text_farsi[]={"062e06370631002006460634062A002006AF06270632"},reset_command[]={"AT&F\n\r"};
;
; char d[14];
;char gprs[]={"AT+SAPBR=3,1,\"Contype\",\"GPRS\"\n\r"}   ;
;char  mtn[]={"AT+SAPBR=3,1,\"APN\",\"mtinet\"\n\r"};
;
;char conect_gprs[]={"AT+SAPBR=1,1\n\r"};
;
;char ip[]={"AT+SAPBR=2,1\n\r"};
;
;
;char http_init[]={"AT+HTTPINIT\n\r"};
;char para[]={"AT+HTTPPARA=\"CID\",1\n\r"};
;char url[]={"AT+HTTPPARA=\"URL\",\"www.carcontrol.ir/index.php?data1=35.6598123&data2=51.326598\""};
;char domain[]={"www.carcontrol.ir/index.php?data1="};
;char data2[]={"&data2="};
;//char url=[]={"AT+HTTPPARA=,\"URL\",\"ali\""};
;
;char http_get[]={"AT+HTTPACTION=0\n\r"};
;char disconect_gprs[]={"AT+SAPBR=0,1\n\r"};
;char noconection[]={"AT+HTTPTERM\n\r"};
;void clear(char input[]);
; void sms();
; void sms_iran();
; void sms_farsi();
;  void end_call();
; void search_location(char code);
; void alarm_on();
; void alarm_off();
;void read_number1_lcd();
;void read_number2_lcd();
;void read_number1_uart3();
;void read_number2_uart3();
; void call_gsm();
; void reset_gsm();
;void search_clock_gps();
;void send_data(char *str);
;
;
;
;
;
;
;float NMEA_To_Decimal(float nmea, char direction)  ;
;
;// Declare your global variables here
;
;#define DATA_REGISTER_EMPTY (1<<UDRE0)
;#define RX_COMPLETE (1<<RXC0)
;#define FRAMING_ERROR (1<<FE0)
;#define PARITY_ERROR (1<<UPE0)
;#define DATA_OVERRUN (1<<DOR0)
;
;// USART0 Receiver buffer
;#define RX_BUFFER_SIZE0 8
;char rx_buffer0[RX_BUFFER_SIZE0];
;
;#if RX_BUFFER_SIZE0 <= 256
;unsigned char rx_wr_index0=0,rx_rd_index0=0;
;#else
;unsigned int rx_wr_index0=0,rx_rd_index0=0;
;#endif
;
;#if RX_BUFFER_SIZE0 < 256
;unsigned char rx_counter0=0;
;#else
;unsigned int rx_counter0=0;
;#endif
;
;// This flag is set on USART0 Receiver buffer overflow
;bit rx_buffer_overflow0;
;
;// USART0 Receiver interrupt service routine
;interrupt [USART0_RXC] void usart0_rx_isr(void)
; 0000 007C {

	.CSEG
_usart0_rx_isr:
; .FSTART _usart0_rx_isr
	ST   -Y,R26
	ST   -Y,R30
	ST   -Y,R31
	IN   R30,SREG
	ST   -Y,R30
; 0000 007D char status,data;
; 0000 007E status=UCSR0A;
	ST   -Y,R17
	ST   -Y,R16
;	status -> R17
;	data -> R16
	IN   R17,11
; 0000 007F data=UDR0;
	IN   R16,12
; 0000 0080 if ((status & (FRAMING_ERROR | PARITY_ERROR | DATA_OVERRUN))==0)
	MOV  R30,R17
	ANDI R30,LOW(0x1C)
	BRNE _0x24
; 0000 0081    {
; 0000 0082    rx_buffer0[rx_wr_index0++]=data;
	LDS  R30,_rx_wr_index0
	SUBI R30,-LOW(1)
	STS  _rx_wr_index0,R30
	SUBI R30,LOW(1)
	LDI  R31,0
	SUBI R30,LOW(-_rx_buffer0)
	SBCI R31,HIGH(-_rx_buffer0)
	ST   Z,R16
; 0000 0083 #if RX_BUFFER_SIZE0 == 256
; 0000 0084    // special case for receiver buffer size=256
; 0000 0085    if (++rx_counter0 == 0) rx_buffer_overflow0=1;
; 0000 0086 #else
; 0000 0087    if (rx_wr_index0 == RX_BUFFER_SIZE0) rx_wr_index0=0;
	LDS  R26,_rx_wr_index0
	CPI  R26,LOW(0x8)
	BRNE _0x25
	LDI  R30,LOW(0)
	STS  _rx_wr_index0,R30
; 0000 0088    if (++rx_counter0 == RX_BUFFER_SIZE0)
_0x25:
	LDS  R26,_rx_counter0
	SUBI R26,-LOW(1)
	STS  _rx_counter0,R26
	CPI  R26,LOW(0x8)
	BRNE _0x26
; 0000 0089       {
; 0000 008A       rx_counter0=0;
	LDI  R30,LOW(0)
	STS  _rx_counter0,R30
; 0000 008B       rx_buffer_overflow0=1;
	SET
	BLD  R2,0
; 0000 008C       }
; 0000 008D #endif
; 0000 008E    }
_0x26:
; 0000 008F }
_0x24:
	LD   R16,Y+
	LD   R17,Y+
	RJMP _0x44
; .FEND
;
;#ifndef _DEBUG_TERMINAL_IO_
;// Get a character from the USART0 Receiver buffer
;#define _ALTERNATE_GETCHAR_
;#pragma used+
;char getchar(void)
; 0000 0096 {
; 0000 0097 char data;
; 0000 0098 while (rx_counter0==0);
;	data -> R17
; 0000 0099 data=rx_buffer0[rx_rd_index0++];
; 0000 009A #if RX_BUFFER_SIZE0 != 256
; 0000 009B if (rx_rd_index0 == RX_BUFFER_SIZE0) rx_rd_index0=0;
; 0000 009C #endif
; 0000 009D #asm("cli")
; 0000 009E --rx_counter0;
; 0000 009F #asm("sei")
; 0000 00A0 return data;
; 0000 00A1 }
;#pragma used-
;#endif
;
;// USART1 Receiver buffer
;#define RX_BUFFER_SIZE1 8
;char rx_buffer1[RX_BUFFER_SIZE1];
;
;#if RX_BUFFER_SIZE1 <= 256
;unsigned char rx_wr_index1=0,rx_rd_index1=0;
;#else
;unsigned int rx_wr_index1=0,rx_rd_index1=0;
;#endif
;
;#if RX_BUFFER_SIZE1 < 256
;unsigned char rx_counter1=0;
;#else
;unsigned int rx_counter1=0;
;#endif
;
;// This flag is set on USART1 Receiver buffer overflow
;bit rx_buffer_overflow1;
;
;// USART1 Receiver interrupt service routine
;interrupt [USART1_RXC] void usart1_rx_isr(void)
; 0000 00BA {
_usart1_rx_isr:
; .FSTART _usart1_rx_isr
	ST   -Y,R26
	ST   -Y,R30
	ST   -Y,R31
	IN   R30,SREG
	ST   -Y,R30
; 0000 00BB char status,data;
; 0000 00BC 
; 0000 00BD char c = UDR1;
; 0000 00BE     if (c == '$')
	CALL __SAVELOCR4
;	status -> R17
;	data -> R16
;	c -> R19
	LDS  R30,156
	MOV  R19,R30
	CPI  R19,36
	BRNE _0x2B
; 0000 00BF     {
; 0000 00C0         gps_index = 0;
	CLR  R5
; 0000 00C1         gps_buffer[gps_index++] = c;
	CALL SUBOPT_0x0
; 0000 00C2     }
; 0000 00C3     else if (gps_index < GPS_BUFFER_SIZE - 1)
	RJMP _0x2C
_0x2B:
	LDI  R30,LOW(99)
	CP   R5,R30
	BRSH _0x2D
; 0000 00C4     {
; 0000 00C5         gps_buffer[gps_index++] = c;
	CALL SUBOPT_0x0
; 0000 00C6 
; 0000 00C7         if (c == '\n')
	CPI  R19,10
	BRNE _0x2E
; 0000 00C8         {
; 0000 00C9             gps_buffer[gps_index] = '\0';
	MOV  R30,R5
	LDI  R31,0
	SUBI R30,LOW(-_gps_buffer)
	SBCI R31,HIGH(-_gps_buffer)
	LDI  R26,LOW(0)
	STD  Z+0,R26
; 0000 00CA             gps_ready = 1;
	LDI  R30,LOW(1)
	MOV  R4,R30
; 0000 00CB             gps_index = 0;
	CLR  R5
; 0000 00CC         }
; 0000 00CD     }
_0x2E:
; 0000 00CE 
; 0000 00CF 
; 0000 00D0 
; 0000 00D1 status=UCSR1A;
_0x2D:
_0x2C:
	LDS  R17,155
; 0000 00D2 data=UDR1;
	LDS  R16,156
; 0000 00D3 if ((status & (FRAMING_ERROR | PARITY_ERROR | DATA_OVERRUN))==0)
	MOV  R30,R17
	ANDI R30,LOW(0x1C)
	BRNE _0x2F
; 0000 00D4    {
; 0000 00D5    rx_buffer1[rx_wr_index1++]=data;
	LDS  R30,_rx_wr_index1
	SUBI R30,-LOW(1)
	STS  _rx_wr_index1,R30
	SUBI R30,LOW(1)
	LDI  R31,0
	SUBI R30,LOW(-_rx_buffer1)
	SBCI R31,HIGH(-_rx_buffer1)
	ST   Z,R16
; 0000 00D6 #if RX_BUFFER_SIZE1 == 256
; 0000 00D7    // special case for receiver buffer size=256
; 0000 00D8    if (++rx_counter1 == 0) rx_buffer_overflow1=1;
; 0000 00D9 #else
; 0000 00DA    if (rx_wr_index1 == RX_BUFFER_SIZE1) rx_wr_index1=0;
	LDS  R26,_rx_wr_index1
	CPI  R26,LOW(0x8)
	BRNE _0x30
	LDI  R30,LOW(0)
	STS  _rx_wr_index1,R30
; 0000 00DB    if (++rx_counter1 == RX_BUFFER_SIZE1)
_0x30:
	LDS  R26,_rx_counter1
	SUBI R26,-LOW(1)
	STS  _rx_counter1,R26
	CPI  R26,LOW(0x8)
	BRNE _0x31
; 0000 00DC       {
; 0000 00DD       rx_counter1=0;
	LDI  R30,LOW(0)
	STS  _rx_counter1,R30
; 0000 00DE       rx_buffer_overflow1=1;
	SET
	BLD  R2,1
; 0000 00DF       }
; 0000 00E0 #endif
; 0000 00E1    }
_0x31:
; 0000 00E2 }
_0x2F:
	CALL __LOADLOCR4
	ADIW R28,4
_0x44:
	LD   R30,Y+
	OUT  SREG,R30
	LD   R31,Y+
	LD   R30,Y+
	LD   R26,Y+
	RETI
; .FEND
;
;// Get a character from the USART1 Receiver buffer
;#pragma used+
;char getchar1(void)
; 0000 00E7 {
; 0000 00E8 char data;
; 0000 00E9 while (rx_counter1==0);
;	data -> R17
; 0000 00EA data=rx_buffer1[rx_rd_index1++];
; 0000 00EB #if RX_BUFFER_SIZE1 != 256
; 0000 00EC if (rx_rd_index1 == RX_BUFFER_SIZE1) rx_rd_index1=0;
; 0000 00ED #endif
; 0000 00EE #asm("cli")
; 0000 00EF --rx_counter1;
; 0000 00F0 #asm("sei")
; 0000 00F1 return data;
; 0000 00F2 }
;#pragma used-
;// Standard Input/Output functions
;#include <stdio.h>
;
;// Timer 0 overflow interrupt service routine
;interrupt [TIM0_OVF] void timer0_ovf_isr(void)
; 0000 00F9 {
_timer0_ovf_isr:
; .FSTART _timer0_ovf_isr
; 0000 00FA // Place your code here
; 0000 00FB 
; 0000 00FC }
	RETI
; .FEND
;
;void main(void)
; 0000 00FF {
_main:
; .FSTART _main
; 0000 0100 // Declare your local variables here
; 0000 0101 
; 0000 0102 // Reset Source checking
; 0000 0103 if (MCUCSR & (1<<PORF))
	IN   R30,0x34
	SBRC R30,0
; 0000 0104    {
; 0000 0105    // Power-on Reset
; 0000 0106    MCUCSR&=~((1<<JTRF) | (1<<WDRF) | (1<<BORF) | (1<<EXTRF) | (1<<PORF));
	RJMP _0x43
; 0000 0107    // Place your code here
; 0000 0108 
; 0000 0109    }
; 0000 010A else if (MCUCSR & (1<<EXTRF))
	IN   R30,0x34
	SBRC R30,1
; 0000 010B    {
; 0000 010C    // External Reset
; 0000 010D    MCUCSR&=~((1<<JTRF) | (1<<WDRF) | (1<<BORF) | (1<<EXTRF) | (1<<PORF));
	RJMP _0x43
; 0000 010E    // Place your code here
; 0000 010F 
; 0000 0110    }
; 0000 0111 else if (MCUCSR & (1<<BORF))
	IN   R30,0x34
	SBRC R30,2
; 0000 0112    {
; 0000 0113    // Brown-Out Reset
; 0000 0114    MCUCSR&=~((1<<JTRF) | (1<<WDRF) | (1<<BORF) | (1<<EXTRF) | (1<<PORF));
	RJMP _0x43
; 0000 0115    // Place your code here
; 0000 0116 
; 0000 0117    }
; 0000 0118 else if (MCUCSR & (1<<WDRF))
	IN   R30,0x34
	SBRC R30,3
; 0000 0119    {
; 0000 011A    // Watchdog Reset
; 0000 011B    MCUCSR&=~((1<<JTRF) | (1<<WDRF) | (1<<BORF) | (1<<EXTRF) | (1<<PORF));
	RJMP _0x43
; 0000 011C    // Place your code here
; 0000 011D 
; 0000 011E    }
; 0000 011F else if (MCUCSR & (1<<JTRF))
	IN   R30,0x34
	SBRS R30,4
	RJMP _0x3E
; 0000 0120    {
; 0000 0121    // JTAG Reset
; 0000 0122    MCUCSR&=~((1<<JTRF) | (1<<WDRF) | (1<<BORF) | (1<<EXTRF) | (1<<PORF));
_0x43:
	IN   R30,0x34
	ANDI R30,LOW(0xE0)
	OUT  0x34,R30
; 0000 0123    // Place your code here
; 0000 0124 
; 0000 0125    }
; 0000 0126 
; 0000 0127 // Input/Output Ports initialization
; 0000 0128 // Port A initialization
; 0000 0129 // Function: Bit7=In Bit6=In Bit5=In Bit4=In Bit3=In Bit2=In Bit1=In Bit0=In
; 0000 012A DDRA=(0<<DDA7) | (0<<DDA6) | (0<<DDA5) | (0<<DDA4) | (0<<DDA3) | (0<<DDA2) | (0<<DDA1) | (0<<DDA0);
_0x3E:
	LDI  R30,LOW(0)
	OUT  0x1A,R30
; 0000 012B // State: Bit7=T Bit6=T Bit5=T Bit4=T Bit3=T Bit2=T Bit1=T Bit0=T
; 0000 012C PORTA=(0<<PORTA7) | (0<<PORTA6) | (0<<PORTA5) | (0<<PORTA4) | (0<<PORTA3) | (0<<PORTA2) | (0<<PORTA1) | (0<<PORTA0);
	OUT  0x1B,R30
; 0000 012D 
; 0000 012E // Port B initialization
; 0000 012F // Function: Bit7=In Bit6=In Bit5=In Bit4=In Bit3=In Bit2=In Bit1=In Bit0=In
; 0000 0130 DDRB=(0<<DDB7) | (0<<DDB6) | (0<<DDB5) | (0<<DDB4) | (0<<DDB3) | (0<<DDB2) | (0<<DDB1) | (0<<DDB0);
	OUT  0x17,R30
; 0000 0131 // State: Bit7=T Bit6=T Bit5=T Bit4=T Bit3=T Bit2=T Bit1=T Bit0=T
; 0000 0132 PORTB=(0<<PORTB7) | (0<<PORTB6) | (0<<PORTB5) | (0<<PORTB4) | (0<<PORTB3) | (0<<PORTB2) | (0<<PORTB1) | (0<<PORTB0);
	OUT  0x18,R30
; 0000 0133 
; 0000 0134 // Port C initialization
; 0000 0135 // Function: Bit7=In Bit6=In Bit5=In Bit4=In Bit3=In Bit2=In Bit1=In Bit0=In
; 0000 0136 DDRC=(0<<DDC7) | (0<<DDC6) | (0<<DDC5) | (0<<DDC4) | (0<<DDC3) | (0<<DDC2) | (0<<DDC1) | (0<<DDC0);
	OUT  0x14,R30
; 0000 0137 // State: Bit7=T Bit6=T Bit5=T Bit4=T Bit3=T Bit2=T Bit1=T Bit0=T
; 0000 0138 PORTC=(0<<PORTC7) | (0<<PORTC6) | (0<<PORTC5) | (0<<PORTC4) | (0<<PORTC3) | (0<<PORTC2) | (0<<PORTC1) | (0<<PORTC0);
	OUT  0x15,R30
; 0000 0139 
; 0000 013A // Port D initialization
; 0000 013B // Function: Bit7=In Bit6=In Bit5=In Bit4=In Bit3=In Bit2=In Bit1=In Bit0=In
; 0000 013C DDRD=(0<<DDD7) | (0<<DDD6) | (0<<DDD5) | (0<<DDD4) | (0<<DDD3) | (0<<DDD2) | (0<<DDD1) | (0<<DDD0);
	OUT  0x11,R30
; 0000 013D // State: Bit7=T Bit6=T Bit5=T Bit4=T Bit3=T Bit2=T Bit1=T Bit0=T
; 0000 013E PORTD=(0<<PORTD7) | (0<<PORTD6) | (0<<PORTD5) | (0<<PORTD4) | (0<<PORTD3) | (0<<PORTD2) | (0<<PORTD1) | (0<<PORTD0);
	OUT  0x12,R30
; 0000 013F 
; 0000 0140 // Port E initialization
; 0000 0141 // Function: Bit7=In Bit6=In Bit5=In Bit4=In Bit3=In Bit2=In Bit1=In Bit0=In
; 0000 0142 DDRE=(0<<DDE7) | (0<<DDE6) | (0<<DDE5) | (0<<DDE4) | (0<<DDE3) | (0<<DDE2) | (0<<DDE1) | (0<<DDE0);
	OUT  0x2,R30
; 0000 0143 // State: Bit7=T Bit6=T Bit5=T Bit4=T Bit3=T Bit2=T Bit1=T Bit0=T
; 0000 0144 PORTE=(0<<PORTE7) | (0<<PORTE6) | (0<<PORTE5) | (0<<PORTE4) | (0<<PORTE3) | (0<<PORTE2) | (0<<PORTE1) | (0<<PORTE0);
	OUT  0x3,R30
; 0000 0145 
; 0000 0146 // Port F initialization
; 0000 0147 // Function: Bit7=In Bit6=In Bit5=In Bit4=In Bit3=In Bit2=In Bit1=In Bit0=In
; 0000 0148 DDRF=(0<<DDF7) | (0<<DDF6) | (0<<DDF5) | (0<<DDF4) | (0<<DDF3) | (0<<DDF2) | (0<<DDF1) | (0<<DDF0);
	STS  97,R30
; 0000 0149 // State: Bit7=T Bit6=T Bit5=T Bit4=T Bit3=T Bit2=T Bit1=T Bit0=T
; 0000 014A PORTF=(0<<PORTF7) | (0<<PORTF6) | (0<<PORTF5) | (0<<PORTF4) | (0<<PORTF3) | (0<<PORTF2) | (0<<PORTF1) | (0<<PORTF0);
	STS  98,R30
; 0000 014B 
; 0000 014C // Port G initialization
; 0000 014D // Function: Bit4=In Bit3=In Bit2=In Bit1=In Bit0=In
; 0000 014E DDRG=(0<<DDG4) | (0<<DDG3) | (0<<DDG2) | (0<<DDG1) | (0<<DDG0);
	STS  100,R30
; 0000 014F // State: Bit4=T Bit3=T Bit2=T Bit1=T Bit0=T
; 0000 0150 PORTG=(0<<PORTG4) | (0<<PORTG3) | (0<<PORTG2) | (0<<PORTG1) | (0<<PORTG0);
	STS  101,R30
; 0000 0151 
; 0000 0152 // Timer/Counter 0 initialization
; 0000 0153 // Clock source: System Clock
; 0000 0154 // Clock value: Timer 0 Stopped
; 0000 0155 // Mode: Normal top=0xFF
; 0000 0156 // OC0 output: Disconnected
; 0000 0157 ASSR=0<<AS0;
	OUT  0x30,R30
; 0000 0158 TCCR0=(0<<WGM00) | (0<<COM01) | (0<<COM00) | (0<<WGM01) | (0<<CS02) | (0<<CS01) | (0<<CS00);
	OUT  0x33,R30
; 0000 0159 TCNT0=0x00;
	OUT  0x32,R30
; 0000 015A OCR0=0x00;
	OUT  0x31,R30
; 0000 015B 
; 0000 015C // Timer/Counter 1 initialization
; 0000 015D // Clock source: System Clock
; 0000 015E // Clock value: Timer1 Stopped
; 0000 015F // Mode: Normal top=0xFFFF
; 0000 0160 // OC1A output: Disconnected
; 0000 0161 // OC1B output: Disconnected
; 0000 0162 // OC1C output: Disconnected
; 0000 0163 // Noise Canceler: Off
; 0000 0164 // Input Capture on Falling Edge
; 0000 0165 // Timer1 Overflow Interrupt: Off
; 0000 0166 // Input Capture Interrupt: Off
; 0000 0167 // Compare A Match Interrupt: Off
; 0000 0168 // Compare B Match Interrupt: Off
; 0000 0169 // Compare C Match Interrupt: Off
; 0000 016A TCCR1A=(0<<COM1A1) | (0<<COM1A0) | (0<<COM1B1) | (0<<COM1B0) | (0<<COM1C1) | (0<<COM1C0) | (0<<WGM11) | (0<<WGM10);
	OUT  0x2F,R30
; 0000 016B TCCR1B=(0<<ICNC1) | (0<<ICES1) | (0<<WGM13) | (0<<WGM12) | (0<<CS12) | (0<<CS11) | (0<<CS10);
	OUT  0x2E,R30
; 0000 016C TCNT1H=0x00;
	OUT  0x2D,R30
; 0000 016D TCNT1L=0x00;
	OUT  0x2C,R30
; 0000 016E ICR1H=0x00;
	OUT  0x27,R30
; 0000 016F ICR1L=0x00;
	OUT  0x26,R30
; 0000 0170 OCR1AH=0x00;
	OUT  0x2B,R30
; 0000 0171 OCR1AL=0x00;
	OUT  0x2A,R30
; 0000 0172 OCR1BH=0x00;
	OUT  0x29,R30
; 0000 0173 OCR1BL=0x00;
	OUT  0x28,R30
; 0000 0174 OCR1CH=0x00;
	STS  121,R30
; 0000 0175 OCR1CL=0x00;
	STS  120,R30
; 0000 0176 
; 0000 0177 // Timer/Counter 2 initialization
; 0000 0178 // Clock source: System Clock
; 0000 0179 // Clock value: Timer2 Stopped
; 0000 017A // Mode: Normal top=0xFF
; 0000 017B // OC2 output: Disconnected
; 0000 017C TCCR2=(0<<WGM20) | (0<<COM21) | (0<<COM20) | (0<<WGM21) | (0<<CS22) | (0<<CS21) | (0<<CS20);
	OUT  0x25,R30
; 0000 017D TCNT2=0x00;
	OUT  0x24,R30
; 0000 017E OCR2=0x00;
	OUT  0x23,R30
; 0000 017F 
; 0000 0180 // Timer/Counter 3 initialization
; 0000 0181 // Clock source: System Clock
; 0000 0182 // Clock value: Timer3 Stopped
; 0000 0183 // Mode: Normal top=0xFFFF
; 0000 0184 // OC3A output: Disconnected
; 0000 0185 // OC3B output: Disconnected
; 0000 0186 // OC3C output: Disconnected
; 0000 0187 // Noise Canceler: Off
; 0000 0188 // Input Capture on Falling Edge
; 0000 0189 // Timer3 Overflow Interrupt: Off
; 0000 018A // Input Capture Interrupt: Off
; 0000 018B // Compare A Match Interrupt: Off
; 0000 018C // Compare B Match Interrupt: Off
; 0000 018D // Compare C Match Interrupt: Off
; 0000 018E TCCR3A=(0<<COM3A1) | (0<<COM3A0) | (0<<COM3B1) | (0<<COM3B0) | (0<<COM3C1) | (0<<COM3C0) | (0<<WGM31) | (0<<WGM30);
	STS  139,R30
; 0000 018F TCCR3B=(0<<ICNC3) | (0<<ICES3) | (0<<WGM33) | (0<<WGM32) | (0<<CS32) | (0<<CS31) | (0<<CS30);
	STS  138,R30
; 0000 0190 TCNT3H=0x00;
	STS  137,R30
; 0000 0191 TCNT3L=0x00;
	STS  136,R30
; 0000 0192 ICR3H=0x00;
	STS  129,R30
; 0000 0193 ICR3L=0x00;
	STS  128,R30
; 0000 0194 OCR3AH=0x00;
	STS  135,R30
; 0000 0195 OCR3AL=0x00;
	STS  134,R30
; 0000 0196 OCR3BH=0x00;
	STS  133,R30
; 0000 0197 OCR3BL=0x00;
	STS  132,R30
; 0000 0198 OCR3CH=0x00;
	STS  131,R30
; 0000 0199 OCR3CL=0x00;
	STS  130,R30
; 0000 019A 
; 0000 019B // Timer(s)/Counter(s) Interrupt(s) initialization
; 0000 019C TIMSK=(0<<OCIE2) | (0<<TOIE2) | (0<<TICIE1) | (0<<OCIE1A) | (0<<OCIE1B) | (0<<TOIE1) | (0<<OCIE0) | (1<<TOIE0);
	LDI  R30,LOW(1)
	OUT  0x37,R30
; 0000 019D ETIMSK=(0<<TICIE3) | (0<<OCIE3A) | (0<<OCIE3B) | (0<<TOIE3) | (0<<OCIE3C) | (0<<OCIE1C);
	LDI  R30,LOW(0)
	STS  125,R30
; 0000 019E 
; 0000 019F // External Interrupt(s) initialization
; 0000 01A0 // INT0: Off
; 0000 01A1 // INT1: Off
; 0000 01A2 // INT2: Off
; 0000 01A3 // INT3: Off
; 0000 01A4 // INT4: Off
; 0000 01A5 // INT5: Off
; 0000 01A6 // INT6: Off
; 0000 01A7 // INT7: Off
; 0000 01A8 EICRA=(0<<ISC31) | (0<<ISC30) | (0<<ISC21) | (0<<ISC20) | (0<<ISC11) | (0<<ISC10) | (0<<ISC01) | (0<<ISC00);
	STS  106,R30
; 0000 01A9 EICRB=(0<<ISC71) | (0<<ISC70) | (0<<ISC61) | (0<<ISC60) | (0<<ISC51) | (0<<ISC50) | (0<<ISC41) | (0<<ISC40);
	OUT  0x3A,R30
; 0000 01AA EIMSK=(0<<INT7) | (0<<INT6) | (0<<INT5) | (0<<INT4) | (0<<INT3) | (0<<INT2) | (0<<INT1) | (0<<INT0);
	OUT  0x39,R30
; 0000 01AB 
; 0000 01AC // USART0 initialization
; 0000 01AD // Communication Parameters: 8 Data, 1 Stop, No Parity
; 0000 01AE // USART0 Receiver: On
; 0000 01AF // USART0 Transmitter: Off
; 0000 01B0 // USART0 Mode: Asynchronous
; 0000 01B1 // USART0 Baud Rate: 9600
; 0000 01B2 UCSR0A=(0<<RXC0) | (0<<TXC0) | (0<<UDRE0) | (0<<FE0) | (0<<DOR0) | (0<<UPE0) | (0<<U2X0) | (0<<MPCM0);
	OUT  0xB,R30
; 0000 01B3 UCSR0B=(1<<RXCIE0) | (0<<TXCIE0) | (0<<UDRIE0) | (1<<RXEN0) | (0<<TXEN0) | (0<<UCSZ02) | (0<<RXB80) | (0<<TXB80);
	LDI  R30,LOW(144)
	OUT  0xA,R30
; 0000 01B4 UCSR0C=(0<<UMSEL0) | (0<<UPM01) | (0<<UPM00) | (0<<USBS0) | (1<<UCSZ01) | (1<<UCSZ00) | (0<<UCPOL0);
	LDI  R30,LOW(6)
	STS  149,R30
; 0000 01B5 UBRR0H=0x00;
	LDI  R30,LOW(0)
	STS  144,R30
; 0000 01B6 UBRR0L=0x33;
	LDI  R30,LOW(51)
	OUT  0x9,R30
; 0000 01B7 
; 0000 01B8 // USART1 initialization
; 0000 01B9 // Communication Parameters: 8 Data, 1 Stop, No Parity
; 0000 01BA // USART1 Receiver: On
; 0000 01BB // USART1 Transmitter: Off
; 0000 01BC // USART1 Mode: Asynchronous
; 0000 01BD // USART1 Baud Rate: 9600
; 0000 01BE UCSR1A=(0<<RXC1) | (0<<TXC1) | (0<<UDRE1) | (0<<FE1) | (0<<DOR1) | (0<<UPE1) | (0<<U2X1) | (0<<MPCM1);
	LDI  R30,LOW(0)
	STS  155,R30
; 0000 01BF UCSR1B=(1<<RXCIE1) | (0<<TXCIE1) | (0<<UDRIE1) | (1<<RXEN1) | (0<<TXEN1) | (0<<UCSZ12) | (0<<RXB81) | (0<<TXB81);
	LDI  R30,LOW(144)
	STS  154,R30
; 0000 01C0 UCSR1C=(0<<UMSEL1) | (0<<UPM11) | (0<<UPM10) | (0<<USBS1) | (1<<UCSZ11) | (1<<UCSZ10) | (0<<UCPOL1);
	LDI  R30,LOW(6)
	STS  157,R30
; 0000 01C1 UBRR1H=0x00;
	LDI  R30,LOW(0)
	STS  152,R30
; 0000 01C2 UBRR1L=0x33;
	LDI  R30,LOW(51)
	STS  153,R30
; 0000 01C3 
; 0000 01C4 // Analog Comparator initialization
; 0000 01C5 // Analog Comparator: Off
; 0000 01C6 // The Analog Comparator's positive input is
; 0000 01C7 // connected to the AIN0 pin
; 0000 01C8 // The Analog Comparator's negative input is
; 0000 01C9 // connected to the AIN1 pin
; 0000 01CA ACSR=(1<<ACD) | (0<<ACBG) | (0<<ACO) | (0<<ACI) | (0<<ACIE) | (0<<ACIC) | (0<<ACIS1) | (0<<ACIS0);
	LDI  R30,LOW(128)
	OUT  0x8,R30
; 0000 01CB SFIOR=(0<<ACME);
	LDI  R30,LOW(0)
	OUT  0x20,R30
; 0000 01CC 
; 0000 01CD // ADC initialization
; 0000 01CE // ADC disabled
; 0000 01CF ADCSRA=(0<<ADEN) | (0<<ADSC) | (0<<ADFR) | (0<<ADIF) | (0<<ADIE) | (0<<ADPS2) | (0<<ADPS1) | (0<<ADPS0);
	OUT  0x6,R30
; 0000 01D0 
; 0000 01D1 // SPI initialization
; 0000 01D2 // SPI disabled
; 0000 01D3 SPCR=(0<<SPIE) | (0<<SPE) | (0<<DORD) | (0<<MSTR) | (0<<CPOL) | (0<<CPHA) | (0<<SPR1) | (0<<SPR0);
	OUT  0xD,R30
; 0000 01D4 
; 0000 01D5 // TWI initialization
; 0000 01D6 // TWI disabled
; 0000 01D7 TWCR=(0<<TWEA) | (0<<TWSTA) | (0<<TWSTO) | (0<<TWEN) | (0<<TWIE);
	STS  116,R30
; 0000 01D8 
; 0000 01D9 // Watchdog Timer initialization
; 0000 01DA // Watchdog Timer Prescaler: OSC/1024k
; 0000 01DB #pragma optsize-
; 0000 01DC WDTCR=(1<<WDCE) | (1<<WDE) | (1<<WDP2) | (1<<WDP1) | (0<<WDP0);
	LDI  R30,LOW(30)
	OUT  0x21,R30
; 0000 01DD WDTCR=(0<<WDCE) | (1<<WDE) | (1<<WDP2) | (1<<WDP1) | (0<<WDP0);
	LDI  R30,LOW(14)
	OUT  0x21,R30
; 0000 01DE #ifdef _OPTIMIZE_SIZE_
; 0000 01DF #pragma optsize+
; 0000 01E0 #endif
; 0000 01E1 
; 0000 01E2 // Global enable interrupts
; 0000 01E3 #asm("sei")
	sei
; 0000 01E4 
; 0000 01E5 while (1)
_0x3F:
; 0000 01E6       {
; 0000 01E7       // Place your code here
; 0000 01E8 
; 0000 01E9       }
	RJMP _0x3F
; 0000 01EA }
_0x42:
	RJMP _0x42
; .FEND
;
;
;
;
;
;float NMEA_To_Decimal(float nmea, char direction){
; 0000 01F0 float NMEA_To_Decimal(float nmea, char direction){
; 0000 01F1 float degree;
; 0000 01F2 float minute;
; 0000 01F3 float decimal;
; 0000 01F4 
; 0000 01F5     degree = (int)(3542.99711 / 100.0);//35942.9911/100=35 ,mode==4299711?
;	nmea -> Y+13
;	direction -> Y+12
;	degree -> Y+8
;	minute -> Y+4
;	decimal -> Y+0
; 0000 01F6 
; 0000 01F7     minute = 3542.99711 - (degree * 100.0);//35*100=3500 and 3542.99711-3500=42.99711
; 0000 01F8 
; 0000 01F9     decimal = degree + (minute / 60.0);//42.99711/60=0.7166185 and 35+0.7166185 >>35.7166185
; 0000 01FA     printf("data==%f",decimal);
; 0000 01FB 
; 0000 01FC 
; 0000 01FD 
; 0000 01FE }

	.CSEG
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x20
	.EQU __sm_mask=0x1C
	.EQU __sm_powerdown=0x10
	.EQU __sm_powersave=0x18
	.EQU __sm_standby=0x14
	.EQU __sm_ext_standby=0x1C
	.EQU __sm_adc_noise_red=0x08
	.SET power_ctrl_reg=mcucr
	#endif

	.CSEG

	.CSEG

	.DSEG
_gps_buffer:
	.BYTE 0x64
_rx_buffer0:
	.BYTE 0x8
_rx_wr_index0:
	.BYTE 0x1
_rx_rd_index0:
	.BYTE 0x1
_rx_counter0:
	.BYTE 0x1
_rx_buffer1:
	.BYTE 0x8
_rx_wr_index1:
	.BYTE 0x1
_rx_rd_index1:
	.BYTE 0x1
_rx_counter1:
	.BYTE 0x1

	.CSEG
;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x0:
	MOV  R30,R5
	INC  R5
	LDI  R31,0
	SUBI R30,LOW(-_gps_buffer)
	SBCI R31,HIGH(-_gps_buffer)
	ST   Z,R19
	RET


	.CSEG
__SAVELOCR4:
	ST   -Y,R19
__SAVELOCR3:
	ST   -Y,R18
__SAVELOCR2:
	ST   -Y,R17
	ST   -Y,R16
	RET

__LOADLOCR4:
	LDD  R19,Y+3
__LOADLOCR3:
	LDD  R18,Y+2
__LOADLOCR2:
	LDD  R17,Y+1
	LD   R16,Y
	RET

;END OF CODE MARKER
__END_OF_CODE:
