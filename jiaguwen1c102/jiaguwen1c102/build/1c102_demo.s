
1c102_demo.elf:     file format elf32-loongarch
1c102_demo.elf


Disassembly of section .text:

1c000000 <_start>:
_start():
1c000000:	0015000d 	move	$r13,$r0
1c000004:	50002000 	b	32(0x20) # 1c000024 <LoopCopyDataInit>

1c000008 <CopyDataInit>:
CopyDataInit():
1c000008:	1438012f 	lu12i.w	$r15,114697(0x1c009)
1c00000c:	039201ef 	ori	$r15,$r15,0x480
1c000010:	001035f0 	add.w	$r16,$r15,$r13
1c000014:	2880020f 	ld.w	$r15,$r16,0
1c000018:	00103590 	add.w	$r16,$r12,$r13
1c00001c:	2980020f 	st.w	$r15,$r16,0
1c000020:	028011ad 	addi.w	$r13,$r13,4(0x4)

1c000024 <LoopCopyDataInit>:
LoopCopyDataInit():
1c000024:	1500002c 	lu12i.w	$r12,-524287(0x80001)
1c000028:	0380018c 	ori	$r12,$r12,0x0
1c00002c:	1500002f 	lu12i.w	$r15,-524287(0x80001)
1c000030:	038161ef 	ori	$r15,$r15,0x58
1c000034:	0010358e 	add.w	$r14,$r12,$r13
1c000038:	5fffd1cf 	bne	$r14,$r15,-48(0x3ffd0) # 1c000008 <CopyDataInit>
1c00003c:	1500000c 	lu12i.w	$r12,-524288(0x80000)
1c000040:	0380018c 	ori	$r12,$r12,0x0
1c000044:	1500000d 	lu12i.w	$r13,-524288(0x80000)
1c000048:	038c21ad 	ori	$r13,$r13,0x308
1c00004c:	580011ac 	beq	$r13,$r12,16(0x10) # 1c00005c <cpu_init_start>

1c000050 <LoopFillZerobss>:
LoopFillZerobss():
1c000050:	29800180 	st.w	$r0,$r12,0
1c000054:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c000058:	5ffff9ac 	bne	$r13,$r12,-8(0x3fff8) # 1c000050 <LoopFillZerobss>

1c00005c <cpu_init_start>:
cpu_init_start():
1c00005c:	1438002c 	lu12i.w	$r12,114689(0x1c001)
1c000060:	0400302c 	csrwr	$r12,0xc
1c000064:	0015000c 	move	$r12,$r0
1c000068:	0400102c 	csrwr	$r12,0x4
1c00006c:	1400002c 	lu12i.w	$r12,1(0x1)
1c000070:	03bffd8c 	ori	$r12,$r12,0xfff
1c000074:	0400118c 	csrxchg	$r12,$r12,0x4
1c000078:	15ffe3ec 	lu12i.w	$r12,-225(0xfff1f)
1c00007c:	03bffd8c 	ori	$r12,$r12,0xfff
1c000080:	0406442c 	csrwr	$r12,0x191
1c000084:	14eca06c 	lu12i.w	$r12,484611(0x76503)
1c000088:	0388418c 	ori	$r12,$r12,0x210
1c00008c:	0406402c 	csrwr	$r12,0x190
1c000090:	0380200c 	ori	$r12,$r0,0x8
1c000094:	04000180 	csrxchg	$r0,$r12,0x0
1c000098:	15000023 	lu12i.w	$r3,-524287(0x80001)
1c00009c:	03bdf063 	ori	$r3,$r3,0xf7c
1c0000a0:	54132400 	bl	4900(0x1324) # 1c0013c4 <bsp_init>
1c0000a4:	03400000 	andi	$r0,$r0,0x0
1c0000a8:	4c000020 	jirl	$r0,$r1,0

1c0000ac <cpu_wait>:
cpu_wait():
1c0000ac:	06488000 	idle	0x0
1c0000b0:	4c000020 	jirl	$r0,$r1,0
	...

1c000800 <m4_flash_4k>:
m4_flash_4k():
1c000800:	140007ec 	lu12i.w	$r12,63(0x3f)
1c000804:	03be018c 	ori	$r12,$r12,0xf80
1c000808:	157fcc0d 	lu12i.w	$r13,-262560(0xbfe60)
1c00080c:	0014b08c 	and	$r12,$r4,$r12
1c000810:	038061af 	ori	$r15,$r13,0x18
1c000814:	02804010 	addi.w	$r16,$r0,16(0x10)
1c000818:	1540000e 	lu12i.w	$r14,-393216(0xa0000)
1c00081c:	298001f0 	st.w	$r16,$r15,0
1c000820:	0015398e 	or	$r14,$r12,$r14
1c000824:	298001ae 	st.w	$r14,$r13,0
1c000828:	1480000f 	lu12i.w	$r15,262144(0x40000)
1c00082c:	14b54aae 	lu12i.w	$r14,371285(0x5aa55)
1c000830:	0396a9ce 	ori	$r14,$r14,0x5aa
1c000834:	298001af 	st.w	$r15,$r13,0
1c000838:	15c0000f 	lu12i.w	$r15,-131072(0xe0000)
1c00083c:	2980008e 	st.w	$r14,$r4,0
1c000840:	00153d8c 	or	$r12,$r12,$r15
1c000844:	298001ac 	st.w	$r12,$r13,0
1c000848:	4c000020 	jirl	$r0,$r1,0
	...

1c001000 <DEFAULT_INT_HANDLER>:
DEFAULT_INT_HANDLER():
1c001000:	0400c435 	csrwr	$r21,0x31
1c001004:	15000055 	lu12i.w	$r21,-524286(0x80002)
1c001008:	29bff2ac 	st.w	$r12,$r21,-4(0xffc)
1c00100c:	29bfe2ad 	st.w	$r13,$r21,-8(0xff8)
1c001010:	29bfd2ae 	st.w	$r14,$r21,-12(0xff4)
1c001014:	29bfc2af 	st.w	$r15,$r21,-16(0xff0)
1c001018:	29bfb2b0 	st.w	$r16,$r21,-20(0xfec)
1c00101c:	29bfa2b1 	st.w	$r17,$r21,-24(0xfe8)
1c001020:	29bf92b2 	st.w	$r18,$r21,-28(0xfe4)
1c001024:	29bf82b3 	st.w	$r19,$r21,-32(0xfe0)
1c001028:	29bf72b4 	st.w	$r20,$r21,-36(0xfdc)
1c00102c:	29bed2a4 	st.w	$r4,$r21,-76(0xfb4)
1c001030:	29bec2a5 	st.w	$r5,$r21,-80(0xfb0)
1c001034:	29beb2a6 	st.w	$r6,$r21,-84(0xfac)
1c001038:	29bea2a7 	st.w	$r7,$r21,-88(0xfa8)
1c00103c:	29be92a8 	st.w	$r8,$r21,-92(0xfa4)
1c001040:	29be82a9 	st.w	$r9,$r21,-96(0xfa0)
1c001044:	29be72aa 	st.w	$r10,$r21,-100(0xf9c)
1c001048:	29be62ab 	st.w	$r11,$r21,-104(0xf98)
1c00104c:	29be52a1 	st.w	$r1,$r21,-108(0xf94)
1c001050:	29be42a3 	st.w	$r3,$r21,-112(0xf90)
1c001054:	0400140c 	csrrd	$r12,0x5
1c001058:	036ef18d 	andi	$r13,$r12,0xbbc
1c00105c:	400065a0 	beqz	$r13,100(0x64) # 1c0010c0 <exception_core_check>

1c001060 <exception_pmu>:
exception_pmu():
1c001060:	0340118d 	andi	$r13,$r12,0x4
1c001064:	44002da0 	bnez	$r13,44(0x2c) # 1c001090 <wake_label>
1c001068:	0340218d 	andi	$r13,$r12,0x8
1c00106c:	44002da0 	bnez	$r13,44(0x2c) # 1c001098 <touch_label>
1c001070:	0340418d 	andi	$r13,$r12,0x10
1c001074:	44002da0 	bnez	$r13,44(0x2c) # 1c0010a0 <uart2_label>
1c001078:	0340818d 	andi	$r13,$r12,0x20
1c00107c:	44002da0 	bnez	$r13,44(0x2c) # 1c0010a8 <bcc_label>
1c001080:	0342018d 	andi	$r13,$r12,0x80
1c001084:	44002da0 	bnez	$r13,44(0x2c) # 1c0010b0 <exint_label>
1c001088:	0360018d 	andi	$r13,$r12,0x800
1c00108c:	44002da0 	bnez	$r13,44(0x2c) # 1c0010b8 <timer_label>

1c001090 <wake_label>:
wake_label():
1c001090:	543c2800 	bl	15400(0x3c28) # 1c004cb8 <TIMER_WAKE_INT>
1c001094:	50003c00 	b	60(0x3c) # 1c0010d0 <exception_exit>

1c001098 <touch_label>:
touch_label():
1c001098:	543c7000 	bl	15472(0x3c70) # 1c004d08 <TOUCH>
1c00109c:	50003400 	b	52(0x34) # 1c0010d0 <exception_exit>

1c0010a0 <uart2_label>:
uart2_label():
1c0010a0:	543cfc00 	bl	15612(0x3cfc) # 1c004d9c <UART2_INT>
1c0010a4:	50002c00 	b	44(0x2c) # 1c0010d0 <exception_exit>

1c0010a8 <bcc_label>:
bcc_label():
1c0010a8:	543d3000 	bl	15664(0x3d30) # 1c004dd8 <BAT_FAIL>
1c0010ac:	50002400 	b	36(0x24) # 1c0010d0 <exception_exit>

1c0010b0 <exint_label>:
exint_label():
1c0010b0:	543b5000 	bl	15184(0x3b50) # 1c004c00 <ext_handler>
1c0010b4:	50001c00 	b	28(0x1c) # 1c0010d0 <exception_exit>

1c0010b8 <timer_label>:
timer_label():
1c0010b8:	5440b400 	bl	16564(0x40b4) # 1c00516c <TIMER_HANDLER>
1c0010bc:	50001400 	b	20(0x14) # 1c0010d0 <exception_exit>

1c0010c0 <exception_core_check>:
exception_core_check():
1c0010c0:	0341018d 	andi	$r13,$r12,0x40
1c0010c4:	40000da0 	beqz	$r13,12(0xc) # 1c0010d0 <exception_exit>
1c0010c8:	543de800 	bl	15848(0x3de8) # 1c004eb0 <intc_handler>
1c0010cc:	50000400 	b	4(0x4) # 1c0010d0 <exception_exit>

1c0010d0 <exception_exit>:
exception_exit():
1c0010d0:	15000055 	lu12i.w	$r21,-524286(0x80002)
1c0010d4:	28bff2ac 	ld.w	$r12,$r21,-4(0xffc)
1c0010d8:	28bfe2ad 	ld.w	$r13,$r21,-8(0xff8)
1c0010dc:	28bfd2ae 	ld.w	$r14,$r21,-12(0xff4)
1c0010e0:	28bfc2af 	ld.w	$r15,$r21,-16(0xff0)
1c0010e4:	28bfb2b0 	ld.w	$r16,$r21,-20(0xfec)
1c0010e8:	28bfa2b1 	ld.w	$r17,$r21,-24(0xfe8)
1c0010ec:	28bf92b2 	ld.w	$r18,$r21,-28(0xfe4)
1c0010f0:	28bf82b3 	ld.w	$r19,$r21,-32(0xfe0)
1c0010f4:	28bf72b4 	ld.w	$r20,$r21,-36(0xfdc)
1c0010f8:	28bed2a4 	ld.w	$r4,$r21,-76(0xfb4)
1c0010fc:	28bec2a5 	ld.w	$r5,$r21,-80(0xfb0)
1c001100:	28beb2a6 	ld.w	$r6,$r21,-84(0xfac)
1c001104:	28bea2a7 	ld.w	$r7,$r21,-88(0xfa8)
1c001108:	28be92a8 	ld.w	$r8,$r21,-92(0xfa4)
1c00110c:	28be82a9 	ld.w	$r9,$r21,-96(0xfa0)
1c001110:	28be72aa 	ld.w	$r10,$r21,-100(0xf9c)
1c001114:	28be62ab 	ld.w	$r11,$r21,-104(0xf98)
1c001118:	28be52a1 	ld.w	$r1,$r21,-108(0xf94)
1c00111c:	28be42a3 	ld.w	$r3,$r21,-112(0xf90)
1c001120:	0400c415 	csrrd	$r21,0x31
1c001124:	06483800 	ertn

1c001128 <serial_out>:
serial_out():
1c001128:	157fd008 	lu12i.w	$r8,-262528(0xbfe80)
1c00112c:	2a001508 	ld.bu	$r8,$r8,5(0x5)
1c001130:	03408108 	andi	$r8,$r8,0x20
1c001134:	43fff51f 	beqz	$r8,-12(0x7ffff4) # 1c001128 <serial_out>
1c001138:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c00113c:	29000184 	st.b	$r4,$r12,0
1c001140:	4c000020 	jirl	$r0,$r1,0

1c001144 <outputaddr>:
outputaddr():
1c001144:	02bff063 	addi.w	$r3,$r3,-4(0xffc)
1c001148:	29800061 	st.w	$r1,$r3,0
1c00114c:	1cc80006 	pcaddu12i	$r6,409600(0x64000)
1c001150:	28bae0c6 	ld.w	$r6,$r6,-328(0xeb8)
1c001154:	15e0000d 	lu12i.w	$r13,-65536(0xf0000)
1c001158:	0380200e 	ori	$r14,$r0,0x8
1c00115c:	0380700f 	ori	$r15,$r0,0x1c
1c001160:	03800085 	ori	$r5,$r4,0x0
1c001164:	58002dc0 	beq	$r14,$r0,44(0x2c) # 1c001190 <outputaddr+0x4c>
1c001168:	0014b4ac 	and	$r12,$r5,$r13
1c00116c:	0017bd8c 	srl.w	$r12,$r12,$r15
1c001170:	0010198c 	add.w	$r12,$r12,$r6
1c001174:	2a000190 	ld.bu	$r16,$r12,0
1c001178:	03800204 	ori	$r4,$r16,0x0
1c00117c:	57ffafff 	bl	-84(0xfffffac) # 1c001128 <serial_out>
1c001180:	004491ad 	srli.w	$r13,$r13,0x4
1c001184:	02bff1ef 	addi.w	$r15,$r15,-4(0xffc)
1c001188:	02bffdce 	addi.w	$r14,$r14,-1(0xfff)
1c00118c:	53ffdbff 	b	-40(0xfffffd8) # 1c001164 <outputaddr+0x20>
1c001190:	03802804 	ori	$r4,$r0,0xa
1c001194:	57ff97ff 	bl	-108(0xfffff94) # 1c001128 <serial_out>
1c001198:	28800061 	ld.w	$r1,$r3,0
1c00119c:	02801063 	addi.w	$r3,$r3,4(0x4)
1c0011a0:	4c000020 	jirl	$r0,$r1,0

1c0011a4 <outputstring>:
outputstring():
1c0011a4:	00150089 	move	$r9,$r4
1c0011a8:	2a00012c 	ld.bu	$r12,$r9,0
1c0011ac:	58002580 	beq	$r12,$r0,36(0x24) # 1c0011d0 <outputstring+0x2c>
1c0011b0:	157fd008 	lu12i.w	$r8,-262528(0xbfe80)
1c0011b4:	2a001508 	ld.bu	$r8,$r8,5(0x5)
1c0011b8:	03408108 	andi	$r8,$r8,0x20
1c0011bc:	43fff51f 	beqz	$r8,-12(0x7ffff4) # 1c0011b0 <outputstring+0xc>
1c0011c0:	157fd007 	lu12i.w	$r7,-262528(0xbfe80)
1c0011c4:	290000ec 	st.b	$r12,$r7,0
1c0011c8:	02800529 	addi.w	$r9,$r9,1(0x1)
1c0011cc:	53ffdfff 	b	-36(0xfffffdc) # 1c0011a8 <outputstring+0x4>
1c0011d0:	157fd008 	lu12i.w	$r8,-262528(0xbfe80)
1c0011d4:	2a001508 	ld.bu	$r8,$r8,5(0x5)
1c0011d8:	03410108 	andi	$r8,$r8,0x40
1c0011dc:	43fff51f 	beqz	$r8,-12(0x7ffff4) # 1c0011d0 <outputstring+0x2c>
1c0011e0:	4c000020 	jirl	$r0,$r1,0

1c0011e4 <cpu_sleep>:
cpu_sleep():
1c0011e4:	0400c435 	csrwr	$r21,0x31
1c0011e8:	15000055 	lu12i.w	$r21,-524286(0x80002)
1c0011ec:	29bff2ac 	st.w	$r12,$r21,-4(0xffc)
1c0011f0:	29bfe2ad 	st.w	$r13,$r21,-8(0xff8)
1c0011f4:	29bfd2ae 	st.w	$r14,$r21,-12(0xff4)
1c0011f8:	29bfc2af 	st.w	$r15,$r21,-16(0xff0)
1c0011fc:	29bfb2b0 	st.w	$r16,$r21,-20(0xfec)
1c001200:	29bfa2b1 	st.w	$r17,$r21,-24(0xfe8)
1c001204:	29bf92b2 	st.w	$r18,$r21,-28(0xfe4)
1c001208:	29bf82b3 	st.w	$r19,$r21,-32(0xfe0)
1c00120c:	29bf72b4 	st.w	$r20,$r21,-36(0xfdc)
1c001210:	29bf62b7 	st.w	$r23,$r21,-40(0xfd8)
1c001214:	29bf52b8 	st.w	$r24,$r21,-44(0xfd4)
1c001218:	29bf42b9 	st.w	$r25,$r21,-48(0xfd0)
1c00121c:	29bf32ba 	st.w	$r26,$r21,-52(0xfcc)
1c001220:	29bf22bb 	st.w	$r27,$r21,-56(0xfc8)
1c001224:	29bf12bc 	st.w	$r28,$r21,-60(0xfc4)
1c001228:	29bf02bd 	st.w	$r29,$r21,-64(0xfc0)
1c00122c:	29bef2be 	st.w	$r30,$r21,-68(0xfbc)
1c001230:	29bee2bf 	st.w	$r31,$r21,-72(0xfb8)
1c001234:	29bed2a4 	st.w	$r4,$r21,-76(0xfb4)
1c001238:	29bec2a5 	st.w	$r5,$r21,-80(0xfb0)
1c00123c:	29beb2a6 	st.w	$r6,$r21,-84(0xfac)
1c001240:	29bea2a7 	st.w	$r7,$r21,-88(0xfa8)
1c001244:	29be92a8 	st.w	$r8,$r21,-92(0xfa4)
1c001248:	29be82a9 	st.w	$r9,$r21,-96(0xfa0)
1c00124c:	29be72aa 	st.w	$r10,$r21,-100(0xf9c)
1c001250:	29be62ab 	st.w	$r11,$r21,-104(0xf98)
1c001254:	29be52a1 	st.w	$r1,$r21,-108(0xf94)
1c001258:	29be42a3 	st.w	$r3,$r21,-112(0xf90)
1c00125c:	29be32a2 	st.w	$r2,$r21,-116(0xf8c)
1c001260:	29be22b6 	st.w	$r22,$r21,-120(0xf88)
1c001264:	028002ac 	addi.w	$r12,$r21,0
1c001268:	0400c415 	csrrd	$r21,0x31
1c00126c:	29be1195 	st.w	$r21,$r12,-124(0xf84)
1c001270:	38720000 	dbar	0x0
1c001274:	157fd60d 	lu12i.w	$r13,-262480(0xbfeb0)
1c001278:	2880f1ac 	ld.w	$r12,$r13,60(0x3c)
1c00127c:	0340058c 	andi	$r12,$r12,0x1
1c001280:	43fff99f 	beqz	$r12,-8(0x7ffff8) # 1c001278 <cpu_sleep+0x94>
1c001284:	2980f1ac 	st.w	$r12,$r13,60(0x3c)
1c001288:	06488000 	idle	0x0

1c00128c <wakeup_reset>:
wakeup_reset():
1c00128c:	1cc80004 	pcaddu12i	$r4,409600(0x64000)
1c001290:	28b6c084 	ld.w	$r4,$r4,-592(0xdb0)
1c001294:	57ff13ff 	bl	-240(0xfffff10) # 1c0011a4 <outputstring>
1c001298:	15000055 	lu12i.w	$r21,-524286(0x80002)
1c00129c:	28bff2ac 	ld.w	$r12,$r21,-4(0xffc)
1c0012a0:	28bfe2ad 	ld.w	$r13,$r21,-8(0xff8)
1c0012a4:	28bfd2ae 	ld.w	$r14,$r21,-12(0xff4)
1c0012a8:	28bfc2af 	ld.w	$r15,$r21,-16(0xff0)
1c0012ac:	28bfb2b0 	ld.w	$r16,$r21,-20(0xfec)
1c0012b0:	28bfa2b1 	ld.w	$r17,$r21,-24(0xfe8)
1c0012b4:	28bf92b2 	ld.w	$r18,$r21,-28(0xfe4)
1c0012b8:	28bf82b3 	ld.w	$r19,$r21,-32(0xfe0)
1c0012bc:	28bf72b4 	ld.w	$r20,$r21,-36(0xfdc)
1c0012c0:	28bf62b7 	ld.w	$r23,$r21,-40(0xfd8)
1c0012c4:	28bf52b8 	ld.w	$r24,$r21,-44(0xfd4)
1c0012c8:	28bf42b9 	ld.w	$r25,$r21,-48(0xfd0)
1c0012cc:	28bf32ba 	ld.w	$r26,$r21,-52(0xfcc)
1c0012d0:	28bf22bb 	ld.w	$r27,$r21,-56(0xfc8)
1c0012d4:	28bf12bc 	ld.w	$r28,$r21,-60(0xfc4)
1c0012d8:	28bf02bd 	ld.w	$r29,$r21,-64(0xfc0)
1c0012dc:	28bef2be 	ld.w	$r30,$r21,-68(0xfbc)
1c0012e0:	28bee2bf 	ld.w	$r31,$r21,-72(0xfb8)
1c0012e4:	28bed2a4 	ld.w	$r4,$r21,-76(0xfb4)
1c0012e8:	28bec2a5 	ld.w	$r5,$r21,-80(0xfb0)
1c0012ec:	28beb2a6 	ld.w	$r6,$r21,-84(0xfac)
1c0012f0:	28bea2a7 	ld.w	$r7,$r21,-88(0xfa8)
1c0012f4:	28be92a8 	ld.w	$r8,$r21,-92(0xfa4)
1c0012f8:	28be82a9 	ld.w	$r9,$r21,-96(0xfa0)
1c0012fc:	28be72aa 	ld.w	$r10,$r21,-100(0xf9c)
1c001300:	28be62ab 	ld.w	$r11,$r21,-104(0xf98)
1c001304:	28be52a1 	ld.w	$r1,$r21,-108(0xf94)
1c001308:	28be42a3 	ld.w	$r3,$r21,-112(0xf90)
1c00130c:	28be32a2 	ld.w	$r2,$r21,-116(0xf8c)
1c001310:	28be22b6 	ld.w	$r22,$r21,-120(0xf88)
1c001314:	28be12b5 	ld.w	$r21,$r21,-124(0xf84)
1c001318:	0400c42c 	csrwr	$r12,0x31
1c00131c:	0380100c 	ori	$r12,$r0,0x4
1c001320:	0400018c 	csrxchg	$r12,$r12,0x0
1c001324:	0400c40c 	csrrd	$r12,0x31
1c001328:	4c000020 	jirl	$r0,$r1,0

1c00132c <GPIOInit>:
GPIOInit():
1c00132c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c001330:	29803061 	st.w	$r1,$r3,12(0xc)
1c001334:	29802076 	st.w	$r22,$r3,8(0x8)
1c001338:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00133c:	02800406 	addi.w	$r6,$r0,1(0x1)
1c001340:	140001ec 	lu12i.w	$r12,15(0xf)
1c001344:	03bffd85 	ori	$r5,$r12,0xfff
1c001348:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00134c:	03804184 	ori	$r4,$r12,0x10
1c001350:	54017000 	bl	368(0x170) # 1c0014c0 <AFIO_RemapConfig>
1c001354:	02800406 	addi.w	$r6,$r0,1(0x1)
1c001358:	140001ec 	lu12i.w	$r12,15(0xf)
1c00135c:	03bffd85 	ori	$r5,$r12,0xfff
1c001360:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001364:	03805184 	ori	$r4,$r12,0x14
1c001368:	54015800 	bl	344(0x158) # 1c0014c0 <AFIO_RemapConfig>
1c00136c:	02800406 	addi.w	$r6,$r0,1(0x1)
1c001370:	140001ec 	lu12i.w	$r12,15(0xf)
1c001374:	03bcfd85 	ori	$r5,$r12,0xf3f
1c001378:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00137c:	03806184 	ori	$r4,$r12,0x18
1c001380:	54014000 	bl	320(0x140) # 1c0014c0 <AFIO_RemapConfig>
1c001384:	02800806 	addi.w	$r6,$r0,2(0x2)
1c001388:	02830005 	addi.w	$r5,$r0,192(0xc0)
1c00138c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001390:	03806184 	ori	$r4,$r12,0x18
1c001394:	54012c00 	bl	300(0x12c) # 1c0014c0 <AFIO_RemapConfig>
1c001398:	02800406 	addi.w	$r6,$r0,1(0x1)
1c00139c:	140001ec 	lu12i.w	$r12,15(0xf)
1c0013a0:	03bffd85 	ori	$r5,$r12,0xfff
1c0013a4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0013a8:	03807184 	ori	$r4,$r12,0x1c
1c0013ac:	54011400 	bl	276(0x114) # 1c0014c0 <AFIO_RemapConfig>
1c0013b0:	03400000 	andi	$r0,$r0,0x0
1c0013b4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0013b8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0013bc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0013c0:	4c000020 	jirl	$r0,$r1,0

1c0013c4 <bsp_init>:
bsp_init():
1c0013c4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0013c8:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0013cc:	29806076 	st.w	$r22,$r3,24(0x18)
1c0013d0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0013d4:	541e0000 	bl	7680(0x1e00) # 1c0031d4 <DisableInt>
1c0013d8:	541d2800 	bl	7464(0x1d28) # 1c003100 <SystemClockInit>
1c0013dc:	57ff53ff 	bl	-176(0xfffff50) # 1c00132c <GPIOInit>
1c0013e0:	54250000 	bl	9472(0x2500) # 1c0038e0 <WdgInit>
1c0013e4:	02802004 	addi.w	$r4,$r0,8(0x8)
1c0013e8:	54244000 	bl	9280(0x2440) # 1c003828 <WDG_SetWatchDog>
1c0013ec:	1400038c 	lu12i.w	$r12,28(0x1c)
1c0013f0:	03880184 	ori	$r4,$r12,0x200
1c0013f4:	54170c00 	bl	5900(0x170c) # 1c002b00 <Uart1_init>
1c0013f8:	541fd000 	bl	8144(0x1fd0) # 1c0033c8 <ls1x_logo>
1c0013fc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001400:	0380118c 	ori	$r12,$r12,0x4
1c001404:	2880018e 	ld.w	$r14,$r12,0
1c001408:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00140c:	0380118c 	ori	$r12,$r12,0x4
1c001410:	1404000d 	lu12i.w	$r13,8192(0x2000)
1c001414:	001535cd 	or	$r13,$r14,$r13
1c001418:	2980018d 	st.w	$r13,$r12,0
1c00141c:	541ddc00 	bl	7644(0x1ddc) # 1c0031f8 <EnableInt>
1c001420:	54207000 	bl	8304(0x2070) # 1c003490 <open_count>
1c001424:	02801804 	addi.w	$r4,$r0,6(0x6)
1c001428:	541e3800 	bl	7736(0x1e38) # 1c003260 <Wake_Set>
1c00142c:	54248800 	bl	9352(0x2488) # 1c0038b4 <WDG_DogFeed>
1c001430:	541edc00 	bl	7900(0x1edc) # 1c00330c <PMU_GetRstRrc>
1c001434:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c001438:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00143c:	44003180 	bnez	$r12,48(0x30) # 1c00146c <bsp_init+0xa8>
1c001440:	1c0000c4 	pcaddu12i	$r4,6(0x6)
1c001444:	0286f084 	addi.w	$r4,$r4,444(0x1bc)
1c001448:	54074c00 	bl	1868(0x74c) # 1c001b94 <myprintf>
1c00144c:	541f2c00 	bl	7980(0x1f2c) # 1c003378 <PMU_GetBootSpiStatus>
1c001450:	0015008c 	move	$r12,$r4
1c001454:	40001180 	beqz	$r12,16(0x10) # 1c001464 <bsp_init+0xa0>
1c001458:	1c0000c4 	pcaddu12i	$r4,6(0x6)
1c00145c:	0286d084 	addi.w	$r4,$r4,436(0x1b4)
1c001460:	54073400 	bl	1844(0x734) # 1c001b94 <myprintf>
1c001464:	54576800 	bl	22376(0x5768) # 1c006bcc <main>
1c001468:	50004000 	b	64(0x40) # 1c0014a8 <bsp_init+0xe4>
1c00146c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001470:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001474:	5c0019ac 	bne	$r13,$r12,24(0x18) # 1c00148c <bsp_init+0xc8>
1c001478:	1c0000c4 	pcaddu12i	$r4,6(0x6)
1c00147c:	02868084 	addi.w	$r4,$r4,416(0x1a0)
1c001480:	54071400 	bl	1812(0x714) # 1c001b94 <myprintf>
1c001484:	54574800 	bl	22344(0x5748) # 1c006bcc <main>
1c001488:	50002000 	b	32(0x20) # 1c0014a8 <bsp_init+0xe4>
1c00148c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001490:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c001494:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c0014a8 <bsp_init+0xe4>
1c001498:	1c0000c4 	pcaddu12i	$r4,6(0x6)
1c00149c:	02864084 	addi.w	$r4,$r4,400(0x190)
1c0014a0:	5406f400 	bl	1780(0x6f4) # 1c001b94 <myprintf>
1c0014a4:	57fd43ff 	bl	-704(0xffffd40) # 1c0011e4 <cpu_sleep>
1c0014a8:	0015000c 	move	$r12,$r0
1c0014ac:	00150184 	move	$r4,$r12
1c0014b0:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0014b4:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0014b8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0014bc:	4c000020 	jirl	$r0,$r1,0

1c0014c0 <AFIO_RemapConfig>:
AFIO_RemapConfig():
1c0014c0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0014c4:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c0014c8:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0014cc:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0014d0:	001500ac 	move	$r12,$r5
1c0014d4:	29bf52c6 	st.w	$r6,$r22,-44(0xfd4)
1c0014d8:	297f6acc 	st.h	$r12,$r22,-38(0xfda)
1c0014dc:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c0014e0:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0014e4:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c0014e8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0014ec:	2880018c 	ld.w	$r12,$r12,0
1c0014f0:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0014f4:	293faec0 	st.b	$r0,$r22,-21(0xfeb)
1c0014f8:	50006c00 	b	108(0x6c) # 1c001564 <AFIO_RemapConfig+0xa4>
1c0014fc:	2a7f6acd 	ld.hu	$r13,$r22,-38(0xfda)
1c001500:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c001504:	001831ac 	sra.w	$r12,$r13,$r12
1c001508:	0340058c 	andi	$r12,$r12,0x1
1c00150c:	40004d80 	beqz	$r12,76(0x4c) # 1c001558 <AFIO_RemapConfig+0x98>
1c001510:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c001514:	0040858c 	slli.w	$r12,$r12,0x1
1c001518:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c00151c:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c001520:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c001524:	001731ac 	sll.w	$r12,$r13,$r12
1c001528:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c00152c:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c001530:	0014300c 	nor	$r12,$r0,$r12
1c001534:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001538:	0014b1ac 	and	$r12,$r13,$r12
1c00153c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001540:	28bf52cd 	ld.w	$r13,$r22,-44(0xfd4)
1c001544:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c001548:	001731ac 	sll.w	$r12,$r13,$r12
1c00154c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001550:	001531ac 	or	$r12,$r13,$r12
1c001554:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001558:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c00155c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001560:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c001564:	2a3faecd 	ld.bu	$r13,$r22,-21(0xfeb)
1c001568:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c00156c:	6fff918d 	bgeu	$r12,$r13,-112(0x3ff90) # 1c0014fc <AFIO_RemapConfig+0x3c>
1c001570:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001574:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001578:	2980018d 	st.w	$r13,$r12,0
1c00157c:	03400000 	andi	$r0,$r0,0x0
1c001580:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c001584:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001588:	4c000020 	jirl	$r0,$r1,0

1c00158c <gpio_get_pin>:
gpio_get_pin():
1c00158c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c001590:	29807076 	st.w	$r22,$r3,28(0x1c)
1c001594:	02808076 	addi.w	$r22,$r3,32(0x20)
1c001598:	0015008c 	move	$r12,$r4
1c00159c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0015a0:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0015a4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0015a8:	0382018c 	ori	$r12,$r12,0x80
1c0015ac:	001031ac 	add.w	$r12,$r13,$r12
1c0015b0:	29000180 	st.b	$r0,$r12,0
1c0015b4:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0015b8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0015bc:	0382018c 	ori	$r12,$r12,0x80
1c0015c0:	001031ac 	add.w	$r12,$r13,$r12
1c0015c4:	2a00018c 	ld.bu	$r12,$r12,0
1c0015c8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0015cc:	00150184 	move	$r4,$r12
1c0015d0:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0015d4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0015d8:	4c000020 	jirl	$r0,$r1,0

1c0015dc <gpio_write_pin>:
gpio_write_pin():
1c0015dc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0015e0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0015e4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0015e8:	0015008c 	move	$r12,$r4
1c0015ec:	001500ad 	move	$r13,$r5
1c0015f0:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0015f4:	001501ac 	move	$r12,$r13
1c0015f8:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c0015fc:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c001600:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001604:	5c0025ac 	bne	$r13,$r12,36(0x24) # 1c001628 <gpio_write_pin+0x4c>
1c001608:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00160c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001610:	0382018c 	ori	$r12,$r12,0x80
1c001614:	001031ac 	add.w	$r12,$r13,$r12
1c001618:	0015018d 	move	$r13,$r12
1c00161c:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c001620:	290001ac 	st.b	$r12,$r13,0
1c001624:	50002000 	b	32(0x20) # 1c001644 <gpio_write_pin+0x68>
1c001628:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00162c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001630:	0382018c 	ori	$r12,$r12,0x80
1c001634:	001031ac 	add.w	$r12,$r13,$r12
1c001638:	0015018d 	move	$r13,$r12
1c00163c:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c001640:	290001ac 	st.b	$r12,$r13,0
1c001644:	03400000 	andi	$r0,$r0,0x0
1c001648:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c00164c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c001650:	4c000020 	jirl	$r0,$r1,0

1c001654 <gpio_pin_remap>:
gpio_pin_remap():
1c001654:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001658:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c00165c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c001660:	0015008c 	move	$r12,$r4
1c001664:	001500ad 	move	$r13,$r5
1c001668:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c00166c:	001501ac 	move	$r12,$r13
1c001670:	293f7acc 	st.b	$r12,$r22,-34(0xfde)
1c001674:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c001678:	0044918c 	srli.w	$r12,$r12,0x4
1c00167c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001680:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001684:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c001688:	03403d8c 	andi	$r12,$r12,0xf
1c00168c:	0040858c 	slli.w	$r12,$r12,0x1
1c001690:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001694:	2a3f7ecd 	ld.bu	$r13,$r22,-33(0xfdf)
1c001698:	0280fc0c 	addi.w	$r12,$r0,63(0x3f)
1c00169c:	6801b58d 	bltu	$r12,$r13,436(0x1b4) # 1c001850 <gpio_pin_remap+0x1fc>
1c0016a0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0016a4:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0016a8:	580089ac 	beq	$r13,$r12,136(0x88) # 1c001730 <gpio_pin_remap+0xdc>
1c0016ac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0016b0:	40002180 	beqz	$r12,32(0x20) # 1c0016d0 <gpio_pin_remap+0x7c>
1c0016b4:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0016b8:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c0016bc:	5800d5ac 	beq	$r13,$r12,212(0xd4) # 1c001790 <gpio_pin_remap+0x13c>
1c0016c0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0016c4:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c0016c8:	580129ac 	beq	$r13,$r12,296(0x128) # 1c0017f0 <gpio_pin_remap+0x19c>
1c0016cc:	50018800 	b	392(0x188) # 1c001854 <gpio_pin_remap+0x200>
1c0016d0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0016d4:	0380418c 	ori	$r12,$r12,0x10
1c0016d8:	2880018d 	ld.w	$r13,$r12,0
1c0016dc:	02800c0e 	addi.w	$r14,$r0,3(0x3)
1c0016e0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0016e4:	001731cc 	sll.w	$r12,$r14,$r12
1c0016e8:	0014300c 	nor	$r12,$r0,$r12
1c0016ec:	0015018e 	move	$r14,$r12
1c0016f0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0016f4:	0380418c 	ori	$r12,$r12,0x10
1c0016f8:	0014b9ad 	and	$r13,$r13,$r14
1c0016fc:	2980018d 	st.w	$r13,$r12,0
1c001700:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001704:	0380418c 	ori	$r12,$r12,0x10
1c001708:	2880018d 	ld.w	$r13,$r12,0
1c00170c:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c001710:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001714:	001731cc 	sll.w	$r12,$r14,$r12
1c001718:	0015018e 	move	$r14,$r12
1c00171c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001720:	0380418c 	ori	$r12,$r12,0x10
1c001724:	001539ad 	or	$r13,$r13,$r14
1c001728:	2980018d 	st.w	$r13,$r12,0
1c00172c:	50012800 	b	296(0x128) # 1c001854 <gpio_pin_remap+0x200>
1c001730:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001734:	0380518c 	ori	$r12,$r12,0x14
1c001738:	2880018d 	ld.w	$r13,$r12,0
1c00173c:	02800c0e 	addi.w	$r14,$r0,3(0x3)
1c001740:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001744:	001731cc 	sll.w	$r12,$r14,$r12
1c001748:	0014300c 	nor	$r12,$r0,$r12
1c00174c:	0015018e 	move	$r14,$r12
1c001750:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001754:	0380518c 	ori	$r12,$r12,0x14
1c001758:	0014b9ad 	and	$r13,$r13,$r14
1c00175c:	2980018d 	st.w	$r13,$r12,0
1c001760:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001764:	0380518c 	ori	$r12,$r12,0x14
1c001768:	2880018d 	ld.w	$r13,$r12,0
1c00176c:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c001770:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001774:	001731cc 	sll.w	$r12,$r14,$r12
1c001778:	0015018e 	move	$r14,$r12
1c00177c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001780:	0380518c 	ori	$r12,$r12,0x14
1c001784:	001539ad 	or	$r13,$r13,$r14
1c001788:	2980018d 	st.w	$r13,$r12,0
1c00178c:	5000c800 	b	200(0xc8) # 1c001854 <gpio_pin_remap+0x200>
1c001790:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001794:	0380618c 	ori	$r12,$r12,0x18
1c001798:	2880018d 	ld.w	$r13,$r12,0
1c00179c:	02800c0e 	addi.w	$r14,$r0,3(0x3)
1c0017a0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0017a4:	001731cc 	sll.w	$r12,$r14,$r12
1c0017a8:	0014300c 	nor	$r12,$r0,$r12
1c0017ac:	0015018e 	move	$r14,$r12
1c0017b0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0017b4:	0380618c 	ori	$r12,$r12,0x18
1c0017b8:	0014b9ad 	and	$r13,$r13,$r14
1c0017bc:	2980018d 	st.w	$r13,$r12,0
1c0017c0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0017c4:	0380618c 	ori	$r12,$r12,0x18
1c0017c8:	2880018d 	ld.w	$r13,$r12,0
1c0017cc:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c0017d0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0017d4:	001731cc 	sll.w	$r12,$r14,$r12
1c0017d8:	0015018e 	move	$r14,$r12
1c0017dc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0017e0:	0380618c 	ori	$r12,$r12,0x18
1c0017e4:	001539ad 	or	$r13,$r13,$r14
1c0017e8:	2980018d 	st.w	$r13,$r12,0
1c0017ec:	50006800 	b	104(0x68) # 1c001854 <gpio_pin_remap+0x200>
1c0017f0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0017f4:	0380718c 	ori	$r12,$r12,0x1c
1c0017f8:	2880018d 	ld.w	$r13,$r12,0
1c0017fc:	02800c0e 	addi.w	$r14,$r0,3(0x3)
1c001800:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001804:	001731cc 	sll.w	$r12,$r14,$r12
1c001808:	0014300c 	nor	$r12,$r0,$r12
1c00180c:	0015018e 	move	$r14,$r12
1c001810:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001814:	0380718c 	ori	$r12,$r12,0x1c
1c001818:	0014b9ad 	and	$r13,$r13,$r14
1c00181c:	2980018d 	st.w	$r13,$r12,0
1c001820:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001824:	0380718c 	ori	$r12,$r12,0x1c
1c001828:	2880018d 	ld.w	$r13,$r12,0
1c00182c:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c001830:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001834:	001731cc 	sll.w	$r12,$r14,$r12
1c001838:	0015018e 	move	$r14,$r12
1c00183c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001840:	0380718c 	ori	$r12,$r12,0x1c
1c001844:	001539ad 	or	$r13,$r13,$r14
1c001848:	2980018d 	st.w	$r13,$r12,0
1c00184c:	50000800 	b	8(0x8) # 1c001854 <gpio_pin_remap+0x200>
1c001850:	03400000 	andi	$r0,$r0,0x0
1c001854:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c001858:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00185c:	4c000020 	jirl	$r0,$r1,0

1c001860 <gpio_set_direction>:
gpio_set_direction():
1c001860:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001864:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c001868:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00186c:	0015008c 	move	$r12,$r4
1c001870:	001500ad 	move	$r13,$r5
1c001874:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c001878:	001501ac 	move	$r12,$r13
1c00187c:	293f7acc 	st.b	$r12,$r22,-34(0xfde)
1c001880:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c001884:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001888:	2a3f7ecd 	ld.bu	$r13,$r22,-33(0xfdf)
1c00188c:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c001890:	6800658d 	bltu	$r12,$r13,100(0x64) # 1c0018f4 <gpio_set_direction+0x94>
1c001894:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001898:	0381018c 	ori	$r12,$r12,0x40
1c00189c:	2880018d 	ld.w	$r13,$r12,0
1c0018a0:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c0018a4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0018a8:	001731cc 	sll.w	$r12,$r14,$r12
1c0018ac:	0014300c 	nor	$r12,$r0,$r12
1c0018b0:	0015018e 	move	$r14,$r12
1c0018b4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0018b8:	0381018c 	ori	$r12,$r12,0x40
1c0018bc:	0014b9ad 	and	$r13,$r13,$r14
1c0018c0:	2980018d 	st.w	$r13,$r12,0
1c0018c4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0018c8:	0381018c 	ori	$r12,$r12,0x40
1c0018cc:	2880018d 	ld.w	$r13,$r12,0
1c0018d0:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c0018d4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0018d8:	001731cc 	sll.w	$r12,$r14,$r12
1c0018dc:	0015018e 	move	$r14,$r12
1c0018e0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0018e4:	0381018c 	ori	$r12,$r12,0x40
1c0018e8:	001539ad 	or	$r13,$r13,$r14
1c0018ec:	2980018d 	st.w	$r13,$r12,0
1c0018f0:	50008c00 	b	140(0x8c) # 1c00197c <gpio_set_direction+0x11c>
1c0018f4:	2a3f7ecd 	ld.bu	$r13,$r22,-33(0xfdf)
1c0018f8:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c0018fc:	6c007d8d 	bgeu	$r12,$r13,124(0x7c) # 1c001978 <gpio_set_direction+0x118>
1c001900:	2a3f7ecd 	ld.bu	$r13,$r22,-33(0xfdf)
1c001904:	0281000c 	addi.w	$r12,$r0,64(0x40)
1c001908:	6800718d 	bltu	$r12,$r13,112(0x70) # 1c001978 <gpio_set_direction+0x118>
1c00190c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001910:	02bf818c 	addi.w	$r12,$r12,-32(0xfe0)
1c001914:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001918:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00191c:	0381418c 	ori	$r12,$r12,0x50
1c001920:	2880018d 	ld.w	$r13,$r12,0
1c001924:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c001928:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00192c:	001731cc 	sll.w	$r12,$r14,$r12
1c001930:	0014300c 	nor	$r12,$r0,$r12
1c001934:	0015018e 	move	$r14,$r12
1c001938:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00193c:	0381418c 	ori	$r12,$r12,0x50
1c001940:	0014b9ad 	and	$r13,$r13,$r14
1c001944:	2980018d 	st.w	$r13,$r12,0
1c001948:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00194c:	0381418c 	ori	$r12,$r12,0x50
1c001950:	2880018d 	ld.w	$r13,$r12,0
1c001954:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c001958:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00195c:	001731cc 	sll.w	$r12,$r14,$r12
1c001960:	0015018e 	move	$r14,$r12
1c001964:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001968:	0381418c 	ori	$r12,$r12,0x50
1c00196c:	001539ad 	or	$r13,$r13,$r14
1c001970:	2980018d 	st.w	$r13,$r12,0
1c001974:	50000800 	b	8(0x8) # 1c00197c <gpio_set_direction+0x11c>
1c001978:	03400000 	andi	$r0,$r0,0x0
1c00197c:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c001980:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001984:	4c000020 	jirl	$r0,$r1,0

1c001988 <myputchar>:
myputchar():
1c001988:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00198c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c001990:	29806076 	st.w	$r22,$r3,24(0x18)
1c001994:	02808076 	addi.w	$r22,$r3,32(0x20)
1c001998:	0015008c 	move	$r12,$r4
1c00199c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0019a0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0019a4:	00150185 	move	$r5,$r12
1c0019a8:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c0019ac:	540fe400 	bl	4068(0xfe4) # 1c002990 <UART_SendData>
1c0019b0:	03400000 	andi	$r0,$r0,0x0
1c0019b4:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0019b8:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0019bc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0019c0:	4c000020 	jirl	$r0,$r1,0

1c0019c4 <printbase>:
printbase():
1c0019c4:	02be4063 	addi.w	$r3,$r3,-112(0xf90)
1c0019c8:	2981b061 	st.w	$r1,$r3,108(0x6c)
1c0019cc:	2981a076 	st.w	$r22,$r3,104(0x68)
1c0019d0:	0281c076 	addi.w	$r22,$r3,112(0x70)
1c0019d4:	29be72c4 	st.w	$r4,$r22,-100(0xf9c)
1c0019d8:	29be62c5 	st.w	$r5,$r22,-104(0xf98)
1c0019dc:	29be52c6 	st.w	$r6,$r22,-108(0xf94)
1c0019e0:	29be42c7 	st.w	$r7,$r22,-112(0xf90)
1c0019e4:	28be42cc 	ld.w	$r12,$r22,-112(0xf90)
1c0019e8:	40002580 	beqz	$r12,36(0x24) # 1c001a0c <printbase+0x48>
1c0019ec:	28be72cc 	ld.w	$r12,$r22,-100(0xf9c)
1c0019f0:	64001d80 	bge	$r12,$r0,28(0x1c) # 1c001a0c <printbase+0x48>
1c0019f4:	28be72cc 	ld.w	$r12,$r22,-100(0xf9c)
1c0019f8:	0011300c 	sub.w	$r12,$r0,$r12
1c0019fc:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001a00:	0280b404 	addi.w	$r4,$r0,45(0x2d)
1c001a04:	57ff87ff 	bl	-124(0xfffff84) # 1c001988 <myputchar>
1c001a08:	50000c00 	b	12(0xc) # 1c001a14 <printbase+0x50>
1c001a0c:	28be72cc 	ld.w	$r12,$r22,-100(0xf9c)
1c001a10:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001a14:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c001a18:	50005000 	b	80(0x50) # 1c001a68 <printbase+0xa4>
1c001a1c:	28be52cc 	ld.w	$r12,$r22,-108(0xf94)
1c001a20:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c001a24:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c001a28:	5c000980 	bne	$r12,$r0,8(0x8) # 1c001a30 <printbase+0x6c>
1c001a2c:	002a0007 	break	0x7
1c001a30:	00005dcc 	ext.w.b	$r12,$r14
1c001a34:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001a38:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c001a3c:	001035cd 	add.w	$r13,$r14,$r13
1c001a40:	293ec1ac 	st.b	$r12,$r13,-80(0xfb0)
1c001a44:	28be52cd 	ld.w	$r13,$r22,-108(0xf94)
1c001a48:	28bf92ce 	ld.w	$r14,$r22,-28(0xfe4)
1c001a4c:	002135cc 	div.wu	$r12,$r14,$r13
1c001a50:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c001a58 <printbase+0x94>
1c001a54:	002a0007 	break	0x7
1c001a58:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001a5c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001a60:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001a64:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001a68:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c001a6c:	47ffb19f 	bnez	$r12,-80(0x7fffb0) # 1c001a1c <printbase+0x58>
1c001a70:	28be62cc 	ld.w	$r12,$r22,-104(0xf98)
1c001a74:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001a78:	28bfb2ce 	ld.w	$r14,$r22,-20(0xfec)
1c001a7c:	001231ad 	slt	$r13,$r13,$r12
1c001a80:	0013b5ce 	masknez	$r14,$r14,$r13
1c001a84:	0013358c 	maskeqz	$r12,$r12,$r13
1c001a88:	001531cc 	or	$r12,$r14,$r12
1c001a8c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001a90:	50007400 	b	116(0x74) # 1c001b04 <printbase+0x140>
1c001a94:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c001a98:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001a9c:	60001d8d 	blt	$r12,$r13,28(0x1c) # 1c001ab8 <printbase+0xf4>
1c001aa0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001aa4:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c001aa8:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c001aac:	001031ac 	add.w	$r12,$r13,$r12
1c001ab0:	283ec18c 	ld.b	$r12,$r12,-80(0xfb0)
1c001ab4:	50000800 	b	8(0x8) # 1c001abc <printbase+0xf8>
1c001ab8:	0015000c 	move	$r12,$r0
1c001abc:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c001ac0:	28bf82cd 	ld.w	$r13,$r22,-32(0xfe0)
1c001ac4:	0280240c 	addi.w	$r12,$r0,9(0x9)
1c001ac8:	6000198d 	blt	$r12,$r13,24(0x18) # 1c001ae0 <printbase+0x11c>
1c001acc:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c001ad0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001ad4:	0280c18c 	addi.w	$r12,$r12,48(0x30)
1c001ad8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001adc:	50001400 	b	20(0x14) # 1c001af0 <printbase+0x12c>
1c001ae0:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c001ae4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001ae8:	02815d8c 	addi.w	$r12,$r12,87(0x57)
1c001aec:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001af0:	00150184 	move	$r4,$r12
1c001af4:	57fe97ff 	bl	-364(0xffffe94) # 1c001988 <myputchar>
1c001af8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001afc:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c001b00:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001b04:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001b08:	63ff8c0c 	blt	$r0,$r12,-116(0x3ff8c) # 1c001a94 <printbase+0xd0>
1c001b0c:	0015000c 	move	$r12,$r0
1c001b10:	00150184 	move	$r4,$r12
1c001b14:	2881b061 	ld.w	$r1,$r3,108(0x6c)
1c001b18:	2881a076 	ld.w	$r22,$r3,104(0x68)
1c001b1c:	0281c063 	addi.w	$r3,$r3,112(0x70)
1c001b20:	4c000020 	jirl	$r0,$r1,0

1c001b24 <puts>:
puts():
1c001b24:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001b28:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c001b2c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c001b30:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c001b34:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c001b38:	50003000 	b	48(0x30) # 1c001b68 <puts+0x44>
1c001b3c:	283fbecd 	ld.b	$r13,$r22,-17(0xfef)
1c001b40:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c001b44:	5c000dac 	bne	$r13,$r12,12(0xc) # 1c001b50 <puts+0x2c>
1c001b48:	02803404 	addi.w	$r4,$r0,13(0xd)
1c001b4c:	57fe3fff 	bl	-452(0xffffe3c) # 1c001988 <myputchar>
1c001b50:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c001b54:	00150184 	move	$r4,$r12
1c001b58:	57fe33ff 	bl	-464(0xffffe30) # 1c001988 <myputchar>
1c001b5c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001b60:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001b64:	29bf72cc 	st.w	$r12,$r22,-36(0xfdc)
1c001b68:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001b6c:	2a00018c 	ld.bu	$r12,$r12,0
1c001b70:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c001b74:	283fbecc 	ld.b	$r12,$r22,-17(0xfef)
1c001b78:	47ffc59f 	bnez	$r12,-60(0x7fffc4) # 1c001b3c <puts+0x18>
1c001b7c:	0015000c 	move	$r12,$r0
1c001b80:	00150184 	move	$r4,$r12
1c001b84:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c001b88:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c001b8c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001b90:	4c000020 	jirl	$r0,$r1,0

1c001b94 <myprintf>:
myprintf():
1c001b94:	02be8063 	addi.w	$r3,$r3,-96(0xfa0)
1c001b98:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c001b9c:	2980e076 	st.w	$r22,$r3,56(0x38)
1c001ba0:	02810076 	addi.w	$r22,$r3,64(0x40)
1c001ba4:	29bf32c4 	st.w	$r4,$r22,-52(0xfcc)
1c001ba8:	298012c5 	st.w	$r5,$r22,4(0x4)
1c001bac:	298022c6 	st.w	$r6,$r22,8(0x8)
1c001bb0:	298032c7 	st.w	$r7,$r22,12(0xc)
1c001bb4:	298042c8 	st.w	$r8,$r22,16(0x10)
1c001bb8:	298052c9 	st.w	$r9,$r22,20(0x14)
1c001bbc:	298062ca 	st.w	$r10,$r22,24(0x18)
1c001bc0:	298072cb 	st.w	$r11,$r22,28(0x1c)
1c001bc4:	028082cc 	addi.w	$r12,$r22,32(0x20)
1c001bc8:	02bf918c 	addi.w	$r12,$r12,-28(0xfe4)
1c001bcc:	29bf72cc 	st.w	$r12,$r22,-36(0xfdc)
1c001bd0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001bd4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001bd8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c001bdc:	50033000 	b	816(0x330) # 1c001f0c <myprintf+0x378>
1c001be0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001be4:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001be8:	001031ac 	add.w	$r12,$r13,$r12
1c001bec:	2a00018c 	ld.bu	$r12,$r12,0
1c001bf0:	293f8ecc 	st.b	$r12,$r22,-29(0xfe3)
1c001bf4:	283f8ecd 	ld.b	$r13,$r22,-29(0xfe3)
1c001bf8:	0280940c 	addi.w	$r12,$r0,37(0x25)
1c001bfc:	5c02e5ac 	bne	$r13,$r12,740(0x2e4) # 1c001ee0 <myprintf+0x34c>
1c001c00:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001c04:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001c08:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001c0c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001c10:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001c14:	001031ac 	add.w	$r12,$r13,$r12
1c001c18:	2800018c 	ld.b	$r12,$r12,0
1c001c1c:	02bf6d8c 	addi.w	$r12,$r12,-37(0xfdb)
1c001c20:	02814c0d 	addi.w	$r13,$r0,83(0x53)
1c001c24:	6802adac 	bltu	$r13,$r12,684(0x2ac) # 1c001ed0 <myprintf+0x33c>
1c001c28:	0040898d 	slli.w	$r13,$r12,0x2
1c001c2c:	1c0000cc 	pcaddu12i	$r12,6(0x6)
1c001c30:	02a8218c 	addi.w	$r12,$r12,-1528(0xa08)
1c001c34:	001031ac 	add.w	$r12,$r13,$r12
1c001c38:	2880018c 	ld.w	$r12,$r12,0
1c001c3c:	4c000180 	jirl	$r0,$r12,0
1c001c40:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001c44:	2880018c 	ld.w	$r12,$r12,0
1c001c48:	00150184 	move	$r4,$r12
1c001c4c:	57fedbff 	bl	-296(0xffffed8) # 1c001b24 <puts>
1c001c50:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001c54:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001c58:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001c5c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001c60:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001c64:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001c68:	50029800 	b	664(0x298) # 1c001f00 <myprintf+0x36c>
1c001c6c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001c70:	2880018c 	ld.w	$r12,$r12,0
1c001c74:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001c78:	00150184 	move	$r4,$r12
1c001c7c:	57fd0fff 	bl	-756(0xffffd0c) # 1c001988 <myputchar>
1c001c80:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001c84:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001c88:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001c8c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001c90:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001c94:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001c98:	50026800 	b	616(0x268) # 1c001f00 <myprintf+0x36c>
1c001c9c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001ca0:	2880018c 	ld.w	$r12,$r12,0
1c001ca4:	00150007 	move	$r7,$r0
1c001ca8:	02802806 	addi.w	$r6,$r0,10(0xa)
1c001cac:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001cb0:	00150184 	move	$r4,$r12
1c001cb4:	57fd13ff 	bl	-752(0xffffd10) # 1c0019c4 <printbase>
1c001cb8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001cbc:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001cc0:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001cc4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001cc8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001ccc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001cd0:	50023000 	b	560(0x230) # 1c001f00 <myprintf+0x36c>
1c001cd4:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001cd8:	2880018c 	ld.w	$r12,$r12,0
1c001cdc:	02800407 	addi.w	$r7,$r0,1(0x1)
1c001ce0:	02802806 	addi.w	$r6,$r0,10(0xa)
1c001ce4:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001ce8:	00150184 	move	$r4,$r12
1c001cec:	57fcdbff 	bl	-808(0xffffcd8) # 1c0019c4 <printbase>
1c001cf0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001cf4:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001cf8:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001cfc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001d00:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001d04:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001d08:	5001f800 	b	504(0x1f8) # 1c001f00 <myprintf+0x36c>
1c001d0c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d10:	2880018c 	ld.w	$r12,$r12,0
1c001d14:	00150007 	move	$r7,$r0
1c001d18:	02802006 	addi.w	$r6,$r0,8(0x8)
1c001d1c:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001d20:	00150184 	move	$r4,$r12
1c001d24:	57fca3ff 	bl	-864(0xffffca0) # 1c0019c4 <printbase>
1c001d28:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d2c:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001d30:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001d34:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001d38:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001d3c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001d40:	5001c000 	b	448(0x1c0) # 1c001f00 <myprintf+0x36c>
1c001d44:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d48:	2880018c 	ld.w	$r12,$r12,0
1c001d4c:	00150007 	move	$r7,$r0
1c001d50:	02800806 	addi.w	$r6,$r0,2(0x2)
1c001d54:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001d58:	00150184 	move	$r4,$r12
1c001d5c:	57fc6bff 	bl	-920(0xffffc68) # 1c0019c4 <printbase>
1c001d60:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d64:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001d68:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001d6c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001d70:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001d74:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001d78:	50018800 	b	392(0x188) # 1c001f00 <myprintf+0x36c>
1c001d7c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d80:	2880018c 	ld.w	$r12,$r12,0
1c001d84:	00150007 	move	$r7,$r0
1c001d88:	02804006 	addi.w	$r6,$r0,16(0x10)
1c001d8c:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001d90:	00150184 	move	$r4,$r12
1c001d94:	57fc33ff 	bl	-976(0xffffc30) # 1c0019c4 <printbase>
1c001d98:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d9c:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001da0:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001da4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001da8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001dac:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001db0:	50015000 	b	336(0x150) # 1c001f00 <myprintf+0x36c>
1c001db4:	02809404 	addi.w	$r4,$r0,37(0x25)
1c001db8:	57fbd3ff 	bl	-1072(0xffffbd0) # 1c001988 <myputchar>
1c001dbc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001dc0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001dc4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001dc8:	50013800 	b	312(0x138) # 1c001f00 <myprintf+0x36c>
1c001dcc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001dd0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001dd4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001dd8:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c001ddc:	50003c00 	b	60(0x3c) # 1c001e18 <myprintf+0x284>
1c001de0:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c001de4:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c001de8:	001c31ad 	mul.w	$r13,$r13,$r12
1c001dec:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001df0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001df4:	28bf32ce 	ld.w	$r14,$r22,-52(0xfcc)
1c001df8:	001031cc 	add.w	$r12,$r14,$r12
1c001dfc:	2800018c 	ld.b	$r12,$r12,0
1c001e00:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c001e04:	001031ac 	add.w	$r12,$r13,$r12
1c001e08:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001e0c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e10:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e14:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001e18:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e1c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e20:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001e24:	001031ac 	add.w	$r12,$r13,$r12
1c001e28:	2800018d 	ld.b	$r13,$r12,0
1c001e2c:	0280c00c 	addi.w	$r12,$r0,48(0x30)
1c001e30:	67fdd98d 	bge	$r12,$r13,-552(0x3fdd8) # 1c001c08 <myprintf+0x74>
1c001e34:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e38:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e3c:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001e40:	001031ac 	add.w	$r12,$r13,$r12
1c001e44:	2800018d 	ld.b	$r13,$r12,0
1c001e48:	0280e40c 	addi.w	$r12,$r0,57(0x39)
1c001e4c:	67ff958d 	bge	$r12,$r13,-108(0x3ff94) # 1c001de0 <myprintf+0x24c>
1c001e50:	53fdbbff 	b	-584(0xffffdb8) # 1c001c08 <myprintf+0x74>
1c001e54:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c001e58:	50003c00 	b	60(0x3c) # 1c001e94 <myprintf+0x300>
1c001e5c:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c001e60:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c001e64:	001c31ad 	mul.w	$r13,$r13,$r12
1c001e68:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e6c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e70:	28bf32ce 	ld.w	$r14,$r22,-52(0xfcc)
1c001e74:	001031cc 	add.w	$r12,$r14,$r12
1c001e78:	2800018c 	ld.b	$r12,$r12,0
1c001e7c:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c001e80:	001031ac 	add.w	$r12,$r13,$r12
1c001e84:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001e88:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e8c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e90:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001e94:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e98:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e9c:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001ea0:	001031ac 	add.w	$r12,$r13,$r12
1c001ea4:	2800018d 	ld.b	$r13,$r12,0
1c001ea8:	0280c00c 	addi.w	$r12,$r0,48(0x30)
1c001eac:	67fd5d8d 	bge	$r12,$r13,-676(0x3fd5c) # 1c001c08 <myprintf+0x74>
1c001eb0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001eb4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001eb8:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001ebc:	001031ac 	add.w	$r12,$r13,$r12
1c001ec0:	2800018d 	ld.b	$r13,$r12,0
1c001ec4:	0280e40c 	addi.w	$r12,$r0,57(0x39)
1c001ec8:	67ff958d 	bge	$r12,$r13,-108(0x3ff94) # 1c001e5c <myprintf+0x2c8>
1c001ecc:	53fd3fff 	b	-708(0xffffd3c) # 1c001c08 <myprintf+0x74>
1c001ed0:	02809404 	addi.w	$r4,$r0,37(0x25)
1c001ed4:	57fab7ff 	bl	-1356(0xffffab4) # 1c001988 <myputchar>
1c001ed8:	03400000 	andi	$r0,$r0,0x0
1c001edc:	50002400 	b	36(0x24) # 1c001f00 <myprintf+0x36c>
1c001ee0:	283f8ecd 	ld.b	$r13,$r22,-29(0xfe3)
1c001ee4:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c001ee8:	5c000dac 	bne	$r13,$r12,12(0xc) # 1c001ef4 <myprintf+0x360>
1c001eec:	02803404 	addi.w	$r4,$r0,13(0xd)
1c001ef0:	57fa9bff 	bl	-1384(0xffffa98) # 1c001988 <myputchar>
1c001ef4:	2a3f8ecc 	ld.bu	$r12,$r22,-29(0xfe3)
1c001ef8:	00150184 	move	$r4,$r12
1c001efc:	57fa8fff 	bl	-1396(0xffffa8c) # 1c001988 <myputchar>
1c001f00:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001f04:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001f08:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001f0c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001f10:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001f14:	001031ac 	add.w	$r12,$r13,$r12
1c001f18:	2800018c 	ld.b	$r12,$r12,0
1c001f1c:	47fcc59f 	bnez	$r12,-828(0x7ffcc4) # 1c001be0 <myprintf+0x4c>
1c001f20:	0015000c 	move	$r12,$r0
1c001f24:	00150184 	move	$r4,$r12
1c001f28:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c001f2c:	2880e076 	ld.w	$r22,$r3,56(0x38)
1c001f30:	02818063 	addi.w	$r3,$r3,96(0x60)
1c001f34:	4c000020 	jirl	$r0,$r1,0

1c001f38 <vsputs>:
vsputs():
1c001f38:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001f3c:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c001f40:	2980a076 	st.w	$r22,$r3,40(0x28)
1c001f44:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c001f48:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c001f4c:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c001f50:	28bf62c4 	ld.w	$r4,$r22,-40(0xfd8)
1c001f54:	5417c400 	bl	6084(0x17c4) # 1c003718 <strlen>
1c001f58:	0015008c 	move	$r12,$r4
1c001f5c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001f60:	28bf62c5 	ld.w	$r5,$r22,-40(0xfd8)
1c001f64:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c001f68:	54175400 	bl	5972(0x1754) # 1c0036bc <strcpy>
1c001f6c:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c001f70:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001f74:	001031ac 	add.w	$r12,$r13,$r12
1c001f78:	00150184 	move	$r4,$r12
1c001f7c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c001f80:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c001f84:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001f88:	4c000020 	jirl	$r0,$r1,0

1c001f8c <vsputchar>:
vsputchar():
1c001f8c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c001f90:	29807076 	st.w	$r22,$r3,28(0x1c)
1c001f94:	02808076 	addi.w	$r22,$r3,32(0x20)
1c001f98:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c001f9c:	001500ac 	move	$r12,$r5
1c001fa0:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c001fa4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001fa8:	2a3faecd 	ld.bu	$r13,$r22,-21(0xfeb)
1c001fac:	2900018d 	st.b	$r13,$r12,0
1c001fb0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001fb4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001fb8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001fbc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001fc0:	00150184 	move	$r4,$r12
1c001fc4:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c001fc8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c001fcc:	4c000020 	jirl	$r0,$r1,0

1c001fd0 <vsprintbase>:
vsprintbase():
1c001fd0:	02be0063 	addi.w	$r3,$r3,-128(0xf80)
1c001fd4:	2981f061 	st.w	$r1,$r3,124(0x7c)
1c001fd8:	2981e076 	st.w	$r22,$r3,120(0x78)
1c001fdc:	02820076 	addi.w	$r22,$r3,128(0x80)
1c001fe0:	29be72c4 	st.w	$r4,$r22,-100(0xf9c)
1c001fe4:	29be62c5 	st.w	$r5,$r22,-104(0xf98)
1c001fe8:	29be52c6 	st.w	$r6,$r22,-108(0xf94)
1c001fec:	29be42c7 	st.w	$r7,$r22,-112(0xf90)
1c001ff0:	29be32c8 	st.w	$r8,$r22,-116(0xf8c)
1c001ff4:	28be32cc 	ld.w	$r12,$r22,-116(0xf8c)
1c001ff8:	40002d80 	beqz	$r12,44(0x2c) # 1c002024 <vsprintbase+0x54>
1c001ffc:	28be62cc 	ld.w	$r12,$r22,-104(0xf98)
1c002000:	64002580 	bge	$r12,$r0,36(0x24) # 1c002024 <vsprintbase+0x54>
1c002004:	28be62cc 	ld.w	$r12,$r22,-104(0xf98)
1c002008:	0011300c 	sub.w	$r12,$r0,$r12
1c00200c:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002010:	0280b405 	addi.w	$r5,$r0,45(0x2d)
1c002014:	28be72c4 	ld.w	$r4,$r22,-100(0xf9c)
1c002018:	57ff77ff 	bl	-140(0xfffff74) # 1c001f8c <vsputchar>
1c00201c:	29be72c4 	st.w	$r4,$r22,-100(0xf9c)
1c002020:	50000c00 	b	12(0xc) # 1c00202c <vsprintbase+0x5c>
1c002024:	28be62cc 	ld.w	$r12,$r22,-104(0xf98)
1c002028:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c00202c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002030:	50005000 	b	80(0x50) # 1c002080 <vsprintbase+0xb0>
1c002034:	28be42cc 	ld.w	$r12,$r22,-112(0xf90)
1c002038:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c00203c:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c002040:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002048 <vsprintbase+0x78>
1c002044:	002a0007 	break	0x7
1c002048:	00005dcc 	ext.w.b	$r12,$r14
1c00204c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002050:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c002054:	001035cd 	add.w	$r13,$r14,$r13
1c002058:	293ec1ac 	st.b	$r12,$r13,-80(0xfb0)
1c00205c:	28be42cd 	ld.w	$r13,$r22,-112(0xf90)
1c002060:	28bf92ce 	ld.w	$r14,$r22,-28(0xfe4)
1c002064:	002135cc 	div.wu	$r12,$r14,$r13
1c002068:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002070 <vsprintbase+0xa0>
1c00206c:	002a0007 	break	0x7
1c002070:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002074:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002078:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00207c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002080:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c002084:	47ffb19f 	bnez	$r12,-80(0x7fffb0) # 1c002034 <vsprintbase+0x64>
1c002088:	28be52cc 	ld.w	$r12,$r22,-108(0xf94)
1c00208c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002090:	28bfb2ce 	ld.w	$r14,$r22,-20(0xfec)
1c002094:	001231ad 	slt	$r13,$r13,$r12
1c002098:	0013b5ce 	masknez	$r14,$r14,$r13
1c00209c:	0013358c 	maskeqz	$r12,$r12,$r13
1c0020a0:	001531cc 	or	$r12,$r14,$r12
1c0020a4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0020a8:	50008400 	b	132(0x84) # 1c00212c <vsprintbase+0x15c>
1c0020ac:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c0020b0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0020b4:	60001d8d 	blt	$r12,$r13,28(0x1c) # 1c0020d0 <vsprintbase+0x100>
1c0020b8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0020bc:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c0020c0:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c0020c4:	001031ac 	add.w	$r12,$r13,$r12
1c0020c8:	283ec18c 	ld.b	$r12,$r12,-80(0xfb0)
1c0020cc:	50000800 	b	8(0x8) # 1c0020d4 <vsprintbase+0x104>
1c0020d0:	0015000c 	move	$r12,$r0
1c0020d4:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c0020d8:	28bf82cd 	ld.w	$r13,$r22,-32(0xfe0)
1c0020dc:	0280240c 	addi.w	$r12,$r0,9(0x9)
1c0020e0:	60001d8d 	blt	$r12,$r13,28(0x1c) # 1c0020fc <vsprintbase+0x12c>
1c0020e4:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c0020e8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0020ec:	0280c18c 	addi.w	$r12,$r12,48(0x30)
1c0020f0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0020f4:	00005d8c 	ext.w.b	$r12,$r12
1c0020f8:	50001800 	b	24(0x18) # 1c002110 <vsprintbase+0x140>
1c0020fc:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c002100:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002104:	02815d8c 	addi.w	$r12,$r12,87(0x57)
1c002108:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00210c:	00005d8c 	ext.w.b	$r12,$r12
1c002110:	00150185 	move	$r5,$r12
1c002114:	28be72c4 	ld.w	$r4,$r22,-100(0xf9c)
1c002118:	57fe77ff 	bl	-396(0xffffe74) # 1c001f8c <vsputchar>
1c00211c:	29be72c4 	st.w	$r4,$r22,-100(0xf9c)
1c002120:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002124:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c002128:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c00212c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002130:	63ff7c0c 	blt	$r0,$r12,-132(0x3ff7c) # 1c0020ac <vsprintbase+0xdc>
1c002134:	28be72cc 	ld.w	$r12,$r22,-100(0xf9c)
1c002138:	00150184 	move	$r4,$r12
1c00213c:	2881f061 	ld.w	$r1,$r3,124(0x7c)
1c002140:	2881e076 	ld.w	$r22,$r3,120(0x78)
1c002144:	02820063 	addi.w	$r3,$r3,128(0x80)
1c002148:	4c000020 	jirl	$r0,$r1,0

1c00214c <vsprintf>:
vsprintf():
1c00214c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002150:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002154:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002158:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00215c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002160:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c002164:	29bf52c6 	st.w	$r6,$r22,-44(0xfd4)
1c002168:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00216c:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002170:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002174:	50036c00 	b	876(0x36c) # 1c0024e0 <vsprintf+0x394>
1c002178:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00217c:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c002180:	001031ac 	add.w	$r12,$r13,$r12
1c002184:	2a00018c 	ld.bu	$r12,$r12,0
1c002188:	293f8ecc 	st.b	$r12,$r22,-29(0xfe3)
1c00218c:	283f8ecd 	ld.b	$r13,$r22,-29(0xfe3)
1c002190:	0280940c 	addi.w	$r12,$r0,37(0x25)
1c002194:	5c0311ac 	bne	$r13,$r12,784(0x310) # 1c0024a4 <vsprintf+0x358>
1c002198:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c00219c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0021a0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0021a4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0021a8:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0021ac:	001031ac 	add.w	$r12,$r13,$r12
1c0021b0:	2800018c 	ld.b	$r12,$r12,0
1c0021b4:	02bf6d8c 	addi.w	$r12,$r12,-37(0xfdb)
1c0021b8:	02814c0d 	addi.w	$r13,$r0,83(0x53)
1c0021bc:	6802d1ac 	bltu	$r13,$r12,720(0x2d0) # 1c00248c <vsprintf+0x340>
1c0021c0:	0040898d 	slli.w	$r13,$r12,0x2
1c0021c4:	1c0000ac 	pcaddu12i	$r12,5(0x5)
1c0021c8:	0297018c 	addi.w	$r12,$r12,1472(0x5c0)
1c0021cc:	001031ac 	add.w	$r12,$r13,$r12
1c0021d0:	2880018c 	ld.w	$r12,$r12,0
1c0021d4:	4c000180 	jirl	$r0,$r12,0
1c0021d8:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c0021dc:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c0021e0:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c0021e4:	2880018c 	ld.w	$r12,$r12,0
1c0021e8:	00150185 	move	$r5,$r12
1c0021ec:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0021f0:	57fd4bff 	bl	-696(0xffffd48) # 1c001f38 <vsputs>
1c0021f4:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0021f8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0021fc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002200:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002204:	5002d000 	b	720(0x2d0) # 1c0024d4 <vsprintf+0x388>
1c002208:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c00220c:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c002210:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c002214:	2880018c 	ld.w	$r12,$r12,0
1c002218:	00005d8c 	ext.w.b	$r12,$r12
1c00221c:	00150185 	move	$r5,$r12
1c002220:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002224:	57fd6bff 	bl	-664(0xffffd68) # 1c001f8c <vsputchar>
1c002228:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00222c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002230:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002234:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002238:	50029c00 	b	668(0x29c) # 1c0024d4 <vsprintf+0x388>
1c00223c:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c002240:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c002244:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c002248:	2880018c 	ld.w	$r12,$r12,0
1c00224c:	00150008 	move	$r8,$r0
1c002250:	02802807 	addi.w	$r7,$r0,10(0xa)
1c002254:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c002258:	00150185 	move	$r5,$r12
1c00225c:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002260:	57fd73ff 	bl	-656(0xffffd70) # 1c001fd0 <vsprintbase>
1c002264:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002268:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00226c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002270:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002274:	50026000 	b	608(0x260) # 1c0024d4 <vsprintf+0x388>
1c002278:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c00227c:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c002280:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c002284:	2880018c 	ld.w	$r12,$r12,0
1c002288:	02800408 	addi.w	$r8,$r0,1(0x1)
1c00228c:	02802807 	addi.w	$r7,$r0,10(0xa)
1c002290:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c002294:	00150185 	move	$r5,$r12
1c002298:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c00229c:	57fd37ff 	bl	-716(0xffffd34) # 1c001fd0 <vsprintbase>
1c0022a0:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0022a4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0022a8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0022ac:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0022b0:	50022400 	b	548(0x224) # 1c0024d4 <vsprintf+0x388>
1c0022b4:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c0022b8:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c0022bc:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c0022c0:	2880018c 	ld.w	$r12,$r12,0
1c0022c4:	00150008 	move	$r8,$r0
1c0022c8:	02802007 	addi.w	$r7,$r0,8(0x8)
1c0022cc:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c0022d0:	00150185 	move	$r5,$r12
1c0022d4:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0022d8:	57fcfbff 	bl	-776(0xffffcf8) # 1c001fd0 <vsprintbase>
1c0022dc:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0022e0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0022e4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0022e8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0022ec:	5001e800 	b	488(0x1e8) # 1c0024d4 <vsprintf+0x388>
1c0022f0:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c0022f4:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c0022f8:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c0022fc:	2880018c 	ld.w	$r12,$r12,0
1c002300:	00150008 	move	$r8,$r0
1c002304:	02800807 	addi.w	$r7,$r0,2(0x2)
1c002308:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c00230c:	00150185 	move	$r5,$r12
1c002310:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002314:	57fcbfff 	bl	-836(0xffffcbc) # 1c001fd0 <vsprintbase>
1c002318:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00231c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002320:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002324:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002328:	5001ac00 	b	428(0x1ac) # 1c0024d4 <vsprintf+0x388>
1c00232c:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c002330:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c002334:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c002338:	2880018c 	ld.w	$r12,$r12,0
1c00233c:	00150008 	move	$r8,$r0
1c002340:	02804007 	addi.w	$r7,$r0,16(0x10)
1c002344:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c002348:	00150185 	move	$r5,$r12
1c00234c:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002350:	57fc83ff 	bl	-896(0xffffc80) # 1c001fd0 <vsprintbase>
1c002354:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002358:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00235c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002360:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002364:	50017000 	b	368(0x170) # 1c0024d4 <vsprintf+0x388>
1c002368:	02809405 	addi.w	$r5,$r0,37(0x25)
1c00236c:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002370:	57fc1fff 	bl	-996(0xffffc1c) # 1c001f8c <vsputchar>
1c002374:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002378:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00237c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002380:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002384:	50015000 	b	336(0x150) # 1c0024d4 <vsprintf+0x388>
1c002388:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00238c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002390:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002394:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002398:	50003c00 	b	60(0x3c) # 1c0023d4 <vsprintf+0x288>
1c00239c:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c0023a0:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c0023a4:	001c31ad 	mul.w	$r13,$r13,$r12
1c0023a8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0023ac:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0023b0:	28bf62ce 	ld.w	$r14,$r22,-40(0xfd8)
1c0023b4:	001031cc 	add.w	$r12,$r14,$r12
1c0023b8:	2800018c 	ld.b	$r12,$r12,0
1c0023bc:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c0023c0:	001031ac 	add.w	$r12,$r13,$r12
1c0023c4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0023c8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0023cc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0023d0:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0023d4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0023d8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0023dc:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0023e0:	001031ac 	add.w	$r12,$r13,$r12
1c0023e4:	2800018d 	ld.b	$r13,$r12,0
1c0023e8:	0280c00c 	addi.w	$r12,$r0,48(0x30)
1c0023ec:	67fdb58d 	bge	$r12,$r13,-588(0x3fdb4) # 1c0021a0 <vsprintf+0x54>
1c0023f0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0023f4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0023f8:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0023fc:	001031ac 	add.w	$r12,$r13,$r12
1c002400:	2800018d 	ld.b	$r13,$r12,0
1c002404:	0280e40c 	addi.w	$r12,$r0,57(0x39)
1c002408:	67ff958d 	bge	$r12,$r13,-108(0x3ff94) # 1c00239c <vsprintf+0x250>
1c00240c:	53fd97ff 	b	-620(0xffffd94) # 1c0021a0 <vsprintf+0x54>
1c002410:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002414:	50003c00 	b	60(0x3c) # 1c002450 <vsprintf+0x304>
1c002418:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c00241c:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c002420:	001c31ad 	mul.w	$r13,$r13,$r12
1c002424:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002428:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00242c:	28bf62ce 	ld.w	$r14,$r22,-40(0xfd8)
1c002430:	001031cc 	add.w	$r12,$r14,$r12
1c002434:	2800018c 	ld.b	$r12,$r12,0
1c002438:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c00243c:	001031ac 	add.w	$r12,$r13,$r12
1c002440:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002444:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002448:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00244c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002450:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002454:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002458:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c00245c:	001031ac 	add.w	$r12,$r13,$r12
1c002460:	2800018d 	ld.b	$r13,$r12,0
1c002464:	0280c00c 	addi.w	$r12,$r0,48(0x30)
1c002468:	67fd398d 	bge	$r12,$r13,-712(0x3fd38) # 1c0021a0 <vsprintf+0x54>
1c00246c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002470:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002474:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c002478:	001031ac 	add.w	$r12,$r13,$r12
1c00247c:	2800018d 	ld.b	$r13,$r12,0
1c002480:	0280e40c 	addi.w	$r12,$r0,57(0x39)
1c002484:	67ff958d 	bge	$r12,$r13,-108(0x3ff94) # 1c002418 <vsprintf+0x2cc>
1c002488:	53fd1bff 	b	-744(0xffffd18) # 1c0021a0 <vsprintf+0x54>
1c00248c:	02809405 	addi.w	$r5,$r0,37(0x25)
1c002490:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002494:	57fafbff 	bl	-1288(0xffffaf8) # 1c001f8c <vsputchar>
1c002498:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00249c:	03400000 	andi	$r0,$r0,0x0
1c0024a0:	50003400 	b	52(0x34) # 1c0024d4 <vsprintf+0x388>
1c0024a4:	283f8ecd 	ld.b	$r13,$r22,-29(0xfe3)
1c0024a8:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c0024ac:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c0024c0 <vsprintf+0x374>
1c0024b0:	02803405 	addi.w	$r5,$r0,13(0xd)
1c0024b4:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0024b8:	57fad7ff 	bl	-1324(0xffffad4) # 1c001f8c <vsputchar>
1c0024bc:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0024c0:	283f8ecc 	ld.b	$r12,$r22,-29(0xfe3)
1c0024c4:	00150185 	move	$r5,$r12
1c0024c8:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0024cc:	57fac3ff 	bl	-1344(0xffffac0) # 1c001f8c <vsputchar>
1c0024d0:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0024d4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0024d8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0024dc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0024e0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0024e4:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0024e8:	001031ac 	add.w	$r12,$r13,$r12
1c0024ec:	2800018c 	ld.b	$r12,$r12,0
1c0024f0:	47fc899f 	bnez	$r12,-888(0x7ffc88) # 1c002178 <vsprintf+0x2c>
1c0024f4:	00150005 	move	$r5,$r0
1c0024f8:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0024fc:	57fa93ff 	bl	-1392(0xffffa90) # 1c001f8c <vsputchar>
1c002500:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002504:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002508:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c00250c:	001131ac 	sub.w	$r12,$r13,$r12
1c002510:	00150184 	move	$r4,$r12
1c002514:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002518:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c00251c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002520:	4c000020 	jirl	$r0,$r1,0

1c002524 <sprintf>:
sprintf():
1c002524:	02bec063 	addi.w	$r3,$r3,-80(0xfb0)
1c002528:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c00252c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002530:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002534:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002538:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c00253c:	298022c6 	st.w	$r6,$r22,8(0x8)
1c002540:	298032c7 	st.w	$r7,$r22,12(0xc)
1c002544:	298042c8 	st.w	$r8,$r22,16(0x10)
1c002548:	298052c9 	st.w	$r9,$r22,20(0x14)
1c00254c:	298062ca 	st.w	$r10,$r22,24(0x18)
1c002550:	298072cb 	st.w	$r11,$r22,28(0x1c)
1c002554:	028082cc 	addi.w	$r12,$r22,32(0x20)
1c002558:	02bfa18c 	addi.w	$r12,$r12,-24(0xfe8)
1c00255c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002560:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002564:	00150186 	move	$r6,$r12
1c002568:	28bf62c5 	ld.w	$r5,$r22,-40(0xfd8)
1c00256c:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002570:	57fbdfff 	bl	-1060(0xffffbdc) # 1c00214c <vsprintf>
1c002574:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002578:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00257c:	00150184 	move	$r4,$r12
1c002580:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002584:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002588:	02814063 	addi.w	$r3,$r3,80(0x50)
1c00258c:	4c000020 	jirl	$r0,$r1,0

1c002590 <UART_Init>:
UART_Init():
1c002590:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002594:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c002598:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00259c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0025a0:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c0025a4:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c0025a8:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c0025ac:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0025b0:	2a00118c 	ld.bu	$r12,$r12,4(0x4)
1c0025b4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0025b8:	03403d8c 	andi	$r12,$r12,0xf
1c0025bc:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0025c0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0025c4:	2a00118c 	ld.bu	$r12,$r12,4(0x4)
1c0025c8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0025cc:	0044918c 	srli.w	$r12,$r12,0x4
1c0025d0:	293f8ecc 	st.b	$r12,$r22,-29(0xfe3)
1c0025d4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0025d8:	40000d80 	beqz	$r12,12(0xc) # 1c0025e4 <UART_Init+0x54>
1c0025dc:	2a3f8ecc 	ld.bu	$r12,$r22,-29(0xfe3)
1c0025e0:	44001980 	bnez	$r12,24(0x18) # 1c0025f8 <UART_Init+0x68>
1c0025e4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0025e8:	0280e00d 	addi.w	$r13,$r0,56(0x38)
1c0025ec:	2900118d 	st.b	$r13,$r12,4(0x4)
1c0025f0:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c0025f4:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0025f8:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c0025fc:	157fd18c 	lu12i.w	$r12,-262516(0xbfe8c)
1c002600:	5c0019ac 	bne	$r13,$r12,24(0x18) # 1c002618 <UART_Init+0x88>
1c002604:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002608:	02808c0d 	addi.w	$r13,$r0,35(0x23)
1c00260c:	2900118d 	st.b	$r13,$r12,4(0x4)
1c002610:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c002614:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c002618:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00261c:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c002620:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002624:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002628:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c00262c:	580011ac 	beq	$r13,$r12,16(0x10) # 1c00263c <UART_Init+0xac>
1c002630:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002634:	157fd10c 	lu12i.w	$r12,-262520(0xbfe88)
1c002638:	5c0061ac 	bne	$r13,$r12,96(0x60) # 1c002698 <UART_Init+0x108>
1c00263c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002640:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002644:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002648:	2880018c 	ld.w	$r12,$r12,0
1c00264c:	002131ae 	div.wu	$r14,$r13,$r12
1c002650:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002658 <UART_Init+0xc8>
1c002654:	002a0007 	break	0x7
1c002658:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00265c:	002135cc 	div.wu	$r12,$r14,$r13
1c002660:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002668 <UART_Init+0xd8>
1c002664:	002a0007 	break	0x7
1c002668:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c00266c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002670:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002674:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002678:	2880018e 	ld.w	$r14,$r12,0
1c00267c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002680:	001c31ce 	mul.w	$r14,$r14,$r12
1c002684:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c002688:	001c31cc 	mul.w	$r12,$r14,$r12
1c00268c:	001131ac 	sub.w	$r12,$r13,$r12
1c002690:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002694:	50005400 	b	84(0x54) # 1c0026e8 <UART_Init+0x158>
1c002698:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00269c:	2880018c 	ld.w	$r12,$r12,0
1c0026a0:	1400010d 	lu12i.w	$r13,8(0x8)
1c0026a4:	002131ae 	div.wu	$r14,$r13,$r12
1c0026a8:	5c000980 	bne	$r12,$r0,8(0x8) # 1c0026b0 <UART_Init+0x120>
1c0026ac:	002a0007 	break	0x7
1c0026b0:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0026b4:	002135cc 	div.wu	$r12,$r14,$r13
1c0026b8:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c0026c0 <UART_Init+0x130>
1c0026bc:	002a0007 	break	0x7
1c0026c0:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0026c4:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0026c8:	2880018d 	ld.w	$r13,$r12,0
1c0026cc:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0026d0:	001c31ad 	mul.w	$r13,$r13,$r12
1c0026d4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0026d8:	001c31ac 	mul.w	$r12,$r13,$r12
1c0026dc:	1400010d 	lu12i.w	$r13,8(0x8)
1c0026e0:	001131ac 	sub.w	$r12,$r13,$r12
1c0026e4:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c0026e8:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c0026ec:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c0026f0:	001c31ad 	mul.w	$r13,$r13,$r12
1c0026f4:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0026f8:	2880018c 	ld.w	$r12,$r12,0
1c0026fc:	002131ae 	div.wu	$r14,$r13,$r12
1c002700:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002708 <UART_Init+0x178>
1c002704:	002a0007 	break	0x7
1c002708:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00270c:	002135cc 	div.wu	$r12,$r14,$r13
1c002710:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002718 <UART_Init+0x188>
1c002714:	002a0007 	break	0x7
1c002718:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c00271c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002720:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002724:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002728:	02be000c 	addi.w	$r12,$r0,-128(0xf80)
1c00272c:	001531ac 	or	$r12,$r13,$r12
1c002730:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002734:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002738:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c00273c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002740:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002744:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002748:	2900018d 	st.b	$r13,$r12,0
1c00274c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002750:	0044a18c 	srli.w	$r12,$r12,0x8
1c002754:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002758:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c00275c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002760:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002764:	2900058d 	st.b	$r13,$r12,1(0x1)
1c002768:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c00276c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002770:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002774:	2900098d 	st.b	$r13,$r12,2(0x2)
1c002778:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00277c:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002780:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002784:	0341fd8c 	andi	$r12,$r12,0x7f
1c002788:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c00278c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002790:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002794:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002798:	29000580 	st.b	$r0,$r12,1(0x1)
1c00279c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027a0:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c0027a4:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027a8:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0027ac:	2a00298c 	ld.bu	$r12,$r12,10(0xa)
1c0027b0:	001531ac 	or	$r12,$r13,$r12
1c0027b4:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027b8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027bc:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c0027c0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027c4:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c0027c8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027cc:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0027d0:	2a00358c 	ld.bu	$r12,$r12,13(0xd)
1c0027d4:	001531ac 	or	$r12,$r13,$r12
1c0027d8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027dc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027e0:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c0027e4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027e8:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c0027ec:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027f0:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0027f4:	2a00398c 	ld.bu	$r12,$r12,14(0xe)
1c0027f8:	001531ac 	or	$r12,$r13,$r12
1c0027fc:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002800:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002804:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002808:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00280c:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002810:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002814:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002818:	2a002d8c 	ld.bu	$r12,$r12,11(0xb)
1c00281c:	001531ac 	or	$r12,$r13,$r12
1c002820:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002824:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002828:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c00282c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002830:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002834:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002838:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00283c:	2a003d8c 	ld.bu	$r12,$r12,15(0xf)
1c002840:	001531ac 	or	$r12,$r13,$r12
1c002844:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002848:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00284c:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002850:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002854:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002858:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c00285c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002860:	2a00318c 	ld.bu	$r12,$r12,12(0xc)
1c002864:	001531ac 	or	$r12,$r13,$r12
1c002868:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c00286c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002870:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002874:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002878:	2a00018c 	ld.bu	$r12,$r12,0
1c00287c:	03400000 	andi	$r0,$r0,0x0
1c002880:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c002884:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002888:	4c000020 	jirl	$r0,$r1,0

1c00288c <UART_StructInit>:
UART_StructInit():
1c00288c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002890:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002894:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002898:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00289c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028a0:	1400038d 	lu12i.w	$r13,28(0x1c)
1c0028a4:	038801ad 	ori	$r13,$r13,0x200
1c0028a8:	2980018d 	st.w	$r13,$r12,0
1c0028ac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028b0:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c0028b4:	038801ad 	ori	$r13,$r13,0x200
1c0028b8:	2980118d 	st.w	$r13,$r12,4(0x4)
1c0028bc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028c0:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c0028c4:	2900298d 	st.b	$r13,$r12,10(0xa)
1c0028c8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028cc:	29002d80 	st.b	$r0,$r12,11(0xb)
1c0028d0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028d4:	29003580 	st.b	$r0,$r12,13(0xd)
1c0028d8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028dc:	29003180 	st.b	$r0,$r12,12(0xc)
1c0028e0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028e4:	29003d80 	st.b	$r0,$r12,15(0xf)
1c0028e8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028ec:	29003980 	st.b	$r0,$r12,14(0xe)
1c0028f0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028f4:	29402180 	st.h	$r0,$r12,8(0x8)
1c0028f8:	03400000 	andi	$r0,$r0,0x0
1c0028fc:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002900:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002904:	4c000020 	jirl	$r0,$r1,0

1c002908 <UART_ITConfig>:
UART_ITConfig():
1c002908:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00290c:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002910:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002914:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002918:	001500ac 	move	$r12,$r5
1c00291c:	29bf92c6 	st.w	$r6,$r22,-28(0xfe4)
1c002920:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c002924:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c002928:	40002980 	beqz	$r12,40(0x28) # 1c002950 <UART_ITConfig+0x48>
1c00292c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002930:	2a00058c 	ld.bu	$r12,$r12,1(0x1)
1c002934:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002938:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c00293c:	001531ac 	or	$r12,$r13,$r12
1c002940:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002944:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002948:	2900058d 	st.b	$r13,$r12,1(0x1)
1c00294c:	50003400 	b	52(0x34) # 1c002980 <UART_ITConfig+0x78>
1c002950:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002954:	2a00058c 	ld.bu	$r12,$r12,1(0x1)
1c002958:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00295c:	00005d8d 	ext.w.b	$r13,$r12
1c002960:	283faecc 	ld.b	$r12,$r22,-21(0xfeb)
1c002964:	0014300c 	nor	$r12,$r0,$r12
1c002968:	00005d8c 	ext.w.b	$r12,$r12
1c00296c:	0014b1ac 	and	$r12,$r13,$r12
1c002970:	00005d8c 	ext.w.b	$r12,$r12
1c002974:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002978:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00297c:	2900058d 	st.b	$r13,$r12,1(0x1)
1c002980:	03400000 	andi	$r0,$r0,0x0
1c002984:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002988:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00298c:	4c000020 	jirl	$r0,$r1,0

1c002990 <UART_SendData>:
UART_SendData():
1c002990:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002994:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002998:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00299c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0029a0:	001500ac 	move	$r12,$r5
1c0029a4:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c0029a8:	03400000 	andi	$r0,$r0,0x0
1c0029ac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0029b0:	2a00158c 	ld.bu	$r12,$r12,5(0x5)
1c0029b4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0029b8:	0340818c 	andi	$r12,$r12,0x20
1c0029bc:	43fff19f 	beqz	$r12,-16(0x7ffff0) # 1c0029ac <UART_SendData+0x1c>
1c0029c0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0029c4:	2a3faecd 	ld.bu	$r13,$r22,-21(0xfeb)
1c0029c8:	2900018d 	st.b	$r13,$r12,0
1c0029cc:	03400000 	andi	$r0,$r0,0x0
1c0029d0:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0029d4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0029d8:	4c000020 	jirl	$r0,$r1,0

1c0029dc <UART_SendString>:
UART_SendString():
1c0029dc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0029e0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0029e4:	29806076 	st.w	$r22,$r3,24(0x18)
1c0029e8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0029ec:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0029f0:	29bfa2c5 	st.w	$r5,$r22,-24(0xfe8)
1c0029f4:	50002800 	b	40(0x28) # 1c002a1c <UART_SendString+0x40>
1c0029f8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0029fc:	2800018c 	ld.b	$r12,$r12,0
1c002a00:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002a04:	00150185 	move	$r5,$r12
1c002a08:	28bfb2c4 	ld.w	$r4,$r22,-20(0xfec)
1c002a0c:	57ff87ff 	bl	-124(0xfffff84) # 1c002990 <UART_SendData>
1c002a10:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002a14:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002a18:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002a1c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002a20:	2800018c 	ld.b	$r12,$r12,0
1c002a24:	47ffd59f 	bnez	$r12,-44(0x7fffd4) # 1c0029f8 <UART_SendString+0x1c>
1c002a28:	03400000 	andi	$r0,$r0,0x0
1c002a2c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c002a30:	28806076 	ld.w	$r22,$r3,24(0x18)
1c002a34:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002a38:	4c000020 	jirl	$r0,$r1,0

1c002a3c <Uart0_init>:
Uart0_init():
1c002a3c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002a40:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002a44:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002a48:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002a4c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002a50:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002a54:	02801804 	addi.w	$r4,$r0,6(0x6)
1c002a58:	57ebffff 	bl	-5124(0xfffebfc) # 1c001654 <gpio_pin_remap>
1c002a5c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002a60:	02801c04 	addi.w	$r4,$r0,7(0x7)
1c002a64:	57ebf3ff 	bl	-5136(0xfffebf0) # 1c001654 <gpio_pin_remap>
1c002a68:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002a6c:	00150184 	move	$r4,$r12
1c002a70:	57fe1fff 	bl	-484(0xffffe1c) # 1c00288c <UART_StructInit>
1c002a74:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c002a78:	2896a18c 	ld.w	$r12,$r12,1448(0x5a8)
1c002a7c:	2880018c 	ld.w	$r12,$r12,0
1c002a80:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002a84:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002a88:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c002a8c:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002a90:	00150185 	move	$r5,$r12
1c002a94:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c002a98:	57fafbff 	bl	-1288(0xffffaf8) # 1c002590 <UART_Init>
1c002a9c:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002aa0:	0380098c 	ori	$r12,$r12,0x2
1c002aa4:	2a00018c 	ld.bu	$r12,$r12,0
1c002aa8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002aac:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002ab0:	0380098c 	ori	$r12,$r12,0x2
1c002ab4:	038021ad 	ori	$r13,$r13,0x8
1c002ab8:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c002abc:	2900018d 	st.b	$r13,$r12,0
1c002ac0:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002ac4:	2a00018c 	ld.bu	$r12,$r12,0
1c002ac8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002acc:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002ad0:	038021ad 	ori	$r13,$r13,0x8
1c002ad4:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c002ad8:	2900018d 	st.b	$r13,$r12,0
1c002adc:	02800406 	addi.w	$r6,$r0,1(0x1)
1c002ae0:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002ae4:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c002ae8:	57fe23ff 	bl	-480(0xffffe20) # 1c002908 <UART_ITConfig>
1c002aec:	03400000 	andi	$r0,$r0,0x0
1c002af0:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002af4:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002af8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002afc:	4c000020 	jirl	$r0,$r1,0

1c002b00 <Uart1_init>:
Uart1_init():
1c002b00:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002b04:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002b08:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002b0c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002b10:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002b14:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002b18:	02802004 	addi.w	$r4,$r0,8(0x8)
1c002b1c:	57eb3bff 	bl	-5320(0xfffeb38) # 1c001654 <gpio_pin_remap>
1c002b20:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002b24:	02802404 	addi.w	$r4,$r0,9(0x9)
1c002b28:	57eb2fff 	bl	-5332(0xfffeb2c) # 1c001654 <gpio_pin_remap>
1c002b2c:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002b30:	00150184 	move	$r4,$r12
1c002b34:	57fd5bff 	bl	-680(0xffffd58) # 1c00288c <UART_StructInit>
1c002b38:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c002b3c:	2893918c 	ld.w	$r12,$r12,1252(0x4e4)
1c002b40:	2880018c 	ld.w	$r12,$r12,0
1c002b44:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002b48:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002b4c:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c002b50:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002b54:	00150185 	move	$r5,$r12
1c002b58:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c002b5c:	57fa37ff 	bl	-1484(0xffffa34) # 1c002590 <UART_Init>
1c002b60:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002b64:	0380098c 	ori	$r12,$r12,0x2
1c002b68:	2a00018c 	ld.bu	$r12,$r12,0
1c002b6c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002b70:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002b74:	0380098c 	ori	$r12,$r12,0x2
1c002b78:	038011ad 	ori	$r13,$r13,0x4
1c002b7c:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c002b80:	2900018d 	st.b	$r13,$r12,0
1c002b84:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002b88:	2a00018c 	ld.bu	$r12,$r12,0
1c002b8c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002b90:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002b94:	038011ad 	ori	$r13,$r13,0x4
1c002b98:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c002b9c:	2900018d 	st.b	$r13,$r12,0
1c002ba0:	02800406 	addi.w	$r6,$r0,1(0x1)
1c002ba4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002ba8:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c002bac:	57fd5fff 	bl	-676(0xffffd5c) # 1c002908 <UART_ITConfig>
1c002bb0:	03400000 	andi	$r0,$r0,0x0
1c002bb4:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002bb8:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002bbc:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002bc0:	4c000020 	jirl	$r0,$r1,0

1c002bc4 <CLOCK_WaitForHSEStartUp>:
CLOCK_WaitForHSEStartUp():
1c002bc4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002bc8:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002bcc:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002bd0:	1400006c 	lu12i.w	$r12,3(0x3)
1c002bd4:	03ba018c 	ori	$r12,$r12,0xe80
1c002bd8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002bdc:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002be0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002be4:	2880018d 	ld.w	$r13,$r12,0
1c002be8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002bec:	038101ad 	ori	$r13,$r13,0x40
1c002bf0:	2980018d 	st.w	$r13,$r12,0
1c002bf4:	03400000 	andi	$r0,$r0,0x0
1c002bf8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002bfc:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002c00:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c002c04:	47fff59f 	bnez	$r12,-12(0x7ffff4) # 1c002bf8 <CLOCK_WaitForHSEStartUp+0x34>
1c002c08:	50001c00 	b	28(0x1c) # 1c002c24 <CLOCK_WaitForHSEStartUp+0x60>
1c002c0c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c10:	2880018e 	ld.w	$r14,$r12,0
1c002c14:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c18:	02bdfc0d 	addi.w	$r13,$r0,-129(0xf7f)
1c002c1c:	0014b5cd 	and	$r13,$r14,$r13
1c002c20:	2980018d 	st.w	$r13,$r12,0
1c002c24:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c28:	2880118c 	ld.w	$r12,$r12,4(0x4)
1c002c2c:	63ffe180 	blt	$r12,$r0,-32(0x3ffe0) # 1c002c0c <CLOCK_WaitForHSEStartUp+0x48>
1c002c30:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c34:	2880018d 	ld.w	$r13,$r12,0
1c002c38:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c3c:	038201ad 	ori	$r13,$r13,0x80
1c002c40:	2980018d 	st.w	$r13,$r12,0
1c002c44:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002c48:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002c4c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002c50:	00150184 	move	$r4,$r12
1c002c54:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002c58:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002c5c:	4c000020 	jirl	$r0,$r1,0

1c002c60 <CLOCK_WaitForLSEStartUp>:
CLOCK_WaitForLSEStartUp():
1c002c60:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002c64:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002c68:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002c6c:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c002c70:	50008800 	b	136(0x88) # 1c002cf8 <CLOCK_WaitForLSEStartUp+0x98>
1c002c74:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c78:	2880018e 	ld.w	$r14,$r12,0
1c002c7c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c80:	02bf7c0d 	addi.w	$r13,$r0,-33(0xfdf)
1c002c84:	0014b5cd 	and	$r13,$r14,$r13
1c002c88:	2980018d 	st.w	$r13,$r12,0
1c002c8c:	0280700c 	addi.w	$r12,$r0,28(0x1c)
1c002c90:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002c94:	50001400 	b	20(0x14) # 1c002ca8 <CLOCK_WaitForLSEStartUp+0x48>
1c002c98:	03400000 	andi	$r0,$r0,0x0
1c002c9c:	03400000 	andi	$r0,$r0,0x0
1c002ca0:	03400000 	andi	$r0,$r0,0x0
1c002ca4:	03400000 	andi	$r0,$r0,0x0
1c002ca8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002cac:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002cb0:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c002cb4:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c002c98 <CLOCK_WaitForLSEStartUp+0x38>
1c002cb8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002cbc:	2880018d 	ld.w	$r13,$r12,0
1c002cc0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002cc4:	038081ad 	ori	$r13,$r13,0x20
1c002cc8:	2980018d 	st.w	$r13,$r12,0
1c002ccc:	0280700c 	addi.w	$r12,$r0,28(0x1c)
1c002cd0:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002cd4:	50001400 	b	20(0x14) # 1c002ce8 <CLOCK_WaitForLSEStartUp+0x88>
1c002cd8:	03400000 	andi	$r0,$r0,0x0
1c002cdc:	03400000 	andi	$r0,$r0,0x0
1c002ce0:	03400000 	andi	$r0,$r0,0x0
1c002ce4:	03400000 	andi	$r0,$r0,0x0
1c002ce8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002cec:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002cf0:	29bfa2cd 	st.w	$r13,$r22,-24(0xfe8)
1c002cf4:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c002cd8 <CLOCK_WaitForLSEStartUp+0x78>
1c002cf8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002cfc:	0380118c 	ori	$r12,$r12,0x4
1c002d00:	2880018d 	ld.w	$r13,$r12,0
1c002d04:	1420000c 	lu12i.w	$r12,65536(0x10000)
1c002d08:	0014b1ac 	and	$r12,$r13,$r12
1c002d0c:	43ff699f 	beqz	$r12,-152(0x7fff68) # 1c002c74 <CLOCK_WaitForLSEStartUp+0x14>
1c002d10:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002d14:	0380118c 	ori	$r12,$r12,0x4
1c002d18:	2880018d 	ld.w	$r13,$r12,0
1c002d1c:	1440000c 	lu12i.w	$r12,131072(0x20000)
1c002d20:	0014b1ac 	and	$r12,$r13,$r12
1c002d24:	47ff519f 	bnez	$r12,-176(0x7fff50) # 1c002c74 <CLOCK_WaitForLSEStartUp+0x14>
1c002d28:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002d2c:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002d30:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c002d34:	00150184 	move	$r4,$r12
1c002d38:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002d3c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002d40:	4c000020 	jirl	$r0,$r1,0

1c002d44 <CLOCK_HSEConfig>:
CLOCK_HSEConfig():
1c002d44:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002d48:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002d4c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002d50:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002d54:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002d58:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002d5c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002d60:	2880018e 	ld.w	$r14,$r12,0
1c002d64:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002d68:	0014300d 	nor	$r13,$r0,$r12
1c002d6c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002d70:	0014b5cd 	and	$r13,$r14,$r13
1c002d74:	2980018d 	st.w	$r13,$r12,0
1c002d78:	1400002c 	lu12i.w	$r12,1(0x1)
1c002d7c:	03b4bd8c 	ori	$r12,$r12,0xd2f
1c002d80:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002d84:	50001400 	b	20(0x14) # 1c002d98 <CLOCK_HSEConfig+0x54>
1c002d88:	03400000 	andi	$r0,$r0,0x0
1c002d8c:	03400000 	andi	$r0,$r0,0x0
1c002d90:	03400000 	andi	$r0,$r0,0x0
1c002d94:	03400000 	andi	$r0,$r0,0x0
1c002d98:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002d9c:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002da0:	29bfa2cd 	st.w	$r13,$r22,-24(0xfe8)
1c002da4:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c002d88 <CLOCK_HSEConfig+0x44>
1c002da8:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002dac:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c002db0:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c002dc0 <CLOCK_HSEConfig+0x7c>
1c002db4:	57fe13ff 	bl	-496(0xffffe10) # 1c002bc4 <CLOCK_WaitForHSEStartUp>
1c002db8:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002dbc:	50002400 	b	36(0x24) # 1c002de0 <CLOCK_HSEConfig+0x9c>
1c002dc0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002dc4:	2880018e 	ld.w	$r14,$r12,0
1c002dc8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002dcc:	02bdfc0d 	addi.w	$r13,$r0,-129(0xf7f)
1c002dd0:	0014b5cd 	and	$r13,$r14,$r13
1c002dd4:	2980018d 	st.w	$r13,$r12,0
1c002dd8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002ddc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002de0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002de4:	00150184 	move	$r4,$r12
1c002de8:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002dec:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002df0:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002df4:	4c000020 	jirl	$r0,$r1,0

1c002df8 <CLOCK_LSEConfig>:
CLOCK_LSEConfig():
1c002df8:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002dfc:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002e00:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002e04:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002e08:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002e0c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002e10:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002e14:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c002e18:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c002e28 <CLOCK_LSEConfig+0x30>
1c002e1c:	57fe47ff 	bl	-444(0xffffe44) # 1c002c60 <CLOCK_WaitForLSEStartUp>
1c002e20:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002e24:	50002400 	b	36(0x24) # 1c002e48 <CLOCK_LSEConfig+0x50>
1c002e28:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002e2c:	2880018e 	ld.w	$r14,$r12,0
1c002e30:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002e34:	02bf7c0d 	addi.w	$r13,$r0,-33(0xfdf)
1c002e38:	0014b5cd 	and	$r13,$r14,$r13
1c002e3c:	2980018d 	st.w	$r13,$r12,0
1c002e40:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002e44:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002e48:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002e4c:	00150184 	move	$r4,$r12
1c002e50:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002e54:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002e58:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002e5c:	4c000020 	jirl	$r0,$r1,0

1c002e60 <CLOCK_StructInit>:
CLOCK_StructInit():
1c002e60:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002e64:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002e68:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002e6c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002e70:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002e74:	02803c0d 	addi.w	$r13,$r0,15(0xf)
1c002e78:	2980018d 	st.w	$r13,$r12,0
1c002e7c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002e80:	0282000d 	addi.w	$r13,$r0,128(0x80)
1c002e84:	2980118d 	st.w	$r13,$r12,4(0x4)
1c002e88:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002e8c:	0280800d 	addi.w	$r13,$r0,32(0x20)
1c002e90:	2980218d 	st.w	$r13,$r12,8(0x8)
1c002e94:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002e98:	29803180 	st.w	$r0,$r12,12(0xc)
1c002e9c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002ea0:	29804180 	st.w	$r0,$r12,16(0x10)
1c002ea4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002ea8:	29805180 	st.w	$r0,$r12,20(0x14)
1c002eac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002eb0:	29806180 	st.w	$r0,$r12,24(0x18)
1c002eb4:	03400000 	andi	$r0,$r0,0x0
1c002eb8:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002ebc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002ec0:	4c000020 	jirl	$r0,$r1,0

1c002ec4 <CLOCK_Init>:
CLOCK_Init():
1c002ec4:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002ec8:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002ecc:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002ed0:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002ed4:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002ed8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002edc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002ee0:	2880018e 	ld.w	$r14,$r12,0
1c002ee4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002ee8:	02b3fc0d 	addi.w	$r13,$r0,-769(0xcff)
1c002eec:	0014b5cd 	and	$r13,$r14,$r13
1c002ef0:	2980018d 	st.w	$r13,$r12,0
1c002ef4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002ef8:	2880018e 	ld.w	$r14,$r12,0
1c002efc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002f00:	2880418d 	ld.w	$r13,$r12,16(0x10)
1c002f04:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f08:	001535cd 	or	$r13,$r14,$r13
1c002f0c:	2980018d 	st.w	$r13,$r12,0
1c002f10:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f14:	2880018e 	ld.w	$r14,$r12,0
1c002f18:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f1c:	02bfbc0d 	addi.w	$r13,$r0,-17(0xfef)
1c002f20:	0014b5cd 	and	$r13,$r14,$r13
1c002f24:	2980018d 	st.w	$r13,$r12,0
1c002f28:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f2c:	2880018e 	ld.w	$r14,$r12,0
1c002f30:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002f34:	2880318d 	ld.w	$r13,$r12,12(0xc)
1c002f38:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f3c:	001535cd 	or	$r13,$r14,$r13
1c002f40:	2980018d 	st.w	$r13,$r12,0
1c002f44:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f48:	2880018e 	ld.w	$r14,$r12,0
1c002f4c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f50:	15ffffed 	lu12i.w	$r13,-1(0xfffff)
1c002f54:	039ffdad 	ori	$r13,$r13,0x7ff
1c002f58:	0014b5cd 	and	$r13,$r14,$r13
1c002f5c:	2980018d 	st.w	$r13,$r12,0
1c002f60:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f64:	2880018e 	ld.w	$r14,$r12,0
1c002f68:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002f6c:	2880518d 	ld.w	$r13,$r12,20(0x14)
1c002f70:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f74:	001535cd 	or	$r13,$r14,$r13
1c002f78:	2980018d 	st.w	$r13,$r12,0
1c002f7c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002f80:	2880118c 	ld.w	$r12,$r12,4(0x4)
1c002f84:	00150184 	move	$r4,$r12
1c002f88:	57fdbfff 	bl	-580(0xffffdbc) # 1c002d44 <CLOCK_HSEConfig>
1c002f8c:	0015008d 	move	$r13,$r4
1c002f90:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002f94:	58000dac 	beq	$r13,$r12,12(0xc) # 1c002fa0 <CLOCK_Init+0xdc>
1c002f98:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002f9c:	50015000 	b	336(0x150) # 1c0030ec <CLOCK_Init+0x228>
1c002fa0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002fa4:	2880218c 	ld.w	$r12,$r12,8(0x8)
1c002fa8:	00150184 	move	$r4,$r12
1c002fac:	57fe4fff 	bl	-436(0xffffe4c) # 1c002df8 <CLOCK_LSEConfig>
1c002fb0:	0015008d 	move	$r13,$r4
1c002fb4:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002fb8:	58000dac 	beq	$r13,$r12,12(0xc) # 1c002fc4 <CLOCK_Init+0x100>
1c002fbc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002fc0:	50012c00 	b	300(0x12c) # 1c0030ec <CLOCK_Init+0x228>
1c002fc4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002fc8:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002fcc:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c002fd0:	5800fdac 	beq	$r13,$r12,252(0xfc) # 1c0030cc <CLOCK_Init+0x208>
1c002fd4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002fd8:	2880518c 	ld.w	$r12,$r12,20(0x14)
1c002fdc:	4000a180 	beqz	$r12,160(0xa0) # 1c00307c <CLOCK_Init+0x1b8>
1c002fe0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002fe4:	2880018e 	ld.w	$r14,$r12,0
1c002fe8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002fec:	15efffed 	lu12i.w	$r13,-32769(0xf7fff)
1c002ff0:	03bffdad 	ori	$r13,$r13,0xfff
1c002ff4:	0014b5cd 	and	$r13,$r14,$r13
1c002ff8:	2980018d 	st.w	$r13,$r12,0
1c002ffc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003000:	2880018e 	ld.w	$r14,$r12,0
1c003004:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003008:	2880618d 	ld.w	$r13,$r12,24(0x18)
1c00300c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003010:	001535cd 	or	$r13,$r14,$r13
1c003014:	2980018d 	st.w	$r13,$r12,0
1c003018:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c00301c:	0386c18c 	ori	$r12,$r12,0x1b0
1c003020:	2880018c 	ld.w	$r12,$r12,0
1c003024:	40004180 	beqz	$r12,64(0x40) # 1c003064 <CLOCK_Init+0x1a0>
1c003028:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c00302c:	0386c18c 	ori	$r12,$r12,0x1b0
1c003030:	2880018c 	ld.w	$r12,$r12,0
1c003034:	0040898e 	slli.w	$r14,$r12,0x2
1c003038:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c00303c:	002031cd 	div.w	$r13,$r14,$r12
1c003040:	5c000980 	bne	$r12,$r0,8(0x8) # 1c003048 <CLOCK_Init+0x184>
1c003044:	002a0007 	break	0x7
1c003048:	028fa00c 	addi.w	$r12,$r0,1000(0x3e8)
1c00304c:	001c31ac 	mul.w	$r12,$r13,$r12
1c003050:	0015018d 	move	$r13,$r12
1c003054:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c003058:	02bfc18c 	addi.w	$r12,$r12,-16(0xff0)
1c00305c:	2980018d 	st.w	$r13,$r12,0
1c003060:	50008000 	b	128(0x80) # 1c0030e0 <CLOCK_Init+0x21c>
1c003064:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c003068:	02bf818c 	addi.w	$r12,$r12,-32(0xfe0)
1c00306c:	1401458d 	lu12i.w	$r13,2604(0xa2c)
1c003070:	038fe1ad 	ori	$r13,$r13,0x3f8
1c003074:	2980018d 	st.w	$r13,$r12,0
1c003078:	50006800 	b	104(0x68) # 1c0030e0 <CLOCK_Init+0x21c>
1c00307c:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c003080:	0386c18c 	ori	$r12,$r12,0x1b0
1c003084:	2880018c 	ld.w	$r12,$r12,0
1c003088:	40002d80 	beqz	$r12,44(0x2c) # 1c0030b4 <CLOCK_Init+0x1f0>
1c00308c:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c003090:	0386c18c 	ori	$r12,$r12,0x1b0
1c003094:	2880018d 	ld.w	$r13,$r12,0
1c003098:	028fa00c 	addi.w	$r12,$r0,1000(0x3e8)
1c00309c:	001c31ac 	mul.w	$r12,$r13,$r12
1c0030a0:	0015018d 	move	$r13,$r12
1c0030a4:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c0030a8:	02be818c 	addi.w	$r12,$r12,-96(0xfa0)
1c0030ac:	2980018d 	st.w	$r13,$r12,0
1c0030b0:	50003000 	b	48(0x30) # 1c0030e0 <CLOCK_Init+0x21c>
1c0030b4:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c0030b8:	02be418c 	addi.w	$r12,$r12,-112(0xf90)
1c0030bc:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c0030c0:	038801ad 	ori	$r13,$r13,0x200
1c0030c4:	2980018d 	st.w	$r13,$r12,0
1c0030c8:	50001800 	b	24(0x18) # 1c0030e0 <CLOCK_Init+0x21c>
1c0030cc:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c0030d0:	02bde18c 	addi.w	$r12,$r12,-136(0xf78)
1c0030d4:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c0030d8:	038801ad 	ori	$r13,$r13,0x200
1c0030dc:	2980018d 	st.w	$r13,$r12,0
1c0030e0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0030e4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0030e8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0030ec:	00150184 	move	$r4,$r12
1c0030f0:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0030f4:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0030f8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0030fc:	4c000020 	jirl	$r0,$r1,0

1c003100 <SystemClockInit>:
SystemClockInit():
1c003100:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003104:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c003108:	2980a076 	st.w	$r22,$r3,40(0x28)
1c00310c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003110:	29bf52c0 	st.w	$r0,$r22,-44(0xfd4)
1c003114:	29bf62c0 	st.w	$r0,$r22,-40(0xfd8)
1c003118:	29bf72c0 	st.w	$r0,$r22,-36(0xfdc)
1c00311c:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c003120:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c003124:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c003128:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00312c:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c003130:	00150184 	move	$r4,$r12
1c003134:	57fd2fff 	bl	-724(0xffffd2c) # 1c002e60 <CLOCK_StructInit>
1c003138:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c00313c:	29bf52cc 	st.w	$r12,$r22,-44(0xfd4)
1c003140:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c003144:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c003148:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c00314c:	29bf72cc 	st.w	$r12,$r22,-36(0xfdc)
1c003150:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c003154:	0284000c 	addi.w	$r12,$r0,256(0x100)
1c003158:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c00315c:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c003160:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003164:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c003168:	00150184 	move	$r4,$r12
1c00316c:	57fd5bff 	bl	-680(0xffffd58) # 1c002ec4 <CLOCK_Init>
1c003170:	0015008d 	move	$r13,$r4
1c003174:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c003178:	58000dac 	beq	$r13,$r12,12(0xc) # 1c003184 <SystemClockInit+0x84>
1c00317c:	02bffc0c 	addi.w	$r12,$r0,-1(0xfff)
1c003180:	50000800 	b	8(0x8) # 1c003188 <SystemClockInit+0x88>
1c003184:	0015000c 	move	$r12,$r0
1c003188:	00150184 	move	$r4,$r12
1c00318c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c003190:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c003194:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003198:	4c000020 	jirl	$r0,$r1,0

1c00319c <IsGlobalIntOpen>:
IsGlobalIntOpen():
1c00319c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0031a0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0031a4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0031a8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0031ac:	0400000c 	csrrd	$r12,0x0
1c0031b0:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0031b4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0031b8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0031bc:	0340118c 	andi	$r12,$r12,0x4
1c0031c0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0031c4:	00150184 	move	$r4,$r12
1c0031c8:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0031cc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0031d0:	4c000020 	jirl	$r0,$r1,0

1c0031d4 <DisableInt>:
DisableInt():
1c0031d4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0031d8:	29803076 	st.w	$r22,$r3,12(0xc)
1c0031dc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0031e0:	0380100c 	ori	$r12,$r0,0x4
1c0031e4:	04000180 	csrxchg	$r0,$r12,0x0
1c0031e8:	03400000 	andi	$r0,$r0,0x0
1c0031ec:	28803076 	ld.w	$r22,$r3,12(0xc)
1c0031f0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0031f4:	4c000020 	jirl	$r0,$r1,0

1c0031f8 <EnableInt>:
EnableInt():
1c0031f8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0031fc:	29803076 	st.w	$r22,$r3,12(0xc)
1c003200:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003204:	0380100c 	ori	$r12,$r0,0x4
1c003208:	0400018c 	csrxchg	$r12,$r12,0x0
1c00320c:	03400000 	andi	$r0,$r0,0x0
1c003210:	28803076 	ld.w	$r22,$r3,12(0xc)
1c003214:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003218:	4c000020 	jirl	$r0,$r1,0

1c00321c <Set_Timer_stop>:
Set_Timer_stop():
1c00321c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003220:	29803076 	st.w	$r22,$r3,12(0xc)
1c003224:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003228:	04010420 	csrwr	$r0,0x41
1c00322c:	03400000 	andi	$r0,$r0,0x0
1c003230:	28803076 	ld.w	$r22,$r3,12(0xc)
1c003234:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003238:	4c000020 	jirl	$r0,$r1,0

1c00323c <Set_Timer_clear>:
Set_Timer_clear():
1c00323c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003240:	29803076 	st.w	$r22,$r3,12(0xc)
1c003244:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003248:	0380040c 	ori	$r12,$r0,0x1
1c00324c:	0401102c 	csrwr	$r12,0x44
1c003250:	03400000 	andi	$r0,$r0,0x0
1c003254:	28803076 	ld.w	$r22,$r3,12(0xc)
1c003258:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00325c:	4c000020 	jirl	$r0,$r1,0

1c003260 <Wake_Set>:
Wake_Set():
1c003260:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003264:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c003268:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00326c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003270:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003274:	40006980 	beqz	$r12,104(0x68) # 1c0032dc <Wake_Set+0x7c>
1c003278:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00327c:	0040a18c 	slli.w	$r12,$r12,0x8
1c003280:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003284:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c003288:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00328c:	0380218c 	ori	$r12,$r12,0x8
1c003290:	2880018d 	ld.w	$r13,$r12,0
1c003294:	14001fec 	lu12i.w	$r12,255(0xff)
1c003298:	03bffd8c 	ori	$r12,$r12,0xfff
1c00329c:	0014b1ac 	and	$r12,$r13,$r12
1c0032a0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0032a4:	001031ac 	add.w	$r12,$r13,$r12
1c0032a8:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0032ac:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0032b0:	0380318c 	ori	$r12,$r12,0xc
1c0032b4:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c0032b8:	2980018d 	st.w	$r13,$r12,0
1c0032bc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0032c0:	0380118c 	ori	$r12,$r12,0x4
1c0032c4:	2880018d 	ld.w	$r13,$r12,0
1c0032c8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0032cc:	0380118c 	ori	$r12,$r12,0x4
1c0032d0:	038601ad 	ori	$r13,$r13,0x180
1c0032d4:	2980018d 	st.w	$r13,$r12,0
1c0032d8:	50002400 	b	36(0x24) # 1c0032fc <Wake_Set+0x9c>
1c0032dc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0032e0:	0380118c 	ori	$r12,$r12,0x4
1c0032e4:	2880018e 	ld.w	$r14,$r12,0
1c0032e8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0032ec:	0380118c 	ori	$r12,$r12,0x4
1c0032f0:	02b9fc0d 	addi.w	$r13,$r0,-385(0xe7f)
1c0032f4:	0014b5cd 	and	$r13,$r14,$r13
1c0032f8:	2980018d 	st.w	$r13,$r12,0
1c0032fc:	03400000 	andi	$r0,$r0,0x0
1c003300:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c003304:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003308:	4c000020 	jirl	$r0,$r1,0

1c00330c <PMU_GetRstRrc>:
PMU_GetRstRrc():
1c00330c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003310:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003314:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003318:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00331c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003320:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c003324:	1418000c 	lu12i.w	$r12,49152(0xc000)
1c003328:	0014b1ac 	and	$r12,$r13,$r12
1c00332c:	44000d80 	bnez	$r12,12(0xc) # 1c003338 <PMU_GetRstRrc+0x2c>
1c003330:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003334:	50003000 	b	48(0x30) # 1c003364 <PMU_GetRstRrc+0x58>
1c003338:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00333c:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c003340:	1418000c 	lu12i.w	$r12,49152(0xc000)
1c003344:	0014b1ad 	and	$r13,$r13,$r12
1c003348:	1418000c 	lu12i.w	$r12,49152(0xc000)
1c00334c:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c00335c <PMU_GetRstRrc+0x50>
1c003350:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c003354:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003358:	50000c00 	b	12(0xc) # 1c003364 <PMU_GetRstRrc+0x58>
1c00335c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c003360:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003364:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003368:	00150184 	move	$r4,$r12
1c00336c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003370:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003374:	4c000020 	jirl	$r0,$r1,0

1c003378 <PMU_GetBootSpiStatus>:
PMU_GetBootSpiStatus():
1c003378:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00337c:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003380:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003384:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003388:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c00338c:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c003390:	0380198c 	ori	$r12,$r12,0x6
1c003394:	2a00018c 	ld.bu	$r12,$r12,0
1c003398:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00339c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0033a0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0033a4:	0340058c 	andi	$r12,$r12,0x1
1c0033a8:	40000d80 	beqz	$r12,12(0xc) # 1c0033b4 <PMU_GetBootSpiStatus+0x3c>
1c0033ac:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0033b0:	50000800 	b	8(0x8) # 1c0033b8 <PMU_GetBootSpiStatus+0x40>
1c0033b4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0033b8:	00150184 	move	$r4,$r12
1c0033bc:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0033c0:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0033c4:	4c000020 	jirl	$r0,$r1,0

1c0033c8 <ls1x_logo>:
ls1x_logo():
1c0033c8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0033cc:	29803061 	st.w	$r1,$r3,12(0xc)
1c0033d0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0033d4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0033d8:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0033dc:	0293f084 	addi.w	$r4,$r4,1276(0x4fc)
1c0033e0:	57e7b7ff 	bl	-6220(0xfffe7b4) # 1c001b94 <myprintf>
1c0033e4:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0033e8:	0293d084 	addi.w	$r4,$r4,1268(0x4f4)
1c0033ec:	57e7abff 	bl	-6232(0xfffe7a8) # 1c001b94 <myprintf>
1c0033f0:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0033f4:	02953084 	addi.w	$r4,$r4,1356(0x54c)
1c0033f8:	57e79fff 	bl	-6244(0xfffe79c) # 1c001b94 <myprintf>
1c0033fc:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003400:	02969084 	addi.w	$r4,$r4,1444(0x5a4)
1c003404:	57e793ff 	bl	-6256(0xfffe790) # 1c001b94 <myprintf>
1c003408:	1c000084 	pcaddu12i	$r4,4(0x4)
1c00340c:	0297f084 	addi.w	$r4,$r4,1532(0x5fc)
1c003410:	57e787ff 	bl	-6268(0xfffe784) # 1c001b94 <myprintf>
1c003414:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003418:	02995084 	addi.w	$r4,$r4,1620(0x654)
1c00341c:	57e77bff 	bl	-6280(0xfffe778) # 1c001b94 <myprintf>
1c003420:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003424:	029ab084 	addi.w	$r4,$r4,1708(0x6ac)
1c003428:	57e76fff 	bl	-6292(0xfffe76c) # 1c001b94 <myprintf>
1c00342c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003430:	029c1084 	addi.w	$r4,$r4,1796(0x704)
1c003434:	57e763ff 	bl	-6304(0xfffe760) # 1c001b94 <myprintf>
1c003438:	1c000084 	pcaddu12i	$r4,4(0x4)
1c00343c:	029d7084 	addi.w	$r4,$r4,1884(0x75c)
1c003440:	57e757ff 	bl	-6316(0xfffe754) # 1c001b94 <myprintf>
1c003444:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003448:	029ed084 	addi.w	$r4,$r4,1972(0x7b4)
1c00344c:	57e74bff 	bl	-6328(0xfffe748) # 1c001b94 <myprintf>
1c003450:	03400000 	andi	$r0,$r0,0x0
1c003454:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003458:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00345c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003460:	4c000020 	jirl	$r0,$r1,0

1c003464 <get_count>:
get_count():
1c003464:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003468:	29807076 	st.w	$r22,$r3,28(0x1c)
1c00346c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003470:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003474:	0000600c 	rdtimel.w	$r12,$r0
1c003478:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00347c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003480:	00150184 	move	$r4,$r12
1c003484:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003488:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00348c:	4c000020 	jirl	$r0,$r1,0

1c003490 <open_count>:
open_count():
1c003490:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003494:	29803076 	st.w	$r22,$r3,12(0xc)
1c003498:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00349c:	0380400c 	ori	$r12,$r0,0x10
1c0034a0:	0402bd80 	csrxchg	$r0,$r12,0xaf
1c0034a4:	03400000 	andi	$r0,$r0,0x0
1c0034a8:	28803076 	ld.w	$r22,$r3,12(0xc)
1c0034ac:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0034b0:	4c000020 	jirl	$r0,$r1,0

1c0034b4 <start_count>:
start_count():
1c0034b4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0034b8:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0034bc:	29806076 	st.w	$r22,$r3,24(0x18)
1c0034c0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0034c4:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0034c8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0034cc:	29800180 	st.w	$r0,$r12,0
1c0034d0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0034d4:	29801180 	st.w	$r0,$r12,4(0x4)
1c0034d8:	57ff8fff 	bl	-116(0xfffff8c) # 1c003464 <get_count>
1c0034dc:	0015008d 	move	$r13,$r4
1c0034e0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0034e4:	2980018d 	st.w	$r13,$r12,0
1c0034e8:	03400000 	andi	$r0,$r0,0x0
1c0034ec:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0034f0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0034f4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0034f8:	4c000020 	jirl	$r0,$r1,0

1c0034fc <stop_count>:
stop_count():
1c0034fc:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003500:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c003504:	2980a076 	st.w	$r22,$r3,40(0x28)
1c003508:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00350c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003510:	57ff57ff 	bl	-172(0xfffff54) # 1c003464 <get_count>
1c003514:	0015008d 	move	$r13,$r4
1c003518:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00351c:	2980118d 	st.w	$r13,$r12,4(0x4)
1c003520:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003524:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c003528:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00352c:	2880018c 	ld.w	$r12,$r12,0
1c003530:	68001dac 	bltu	$r13,$r12,28(0x1c) # 1c00354c <stop_count+0x50>
1c003534:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003538:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c00353c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003540:	2880018c 	ld.w	$r12,$r12,0
1c003544:	001131ac 	sub.w	$r12,$r13,$r12
1c003548:	50002800 	b	40(0x28) # 1c003570 <stop_count+0x74>
1c00354c:	02bffc0c 	addi.w	$r12,$r0,-1(0xfff)
1c003550:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003554:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003558:	2880018c 	ld.w	$r12,$r12,0
1c00355c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003560:	001131ad 	sub.w	$r13,$r13,$r12
1c003564:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003568:	2880118c 	ld.w	$r12,$r12,4(0x4)
1c00356c:	001031ac 	add.w	$r12,$r13,$r12
1c003570:	00150184 	move	$r4,$r12
1c003574:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c003578:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c00357c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003580:	4c000020 	jirl	$r0,$r1,0

1c003584 <delay_cycle>:
delay_cycle():
1c003584:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003588:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c00358c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c003590:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003594:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003598:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00359c:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c0035a0:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c0035a4:	02bf92cc 	addi.w	$r12,$r22,-28(0xfe4)
1c0035a8:	00150184 	move	$r4,$r12
1c0035ac:	57ff0bff 	bl	-248(0xfffff08) # 1c0034b4 <start_count>
1c0035b0:	50001400 	b	20(0x14) # 1c0035c4 <delay_cycle+0x40>
1c0035b4:	02bf92cc 	addi.w	$r12,$r22,-28(0xfe4)
1c0035b8:	00150184 	move	$r4,$r12
1c0035bc:	57ff43ff 	bl	-192(0xfffff40) # 1c0034fc <stop_count>
1c0035c0:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0035c4:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0035c8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0035cc:	6bffe9ac 	bltu	$r13,$r12,-24(0x3ffe8) # 1c0035b4 <delay_cycle+0x30>
1c0035d0:	03400000 	andi	$r0,$r0,0x0
1c0035d4:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0035d8:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0035dc:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0035e0:	4c000020 	jirl	$r0,$r1,0

1c0035e4 <delay_us>:
delay_us():
1c0035e4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0035e8:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0035ec:	29806076 	st.w	$r22,$r3,24(0x18)
1c0035f0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0035f4:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0035f8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0035fc:	00408d8c 	slli.w	$r12,$r12,0x3
1c003600:	00150184 	move	$r4,$r12
1c003604:	57ff83ff 	bl	-128(0xfffff80) # 1c003584 <delay_cycle>
1c003608:	03400000 	andi	$r0,$r0,0x0
1c00360c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003610:	28806076 	ld.w	$r22,$r3,24(0x18)
1c003614:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003618:	4c000020 	jirl	$r0,$r1,0

1c00361c <delay_ms>:
delay_ms():
1c00361c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003620:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003624:	29806076 	st.w	$r22,$r3,24(0x18)
1c003628:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00362c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c003630:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003634:	1400002c 	lu12i.w	$r12,1(0x1)
1c003638:	03bd018c 	ori	$r12,$r12,0xf40
1c00363c:	001c31ac 	mul.w	$r12,$r13,$r12
1c003640:	00150184 	move	$r4,$r12
1c003644:	57ff43ff 	bl	-192(0xfffff40) # 1c003584 <delay_cycle>
1c003648:	03400000 	andi	$r0,$r0,0x0
1c00364c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003650:	28806076 	ld.w	$r22,$r3,24(0x18)
1c003654:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003658:	4c000020 	jirl	$r0,$r1,0

1c00365c <memset>:
memset():
1c00365c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003660:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c003664:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003668:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00366c:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c003670:	29bf52c6 	st.w	$r6,$r22,-44(0xfd4)
1c003674:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003678:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00367c:	50001c00 	b	28(0x1c) # 1c003698 <memset+0x3c>
1c003680:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003684:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c003688:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c00368c:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c003690:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c003694:	2900018d 	st.b	$r13,$r12,0
1c003698:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c00369c:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c0036a0:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c0036a4:	47ffdd9f 	bnez	$r12,-36(0x7fffdc) # 1c003680 <memset+0x24>
1c0036a8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0036ac:	00150184 	move	$r4,$r12
1c0036b0:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c0036b4:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0036b8:	4c000020 	jirl	$r0,$r1,0

1c0036bc <strcpy>:
strcpy():
1c0036bc:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0036c0:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c0036c4:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0036c8:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0036cc:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c0036d0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0036d4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0036d8:	03400000 	andi	$r0,$r0,0x0
1c0036dc:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0036e0:	028005ac 	addi.w	$r12,$r13,1(0x1)
1c0036e4:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c0036e8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0036ec:	0280058e 	addi.w	$r14,$r12,1(0x1)
1c0036f0:	29bf72ce 	st.w	$r14,$r22,-36(0xfdc)
1c0036f4:	280001ad 	ld.b	$r13,$r13,0
1c0036f8:	2900018d 	st.b	$r13,$r12,0
1c0036fc:	2800018c 	ld.b	$r12,$r12,0
1c003700:	47ffdd9f 	bnez	$r12,-36(0x7fffdc) # 1c0036dc <strcpy+0x20>
1c003704:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003708:	00150184 	move	$r4,$r12
1c00370c:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c003710:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003714:	4c000020 	jirl	$r0,$r1,0

1c003718 <strlen>:
strlen():
1c003718:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c00371c:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c003720:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003724:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003728:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00372c:	50001000 	b	16(0x10) # 1c00373c <strlen+0x24>
1c003730:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003734:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003738:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00373c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003740:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c003744:	29bf72cd 	st.w	$r13,$r22,-36(0xfdc)
1c003748:	2800018c 	ld.b	$r12,$r12,0
1c00374c:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c003730 <strlen+0x18>
1c003750:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003754:	00150184 	move	$r4,$r12
1c003758:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c00375c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003760:	4c000020 	jirl	$r0,$r1,0

1c003764 <EXTI_ClearITPendingBit>:
EXTI_ClearITPendingBit():
1c003764:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003768:	29807076 	st.w	$r22,$r3,28(0x1c)
1c00376c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003770:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c003774:	29bfa2c5 	st.w	$r5,$r22,-24(0xfe8)
1c003778:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00377c:	2880318d 	ld.w	$r13,$r12,12(0xc)
1c003780:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c003784:	001531ad 	or	$r13,$r13,$r12
1c003788:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00378c:	2980318d 	st.w	$r13,$r12,12(0xc)
1c003790:	03400000 	andi	$r0,$r0,0x0
1c003794:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003798:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00379c:	4c000020 	jirl	$r0,$r1,0

1c0037a0 <WDG_getOddValue>:
WDG_getOddValue():
1c0037a0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0037a4:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c0037a8:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0037ac:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0037b0:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0037b4:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c0037b8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0037bc:	50003800 	b	56(0x38) # 1c0037f4 <WDG_getOddValue+0x54>
1c0037c0:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c0037c4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0037c8:	001731ac 	sll.w	$r12,$r13,$r12
1c0037cc:	0015018d 	move	$r13,$r12
1c0037d0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0037d4:	0014b1ac 	and	$r12,$r13,$r12
1c0037d8:	40001180 	beqz	$r12,16(0x10) # 1c0037e8 <WDG_getOddValue+0x48>
1c0037dc:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0037e0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0037e4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0037e8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0037ec:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0037f0:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0037f4:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0037f8:	0280380c 	addi.w	$r12,$r0,14(0xe)
1c0037fc:	67ffc58d 	bge	$r12,$r13,-60(0x3ffc4) # 1c0037c0 <WDG_getOddValue+0x20>
1c003800:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c003804:	0340058c 	andi	$r12,$r12,0x1
1c003808:	44000d80 	bnez	$r12,12(0xc) # 1c003814 <WDG_getOddValue+0x74>
1c00380c:	1400010c 	lu12i.w	$r12,8(0x8)
1c003810:	50000800 	b	8(0x8) # 1c003818 <WDG_getOddValue+0x78>
1c003814:	0015000c 	move	$r12,$r0
1c003818:	00150184 	move	$r4,$r12
1c00381c:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c003820:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003824:	4c000020 	jirl	$r0,$r1,0

1c003828 <WDG_SetWatchDog>:
WDG_SetWatchDog():
1c003828:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00382c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003830:	29806076 	st.w	$r22,$r3,24(0x18)
1c003834:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003838:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00383c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003840:	140000ec 	lu12i.w	$r12,7(0x7)
1c003844:	03bffd8c 	ori	$r12,$r12,0xfff
1c003848:	0014b1ac 	and	$r12,$r13,$r12
1c00384c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003850:	28bfb2c4 	ld.w	$r4,$r22,-20(0xfec)
1c003854:	57ff4fff 	bl	-180(0xfffff4c) # 1c0037a0 <WDG_getOddValue>
1c003858:	0015008c 	move	$r12,$r4
1c00385c:	0015018d 	move	$r13,$r12
1c003860:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003864:	0015358c 	or	$r12,$r12,$r13
1c003868:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00386c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003870:	154ab4ad 	lu12i.w	$r13,-371291(0xa55a5)
1c003874:	0396a9ad 	ori	$r13,$r13,0x5aa
1c003878:	2980d18d 	st.w	$r13,$r12,52(0x34)
1c00387c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003880:	0014300c 	nor	$r12,$r0,$r12
1c003884:	0040c18c 	slli.w	$r12,$r12,0x10
1c003888:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c00388c:	001531ac 	or	$r12,$r13,$r12
1c003890:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003894:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003898:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c00389c:	2980c18d 	st.w	$r13,$r12,48(0x30)
1c0038a0:	03400000 	andi	$r0,$r0,0x0
1c0038a4:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0038a8:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0038ac:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0038b0:	4c000020 	jirl	$r0,$r1,0

1c0038b4 <WDG_DogFeed>:
WDG_DogFeed():
1c0038b4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0038b8:	29803076 	st.w	$r22,$r3,12(0xc)
1c0038bc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0038c0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0038c4:	154ab4ad 	lu12i.w	$r13,-371291(0xa55a5)
1c0038c8:	0396a9ad 	ori	$r13,$r13,0x5aa
1c0038cc:	2980d18d 	st.w	$r13,$r12,52(0x34)
1c0038d0:	03400000 	andi	$r0,$r0,0x0
1c0038d4:	28803076 	ld.w	$r22,$r3,12(0xc)
1c0038d8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0038dc:	4c000020 	jirl	$r0,$r1,0

1c0038e0 <WdgInit>:
WdgInit():
1c0038e0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0038e4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0038e8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0038ec:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0038f0:	150000ec 	lu12i.w	$r12,-524281(0x80007)
1c0038f4:	03bffd84 	ori	$r4,$r12,0xfff
1c0038f8:	57ff33ff 	bl	-208(0xfffff30) # 1c003828 <WDG_SetWatchDog>
1c0038fc:	03400000 	andi	$r0,$r0,0x0
1c003900:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003904:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003908:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00390c:	4c000020 	jirl	$r0,$r1,0

1c003910 <Adc_powerOn>:
Adc_powerOn():
1c003910:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003914:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003918:	29806076 	st.w	$r22,$r3,24(0x18)
1c00391c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003920:	57f87fff 	bl	-1924(0xffff87c) # 1c00319c <IsGlobalIntOpen>
1c003924:	0015008c 	move	$r12,$r4
1c003928:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c00392c:	57f8abff 	bl	-1880(0xffff8a8) # 1c0031d4 <DisableInt>
1c003930:	157fd60d 	lu12i.w	$r13,-262480(0xbfeb0)
1c003934:	288001ac 	ld.w	$r12,$r13,0
1c003938:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c00393c:	007041cc 	bstrins.w	$r12,$r14,0x10,0x10
1c003940:	298001ac 	st.w	$r12,$r13,0
1c003944:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003948:	40000980 	beqz	$r12,8(0x8) # 1c003950 <Adc_powerOn+0x40>
1c00394c:	57f8afff 	bl	-1876(0xffff8ac) # 1c0031f8 <EnableInt>
1c003950:	03400000 	andi	$r0,$r0,0x0
1c003954:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003958:	28806076 	ld.w	$r22,$r3,24(0x18)
1c00395c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003960:	4c000020 	jirl	$r0,$r1,0

1c003964 <Adc_open>:
Adc_open():
1c003964:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003968:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c00396c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c003970:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003974:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003978:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c00397c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003980:	001731ac 	sll.w	$r12,$r13,$r12
1c003984:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003988:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00398c:	0340058c 	andi	$r12,$r12,0x1
1c003990:	40003580 	beqz	$r12,52(0x34) # 1c0039c4 <Adc_open+0x60>
1c003994:	57f80bff 	bl	-2040(0xffff808) # 1c00319c <IsGlobalIntOpen>
1c003998:	0015008c 	move	$r12,$r4
1c00399c:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c0039a0:	57f837ff 	bl	-1996(0xffff834) # 1c0031d4 <DisableInt>
1c0039a4:	157fd60d 	lu12i.w	$r13,-262480(0xbfeb0)
1c0039a8:	288001ac 	ld.w	$r12,$r13,0
1c0039ac:	0071440c 	bstrins.w	$r12,$r0,0x11,0x11
1c0039b0:	298001ac 	st.w	$r12,$r13,0
1c0039b4:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c0039b8:	40004980 	beqz	$r12,72(0x48) # 1c003a00 <Adc_open+0x9c>
1c0039bc:	57f83fff 	bl	-1988(0xffff83c) # 1c0031f8 <EnableInt>
1c0039c0:	50004000 	b	64(0x40) # 1c003a00 <Adc_open+0x9c>
1c0039c4:	57f7dbff 	bl	-2088(0xffff7d8) # 1c00319c <IsGlobalIntOpen>
1c0039c8:	0015008c 	move	$r12,$r4
1c0039cc:	293faacc 	st.b	$r12,$r22,-22(0xfea)
1c0039d0:	57f807ff 	bl	-2044(0xffff804) # 1c0031d4 <DisableInt>
1c0039d4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0039d8:	0044918c 	srli.w	$r12,$r12,0x4
1c0039dc:	157fd60d 	lu12i.w	$r13,-262480(0xbfeb0)
1c0039e0:	03403d8c 	andi	$r12,$r12,0xf
1c0039e4:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c0039e8:	288001ac 	ld.w	$r12,$r13,0
1c0039ec:	007751cc 	bstrins.w	$r12,$r14,0x17,0x14
1c0039f0:	298001ac 	st.w	$r12,$r13,0
1c0039f4:	2a3faacc 	ld.bu	$r12,$r22,-22(0xfea)
1c0039f8:	40000980 	beqz	$r12,8(0x8) # 1c003a00 <Adc_open+0x9c>
1c0039fc:	57f7ffff 	bl	-2052(0xffff7fc) # 1c0031f8 <EnableInt>
1c003a00:	03400000 	andi	$r0,$r0,0x0
1c003a04:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c003a08:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c003a0c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003a10:	4c000020 	jirl	$r0,$r1,0

1c003a14 <Adc_close>:
Adc_close():
1c003a14:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003a18:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c003a1c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c003a20:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003a24:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003a28:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c003a2c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003a30:	001731ac 	sll.w	$r12,$r13,$r12
1c003a34:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003a38:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003a3c:	0340058c 	andi	$r12,$r12,0x1
1c003a40:	40003980 	beqz	$r12,56(0x38) # 1c003a78 <Adc_close+0x64>
1c003a44:	57f75bff 	bl	-2216(0xffff758) # 1c00319c <IsGlobalIntOpen>
1c003a48:	0015008c 	move	$r12,$r4
1c003a4c:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c003a50:	57f787ff 	bl	-2172(0xffff784) # 1c0031d4 <DisableInt>
1c003a54:	157fd60d 	lu12i.w	$r13,-262480(0xbfeb0)
1c003a58:	288001ac 	ld.w	$r12,$r13,0
1c003a5c:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c003a60:	007145cc 	bstrins.w	$r12,$r14,0x11,0x11
1c003a64:	298001ac 	st.w	$r12,$r13,0
1c003a68:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c003a6c:	40007980 	beqz	$r12,120(0x78) # 1c003ae4 <Adc_close+0xd0>
1c003a70:	57f78bff 	bl	-2168(0xffff788) # 1c0031f8 <EnableInt>
1c003a74:	50007000 	b	112(0x70) # 1c003ae4 <Adc_close+0xd0>
1c003a78:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003a7c:	2880018c 	ld.w	$r12,$r12,0
1c003a80:	0077d18c 	bstrpick.w	$r12,$r12,0x17,0x14
1c003a84:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c003a88:	293faacc 	st.b	$r12,$r22,-22(0xfea)
1c003a8c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003a90:	0044918c 	srli.w	$r12,$r12,0x4
1c003a94:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c003a98:	0014300c 	nor	$r12,$r0,$r12
1c003a9c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c003aa0:	2a3faacc 	ld.bu	$r12,$r22,-22(0xfea)
1c003aa4:	0014b1ac 	and	$r12,$r13,$r12
1c003aa8:	293faacc 	st.b	$r12,$r22,-22(0xfea)
1c003aac:	57f6f3ff 	bl	-2320(0xffff6f0) # 1c00319c <IsGlobalIntOpen>
1c003ab0:	0015008c 	move	$r12,$r4
1c003ab4:	293fa6cc 	st.b	$r12,$r22,-23(0xfe9)
1c003ab8:	57f71fff 	bl	-2276(0xffff71c) # 1c0031d4 <DisableInt>
1c003abc:	157fd60d 	lu12i.w	$r13,-262480(0xbfeb0)
1c003ac0:	2a3faacc 	ld.bu	$r12,$r22,-22(0xfea)
1c003ac4:	03403d8c 	andi	$r12,$r12,0xf
1c003ac8:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c003acc:	288001ac 	ld.w	$r12,$r13,0
1c003ad0:	007751cc 	bstrins.w	$r12,$r14,0x17,0x14
1c003ad4:	298001ac 	st.w	$r12,$r13,0
1c003ad8:	2a3fa6cc 	ld.bu	$r12,$r22,-23(0xfe9)
1c003adc:	40000980 	beqz	$r12,8(0x8) # 1c003ae4 <Adc_close+0xd0>
1c003ae0:	57f71bff 	bl	-2280(0xffff718) # 1c0031f8 <EnableInt>
1c003ae4:	03400000 	andi	$r0,$r0,0x0
1c003ae8:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c003aec:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c003af0:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003af4:	4c000020 	jirl	$r0,$r1,0

1c003af8 <Adc_Measure>:
Adc_Measure():
1c003af8:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003afc:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c003b00:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003b04:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003b08:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c003b0c:	297faac0 	st.h	$r0,$r22,-22(0xfea)
1c003b10:	297fbac0 	st.h	$r0,$r22,-18(0xfee)
1c003b14:	50008400 	b	132(0x84) # 1c003b98 <Adc_Measure+0xa0>
1c003b18:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003b1c:	0381b18c 	ori	$r12,$r12,0x6c
1c003b20:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c003b24:	038401ad 	ori	$r13,$r13,0x100
1c003b28:	2980018d 	st.w	$r13,$r12,0
1c003b2c:	03400000 	andi	$r0,$r0,0x0
1c003b30:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003b34:	0381b18c 	ori	$r12,$r12,0x6c
1c003b38:	2880018c 	ld.w	$r12,$r12,0
1c003b3c:	0344018c 	andi	$r12,$r12,0x100
1c003b40:	47fff19f 	bnez	$r12,-16(0x7ffff0) # 1c003b30 <Adc_Measure+0x38>
1c003b44:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003b48:	0381c18c 	ori	$r12,$r12,0x70
1c003b4c:	2880018c 	ld.w	$r12,$r12,0
1c003b50:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003b54:	037ffd8c 	andi	$r12,$r12,0xfff
1c003b58:	297fa2cc 	st.h	$r12,$r22,-24(0xfe8)
1c003b5c:	2a7fbacd 	ld.hu	$r13,$r22,-18(0xfee)
1c003b60:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c003b64:	6c00298d 	bgeu	$r12,$r13,40(0x28) # 1c003b8c <Adc_Measure+0x94>
1c003b68:	2a7faacd 	ld.hu	$r13,$r22,-22(0xfea)
1c003b6c:	2a7fa2cc 	ld.hu	$r12,$r22,-24(0xfe8)
1c003b70:	001031ac 	add.w	$r12,$r13,$r12
1c003b74:	297faacc 	st.h	$r12,$r22,-22(0xfea)
1c003b78:	2a7fa2cd 	ld.hu	$r13,$r22,-24(0xfe8)
1c003b7c:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c003b80:	6c000d8d 	bgeu	$r12,$r13,12(0xc) # 1c003b8c <Adc_Measure+0x94>
1c003b84:	2a7fa2cc 	ld.hu	$r12,$r22,-24(0xfe8)
1c003b88:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c003b8c:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c003b90:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003b94:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c003b98:	2a7fbacd 	ld.hu	$r13,$r22,-18(0xfee)
1c003b9c:	0280180c 	addi.w	$r12,$r0,6(0x6)
1c003ba0:	6fff798d 	bgeu	$r12,$r13,-136(0x3ff78) # 1c003b18 <Adc_Measure+0x20>
1c003ba4:	2a7faacd 	ld.hu	$r13,$r22,-22(0xfea)
1c003ba8:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c003bac:	001131ad 	sub.w	$r13,$r13,$r12
1c003bb0:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c003bb4:	002031ae 	div.w	$r14,$r13,$r12
1c003bb8:	5c000980 	bne	$r12,$r0,8(0x8) # 1c003bc0 <Adc_Measure+0xc8>
1c003bbc:	002a0007 	break	0x7
1c003bc0:	006f81cc 	bstrpick.w	$r12,$r14,0xf,0x0
1c003bc4:	00150184 	move	$r4,$r12
1c003bc8:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c003bcc:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003bd0:	4c000020 	jirl	$r0,$r1,0

1c003bd4 <Adc_getVoltage>:
Adc_getVoltage():
1c003bd4:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003bd8:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c003bdc:	2980a076 	st.w	$r22,$r3,40(0x28)
1c003be0:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003be4:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003be8:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c003bec:	57ff0fff 	bl	-244(0xfffff0c) # 1c003af8 <Adc_Measure>
1c003bf0:	0015008c 	move	$r12,$r4
1c003bf4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003bf8:	02800c04 	addi.w	$r4,$r0,3(0x3)
1c003bfc:	57feffff 	bl	-260(0xffffefc) # 1c003af8 <Adc_Measure>
1c003c00:	0015008c 	move	$r12,$r4
1c003c04:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c003c08:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003c0c:	028fa00c 	addi.w	$r12,$r0,1000(0x3e8)
1c003c10:	001c31ad 	mul.w	$r13,$r13,$r12
1c003c14:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c003c18:	002131ae 	div.wu	$r14,$r13,$r12
1c003c1c:	5c000980 	bne	$r12,$r0,8(0x8) # 1c003c24 <Adc_getVoltage+0x50>
1c003c20:	002a0007 	break	0x7
1c003c24:	006f81cc 	bstrpick.w	$r12,$r14,0xf,0x0
1c003c28:	00150184 	move	$r4,$r12
1c003c2c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c003c30:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c003c34:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003c38:	4c000020 	jirl	$r0,$r1,0

1c003c3c <TOUCH_GetBaseVal>:
TOUCH_GetBaseVal():
1c003c3c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003c40:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003c44:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003c48:	0015008c 	move	$r12,$r4
1c003c4c:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c003c50:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c003c54:	0040898c 	slli.w	$r12,$r12,0x2
1c003c58:	0015018d 	move	$r13,$r12
1c003c5c:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c003c60:	0381018c 	ori	$r12,$r12,0x40
1c003c64:	001031ac 	add.w	$r12,$r13,$r12
1c003c68:	2880018c 	ld.w	$r12,$r12,0
1c003c6c:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003c70:	037ffd8c 	andi	$r12,$r12,0xfff
1c003c74:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003c78:	00150184 	move	$r4,$r12
1c003c7c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003c80:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003c84:	4c000020 	jirl	$r0,$r1,0

1c003c88 <TOUCH_GetCountValue>:
TOUCH_GetCountValue():
1c003c88:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003c8c:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003c90:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003c94:	0015008c 	move	$r12,$r4
1c003c98:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c003c9c:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c003ca0:	0040898c 	slli.w	$r12,$r12,0x2
1c003ca4:	0015018d 	move	$r13,$r12
1c003ca8:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c003cac:	0382018c 	ori	$r12,$r12,0x80
1c003cb0:	001031ac 	add.w	$r12,$r13,$r12
1c003cb4:	2880018c 	ld.w	$r12,$r12,0
1c003cb8:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003cbc:	037ffd8c 	andi	$r12,$r12,0xfff
1c003cc0:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003cc4:	00150184 	move	$r4,$r12
1c003cc8:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003ccc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003cd0:	4c000020 	jirl	$r0,$r1,0

1c003cd4 <Printf_KeyChannel>:
Printf_KeyChannel():
1c003cd4:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003cd8:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c003cdc:	2980a076 	st.w	$r22,$r3,40(0x28)
1c003ce0:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003ce4:	0015008c 	move	$r12,$r4
1c003ce8:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c003cec:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003cf0:	50003400 	b	52(0x34) # 1c003d24 <Printf_KeyChannel+0x50>
1c003cf4:	2a7f7acd 	ld.hu	$r13,$r22,-34(0xfde)
1c003cf8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003cfc:	001831ac 	sra.w	$r12,$r13,$r12
1c003d00:	0340058c 	andi	$r12,$r12,0x1
1c003d04:	40001580 	beqz	$r12,20(0x14) # 1c003d18 <Printf_KeyChannel+0x44>
1c003d08:	28bfb2c5 	ld.w	$r5,$r22,-20(0xfec)
1c003d0c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003d10:	02bd4084 	addi.w	$r4,$r4,-176(0xf50)
1c003d14:	57de83ff 	bl	-8576(0xfffde80) # 1c001b94 <myprintf>
1c003d18:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003d1c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003d20:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003d24:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003d28:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003d2c:	6fffc98d 	bgeu	$r12,$r13,-56(0x3ffc8) # 1c003cf4 <Printf_KeyChannel+0x20>
1c003d30:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003d34:	02bcc084 	addi.w	$r4,$r4,-208(0xf30)
1c003d38:	57de5fff 	bl	-8612(0xfffde5c) # 1c001b94 <myprintf>
1c003d3c:	03400000 	andi	$r0,$r0,0x0
1c003d40:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c003d44:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c003d48:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003d4c:	4c000020 	jirl	$r0,$r1,0

1c003d50 <Printf_KeyType>:
Printf_KeyType():
1c003d50:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003d54:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003d58:	29806076 	st.w	$r22,$r3,24(0x18)
1c003d5c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003d60:	0015008c 	move	$r12,$r4
1c003d64:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c003d68:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003d6c:	0340058c 	andi	$r12,$r12,0x1
1c003d70:	40001180 	beqz	$r12,16(0x10) # 1c003d80 <Printf_KeyType+0x30>
1c003d74:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003d78:	02bbc084 	addi.w	$r4,$r4,-272(0xef0)
1c003d7c:	57de1bff 	bl	-8680(0xfffde18) # 1c001b94 <myprintf>
1c003d80:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003d84:	0340098c 	andi	$r12,$r12,0x2
1c003d88:	40001180 	beqz	$r12,16(0x10) # 1c003d98 <Printf_KeyType+0x48>
1c003d8c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003d90:	02bb8084 	addi.w	$r4,$r4,-288(0xee0)
1c003d94:	57de03ff 	bl	-8704(0xfffde00) # 1c001b94 <myprintf>
1c003d98:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003d9c:	0340118c 	andi	$r12,$r12,0x4
1c003da0:	40001180 	beqz	$r12,16(0x10) # 1c003db0 <Printf_KeyType+0x60>
1c003da4:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003da8:	02bb4084 	addi.w	$r4,$r4,-304(0xed0)
1c003dac:	57ddebff 	bl	-8728(0xfffdde8) # 1c001b94 <myprintf>
1c003db0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003db4:	0340218c 	andi	$r12,$r12,0x8
1c003db8:	40001180 	beqz	$r12,16(0x10) # 1c003dc8 <Printf_KeyType+0x78>
1c003dbc:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003dc0:	02bb1084 	addi.w	$r4,$r4,-316(0xec4)
1c003dc4:	57ddd3ff 	bl	-8752(0xfffddd0) # 1c001b94 <myprintf>
1c003dc8:	03400000 	andi	$r0,$r0,0x0
1c003dcc:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003dd0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c003dd4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003dd8:	4c000020 	jirl	$r0,$r1,0

1c003ddc <Printf_KeyVal>:
Printf_KeyVal():
1c003ddc:	02bd4063 	addi.w	$r3,$r3,-176(0xf50)
1c003de0:	2982b061 	st.w	$r1,$r3,172(0xac)
1c003de4:	2982a076 	st.w	$r22,$r3,168(0xa8)
1c003de8:	0282c076 	addi.w	$r22,$r3,176(0xb0)
1c003dec:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003df0:	5000d800 	b	216(0xd8) # 1c003ec8 <Printf_KeyVal+0xec>
1c003df4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003df8:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003dfc:	00150184 	move	$r4,$r12
1c003e00:	57fe8bff 	bl	-376(0xffffe88) # 1c003c88 <TOUCH_GetCountValue>
1c003e04:	0015008c 	move	$r12,$r4
1c003e08:	0015018d 	move	$r13,$r12
1c003e0c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e10:	0040898c 	slli.w	$r12,$r12,0x2
1c003e14:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003e18:	001031cc 	add.w	$r12,$r14,$r12
1c003e1c:	29bdb18d 	st.w	$r13,$r12,-148(0xf6c)
1c003e20:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e24:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003e28:	00150184 	move	$r4,$r12
1c003e2c:	57fe13ff 	bl	-496(0xffffe10) # 1c003c3c <TOUCH_GetBaseVal>
1c003e30:	0015008c 	move	$r12,$r4
1c003e34:	0015018d 	move	$r13,$r12
1c003e38:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e3c:	0040898c 	slli.w	$r12,$r12,0x2
1c003e40:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003e44:	001031cc 	add.w	$r12,$r14,$r12
1c003e48:	29be718d 	st.w	$r13,$r12,-100(0xf9c)
1c003e4c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e50:	0040898c 	slli.w	$r12,$r12,0x2
1c003e54:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003e58:	001031ac 	add.w	$r12,$r13,$r12
1c003e5c:	28be718c 	ld.w	$r12,$r12,-100(0xf9c)
1c003e60:	40004980 	beqz	$r12,72(0x48) # 1c003ea8 <Printf_KeyVal+0xcc>
1c003e64:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e68:	0040898c 	slli.w	$r12,$r12,0x2
1c003e6c:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003e70:	001031ac 	add.w	$r12,$r13,$r12
1c003e74:	28be718d 	ld.w	$r13,$r12,-100(0xf9c)
1c003e78:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e7c:	0040898c 	slli.w	$r12,$r12,0x2
1c003e80:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003e84:	001031cc 	add.w	$r12,$r14,$r12
1c003e88:	28bdb18c 	ld.w	$r12,$r12,-148(0xf6c)
1c003e8c:	001131ad 	sub.w	$r13,$r13,$r12
1c003e90:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e94:	0040898c 	slli.w	$r12,$r12,0x2
1c003e98:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003e9c:	001031cc 	add.w	$r12,$r14,$r12
1c003ea0:	29bf318d 	st.w	$r13,$r12,-52(0xfcc)
1c003ea4:	50001800 	b	24(0x18) # 1c003ebc <Printf_KeyVal+0xe0>
1c003ea8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003eac:	0040898c 	slli.w	$r12,$r12,0x2
1c003eb0:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003eb4:	001031ac 	add.w	$r12,$r13,$r12
1c003eb8:	29bf3180 	st.w	$r0,$r12,-52(0xfcc)
1c003ebc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003ec0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003ec4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003ec8:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003ecc:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003ed0:	67ff258d 	bge	$r12,$r13,-220(0x3ff24) # 1c003df4 <Printf_KeyVal+0x18>
1c003ed4:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003ed8:	02b6e084 	addi.w	$r4,$r4,-584(0xdb8)
1c003edc:	57dcbbff 	bl	-9032(0xfffdcb8) # 1c001b94 <myprintf>
1c003ee0:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003ee4:	02b75084 	addi.w	$r4,$r4,-556(0xdd4)
1c003ee8:	57dcafff 	bl	-9044(0xfffdcac) # 1c001b94 <myprintf>
1c003eec:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003ef0:	50003400 	b	52(0x34) # 1c003f24 <Printf_KeyVal+0x148>
1c003ef4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003ef8:	0040898c 	slli.w	$r12,$r12,0x2
1c003efc:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003f00:	001031ac 	add.w	$r12,$r13,$r12
1c003f04:	28bdb18c 	ld.w	$r12,$r12,-148(0xf6c)
1c003f08:	00150185 	move	$r5,$r12
1c003f0c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003f10:	02b6c084 	addi.w	$r4,$r4,-592(0xdb0)
1c003f14:	57dc83ff 	bl	-9088(0xfffdc80) # 1c001b94 <myprintf>
1c003f18:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003f1c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003f20:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003f24:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003f28:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003f2c:	67ffc98d 	bge	$r12,$r13,-56(0x3ffc8) # 1c003ef4 <Printf_KeyVal+0x118>
1c003f30:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003f34:	02b65084 	addi.w	$r4,$r4,-620(0xd94)
1c003f38:	57dc5fff 	bl	-9124(0xfffdc5c) # 1c001b94 <myprintf>
1c003f3c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003f40:	50003400 	b	52(0x34) # 1c003f74 <Printf_KeyVal+0x198>
1c003f44:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003f48:	0040898c 	slli.w	$r12,$r12,0x2
1c003f4c:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003f50:	001031ac 	add.w	$r12,$r13,$r12
1c003f54:	28be718c 	ld.w	$r12,$r12,-100(0xf9c)
1c003f58:	00150185 	move	$r5,$r12
1c003f5c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003f60:	02b58084 	addi.w	$r4,$r4,-672(0xd60)
1c003f64:	57dc33ff 	bl	-9168(0xfffdc30) # 1c001b94 <myprintf>
1c003f68:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003f6c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003f70:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003f74:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003f78:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003f7c:	67ffc98d 	bge	$r12,$r13,-56(0x3ffc8) # 1c003f44 <Printf_KeyVal+0x168>
1c003f80:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003f84:	02b54084 	addi.w	$r4,$r4,-688(0xd50)
1c003f88:	57dc0fff 	bl	-9204(0xfffdc0c) # 1c001b94 <myprintf>
1c003f8c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003f90:	50007400 	b	116(0x74) # 1c004004 <Printf_KeyVal+0x228>
1c003f94:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003f98:	0040898c 	slli.w	$r12,$r12,0x2
1c003f9c:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003fa0:	001031ac 	add.w	$r12,$r13,$r12
1c003fa4:	28bf318c 	ld.w	$r12,$r12,-52(0xfcc)
1c003fa8:	64002d80 	bge	$r12,$r0,44(0x2c) # 1c003fd4 <Printf_KeyVal+0x1f8>
1c003fac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003fb0:	0040898c 	slli.w	$r12,$r12,0x2
1c003fb4:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003fb8:	001031ac 	add.w	$r12,$r13,$r12
1c003fbc:	28bf318c 	ld.w	$r12,$r12,-52(0xfcc)
1c003fc0:	00150185 	move	$r5,$r12
1c003fc4:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003fc8:	02b46084 	addi.w	$r4,$r4,-744(0xd18)
1c003fcc:	57dbcbff 	bl	-9272(0xfffdbc8) # 1c001b94 <myprintf>
1c003fd0:	50002800 	b	40(0x28) # 1c003ff8 <Printf_KeyVal+0x21c>
1c003fd4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003fd8:	0040898c 	slli.w	$r12,$r12,0x2
1c003fdc:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003fe0:	001031ac 	add.w	$r12,$r13,$r12
1c003fe4:	28bf318c 	ld.w	$r12,$r12,-52(0xfcc)
1c003fe8:	00150185 	move	$r5,$r12
1c003fec:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003ff0:	02b3e084 	addi.w	$r4,$r4,-776(0xcf8)
1c003ff4:	57dba3ff 	bl	-9312(0xfffdba0) # 1c001b94 <myprintf>
1c003ff8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003ffc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004000:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004004:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c004008:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c00400c:	67ff898d 	bge	$r12,$r13,-120(0x3ff88) # 1c003f94 <Printf_KeyVal+0x1b8>
1c004010:	1c000084 	pcaddu12i	$r4,4(0x4)
1c004014:	02b14084 	addi.w	$r4,$r4,-944(0xc50)
1c004018:	57db7fff 	bl	-9348(0xfffdb7c) # 1c001b94 <myprintf>
1c00401c:	03400000 	andi	$r0,$r0,0x0
1c004020:	2882b061 	ld.w	$r1,$r3,172(0xac)
1c004024:	2882a076 	ld.w	$r22,$r3,168(0xa8)
1c004028:	0282c063 	addi.w	$r3,$r3,176(0xb0)
1c00402c:	4c000020 	jirl	$r0,$r1,0

1c004030 <TIM_Init>:
TIM_Init():
1c004030:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004034:	29807076 	st.w	$r22,$r3,28(0x1c)
1c004038:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00403c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c004040:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c004044:	29800180 	st.w	$r0,$r12,0
1c004048:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c00404c:	0380118c 	ori	$r12,$r12,0x4
1c004050:	29800180 	st.w	$r0,$r12,0
1c004054:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c004058:	0380218c 	ori	$r12,$r12,0x8
1c00405c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c004060:	288011ad 	ld.w	$r13,$r13,4(0x4)
1c004064:	2980018d 	st.w	$r13,$r12,0
1c004068:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c00406c:	0380318c 	ori	$r12,$r12,0xc
1c004070:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c004074:	288021ad 	ld.w	$r13,$r13,8(0x8)
1c004078:	2980018d 	st.w	$r13,$r12,0
1c00407c:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c004080:	2880018e 	ld.w	$r14,$r12,0
1c004084:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004088:	2880518d 	ld.w	$r13,$r12,20(0x14)
1c00408c:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c004090:	001535cd 	or	$r13,$r14,$r13
1c004094:	2980018d 	st.w	$r13,$r12,0
1c004098:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00409c:	2880518c 	ld.w	$r12,$r12,20(0x14)
1c0040a0:	40002180 	beqz	$r12,32(0x20) # 1c0040c0 <TIM_Init+0x90>
1c0040a4:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c0040a8:	2a00018c 	ld.bu	$r12,$r12,0
1c0040ac:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0040b0:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c0040b4:	038005ad 	ori	$r13,$r13,0x1
1c0040b8:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c0040bc:	2900018d 	st.b	$r13,$r12,0
1c0040c0:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c0040c4:	2880018e 	ld.w	$r14,$r12,0
1c0040c8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0040cc:	2880418d 	ld.w	$r13,$r12,16(0x10)
1c0040d0:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c0040d4:	001535cd 	or	$r13,$r14,$r13
1c0040d8:	2980018d 	st.w	$r13,$r12,0
1c0040dc:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c0040e0:	2880018e 	ld.w	$r14,$r12,0
1c0040e4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0040e8:	2880618d 	ld.w	$r13,$r12,24(0x18)
1c0040ec:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c0040f0:	001535cd 	or	$r13,$r14,$r13
1c0040f4:	2980018d 	st.w	$r13,$r12,0
1c0040f8:	03400000 	andi	$r0,$r0,0x0
1c0040fc:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c004100:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004104:	4c000020 	jirl	$r0,$r1,0

1c004108 <TIM_StructInit>:
TIM_StructInit():
1c004108:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00410c:	29807076 	st.w	$r22,$r3,28(0x1c)
1c004110:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004114:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c004118:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00411c:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c004120:	038801ad 	ori	$r13,$r13,0x200
1c004124:	2980018d 	st.w	$r13,$r12,0
1c004128:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00412c:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c004130:	2980618d 	st.w	$r13,$r12,24(0x18)
1c004134:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004138:	0280080d 	addi.w	$r13,$r0,2(0x2)
1c00413c:	2980518d 	st.w	$r13,$r12,20(0x14)
1c004140:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004144:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c004148:	2980418d 	st.w	$r13,$r12,16(0x10)
1c00414c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004150:	1400002d 	lu12i.w	$r13,1(0x1)
1c004154:	03bcfdad 	ori	$r13,$r13,0xf3f
1c004158:	2980118d 	st.w	$r13,$r12,4(0x4)
1c00415c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004160:	1400026d 	lu12i.w	$r13,19(0x13)
1c004164:	03a201ad 	ori	$r13,$r13,0x880
1c004168:	2980218d 	st.w	$r13,$r12,8(0x8)
1c00416c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004170:	29803180 	st.w	$r0,$r12,12(0xc)
1c004174:	03400000 	andi	$r0,$r0,0x0
1c004178:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c00417c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004180:	4c000020 	jirl	$r0,$r1,0

1c004184 <timer_init>:
timer_init():
1c004184:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c004188:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c00418c:	2980e076 	st.w	$r22,$r3,56(0x38)
1c004190:	02810076 	addi.w	$r22,$r3,64(0x40)
1c004194:	29bf32c4 	st.w	$r4,$r22,-52(0xfcc)
1c004198:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c00419c:	00150184 	move	$r4,$r12
1c0041a0:	57ff6bff 	bl	-152(0xfffff68) # 1c004108 <TIM_StructInit>
1c0041a4:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c0041a8:	1400002c 	lu12i.w	$r12,1(0x1)
1c0041ac:	03bd018c 	ori	$r12,$r12,0xf40
1c0041b0:	001c31ac 	mul.w	$r12,$r13,$r12
1c0041b4:	29bf72cc 	st.w	$r12,$r22,-36(0xfdc)
1c0041b8:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c0041bc:	00150184 	move	$r4,$r12
1c0041c0:	57fe73ff 	bl	-400(0xffffe70) # 1c004030 <TIM_Init>
1c0041c4:	03400000 	andi	$r0,$r0,0x0
1c0041c8:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c0041cc:	2880e076 	ld.w	$r22,$r3,56(0x38)
1c0041d0:	02810063 	addi.w	$r3,$r3,64(0x40)
1c0041d4:	4c000020 	jirl	$r0,$r1,0

1c0041d8 <TIM_GetITStatus>:
TIM_GetITStatus():
1c0041d8:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0041dc:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c0041e0:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0041e4:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0041e8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0041ec:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c0041f0:	2880018d 	ld.w	$r13,$r12,0
1c0041f4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0041f8:	0014b1ac 	and	$r12,$r13,$r12
1c0041fc:	40001180 	beqz	$r12,16(0x10) # 1c00420c <TIM_GetITStatus+0x34>
1c004200:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004204:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004208:	50000800 	b	8(0x8) # 1c004210 <TIM_GetITStatus+0x38>
1c00420c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c004210:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004214:	00150184 	move	$r4,$r12
1c004218:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c00421c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c004220:	4c000020 	jirl	$r0,$r1,0

1c004224 <TIM_ClearIT>:
TIM_ClearIT():
1c004224:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004228:	29807076 	st.w	$r22,$r3,28(0x1c)
1c00422c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004230:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c004234:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c004238:	2880018e 	ld.w	$r14,$r12,0
1c00423c:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c004240:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c004244:	001535cd 	or	$r13,$r14,$r13
1c004248:	2980018d 	st.w	$r13,$r12,0
1c00424c:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c004250:	03800d8c 	ori	$r12,$r12,0x3
1c004254:	2a00018c 	ld.bu	$r12,$r12,0
1c004258:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c00425c:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c004260:	03800d8c 	ori	$r12,$r12,0x3
1c004264:	038005ad 	ori	$r13,$r13,0x1
1c004268:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c00426c:	2900018d 	st.b	$r13,$r12,0
1c004270:	03400000 	andi	$r0,$r0,0x0
1c004274:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c004278:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00427c:	4c000020 	jirl	$r0,$r1,0

1c004280 <exti_gpioa0_irq_handler>:
exti_gpioa0_irq_handler():
1c004280:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004284:	29803061 	st.w	$r1,$r3,12(0xc)
1c004288:	29802076 	st.w	$r22,$r3,8(0x8)
1c00428c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004290:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004294:	02af40c6 	addi.w	$r6,$r6,-1072(0xbd0)
1c004298:	02804c05 	addi.w	$r5,$r0,19(0x13)
1c00429c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0042a0:	02a94084 	addi.w	$r4,$r4,-1456(0xa50)
1c0042a4:	57d8f3ff 	bl	-10000(0xfffd8f0) # 1c001b94 <myprintf>
1c0042a8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0042ac:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0042b0:	03808184 	ori	$r4,$r12,0x20
1c0042b4:	57f4b3ff 	bl	-2896(0xffff4b0) # 1c003764 <EXTI_ClearITPendingBit>
1c0042b8:	03400000 	andi	$r0,$r0,0x0
1c0042bc:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0042c0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0042c4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0042c8:	4c000020 	jirl	$r0,$r1,0

1c0042cc <exti_gpioa1_irq_handler>:
exti_gpioa1_irq_handler():
1c0042cc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0042d0:	29803061 	st.w	$r1,$r3,12(0xc)
1c0042d4:	29802076 	st.w	$r22,$r3,8(0x8)
1c0042d8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0042dc:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0042e0:	02ae70c6 	addi.w	$r6,$r6,-1124(0xb9c)
1c0042e4:	02806005 	addi.w	$r5,$r0,24(0x18)
1c0042e8:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0042ec:	02a81084 	addi.w	$r4,$r4,-1532(0xa04)
1c0042f0:	57d8a7ff 	bl	-10076(0xfffd8a4) # 1c001b94 <myprintf>
1c0042f4:	02800805 	addi.w	$r5,$r0,2(0x2)
1c0042f8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0042fc:	03808184 	ori	$r4,$r12,0x20
1c004300:	57f467ff 	bl	-2972(0xffff464) # 1c003764 <EXTI_ClearITPendingBit>
1c004304:	03400000 	andi	$r0,$r0,0x0
1c004308:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00430c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004310:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004314:	4c000020 	jirl	$r0,$r1,0

1c004318 <exti_gpioa2_irq_handler>:
exti_gpioa2_irq_handler():
1c004318:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00431c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004320:	29802076 	st.w	$r22,$r3,8(0x8)
1c004324:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004328:	1c000086 	pcaddu12i	$r6,4(0x4)
1c00432c:	02ada0c6 	addi.w	$r6,$r6,-1176(0xb68)
1c004330:	02807405 	addi.w	$r5,$r0,29(0x1d)
1c004334:	1c000084 	pcaddu12i	$r4,4(0x4)
1c004338:	02a6e084 	addi.w	$r4,$r4,-1608(0x9b8)
1c00433c:	57d85bff 	bl	-10152(0xfffd858) # 1c001b94 <myprintf>
1c004340:	02801005 	addi.w	$r5,$r0,4(0x4)
1c004344:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004348:	03808184 	ori	$r4,$r12,0x20
1c00434c:	57f41bff 	bl	-3048(0xffff418) # 1c003764 <EXTI_ClearITPendingBit>
1c004350:	03400000 	andi	$r0,$r0,0x0
1c004354:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004358:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00435c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004360:	4c000020 	jirl	$r0,$r1,0

1c004364 <exti_gpioa3_irq_handler>:
exti_gpioa3_irq_handler():
1c004364:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004368:	29803061 	st.w	$r1,$r3,12(0xc)
1c00436c:	29802076 	st.w	$r22,$r3,8(0x8)
1c004370:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004374:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004378:	02acd0c6 	addi.w	$r6,$r6,-1228(0xb34)
1c00437c:	02808805 	addi.w	$r5,$r0,34(0x22)
1c004380:	1c000084 	pcaddu12i	$r4,4(0x4)
1c004384:	02a5b084 	addi.w	$r4,$r4,-1684(0x96c)
1c004388:	57d80fff 	bl	-10228(0xfffd80c) # 1c001b94 <myprintf>
1c00438c:	02802005 	addi.w	$r5,$r0,8(0x8)
1c004390:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004394:	03808184 	ori	$r4,$r12,0x20
1c004398:	57f3cfff 	bl	-3124(0xffff3cc) # 1c003764 <EXTI_ClearITPendingBit>
1c00439c:	03400000 	andi	$r0,$r0,0x0
1c0043a0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0043a4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0043a8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0043ac:	4c000020 	jirl	$r0,$r1,0

1c0043b0 <exti_gpioa4_irq_handler>:
exti_gpioa4_irq_handler():
1c0043b0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0043b4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0043b8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0043bc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0043c0:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0043c4:	02ac00c6 	addi.w	$r6,$r6,-1280(0xb00)
1c0043c8:	02809c05 	addi.w	$r5,$r0,39(0x27)
1c0043cc:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0043d0:	02a48084 	addi.w	$r4,$r4,-1760(0x920)
1c0043d4:	57d7c3ff 	bl	-10304(0xfffd7c0) # 1c001b94 <myprintf>
1c0043d8:	02804005 	addi.w	$r5,$r0,16(0x10)
1c0043dc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0043e0:	03808184 	ori	$r4,$r12,0x20
1c0043e4:	57f383ff 	bl	-3200(0xffff380) # 1c003764 <EXTI_ClearITPendingBit>
1c0043e8:	03400000 	andi	$r0,$r0,0x0
1c0043ec:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0043f0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0043f4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0043f8:	4c000020 	jirl	$r0,$r1,0

1c0043fc <exti_gpioa5_irq_handler>:
exti_gpioa5_irq_handler():
1c0043fc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004400:	29803061 	st.w	$r1,$r3,12(0xc)
1c004404:	29802076 	st.w	$r22,$r3,8(0x8)
1c004408:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00440c:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004410:	02ab30c6 	addi.w	$r6,$r6,-1332(0xacc)
1c004414:	0280b005 	addi.w	$r5,$r0,44(0x2c)
1c004418:	1c000084 	pcaddu12i	$r4,4(0x4)
1c00441c:	02a35084 	addi.w	$r4,$r4,-1836(0x8d4)
1c004420:	57d777ff 	bl	-10380(0xfffd774) # 1c001b94 <myprintf>
1c004424:	02808005 	addi.w	$r5,$r0,32(0x20)
1c004428:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00442c:	03808184 	ori	$r4,$r12,0x20
1c004430:	57f337ff 	bl	-3276(0xffff334) # 1c003764 <EXTI_ClearITPendingBit>
1c004434:	03400000 	andi	$r0,$r0,0x0
1c004438:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00443c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004440:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004444:	4c000020 	jirl	$r0,$r1,0

1c004448 <exti_gpioa6_irq_handler>:
exti_gpioa6_irq_handler():
1c004448:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00444c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004450:	29802076 	st.w	$r22,$r3,8(0x8)
1c004454:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004458:	1c000086 	pcaddu12i	$r6,4(0x4)
1c00445c:	02aa60c6 	addi.w	$r6,$r6,-1384(0xa98)
1c004460:	0280c405 	addi.w	$r5,$r0,49(0x31)
1c004464:	1c000084 	pcaddu12i	$r4,4(0x4)
1c004468:	02a22084 	addi.w	$r4,$r4,-1912(0x888)
1c00446c:	57d72bff 	bl	-10456(0xfffd728) # 1c001b94 <myprintf>
1c004470:	02810005 	addi.w	$r5,$r0,64(0x40)
1c004474:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004478:	03808184 	ori	$r4,$r12,0x20
1c00447c:	57f2ebff 	bl	-3352(0xffff2e8) # 1c003764 <EXTI_ClearITPendingBit>
1c004480:	03400000 	andi	$r0,$r0,0x0
1c004484:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004488:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00448c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004490:	4c000020 	jirl	$r0,$r1,0

1c004494 <exti_gpioa7_irq_handler>:
exti_gpioa7_irq_handler():
1c004494:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004498:	29803061 	st.w	$r1,$r3,12(0xc)
1c00449c:	29802076 	st.w	$r22,$r3,8(0x8)
1c0044a0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0044a4:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0044a8:	02a990c6 	addi.w	$r6,$r6,-1436(0xa64)
1c0044ac:	0280d805 	addi.w	$r5,$r0,54(0x36)
1c0044b0:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0044b4:	02a0f084 	addi.w	$r4,$r4,-1988(0x83c)
1c0044b8:	57d6dfff 	bl	-10532(0xfffd6dc) # 1c001b94 <myprintf>
1c0044bc:	02820005 	addi.w	$r5,$r0,128(0x80)
1c0044c0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0044c4:	03808184 	ori	$r4,$r12,0x20
1c0044c8:	57f29fff 	bl	-3428(0xffff29c) # 1c003764 <EXTI_ClearITPendingBit>
1c0044cc:	03400000 	andi	$r0,$r0,0x0
1c0044d0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0044d4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0044d8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0044dc:	4c000020 	jirl	$r0,$r1,0

1c0044e0 <exti_gpiob0_irq_handler>:
exti_gpiob0_irq_handler():
1c0044e0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0044e4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0044e8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0044ec:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0044f0:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0044f4:	02a8c0c6 	addi.w	$r6,$r6,-1488(0xa30)
1c0044f8:	0280ec05 	addi.w	$r5,$r0,59(0x3b)
1c0044fc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004500:	029fc084 	addi.w	$r4,$r4,2032(0x7f0)
1c004504:	57d693ff 	bl	-10608(0xfffd690) # 1c001b94 <myprintf>
1c004508:	02840005 	addi.w	$r5,$r0,256(0x100)
1c00450c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004510:	03808184 	ori	$r4,$r12,0x20
1c004514:	57f253ff 	bl	-3504(0xffff250) # 1c003764 <EXTI_ClearITPendingBit>
1c004518:	03400000 	andi	$r0,$r0,0x0
1c00451c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004520:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004524:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004528:	4c000020 	jirl	$r0,$r1,0

1c00452c <exti_gpiob1_irq_handler>:
exti_gpiob1_irq_handler():
1c00452c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004530:	29803061 	st.w	$r1,$r3,12(0xc)
1c004534:	29802076 	st.w	$r22,$r3,8(0x8)
1c004538:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00453c:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004540:	02a7f0c6 	addi.w	$r6,$r6,-1540(0x9fc)
1c004544:	02810005 	addi.w	$r5,$r0,64(0x40)
1c004548:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00454c:	029e9084 	addi.w	$r4,$r4,1956(0x7a4)
1c004550:	57d647ff 	bl	-10684(0xfffd644) # 1c001b94 <myprintf>
1c004554:	02880005 	addi.w	$r5,$r0,512(0x200)
1c004558:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00455c:	03808184 	ori	$r4,$r12,0x20
1c004560:	57f207ff 	bl	-3580(0xffff204) # 1c003764 <EXTI_ClearITPendingBit>
1c004564:	03400000 	andi	$r0,$r0,0x0
1c004568:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00456c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004570:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004574:	4c000020 	jirl	$r0,$r1,0

1c004578 <exti_gpiob2_irq_handler>:
exti_gpiob2_irq_handler():
1c004578:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00457c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004580:	29802076 	st.w	$r22,$r3,8(0x8)
1c004584:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004588:	1c000086 	pcaddu12i	$r6,4(0x4)
1c00458c:	02a720c6 	addi.w	$r6,$r6,-1592(0x9c8)
1c004590:	02811405 	addi.w	$r5,$r0,69(0x45)
1c004594:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004598:	029d6084 	addi.w	$r4,$r4,1880(0x758)
1c00459c:	57d5fbff 	bl	-10760(0xfffd5f8) # 1c001b94 <myprintf>
1c0045a0:	02900005 	addi.w	$r5,$r0,1024(0x400)
1c0045a4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0045a8:	03808184 	ori	$r4,$r12,0x20
1c0045ac:	57f1bbff 	bl	-3656(0xffff1b8) # 1c003764 <EXTI_ClearITPendingBit>
1c0045b0:	03400000 	andi	$r0,$r0,0x0
1c0045b4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0045b8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0045bc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0045c0:	4c000020 	jirl	$r0,$r1,0

1c0045c4 <exti_gpiob3_irq_handler>:
exti_gpiob3_irq_handler():
1c0045c4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0045c8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0045cc:	29802076 	st.w	$r22,$r3,8(0x8)
1c0045d0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0045d4:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0045d8:	02a650c6 	addi.w	$r6,$r6,-1644(0x994)
1c0045dc:	02812805 	addi.w	$r5,$r0,74(0x4a)
1c0045e0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0045e4:	029c3084 	addi.w	$r4,$r4,1804(0x70c)
1c0045e8:	57d5afff 	bl	-10836(0xfffd5ac) # 1c001b94 <myprintf>
1c0045ec:	03a00005 	ori	$r5,$r0,0x800
1c0045f0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0045f4:	03808184 	ori	$r4,$r12,0x20
1c0045f8:	57f16fff 	bl	-3732(0xffff16c) # 1c003764 <EXTI_ClearITPendingBit>
1c0045fc:	03400000 	andi	$r0,$r0,0x0
1c004600:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004604:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004608:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00460c:	4c000020 	jirl	$r0,$r1,0

1c004610 <exti_gpiob4_irq_handler>:
exti_gpiob4_irq_handler():
1c004610:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004614:	29803061 	st.w	$r1,$r3,12(0xc)
1c004618:	29802076 	st.w	$r22,$r3,8(0x8)
1c00461c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004620:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004624:	02a580c6 	addi.w	$r6,$r6,-1696(0x960)
1c004628:	02813c05 	addi.w	$r5,$r0,79(0x4f)
1c00462c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004630:	029b0084 	addi.w	$r4,$r4,1728(0x6c0)
1c004634:	57d563ff 	bl	-10912(0xfffd560) # 1c001b94 <myprintf>
1c004638:	14000025 	lu12i.w	$r5,1(0x1)
1c00463c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004640:	03808184 	ori	$r4,$r12,0x20
1c004644:	57f123ff 	bl	-3808(0xffff120) # 1c003764 <EXTI_ClearITPendingBit>
1c004648:	03400000 	andi	$r0,$r0,0x0
1c00464c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004650:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004654:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004658:	4c000020 	jirl	$r0,$r1,0

1c00465c <exti_gpiob5_irq_handler>:
exti_gpiob5_irq_handler():
1c00465c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004660:	29803061 	st.w	$r1,$r3,12(0xc)
1c004664:	29802076 	st.w	$r22,$r3,8(0x8)
1c004668:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00466c:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004670:	02a4b0c6 	addi.w	$r6,$r6,-1748(0x92c)
1c004674:	02815005 	addi.w	$r5,$r0,84(0x54)
1c004678:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00467c:	0299d084 	addi.w	$r4,$r4,1652(0x674)
1c004680:	57d517ff 	bl	-10988(0xfffd514) # 1c001b94 <myprintf>
1c004684:	14000045 	lu12i.w	$r5,2(0x2)
1c004688:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00468c:	03808184 	ori	$r4,$r12,0x20
1c004690:	57f0d7ff 	bl	-3884(0xffff0d4) # 1c003764 <EXTI_ClearITPendingBit>
1c004694:	03400000 	andi	$r0,$r0,0x0
1c004698:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00469c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0046a0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0046a4:	4c000020 	jirl	$r0,$r1,0

1c0046a8 <exti_gpiob6_irq_handler>:
exti_gpiob6_irq_handler():
1c0046a8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0046ac:	29803061 	st.w	$r1,$r3,12(0xc)
1c0046b0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0046b4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0046b8:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0046bc:	02a3e0c6 	addi.w	$r6,$r6,-1800(0x8f8)
1c0046c0:	02816405 	addi.w	$r5,$r0,89(0x59)
1c0046c4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0046c8:	0298a084 	addi.w	$r4,$r4,1576(0x628)
1c0046cc:	57d4cbff 	bl	-11064(0xfffd4c8) # 1c001b94 <myprintf>
1c0046d0:	14000085 	lu12i.w	$r5,4(0x4)
1c0046d4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0046d8:	03808184 	ori	$r4,$r12,0x20
1c0046dc:	57f08bff 	bl	-3960(0xffff088) # 1c003764 <EXTI_ClearITPendingBit>
1c0046e0:	03400000 	andi	$r0,$r0,0x0
1c0046e4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0046e8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0046ec:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0046f0:	4c000020 	jirl	$r0,$r1,0

1c0046f4 <exti_gpiob7_irq_handler>:
exti_gpiob7_irq_handler():
1c0046f4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0046f8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0046fc:	29802076 	st.w	$r22,$r3,8(0x8)
1c004700:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004704:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004708:	02a310c6 	addi.w	$r6,$r6,-1852(0x8c4)
1c00470c:	02817805 	addi.w	$r5,$r0,94(0x5e)
1c004710:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004714:	02977084 	addi.w	$r4,$r4,1500(0x5dc)
1c004718:	57d47fff 	bl	-11140(0xfffd47c) # 1c001b94 <myprintf>
1c00471c:	14000105 	lu12i.w	$r5,8(0x8)
1c004720:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004724:	03808184 	ori	$r4,$r12,0x20
1c004728:	57f03fff 	bl	-4036(0xffff03c) # 1c003764 <EXTI_ClearITPendingBit>
1c00472c:	03400000 	andi	$r0,$r0,0x0
1c004730:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004734:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004738:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00473c:	4c000020 	jirl	$r0,$r1,0

1c004740 <exti_gpioc0_irq_handler>:
exti_gpioc0_irq_handler():
1c004740:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004744:	29803061 	st.w	$r1,$r3,12(0xc)
1c004748:	29802076 	st.w	$r22,$r3,8(0x8)
1c00474c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004750:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004754:	02a240c6 	addi.w	$r6,$r6,-1904(0x890)
1c004758:	02819005 	addi.w	$r5,$r0,100(0x64)
1c00475c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004760:	02964084 	addi.w	$r4,$r4,1424(0x590)
1c004764:	57d433ff 	bl	-11216(0xfffd430) # 1c001b94 <myprintf>
1c004768:	14000205 	lu12i.w	$r5,16(0x10)
1c00476c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004770:	03808184 	ori	$r4,$r12,0x20
1c004774:	57eff3ff 	bl	-4112(0xfffeff0) # 1c003764 <EXTI_ClearITPendingBit>
1c004778:	03400000 	andi	$r0,$r0,0x0
1c00477c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004780:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004784:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004788:	4c000020 	jirl	$r0,$r1,0

1c00478c <exti_gpioc1_irq_handler>:
exti_gpioc1_irq_handler():
1c00478c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004790:	29803061 	st.w	$r1,$r3,12(0xc)
1c004794:	29802076 	st.w	$r22,$r3,8(0x8)
1c004798:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00479c:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0047a0:	02a170c6 	addi.w	$r6,$r6,-1956(0x85c)
1c0047a4:	0281a405 	addi.w	$r5,$r0,105(0x69)
1c0047a8:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0047ac:	02951084 	addi.w	$r4,$r4,1348(0x544)
1c0047b0:	57d3e7ff 	bl	-11292(0xfffd3e4) # 1c001b94 <myprintf>
1c0047b4:	14000405 	lu12i.w	$r5,32(0x20)
1c0047b8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0047bc:	03808184 	ori	$r4,$r12,0x20
1c0047c0:	57efa7ff 	bl	-4188(0xfffefa4) # 1c003764 <EXTI_ClearITPendingBit>
1c0047c4:	03400000 	andi	$r0,$r0,0x0
1c0047c8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0047cc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0047d0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0047d4:	4c000020 	jirl	$r0,$r1,0

1c0047d8 <exti_gpioc2_irq_handler>:
exti_gpioc2_irq_handler():
1c0047d8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0047dc:	29803061 	st.w	$r1,$r3,12(0xc)
1c0047e0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0047e4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0047e8:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0047ec:	02a0a0c6 	addi.w	$r6,$r6,-2008(0x828)
1c0047f0:	0281b805 	addi.w	$r5,$r0,110(0x6e)
1c0047f4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0047f8:	0293e084 	addi.w	$r4,$r4,1272(0x4f8)
1c0047fc:	57d39bff 	bl	-11368(0xfffd398) # 1c001b94 <myprintf>
1c004800:	14000805 	lu12i.w	$r5,64(0x40)
1c004804:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004808:	03808184 	ori	$r4,$r12,0x20
1c00480c:	57ef5bff 	bl	-4264(0xfffef58) # 1c003764 <EXTI_ClearITPendingBit>
1c004810:	03400000 	andi	$r0,$r0,0x0
1c004814:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004818:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00481c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004820:	4c000020 	jirl	$r0,$r1,0

1c004824 <exti_gpioc3_irq_handler>:
exti_gpioc3_irq_handler():
1c004824:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004828:	29803061 	st.w	$r1,$r3,12(0xc)
1c00482c:	29802076 	st.w	$r22,$r3,8(0x8)
1c004830:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004834:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004838:	029fd0c6 	addi.w	$r6,$r6,2036(0x7f4)
1c00483c:	0281cc05 	addi.w	$r5,$r0,115(0x73)
1c004840:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004844:	0292b084 	addi.w	$r4,$r4,1196(0x4ac)
1c004848:	57d34fff 	bl	-11444(0xfffd34c) # 1c001b94 <myprintf>
1c00484c:	14001005 	lu12i.w	$r5,128(0x80)
1c004850:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004854:	03808184 	ori	$r4,$r12,0x20
1c004858:	57ef0fff 	bl	-4340(0xfffef0c) # 1c003764 <EXTI_ClearITPendingBit>
1c00485c:	03400000 	andi	$r0,$r0,0x0
1c004860:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004864:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004868:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00486c:	4c000020 	jirl	$r0,$r1,0

1c004870 <exti_gpioc4_irq_handler>:
exti_gpioc4_irq_handler():
1c004870:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004874:	29803061 	st.w	$r1,$r3,12(0xc)
1c004878:	29802076 	st.w	$r22,$r3,8(0x8)
1c00487c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004880:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004884:	029f00c6 	addi.w	$r6,$r6,1984(0x7c0)
1c004888:	0281e005 	addi.w	$r5,$r0,120(0x78)
1c00488c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004890:	02918084 	addi.w	$r4,$r4,1120(0x460)
1c004894:	57d303ff 	bl	-11520(0xfffd300) # 1c001b94 <myprintf>
1c004898:	14002005 	lu12i.w	$r5,256(0x100)
1c00489c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0048a0:	03808184 	ori	$r4,$r12,0x20
1c0048a4:	57eec3ff 	bl	-4416(0xfffeec0) # 1c003764 <EXTI_ClearITPendingBit>
1c0048a8:	03400000 	andi	$r0,$r0,0x0
1c0048ac:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0048b0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0048b4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0048b8:	4c000020 	jirl	$r0,$r1,0

1c0048bc <exti_gpioc5_irq_handler>:
exti_gpioc5_irq_handler():
1c0048bc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0048c0:	29803061 	st.w	$r1,$r3,12(0xc)
1c0048c4:	29802076 	st.w	$r22,$r3,8(0x8)
1c0048c8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0048cc:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0048d0:	029e30c6 	addi.w	$r6,$r6,1932(0x78c)
1c0048d4:	0281f405 	addi.w	$r5,$r0,125(0x7d)
1c0048d8:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0048dc:	02905084 	addi.w	$r4,$r4,1044(0x414)
1c0048e0:	57d2b7ff 	bl	-11596(0xfffd2b4) # 1c001b94 <myprintf>
1c0048e4:	14004005 	lu12i.w	$r5,512(0x200)
1c0048e8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0048ec:	03808184 	ori	$r4,$r12,0x20
1c0048f0:	57ee77ff 	bl	-4492(0xfffee74) # 1c003764 <EXTI_ClearITPendingBit>
1c0048f4:	03400000 	andi	$r0,$r0,0x0
1c0048f8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0048fc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004900:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004904:	4c000020 	jirl	$r0,$r1,0

1c004908 <exti_gpioc6_irq_handler>:
exti_gpioc6_irq_handler():
1c004908:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00490c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004910:	29802076 	st.w	$r22,$r3,8(0x8)
1c004914:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004918:	1c000066 	pcaddu12i	$r6,3(0x3)
1c00491c:	029d60c6 	addi.w	$r6,$r6,1880(0x758)
1c004920:	02820805 	addi.w	$r5,$r0,130(0x82)
1c004924:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004928:	028f2084 	addi.w	$r4,$r4,968(0x3c8)
1c00492c:	57d26bff 	bl	-11672(0xfffd268) # 1c001b94 <myprintf>
1c004930:	14008005 	lu12i.w	$r5,1024(0x400)
1c004934:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004938:	03808184 	ori	$r4,$r12,0x20
1c00493c:	57ee2bff 	bl	-4568(0xfffee28) # 1c003764 <EXTI_ClearITPendingBit>
1c004940:	03400000 	andi	$r0,$r0,0x0
1c004944:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004948:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00494c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004950:	4c000020 	jirl	$r0,$r1,0

1c004954 <exti_gpioc7_irq_handler>:
exti_gpioc7_irq_handler():
1c004954:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004958:	29803061 	st.w	$r1,$r3,12(0xc)
1c00495c:	29802076 	st.w	$r22,$r3,8(0x8)
1c004960:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004964:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004968:	029c90c6 	addi.w	$r6,$r6,1828(0x724)
1c00496c:	02821c05 	addi.w	$r5,$r0,135(0x87)
1c004970:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004974:	028df084 	addi.w	$r4,$r4,892(0x37c)
1c004978:	57d21fff 	bl	-11748(0xfffd21c) # 1c001b94 <myprintf>
1c00497c:	14010005 	lu12i.w	$r5,2048(0x800)
1c004980:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004984:	03808184 	ori	$r4,$r12,0x20
1c004988:	57eddfff 	bl	-4644(0xfffeddc) # 1c003764 <EXTI_ClearITPendingBit>
1c00498c:	03400000 	andi	$r0,$r0,0x0
1c004990:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004994:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004998:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00499c:	4c000020 	jirl	$r0,$r1,0

1c0049a0 <exti_gpiod0_irq_handler>:
exti_gpiod0_irq_handler():
1c0049a0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0049a4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0049a8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0049ac:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0049b0:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0049b4:	029bc0c6 	addi.w	$r6,$r6,1776(0x6f0)
1c0049b8:	02823005 	addi.w	$r5,$r0,140(0x8c)
1c0049bc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0049c0:	028cc084 	addi.w	$r4,$r4,816(0x330)
1c0049c4:	57d1d3ff 	bl	-11824(0xfffd1d0) # 1c001b94 <myprintf>
1c0049c8:	14020005 	lu12i.w	$r5,4096(0x1000)
1c0049cc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0049d0:	03808184 	ori	$r4,$r12,0x20
1c0049d4:	57ed93ff 	bl	-4720(0xfffed90) # 1c003764 <EXTI_ClearITPendingBit>
1c0049d8:	03400000 	andi	$r0,$r0,0x0
1c0049dc:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0049e0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0049e4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0049e8:	4c000020 	jirl	$r0,$r1,0

1c0049ec <exti_gpiod1_irq_handler>:
exti_gpiod1_irq_handler():
1c0049ec:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0049f0:	29803061 	st.w	$r1,$r3,12(0xc)
1c0049f4:	29802076 	st.w	$r22,$r3,8(0x8)
1c0049f8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0049fc:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004a00:	029af0c6 	addi.w	$r6,$r6,1724(0x6bc)
1c004a04:	02824405 	addi.w	$r5,$r0,145(0x91)
1c004a08:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004a0c:	028b9084 	addi.w	$r4,$r4,740(0x2e4)
1c004a10:	57d187ff 	bl	-11900(0xfffd184) # 1c001b94 <myprintf>
1c004a14:	14040005 	lu12i.w	$r5,8192(0x2000)
1c004a18:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004a1c:	03808184 	ori	$r4,$r12,0x20
1c004a20:	57ed47ff 	bl	-4796(0xfffed44) # 1c003764 <EXTI_ClearITPendingBit>
1c004a24:	03400000 	andi	$r0,$r0,0x0
1c004a28:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004a2c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004a30:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004a34:	4c000020 	jirl	$r0,$r1,0

1c004a38 <exti_gpiod2_irq_handler>:
exti_gpiod2_irq_handler():
1c004a38:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004a3c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004a40:	29802076 	st.w	$r22,$r3,8(0x8)
1c004a44:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004a48:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004a4c:	029a20c6 	addi.w	$r6,$r6,1672(0x688)
1c004a50:	02825805 	addi.w	$r5,$r0,150(0x96)
1c004a54:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004a58:	028a6084 	addi.w	$r4,$r4,664(0x298)
1c004a5c:	57d13bff 	bl	-11976(0xfffd138) # 1c001b94 <myprintf>
1c004a60:	14080005 	lu12i.w	$r5,16384(0x4000)
1c004a64:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004a68:	03808184 	ori	$r4,$r12,0x20
1c004a6c:	57ecfbff 	bl	-4872(0xfffecf8) # 1c003764 <EXTI_ClearITPendingBit>
1c004a70:	03400000 	andi	$r0,$r0,0x0
1c004a74:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004a78:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004a7c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004a80:	4c000020 	jirl	$r0,$r1,0

1c004a84 <exti_gpiod3_irq_handler>:
exti_gpiod3_irq_handler():
1c004a84:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004a88:	29803061 	st.w	$r1,$r3,12(0xc)
1c004a8c:	29802076 	st.w	$r22,$r3,8(0x8)
1c004a90:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004a94:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004a98:	029950c6 	addi.w	$r6,$r6,1620(0x654)
1c004a9c:	02826c05 	addi.w	$r5,$r0,155(0x9b)
1c004aa0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004aa4:	02893084 	addi.w	$r4,$r4,588(0x24c)
1c004aa8:	57d0efff 	bl	-12052(0xfffd0ec) # 1c001b94 <myprintf>
1c004aac:	14100005 	lu12i.w	$r5,32768(0x8000)
1c004ab0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004ab4:	03808184 	ori	$r4,$r12,0x20
1c004ab8:	57ecafff 	bl	-4948(0xfffecac) # 1c003764 <EXTI_ClearITPendingBit>
1c004abc:	03400000 	andi	$r0,$r0,0x0
1c004ac0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004ac4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004ac8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004acc:	4c000020 	jirl	$r0,$r1,0

1c004ad0 <exti_gpiod4_irq_handler>:
exti_gpiod4_irq_handler():
1c004ad0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004ad4:	29803061 	st.w	$r1,$r3,12(0xc)
1c004ad8:	29802076 	st.w	$r22,$r3,8(0x8)
1c004adc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004ae0:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004ae4:	029880c6 	addi.w	$r6,$r6,1568(0x620)
1c004ae8:	02828005 	addi.w	$r5,$r0,160(0xa0)
1c004aec:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004af0:	02880084 	addi.w	$r4,$r4,512(0x200)
1c004af4:	57d0a3ff 	bl	-12128(0xfffd0a0) # 1c001b94 <myprintf>
1c004af8:	14200005 	lu12i.w	$r5,65536(0x10000)
1c004afc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004b00:	03808184 	ori	$r4,$r12,0x20
1c004b04:	57ec63ff 	bl	-5024(0xfffec60) # 1c003764 <EXTI_ClearITPendingBit>
1c004b08:	03400000 	andi	$r0,$r0,0x0
1c004b0c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004b10:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004b14:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004b18:	4c000020 	jirl	$r0,$r1,0

1c004b1c <exti_gpiod5_irq_handler>:
exti_gpiod5_irq_handler():
1c004b1c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004b20:	29803061 	st.w	$r1,$r3,12(0xc)
1c004b24:	29802076 	st.w	$r22,$r3,8(0x8)
1c004b28:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004b2c:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004b30:	0297b0c6 	addi.w	$r6,$r6,1516(0x5ec)
1c004b34:	02829805 	addi.w	$r5,$r0,166(0xa6)
1c004b38:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004b3c:	0286d084 	addi.w	$r4,$r4,436(0x1b4)
1c004b40:	57d057ff 	bl	-12204(0xfffd054) # 1c001b94 <myprintf>
1c004b44:	14400005 	lu12i.w	$r5,131072(0x20000)
1c004b48:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004b4c:	03808184 	ori	$r4,$r12,0x20
1c004b50:	57ec17ff 	bl	-5100(0xfffec14) # 1c003764 <EXTI_ClearITPendingBit>
1c004b54:	03400000 	andi	$r0,$r0,0x0
1c004b58:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004b5c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004b60:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004b64:	4c000020 	jirl	$r0,$r1,0

1c004b68 <exti_gpiod6_irq_handler>:
exti_gpiod6_irq_handler():
1c004b68:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004b6c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004b70:	29802076 	st.w	$r22,$r3,8(0x8)
1c004b74:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004b78:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004b7c:	0296e0c6 	addi.w	$r6,$r6,1464(0x5b8)
1c004b80:	0282ac05 	addi.w	$r5,$r0,171(0xab)
1c004b84:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004b88:	0285a084 	addi.w	$r4,$r4,360(0x168)
1c004b8c:	57d00bff 	bl	-12280(0xfffd008) # 1c001b94 <myprintf>
1c004b90:	14800005 	lu12i.w	$r5,262144(0x40000)
1c004b94:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004b98:	03808184 	ori	$r4,$r12,0x20
1c004b9c:	57ebcbff 	bl	-5176(0xfffebc8) # 1c003764 <EXTI_ClearITPendingBit>
1c004ba0:	03400000 	andi	$r0,$r0,0x0
1c004ba4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004ba8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004bac:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004bb0:	4c000020 	jirl	$r0,$r1,0

1c004bb4 <exti_gpiod7_irq_handler>:
exti_gpiod7_irq_handler():
1c004bb4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004bb8:	29803061 	st.w	$r1,$r3,12(0xc)
1c004bbc:	29802076 	st.w	$r22,$r3,8(0x8)
1c004bc0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004bc4:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004bc8:	029610c6 	addi.w	$r6,$r6,1412(0x584)
1c004bcc:	0282c005 	addi.w	$r5,$r0,176(0xb0)
1c004bd0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004bd4:	02847084 	addi.w	$r4,$r4,284(0x11c)
1c004bd8:	57cfbfff 	bl	-12356(0xfffcfbc) # 1c001b94 <myprintf>
1c004bdc:	15000005 	lu12i.w	$r5,-524288(0x80000)
1c004be0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004be4:	03808184 	ori	$r4,$r12,0x20
1c004be8:	57eb7fff 	bl	-5252(0xfffeb7c) # 1c003764 <EXTI_ClearITPendingBit>
1c004bec:	03400000 	andi	$r0,$r0,0x0
1c004bf0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004bf4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004bf8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004bfc:	4c000020 	jirl	$r0,$r1,0

1c004c00 <ext_handler>:
ext_handler():
1c004c00:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004c04:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004c08:	29806076 	st.w	$r22,$r3,24(0x18)
1c004c0c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004c10:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004c14:	0380f18c 	ori	$r12,$r12,0x3c
1c004c18:	1402000d 	lu12i.w	$r13,4096(0x1000)
1c004c1c:	2980018d 	st.w	$r13,$r12,0
1c004c20:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004c24:	0380818c 	ori	$r12,$r12,0x20
1c004c28:	2880318c 	ld.w	$r12,$r12,12(0xc)
1c004c2c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c004c30:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004c34:	0380818c 	ori	$r12,$r12,0x20
1c004c38:	2880018c 	ld.w	$r12,$r12,0
1c004c3c:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c004c40:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c004c44:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c004c48:	0014b1ac 	and	$r12,$r13,$r12
1c004c4c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c004c50:	03400000 	andi	$r0,$r0,0x0
1c004c54:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c004c58:	50004000 	b	64(0x40) # 1c004c98 <ext_handler+0x98>
1c004c5c:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c004c60:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004c64:	0017b1ac 	srl.w	$r12,$r13,$r12
1c004c68:	0340058c 	andi	$r12,$r12,0x1
1c004c6c:	40002180 	beqz	$r12,32(0x20) # 1c004c8c <ext_handler+0x8c>
1c004c70:	1c00006d 	pcaddu12i	$r13,3(0x3)
1c004c74:	0284b1ad 	addi.w	$r13,$r13,300(0x12c)
1c004c78:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004c7c:	0040898c 	slli.w	$r12,$r12,0x2
1c004c80:	001031ac 	add.w	$r12,$r13,$r12
1c004c84:	2880018c 	ld.w	$r12,$r12,0
1c004c88:	4c000181 	jirl	$r1,$r12,0
1c004c8c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004c90:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004c94:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004c98:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c004c9c:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c004ca0:	6fffbd8d 	bgeu	$r12,$r13,-68(0x3ffbc) # 1c004c5c <ext_handler+0x5c>
1c004ca4:	03400000 	andi	$r0,$r0,0x0
1c004ca8:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004cac:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004cb0:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004cb4:	4c000020 	jirl	$r0,$r1,0

1c004cb8 <TIMER_WAKE_INT>:
TIMER_WAKE_INT():
1c004cb8:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004cbc:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004cc0:	29806076 	st.w	$r22,$r3,24(0x18)
1c004cc4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004cc8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004ccc:	0380f18c 	ori	$r12,$r12,0x3c
1c004cd0:	1400020d 	lu12i.w	$r13,16(0x10)
1c004cd4:	2980018d 	st.w	$r13,$r12,0
1c004cd8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004cdc:	0380118c 	ori	$r12,$r12,0x4
1c004ce0:	2880018c 	ld.w	$r12,$r12,0
1c004ce4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004ce8:	57ebcfff 	bl	-5172(0xfffebcc) # 1c0038b4 <WDG_DogFeed>
1c004cec:	02801804 	addi.w	$r4,$r0,6(0x6)
1c004cf0:	57e573ff 	bl	-6800(0xfffe570) # 1c003260 <Wake_Set>
1c004cf4:	03400000 	andi	$r0,$r0,0x0
1c004cf8:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004cfc:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004d00:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004d04:	4c000020 	jirl	$r0,$r1,0

1c004d08 <TOUCH>:
TOUCH():
1c004d08:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004d0c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004d10:	29806076 	st.w	$r22,$r3,24(0x18)
1c004d14:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004d18:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c004d1c:	0380118c 	ori	$r12,$r12,0x4
1c004d20:	2880018c 	ld.w	$r12,$r12,0
1c004d24:	0044c18c 	srli.w	$r12,$r12,0x10
1c004d28:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c004d2c:	037ffd8c 	andi	$r12,$r12,0xfff
1c004d30:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c004d34:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c004d38:	0380118c 	ori	$r12,$r12,0x4
1c004d3c:	2880018c 	ld.w	$r12,$r12,0
1c004d40:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004d44:	03403d8c 	andi	$r12,$r12,0xf
1c004d48:	293fb6cc 	st.b	$r12,$r22,-19(0xfed)
1c004d4c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004d50:	0380f18c 	ori	$r12,$r12,0x3c
1c004d54:	1400040d 	lu12i.w	$r13,32(0x20)
1c004d58:	2980018d 	st.w	$r13,$r12,0
1c004d5c:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c004d60:	0380118c 	ori	$r12,$r12,0x4
1c004d64:	02803c0d 	addi.w	$r13,$r0,15(0xf)
1c004d68:	2980018d 	st.w	$r13,$r12,0
1c004d6c:	2a3fb6cc 	ld.bu	$r12,$r22,-19(0xfed)
1c004d70:	00150184 	move	$r4,$r12
1c004d74:	57efdfff 	bl	-4132(0xfffefdc) # 1c003d50 <Printf_KeyType>
1c004d78:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c004d7c:	00150184 	move	$r4,$r12
1c004d80:	57ef57ff 	bl	-4268(0xfffef54) # 1c003cd4 <Printf_KeyChannel>
1c004d84:	57f05bff 	bl	-4008(0xffff058) # 1c003ddc <Printf_KeyVal>
1c004d88:	03400000 	andi	$r0,$r0,0x0
1c004d8c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004d90:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004d94:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004d98:	4c000020 	jirl	$r0,$r1,0

1c004d9c <UART2_INT>:
UART2_INT():
1c004d9c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004da0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c004da4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004da8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004dac:	0380f18c 	ori	$r12,$r12,0x3c
1c004db0:	1400080d 	lu12i.w	$r13,64(0x40)
1c004db4:	2980018d 	st.w	$r13,$r12,0
1c004db8:	157fd18c 	lu12i.w	$r12,-262516(0xbfe8c)
1c004dbc:	0380098c 	ori	$r12,$r12,0x2
1c004dc0:	2a00018c 	ld.bu	$r12,$r12,0
1c004dc4:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004dc8:	03400000 	andi	$r0,$r0,0x0
1c004dcc:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c004dd0:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004dd4:	4c000020 	jirl	$r0,$r1,0

1c004dd8 <BAT_FAIL>:
BAT_FAIL():
1c004dd8:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004ddc:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004de0:	29806076 	st.w	$r22,$r3,24(0x18)
1c004de4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004de8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004dec:	0380118c 	ori	$r12,$r12,0x4
1c004df0:	2880018c 	ld.w	$r12,$r12,0
1c004df4:	0044cd8c 	srli.w	$r12,$r12,0x13
1c004df8:	03407d8c 	andi	$r12,$r12,0x1f
1c004dfc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004e00:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004e04:	0380118c 	ori	$r12,$r12,0x4
1c004e08:	2880018e 	ld.w	$r14,$r12,0
1c004e0c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004e10:	0380f18c 	ori	$r12,$r12,0x3c
1c004e14:	1401f00d 	lu12i.w	$r13,3968(0xf80)
1c004e18:	0014b5cd 	and	$r13,$r14,$r13
1c004e1c:	2980018d 	st.w	$r13,$r12,0
1c004e20:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c004e24:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c004e28:	6800718d 	bltu	$r12,$r13,112(0x70) # 1c004e98 <BAT_FAIL+0xc0>
1c004e2c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004e30:	0040898d 	slli.w	$r13,$r12,0x2
1c004e34:	1c00006c 	pcaddu12i	$r12,3(0x3)
1c004e38:	02bfa18c 	addi.w	$r12,$r12,-24(0xfe8)
1c004e3c:	001031ac 	add.w	$r12,$r13,$r12
1c004e40:	2880018c 	ld.w	$r12,$r12,0
1c004e44:	4c000180 	jirl	$r0,$r12,0
1c004e48:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004e4c:	02bba084 	addi.w	$r4,$r4,-280(0xee8)
1c004e50:	57cd47ff 	bl	-12988(0xfffcd44) # 1c001b94 <myprintf>
1c004e54:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004e58:	0380118c 	ori	$r12,$r12,0x4
1c004e5c:	29800180 	st.w	$r0,$r12,0
1c004e60:	50003c00 	b	60(0x3c) # 1c004e9c <BAT_FAIL+0xc4>
1c004e64:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004e68:	02bbd084 	addi.w	$r4,$r4,-268(0xef4)
1c004e6c:	57cd2bff 	bl	-13016(0xfffcd28) # 1c001b94 <myprintf>
1c004e70:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004e74:	0380118c 	ori	$r12,$r12,0x4
1c004e78:	2880018e 	ld.w	$r14,$r12,0
1c004e7c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004e80:	0380118c 	ori	$r12,$r12,0x4
1c004e84:	15fffeed 	lu12i.w	$r13,-9(0xffff7)
1c004e88:	03bffdad 	ori	$r13,$r13,0xfff
1c004e8c:	0014b5cd 	and	$r13,$r14,$r13
1c004e90:	2980018d 	st.w	$r13,$r12,0
1c004e94:	50000800 	b	8(0x8) # 1c004e9c <BAT_FAIL+0xc4>
1c004e98:	03400000 	andi	$r0,$r0,0x0
1c004e9c:	03400000 	andi	$r0,$r0,0x0
1c004ea0:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004ea4:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004ea8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004eac:	4c000020 	jirl	$r0,$r1,0

1c004eb0 <intc_handler>:
intc_handler():
1c004eb0:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004eb4:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004eb8:	29806076 	st.w	$r22,$r3,24(0x18)
1c004ebc:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004ec0:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c004ec4:	0380158c 	ori	$r12,$r12,0x5
1c004ec8:	2a00018c 	ld.bu	$r12,$r12,0
1c004ecc:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004ed0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004ed4:	0340058c 	andi	$r12,$r12,0x1
1c004ed8:	40021d80 	beqz	$r12,540(0x21c) # 1c0050f4 <intc_handler+0x244>
1c004edc:	02840004 	addi.w	$r4,$r0,256(0x100)
1c004ee0:	57f2fbff 	bl	-3336(0xffff2f8) # 1c0041d8 <TIM_GetITStatus>
1c004ee4:	0015008c 	move	$r12,$r4
1c004ee8:	40020d80 	beqz	$r12,524(0x20c) # 1c0050f4 <intc_handler+0x244>
1c004eec:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004ef0:	0284718c 	addi.w	$r12,$r12,284(0x11c)
1c004ef4:	2880018c 	ld.w	$r12,$r12,0
1c004ef8:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c004efc:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004f00:	0284318c 	addi.w	$r12,$r12,268(0x10c)
1c004f04:	2980018d 	st.w	$r13,$r12,0
1c004f08:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004f0c:	0284018c 	addi.w	$r12,$r12,256(0x100)
1c004f10:	2880018d 	ld.w	$r13,$r12,0
1c004f14:	0282980c 	addi.w	$r12,$r0,166(0xa6)
1c004f18:	5c00c5ac 	bne	$r13,$r12,196(0xc4) # 1c004fdc <intc_handler+0x12c>
1c004f1c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004f20:	2884118c 	ld.w	$r12,$r12,260(0x104)
1c004f24:	2880018c 	ld.w	$r12,$r12,0
1c004f28:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c004f2c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004f30:	2883d18c 	ld.w	$r12,$r12,244(0xf4)
1c004f34:	2980018d 	st.w	$r13,$r12,0
1c004f38:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004f3c:	0283418c 	addi.w	$r12,$r12,208(0xd0)
1c004f40:	29800180 	st.w	$r0,$r12,0
1c004f44:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004f48:	2883718c 	ld.w	$r12,$r12,220(0xdc)
1c004f4c:	2880018d 	ld.w	$r13,$r12,0
1c004f50:	0280ec0c 	addi.w	$r12,$r0,59(0x3b)
1c004f54:	6400898d 	bge	$r12,$r13,136(0x88) # 1c004fdc <intc_handler+0x12c>
1c004f58:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004f5c:	2883218c 	ld.w	$r12,$r12,200(0xc8)
1c004f60:	29800180 	st.w	$r0,$r12,0
1c004f64:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004f68:	2882b18c 	ld.w	$r12,$r12,172(0xac)
1c004f6c:	2880018c 	ld.w	$r12,$r12,0
1c004f70:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c004f74:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004f78:	2882718c 	ld.w	$r12,$r12,156(0x9c)
1c004f7c:	2980018d 	st.w	$r13,$r12,0
1c004f80:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004f84:	2882418c 	ld.w	$r12,$r12,144(0x90)
1c004f88:	2880018d 	ld.w	$r13,$r12,0
1c004f8c:	0280ec0c 	addi.w	$r12,$r0,59(0x3b)
1c004f90:	64004d8d 	bge	$r12,$r13,76(0x4c) # 1c004fdc <intc_handler+0x12c>
1c004f94:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004f98:	2881f18c 	ld.w	$r12,$r12,124(0x7c)
1c004f9c:	29800180 	st.w	$r0,$r12,0
1c004fa0:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004fa4:	2881e18c 	ld.w	$r12,$r12,120(0x78)
1c004fa8:	2880018c 	ld.w	$r12,$r12,0
1c004fac:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c004fb0:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004fb4:	2881a18c 	ld.w	$r12,$r12,104(0x68)
1c004fb8:	2980018d 	st.w	$r13,$r12,0
1c004fbc:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004fc0:	2881718c 	ld.w	$r12,$r12,92(0x5c)
1c004fc4:	2880018d 	ld.w	$r13,$r12,0
1c004fc8:	02805c0c 	addi.w	$r12,$r0,23(0x17)
1c004fcc:	6400118d 	bge	$r12,$r13,16(0x10) # 1c004fdc <intc_handler+0x12c>
1c004fd0:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004fd4:	2881218c 	ld.w	$r12,$r12,72(0x48)
1c004fd8:	29800180 	st.w	$r0,$r12,0
1c004fdc:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004fe0:	2880e18c 	ld.w	$r12,$r12,56(0x38)
1c004fe4:	2880018d 	ld.w	$r13,$r12,0
1c004fe8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004fec:	5c0101ac 	bne	$r13,$r12,256(0x100) # 1c0050ec <intc_handler+0x23c>
1c004ff0:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004ff4:	0280418c 	addi.w	$r12,$r12,16(0x10)
1c004ff8:	2880018c 	ld.w	$r12,$r12,0
1c004ffc:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c005000:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c005004:	0280018c 	addi.w	$r12,$r12,0
1c005008:	2980018d 	st.w	$r13,$r12,0
1c00500c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005010:	0280f18c 	addi.w	$r12,$r12,60(0x3c)
1c005014:	2880018d 	ld.w	$r13,$r12,0
1c005018:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c00501c:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c005030 <intc_handler+0x180>
1c005020:	00150005 	move	$r5,$r0
1c005024:	02808c04 	addi.w	$r4,$r0,35(0x23)
1c005028:	57c5b7ff 	bl	-14924(0xfffc5b4) # 1c0015dc <gpio_write_pin>
1c00502c:	50001000 	b	16(0x10) # 1c00503c <intc_handler+0x18c>
1c005030:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005034:	02808c04 	addi.w	$r4,$r0,35(0x23)
1c005038:	57c5a7ff 	bl	-14940(0xfffc5a4) # 1c0015dc <gpio_write_pin>
1c00503c:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c005040:	02bf218c 	addi.w	$r12,$r12,-56(0xfc8)
1c005044:	2880018d 	ld.w	$r13,$r12,0
1c005048:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c00504c:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c005060 <intc_handler+0x1b0>
1c005050:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c005054:	02bed18c 	addi.w	$r12,$r12,-76(0xfb4)
1c005058:	29800180 	st.w	$r0,$r12,0
1c00505c:	50001400 	b	20(0x14) # 1c005070 <intc_handler+0x1c0>
1c005060:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c005064:	02be918c 	addi.w	$r12,$r12,-92(0xfa4)
1c005068:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c00506c:	2980018d 	st.w	$r13,$r12,0
1c005070:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c005074:	02be518c 	addi.w	$r12,$r12,-108(0xf94)
1c005078:	2880018c 	ld.w	$r12,$r12,0
1c00507c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005080:	00150185 	move	$r5,$r12
1c005084:	02808804 	addi.w	$r4,$r0,34(0x22)
1c005088:	57c557ff 	bl	-15020(0xfffc554) # 1c0015dc <gpio_write_pin>
1c00508c:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c005090:	02bdd18c 	addi.w	$r12,$r12,-140(0xf74)
1c005094:	2880018d 	ld.w	$r13,$r12,0
1c005098:	0287cc0c 	addi.w	$r12,$r0,499(0x1f3)
1c00509c:	6400518d 	bge	$r12,$r13,80(0x50) # 1c0050ec <intc_handler+0x23c>
1c0050a0:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0050a4:	02bea18c 	addi.w	$r12,$r12,-88(0xfa8)
1c0050a8:	2880018d 	ld.w	$r13,$r12,0
1c0050ac:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0050b0:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c0050c4 <intc_handler+0x214>
1c0050b4:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0050b8:	02be518c 	addi.w	$r12,$r12,-108(0xf94)
1c0050bc:	29800180 	st.w	$r0,$r12,0
1c0050c0:	50001400 	b	20(0x14) # 1c0050d4 <intc_handler+0x224>
1c0050c4:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0050c8:	02be118c 	addi.w	$r12,$r12,-124(0xf84)
1c0050cc:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c0050d0:	2980018d 	st.w	$r13,$r12,0
1c0050d4:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c0050d8:	02bcb18c 	addi.w	$r12,$r12,-212(0xf2c)
1c0050dc:	29800180 	st.w	$r0,$r12,0
1c0050e0:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0050e4:	28bcd18c 	ld.w	$r12,$r12,-204(0xf34)
1c0050e8:	29800180 	st.w	$r0,$r12,0
1c0050ec:	02840004 	addi.w	$r4,$r0,256(0x100)
1c0050f0:	57f137ff 	bl	-3788(0xffff134) # 1c004224 <TIM_ClearIT>
1c0050f4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0050f8:	0340118c 	andi	$r12,$r12,0x4
1c0050fc:	40001580 	beqz	$r12,20(0x14) # 1c005110 <intc_handler+0x260>
1c005100:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c005104:	03800d8c 	ori	$r12,$r12,0x3
1c005108:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c00510c:	2900018d 	st.b	$r13,$r12,0
1c005110:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005114:	0340218c 	andi	$r12,$r12,0x8
1c005118:	40003180 	beqz	$r12,48(0x30) # 1c005148 <intc_handler+0x298>
1c00511c:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c005120:	2a00018c 	ld.bu	$r12,$r12,0
1c005124:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005128:	0015018d 	move	$r13,$r12
1c00512c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005130:	28bc218c 	ld.w	$r12,$r12,-248(0xf08)
1c005134:	2980018d 	st.w	$r13,$r12,0
1c005138:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c00513c:	03800d8c 	ori	$r12,$r12,0x3
1c005140:	0280200d 	addi.w	$r13,$r0,8(0x8)
1c005144:	2900018d 	st.b	$r13,$r12,0
1c005148:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c00514c:	03800d8c 	ori	$r12,$r12,0x3
1c005150:	02bffc0d 	addi.w	$r13,$r0,-1(0xfff)
1c005154:	2900018d 	st.b	$r13,$r12,0
1c005158:	03400000 	andi	$r0,$r0,0x0
1c00515c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005160:	28806076 	ld.w	$r22,$r3,24(0x18)
1c005164:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005168:	4c000020 	jirl	$r0,$r1,0

1c00516c <TIMER_HANDLER>:
TIMER_HANDLER():
1c00516c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005170:	29803061 	st.w	$r1,$r3,12(0xc)
1c005174:	29802076 	st.w	$r22,$r3,8(0x8)
1c005178:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00517c:	57e0c3ff 	bl	-8000(0xfffe0c0) # 1c00323c <Set_Timer_clear>
1c005180:	1c000064 	pcaddu12i	$r4,3(0x3)
1c005184:	02aff084 	addi.w	$r4,$r4,-1028(0xbfc)
1c005188:	57ca0fff 	bl	-13812(0xfffca0c) # 1c001b94 <myprintf>
1c00518c:	57e093ff 	bl	-8048(0xfffe090) # 1c00321c <Set_Timer_stop>
1c005190:	03400000 	andi	$r0,$r0,0x0
1c005194:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005198:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00519c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0051a0:	4c000020 	jirl	$r0,$r1,0

1c0051a4 <tiaojie>:
tiaojie():
1c0051a4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0051a8:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0051ac:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0051b0:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0051b4:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0051b8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0051bc:	5c007dac 	bne	$r13,$r12,124(0x7c) # 1c005238 <tiaojie+0x94>
1c0051c0:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0051c4:	28b9418c 	ld.w	$r12,$r12,-432(0xe50)
1c0051c8:	2880018c 	ld.w	$r12,$r12,0
1c0051cc:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c0051d0:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0051d4:	28b9018c 	ld.w	$r12,$r12,-448(0xe40)
1c0051d8:	2980018d 	st.w	$r13,$r12,0
1c0051dc:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0051e0:	28b8d18c 	ld.w	$r12,$r12,-460(0xe34)
1c0051e4:	2880018d 	ld.w	$r13,$r12,0
1c0051e8:	0280ec0c 	addi.w	$r12,$r0,59(0x3b)
1c0051ec:	64004d8d 	bge	$r12,$r13,76(0x4c) # 1c005238 <tiaojie+0x94>
1c0051f0:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0051f4:	28b8a18c 	ld.w	$r12,$r12,-472(0xe28)
1c0051f8:	2880018c 	ld.w	$r12,$r12,0
1c0051fc:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c005200:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005204:	28b8618c 	ld.w	$r12,$r12,-488(0xe18)
1c005208:	2980018d 	st.w	$r13,$r12,0
1c00520c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005210:	28b8118c 	ld.w	$r12,$r12,-508(0xe04)
1c005214:	29800180 	st.w	$r0,$r12,0
1c005218:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c00521c:	28b8018c 	ld.w	$r12,$r12,-512(0xe00)
1c005220:	2880018d 	ld.w	$r13,$r12,0
1c005224:	02805c0c 	addi.w	$r12,$r0,23(0x17)
1c005228:	6400118d 	bge	$r12,$r13,16(0x10) # 1c005238 <tiaojie+0x94>
1c00522c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005230:	28b7b18c 	ld.w	$r12,$r12,-532(0xdec)
1c005234:	29800180 	st.w	$r0,$r12,0
1c005238:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c00523c:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c005240:	5c0041ac 	bne	$r13,$r12,64(0x40) # 1c005280 <tiaojie+0xdc>
1c005244:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005248:	28b7518c 	ld.w	$r12,$r12,-556(0xdd4)
1c00524c:	2880018c 	ld.w	$r12,$r12,0
1c005250:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c005254:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005258:	28b7118c 	ld.w	$r12,$r12,-572(0xdc4)
1c00525c:	2980018d 	st.w	$r13,$r12,0
1c005260:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005264:	28b6e18c 	ld.w	$r12,$r12,-584(0xdb8)
1c005268:	2880018d 	ld.w	$r13,$r12,0
1c00526c:	02805c0c 	addi.w	$r12,$r0,23(0x17)
1c005270:	6400118d 	bge	$r12,$r13,16(0x10) # 1c005280 <tiaojie+0xdc>
1c005274:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005278:	28b6918c 	ld.w	$r12,$r12,-604(0xda4)
1c00527c:	29800180 	st.w	$r0,$r12,0
1c005280:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c005284:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c005288:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c00529c <tiaojie+0xf8>
1c00528c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005290:	28b6a18c 	ld.w	$r12,$r12,-600(0xda8)
1c005294:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c005298:	2980018d 	st.w	$r13,$r12,0
1c00529c:	03400000 	andi	$r0,$r0,0x0
1c0052a0:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0052a4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0052a8:	4c000020 	jirl	$r0,$r1,0

1c0052ac <IIC_Delay>:
IIC_Delay():
1c0052ac:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0052b0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0052b4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0052b8:	0280c80c 	addi.w	$r12,$r0,50(0x32)
1c0052bc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0052c0:	50000800 	b	8(0x8) # 1c0052c8 <IIC_Delay+0x1c>
1c0052c4:	03400000 	andi	$r0,$r0,0x0
1c0052c8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0052cc:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c0052d0:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c0052d4:	47fff19f 	bnez	$r12,-16(0x7ffff0) # 1c0052c4 <IIC_Delay+0x18>
1c0052d8:	03400000 	andi	$r0,$r0,0x0
1c0052dc:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0052e0:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0052e4:	4c000020 	jirl	$r0,$r1,0

1c0052e8 <IIC_Init>:
IIC_Init():
1c0052e8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0052ec:	29803061 	st.w	$r1,$r3,12(0xc)
1c0052f0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0052f4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0052f8:	00150005 	move	$r5,$r0
1c0052fc:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005300:	57c357ff 	bl	-15532(0xfffc354) # 1c001654 <gpio_pin_remap>
1c005304:	00150005 	move	$r5,$r0
1c005308:	02800404 	addi.w	$r4,$r0,1(0x1)
1c00530c:	57c34bff 	bl	-15544(0xfffc348) # 1c001654 <gpio_pin_remap>
1c005310:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005314:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005318:	57c54bff 	bl	-15032(0xfffc548) # 1c001860 <gpio_set_direction>
1c00531c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005320:	02800404 	addi.w	$r4,$r0,1(0x1)
1c005324:	57c53fff 	bl	-15044(0xfffc53c) # 1c001860 <gpio_set_direction>
1c005328:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00532c:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005330:	57c2afff 	bl	-15700(0xfffc2ac) # 1c0015dc <gpio_write_pin>
1c005334:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005338:	02800404 	addi.w	$r4,$r0,1(0x1)
1c00533c:	57c2a3ff 	bl	-15712(0xfffc2a0) # 1c0015dc <gpio_write_pin>
1c005340:	03400000 	andi	$r0,$r0,0x0
1c005344:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005348:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00534c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005350:	4c000020 	jirl	$r0,$r1,0

1c005354 <IIC_Start>:
IIC_Start():
1c005354:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005358:	29803061 	st.w	$r1,$r3,12(0xc)
1c00535c:	29802076 	st.w	$r22,$r3,8(0x8)
1c005360:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005364:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005368:	02800404 	addi.w	$r4,$r0,1(0x1)
1c00536c:	57c4f7ff 	bl	-15116(0xfffc4f4) # 1c001860 <gpio_set_direction>
1c005370:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005374:	02800404 	addi.w	$r4,$r0,1(0x1)
1c005378:	57c267ff 	bl	-15772(0xfffc264) # 1c0015dc <gpio_write_pin>
1c00537c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005380:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005384:	57c25bff 	bl	-15784(0xfffc258) # 1c0015dc <gpio_write_pin>
1c005388:	57ff27ff 	bl	-220(0xfffff24) # 1c0052ac <IIC_Delay>
1c00538c:	00150005 	move	$r5,$r0
1c005390:	02800404 	addi.w	$r4,$r0,1(0x1)
1c005394:	57c24bff 	bl	-15800(0xfffc248) # 1c0015dc <gpio_write_pin>
1c005398:	57ff17ff 	bl	-236(0xfffff14) # 1c0052ac <IIC_Delay>
1c00539c:	00150005 	move	$r5,$r0
1c0053a0:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0053a4:	57c23bff 	bl	-15816(0xfffc238) # 1c0015dc <gpio_write_pin>
1c0053a8:	03400000 	andi	$r0,$r0,0x0
1c0053ac:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0053b0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0053b4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0053b8:	4c000020 	jirl	$r0,$r1,0

1c0053bc <IIC_Stop>:
IIC_Stop():
1c0053bc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0053c0:	29803061 	st.w	$r1,$r3,12(0xc)
1c0053c4:	29802076 	st.w	$r22,$r3,8(0x8)
1c0053c8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0053cc:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0053d0:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0053d4:	57c48fff 	bl	-15220(0xfffc48c) # 1c001860 <gpio_set_direction>
1c0053d8:	00150005 	move	$r5,$r0
1c0053dc:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0053e0:	57c1ffff 	bl	-15876(0xfffc1fc) # 1c0015dc <gpio_write_pin>
1c0053e4:	00150005 	move	$r5,$r0
1c0053e8:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0053ec:	57c1f3ff 	bl	-15888(0xfffc1f0) # 1c0015dc <gpio_write_pin>
1c0053f0:	57febfff 	bl	-324(0xffffebc) # 1c0052ac <IIC_Delay>
1c0053f4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0053f8:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0053fc:	57c1e3ff 	bl	-15904(0xfffc1e0) # 1c0015dc <gpio_write_pin>
1c005400:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005404:	02800404 	addi.w	$r4,$r0,1(0x1)
1c005408:	57c1d7ff 	bl	-15916(0xfffc1d4) # 1c0015dc <gpio_write_pin>
1c00540c:	57fea3ff 	bl	-352(0xffffea0) # 1c0052ac <IIC_Delay>
1c005410:	03400000 	andi	$r0,$r0,0x0
1c005414:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005418:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00541c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005420:	4c000020 	jirl	$r0,$r1,0

1c005424 <IIC_Wait_Ack>:
IIC_Wait_Ack():
1c005424:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005428:	29807061 	st.w	$r1,$r3,28(0x1c)
1c00542c:	29806076 	st.w	$r22,$r3,24(0x18)
1c005430:	02808076 	addi.w	$r22,$r3,32(0x20)
1c005434:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005438:	00150005 	move	$r5,$r0
1c00543c:	02800404 	addi.w	$r4,$r0,1(0x1)
1c005440:	57c423ff 	bl	-15328(0xfffc420) # 1c001860 <gpio_set_direction>
1c005444:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005448:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c00544c:	57c193ff 	bl	-15984(0xfffc190) # 1c0015dc <gpio_write_pin>
1c005450:	57fe5fff 	bl	-420(0xffffe5c) # 1c0052ac <IIC_Delay>
1c005454:	50002800 	b	40(0x28) # 1c00547c <IIC_Wait_Ack+0x58>
1c005458:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00545c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005460:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005464:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005468:	0283e80c 	addi.w	$r12,$r0,250(0xfa)
1c00546c:	6c00118d 	bgeu	$r12,$r13,16(0x10) # 1c00547c <IIC_Wait_Ack+0x58>
1c005470:	57ff4fff 	bl	-180(0xfffff4c) # 1c0053bc <IIC_Stop>
1c005474:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005478:	50002400 	b	36(0x24) # 1c00549c <IIC_Wait_Ack+0x78>
1c00547c:	02800404 	addi.w	$r4,$r0,1(0x1)
1c005480:	57c10fff 	bl	-16116(0xfffc10c) # 1c00158c <gpio_get_pin>
1c005484:	0015008c 	move	$r12,$r4
1c005488:	47ffd19f 	bnez	$r12,-48(0x7fffd0) # 1c005458 <IIC_Wait_Ack+0x34>
1c00548c:	00150005 	move	$r5,$r0
1c005490:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005494:	57c14bff 	bl	-16056(0xfffc148) # 1c0015dc <gpio_write_pin>
1c005498:	0015000c 	move	$r12,$r0
1c00549c:	00150184 	move	$r4,$r12
1c0054a0:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0054a4:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0054a8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0054ac:	4c000020 	jirl	$r0,$r1,0

1c0054b0 <IIC_Send_Byte>:
IIC_Send_Byte():
1c0054b0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0054b4:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0054b8:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0054bc:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0054c0:	0015008c 	move	$r12,$r4
1c0054c4:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c0054c8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0054cc:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0054d0:	57c393ff 	bl	-15472(0xfffc390) # 1c001860 <gpio_set_direction>
1c0054d4:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0054d8:	50005800 	b	88(0x58) # 1c005530 <IIC_Send_Byte+0x80>
1c0054dc:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c0054e0:	00449d8c 	srli.w	$r12,$r12,0x7
1c0054e4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0054e8:	00150185 	move	$r5,$r12
1c0054ec:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0054f0:	57c0efff 	bl	-16148(0xfffc0ec) # 1c0015dc <gpio_write_pin>
1c0054f4:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c0054f8:	0040858c 	slli.w	$r12,$r12,0x1
1c0054fc:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c005500:	57fdafff 	bl	-596(0xffffdac) # 1c0052ac <IIC_Delay>
1c005504:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005508:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c00550c:	57c0d3ff 	bl	-16176(0xfffc0d0) # 1c0015dc <gpio_write_pin>
1c005510:	57fd9fff 	bl	-612(0xffffd9c) # 1c0052ac <IIC_Delay>
1c005514:	00150005 	move	$r5,$r0
1c005518:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c00551c:	57c0c3ff 	bl	-16192(0xfffc0c0) # 1c0015dc <gpio_write_pin>
1c005520:	57fd8fff 	bl	-628(0xffffd8c) # 1c0052ac <IIC_Delay>
1c005524:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c005528:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00552c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c005530:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c005534:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c005538:	67ffa58d 	bge	$r12,$r13,-92(0x3ffa4) # 1c0054dc <IIC_Send_Byte+0x2c>
1c00553c:	03400000 	andi	$r0,$r0,0x0
1c005540:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c005544:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c005548:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00554c:	4c000020 	jirl	$r0,$r1,0

1c005550 <Sensor_IIC_Init>:
Sensor_IIC_Init():
1c005550:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005554:	29803061 	st.w	$r1,$r3,12(0xc)
1c005558:	29802076 	st.w	$r22,$r3,8(0x8)
1c00555c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005560:	00150005 	move	$r5,$r0
1c005564:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005568:	57c0efff 	bl	-16148(0xfffc0ec) # 1c001654 <gpio_pin_remap>
1c00556c:	00150005 	move	$r5,$r0
1c005570:	02801404 	addi.w	$r4,$r0,5(0x5)
1c005574:	57c0e3ff 	bl	-16160(0xfffc0e0) # 1c001654 <gpio_pin_remap>
1c005578:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00557c:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005580:	57c2e3ff 	bl	-15648(0xfffc2e0) # 1c001860 <gpio_set_direction>
1c005584:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005588:	02801404 	addi.w	$r4,$r0,5(0x5)
1c00558c:	57c2d7ff 	bl	-15660(0xfffc2d4) # 1c001860 <gpio_set_direction>
1c005590:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005594:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005598:	57c047ff 	bl	-16316(0xfffc044) # 1c0015dc <gpio_write_pin>
1c00559c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0055a0:	02801404 	addi.w	$r4,$r0,5(0x5)
1c0055a4:	57c03bff 	bl	-16328(0xfffc038) # 1c0015dc <gpio_write_pin>
1c0055a8:	03400000 	andi	$r0,$r0,0x0
1c0055ac:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0055b0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0055b4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0055b8:	4c000020 	jirl	$r0,$r1,0

1c0055bc <Sensor_IIC_Start>:
Sensor_IIC_Start():
1c0055bc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0055c0:	29803061 	st.w	$r1,$r3,12(0xc)
1c0055c4:	29802076 	st.w	$r22,$r3,8(0x8)
1c0055c8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0055cc:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0055d0:	02801404 	addi.w	$r4,$r0,5(0x5)
1c0055d4:	57c28fff 	bl	-15732(0xfffc28c) # 1c001860 <gpio_set_direction>
1c0055d8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0055dc:	02801404 	addi.w	$r4,$r0,5(0x5)
1c0055e0:	57bfffff 	bl	-16388(0xfffbffc) # 1c0015dc <gpio_write_pin>
1c0055e4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0055e8:	02801004 	addi.w	$r4,$r0,4(0x4)
1c0055ec:	57bff3ff 	bl	-16400(0xfffbff0) # 1c0015dc <gpio_write_pin>
1c0055f0:	57fcbfff 	bl	-836(0xffffcbc) # 1c0052ac <IIC_Delay>
1c0055f4:	00150005 	move	$r5,$r0
1c0055f8:	02801404 	addi.w	$r4,$r0,5(0x5)
1c0055fc:	57bfe3ff 	bl	-16416(0xfffbfe0) # 1c0015dc <gpio_write_pin>
1c005600:	57fcafff 	bl	-852(0xffffcac) # 1c0052ac <IIC_Delay>
1c005604:	00150005 	move	$r5,$r0
1c005608:	02801004 	addi.w	$r4,$r0,4(0x4)
1c00560c:	57bfd3ff 	bl	-16432(0xfffbfd0) # 1c0015dc <gpio_write_pin>
1c005610:	03400000 	andi	$r0,$r0,0x0
1c005614:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005618:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00561c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005620:	4c000020 	jirl	$r0,$r1,0

1c005624 <Sensor_IIC_Stop>:
Sensor_IIC_Stop():
1c005624:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005628:	29803061 	st.w	$r1,$r3,12(0xc)
1c00562c:	29802076 	st.w	$r22,$r3,8(0x8)
1c005630:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005634:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005638:	02801404 	addi.w	$r4,$r0,5(0x5)
1c00563c:	57c227ff 	bl	-15836(0xfffc224) # 1c001860 <gpio_set_direction>
1c005640:	00150005 	move	$r5,$r0
1c005644:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005648:	57bf97ff 	bl	-16492(0xfffbf94) # 1c0015dc <gpio_write_pin>
1c00564c:	00150005 	move	$r5,$r0
1c005650:	02801404 	addi.w	$r4,$r0,5(0x5)
1c005654:	57bf8bff 	bl	-16504(0xfffbf88) # 1c0015dc <gpio_write_pin>
1c005658:	57fc57ff 	bl	-940(0xffffc54) # 1c0052ac <IIC_Delay>
1c00565c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005660:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005664:	57bf7bff 	bl	-16520(0xfffbf78) # 1c0015dc <gpio_write_pin>
1c005668:	57fc47ff 	bl	-956(0xffffc44) # 1c0052ac <IIC_Delay>
1c00566c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005670:	02801404 	addi.w	$r4,$r0,5(0x5)
1c005674:	57bf6bff 	bl	-16536(0xfffbf68) # 1c0015dc <gpio_write_pin>
1c005678:	03400000 	andi	$r0,$r0,0x0
1c00567c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005680:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005684:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005688:	4c000020 	jirl	$r0,$r1,0

1c00568c <Sensor_IIC_Wait_Ack>:
Sensor_IIC_Wait_Ack():
1c00568c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005690:	29807061 	st.w	$r1,$r3,28(0x1c)
1c005694:	29806076 	st.w	$r22,$r3,24(0x18)
1c005698:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00569c:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0056a0:	00150005 	move	$r5,$r0
1c0056a4:	02801404 	addi.w	$r4,$r0,5(0x5)
1c0056a8:	57c1bbff 	bl	-15944(0xfffc1b8) # 1c001860 <gpio_set_direction>
1c0056ac:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0056b0:	02801004 	addi.w	$r4,$r0,4(0x4)
1c0056b4:	57bf2bff 	bl	-16600(0xfffbf28) # 1c0015dc <gpio_write_pin>
1c0056b8:	57fbf7ff 	bl	-1036(0xffffbf4) # 1c0052ac <IIC_Delay>
1c0056bc:	50002800 	b	40(0x28) # 1c0056e4 <Sensor_IIC_Wait_Ack+0x58>
1c0056c0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0056c4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0056c8:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0056cc:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0056d0:	0283200c 	addi.w	$r12,$r0,200(0xc8)
1c0056d4:	6c00118d 	bgeu	$r12,$r13,16(0x10) # 1c0056e4 <Sensor_IIC_Wait_Ack+0x58>
1c0056d8:	57ff4fff 	bl	-180(0xfffff4c) # 1c005624 <Sensor_IIC_Stop>
1c0056dc:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0056e0:	50002400 	b	36(0x24) # 1c005704 <Sensor_IIC_Wait_Ack+0x78>
1c0056e4:	02801404 	addi.w	$r4,$r0,5(0x5)
1c0056e8:	57bea7ff 	bl	-16732(0xfffbea4) # 1c00158c <gpio_get_pin>
1c0056ec:	0015008c 	move	$r12,$r4
1c0056f0:	47ffd19f 	bnez	$r12,-48(0x7fffd0) # 1c0056c0 <Sensor_IIC_Wait_Ack+0x34>
1c0056f4:	00150005 	move	$r5,$r0
1c0056f8:	02801004 	addi.w	$r4,$r0,4(0x4)
1c0056fc:	57bee3ff 	bl	-16672(0xfffbee0) # 1c0015dc <gpio_write_pin>
1c005700:	0015000c 	move	$r12,$r0
1c005704:	00150184 	move	$r4,$r12
1c005708:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c00570c:	28806076 	ld.w	$r22,$r3,24(0x18)
1c005710:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005714:	4c000020 	jirl	$r0,$r1,0

1c005718 <Sensor_IIC_Send_Byte>:
Sensor_IIC_Send_Byte():
1c005718:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c00571c:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c005720:	2980a076 	st.w	$r22,$r3,40(0x28)
1c005724:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c005728:	0015008c 	move	$r12,$r4
1c00572c:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c005730:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005734:	02801404 	addi.w	$r4,$r0,5(0x5)
1c005738:	57c12bff 	bl	-16088(0xfffc128) # 1c001860 <gpio_set_direction>
1c00573c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c005740:	50005800 	b	88(0x58) # 1c005798 <Sensor_IIC_Send_Byte+0x80>
1c005744:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c005748:	00449d8c 	srli.w	$r12,$r12,0x7
1c00574c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005750:	00150185 	move	$r5,$r12
1c005754:	02801404 	addi.w	$r4,$r0,5(0x5)
1c005758:	57be87ff 	bl	-16764(0xfffbe84) # 1c0015dc <gpio_write_pin>
1c00575c:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c005760:	0040858c 	slli.w	$r12,$r12,0x1
1c005764:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c005768:	57fb47ff 	bl	-1212(0xffffb44) # 1c0052ac <IIC_Delay>
1c00576c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005770:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005774:	57be6bff 	bl	-16792(0xfffbe68) # 1c0015dc <gpio_write_pin>
1c005778:	57fb37ff 	bl	-1228(0xffffb34) # 1c0052ac <IIC_Delay>
1c00577c:	00150005 	move	$r5,$r0
1c005780:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005784:	57be5bff 	bl	-16808(0xfffbe58) # 1c0015dc <gpio_write_pin>
1c005788:	57fb27ff 	bl	-1244(0xffffb24) # 1c0052ac <IIC_Delay>
1c00578c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c005790:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005794:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c005798:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c00579c:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c0057a0:	67ffa58d 	bge	$r12,$r13,-92(0x3ffa4) # 1c005744 <Sensor_IIC_Send_Byte+0x2c>
1c0057a4:	03400000 	andi	$r0,$r0,0x0
1c0057a8:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0057ac:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0057b0:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0057b4:	4c000020 	jirl	$r0,$r1,0

1c0057b8 <Sensor_IIC_Read_Byte>:
Sensor_IIC_Read_Byte():
1c0057b8:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0057bc:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0057c0:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0057c4:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0057c8:	0015008c 	move	$r12,$r4
1c0057cc:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c0057d0:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c0057d4:	00150005 	move	$r5,$r0
1c0057d8:	02801404 	addi.w	$r4,$r0,5(0x5)
1c0057dc:	57c087ff 	bl	-16252(0xfffc084) # 1c001860 <gpio_set_direction>
1c0057e0:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0057e4:	50005800 	b	88(0x58) # 1c00583c <Sensor_IIC_Read_Byte+0x84>
1c0057e8:	00150005 	move	$r5,$r0
1c0057ec:	02801004 	addi.w	$r4,$r0,4(0x4)
1c0057f0:	57bdefff 	bl	-16916(0xfffbdec) # 1c0015dc <gpio_write_pin>
1c0057f4:	57fabbff 	bl	-1352(0xffffab8) # 1c0052ac <IIC_Delay>
1c0057f8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0057fc:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005800:	57bddfff 	bl	-16932(0xfffbddc) # 1c0015dc <gpio_write_pin>
1c005804:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005808:	0040858c 	slli.w	$r12,$r12,0x1
1c00580c:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c005810:	02801404 	addi.w	$r4,$r0,5(0x5)
1c005814:	57bd7bff 	bl	-17032(0xfffbd78) # 1c00158c <gpio_get_pin>
1c005818:	0015008c 	move	$r12,$r4
1c00581c:	40001180 	beqz	$r12,16(0x10) # 1c00582c <Sensor_IIC_Read_Byte+0x74>
1c005820:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005824:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005828:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c00582c:	57fa83ff 	bl	-1408(0xffffa80) # 1c0052ac <IIC_Delay>
1c005830:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005834:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005838:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c00583c:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005840:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c005844:	6fffa58d 	bgeu	$r12,$r13,-92(0x3ffa4) # 1c0057e8 <Sensor_IIC_Read_Byte+0x30>
1c005848:	00150005 	move	$r5,$r0
1c00584c:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005850:	57bd8fff 	bl	-17012(0xfffbd8c) # 1c0015dc <gpio_write_pin>
1c005854:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005858:	02801404 	addi.w	$r4,$r0,5(0x5)
1c00585c:	57c007ff 	bl	-16380(0xfffc004) # 1c001860 <gpio_set_direction>
1c005860:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c005864:	0240058c 	sltui	$r12,$r12,1(0x1)
1c005868:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00586c:	00150185 	move	$r5,$r12
1c005870:	02801404 	addi.w	$r4,$r0,5(0x5)
1c005874:	57bd6bff 	bl	-17048(0xfffbd68) # 1c0015dc <gpio_write_pin>
1c005878:	57fa37ff 	bl	-1484(0xffffa34) # 1c0052ac <IIC_Delay>
1c00587c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005880:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005884:	57bd5bff 	bl	-17064(0xfffbd58) # 1c0015dc <gpio_write_pin>
1c005888:	57fa27ff 	bl	-1500(0xffffa24) # 1c0052ac <IIC_Delay>
1c00588c:	00150005 	move	$r5,$r0
1c005890:	02801004 	addi.w	$r4,$r0,4(0x4)
1c005894:	57bd4bff 	bl	-17080(0xfffbd48) # 1c0015dc <gpio_write_pin>
1c005898:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c00589c:	00150184 	move	$r4,$r12
1c0058a0:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0058a4:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0058a8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0058ac:	4c000020 	jirl	$r0,$r1,0

1c0058b0 <OLED_Hardware_Init>:
OLED_Hardware_Init():
1c0058b0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0058b4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0058b8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0058bc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0058c0:	57fa2bff 	bl	-1496(0xffffa28) # 1c0052e8 <IIC_Init>
1c0058c4:	03400000 	andi	$r0,$r0,0x0
1c0058c8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0058cc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0058d0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0058d4:	4c000020 	jirl	$r0,$r1,0

1c0058d8 <OLED_WR_Byte>:
OLED_WR_Byte():
1c0058d8:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0058dc:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0058e0:	29806076 	st.w	$r22,$r3,24(0x18)
1c0058e4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0058e8:	0015008c 	move	$r12,$r4
1c0058ec:	001500ad 	move	$r13,$r5
1c0058f0:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0058f4:	001501ac 	move	$r12,$r13
1c0058f8:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c0058fc:	57fa5bff 	bl	-1448(0xffffa58) # 1c005354 <IIC_Start>
1c005900:	0281e004 	addi.w	$r4,$r0,120(0x78)
1c005904:	57fbafff 	bl	-1108(0xffffbac) # 1c0054b0 <IIC_Send_Byte>
1c005908:	57fb1fff 	bl	-1252(0xffffb1c) # 1c005424 <IIC_Wait_Ack>
1c00590c:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005910:	00150184 	move	$r4,$r12
1c005914:	57fb9fff 	bl	-1124(0xffffb9c) # 1c0054b0 <IIC_Send_Byte>
1c005918:	57fb0fff 	bl	-1268(0xffffb0c) # 1c005424 <IIC_Wait_Ack>
1c00591c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005920:	00150184 	move	$r4,$r12
1c005924:	57fb8fff 	bl	-1140(0xffffb8c) # 1c0054b0 <IIC_Send_Byte>
1c005928:	57faffff 	bl	-1284(0xffffafc) # 1c005424 <IIC_Wait_Ack>
1c00592c:	57fa93ff 	bl	-1392(0xffffa90) # 1c0053bc <IIC_Stop>
1c005930:	03400000 	andi	$r0,$r0,0x0
1c005934:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005938:	28806076 	ld.w	$r22,$r3,24(0x18)
1c00593c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005940:	4c000020 	jirl	$r0,$r1,0

1c005944 <OLED_Set_Pos>:
OLED_Set_Pos():
1c005944:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005948:	29807061 	st.w	$r1,$r3,28(0x1c)
1c00594c:	29806076 	st.w	$r22,$r3,24(0x18)
1c005950:	02808076 	addi.w	$r22,$r3,32(0x20)
1c005954:	0015008c 	move	$r12,$r4
1c005958:	001500ad 	move	$r13,$r5
1c00595c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005960:	001501ac 	move	$r12,$r13
1c005964:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c005968:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c00596c:	02bec18c 	addi.w	$r12,$r12,-80(0xfb0)
1c005970:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005974:	00150005 	move	$r5,$r0
1c005978:	00150184 	move	$r4,$r12
1c00597c:	57ff5fff 	bl	-164(0xfffff5c) # 1c0058d8 <OLED_WR_Byte>
1c005980:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005984:	0044918c 	srli.w	$r12,$r12,0x4
1c005988:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00598c:	0380418c 	ori	$r12,$r12,0x10
1c005990:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005994:	00150005 	move	$r5,$r0
1c005998:	00150184 	move	$r4,$r12
1c00599c:	57ff3fff 	bl	-196(0xfffff3c) # 1c0058d8 <OLED_WR_Byte>
1c0059a0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0059a4:	03403d8c 	andi	$r12,$r12,0xf
1c0059a8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0059ac:	00150005 	move	$r5,$r0
1c0059b0:	00150184 	move	$r4,$r12
1c0059b4:	57ff27ff 	bl	-220(0xfffff24) # 1c0058d8 <OLED_WR_Byte>
1c0059b8:	03400000 	andi	$r0,$r0,0x0
1c0059bc:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0059c0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0059c4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0059c8:	4c000020 	jirl	$r0,$r1,0

1c0059cc <OLED_Clear>:
OLED_Clear():
1c0059cc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0059d0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0059d4:	29806076 	st.w	$r22,$r3,24(0x18)
1c0059d8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0059dc:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0059e0:	50006800 	b	104(0x68) # 1c005a48 <OLED_Clear+0x7c>
1c0059e4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0059e8:	02bec18c 	addi.w	$r12,$r12,-80(0xfb0)
1c0059ec:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0059f0:	00150005 	move	$r5,$r0
1c0059f4:	00150184 	move	$r4,$r12
1c0059f8:	57fee3ff 	bl	-288(0xffffee0) # 1c0058d8 <OLED_WR_Byte>
1c0059fc:	00150005 	move	$r5,$r0
1c005a00:	02800804 	addi.w	$r4,$r0,2(0x2)
1c005a04:	57fed7ff 	bl	-300(0xffffed4) # 1c0058d8 <OLED_WR_Byte>
1c005a08:	00150005 	move	$r5,$r0
1c005a0c:	02804004 	addi.w	$r4,$r0,16(0x10)
1c005a10:	57fecbff 	bl	-312(0xffffec8) # 1c0058d8 <OLED_WR_Byte>
1c005a14:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005a18:	50001c00 	b	28(0x1c) # 1c005a34 <OLED_Clear+0x68>
1c005a1c:	02810005 	addi.w	$r5,$r0,64(0x40)
1c005a20:	00150004 	move	$r4,$r0
1c005a24:	57feb7ff 	bl	-332(0xffffeb4) # 1c0058d8 <OLED_WR_Byte>
1c005a28:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005a2c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005a30:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c005a34:	283fbacc 	ld.b	$r12,$r22,-18(0xfee)
1c005a38:	67ffe580 	bge	$r12,$r0,-28(0x3ffe4) # 1c005a1c <OLED_Clear+0x50>
1c005a3c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005a40:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005a44:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005a48:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005a4c:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c005a50:	6fff958d 	bgeu	$r12,$r13,-108(0x3ff94) # 1c0059e4 <OLED_Clear+0x18>
1c005a54:	03400000 	andi	$r0,$r0,0x0
1c005a58:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005a5c:	28806076 	ld.w	$r22,$r3,24(0x18)
1c005a60:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005a64:	4c000020 	jirl	$r0,$r1,0

1c005a68 <OLED_Init>:
OLED_Init():
1c005a68:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005a6c:	29803061 	st.w	$r1,$r3,12(0xc)
1c005a70:	29802076 	st.w	$r22,$r3,8(0x8)
1c005a74:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005a78:	57fe3bff 	bl	-456(0xffffe38) # 1c0058b0 <OLED_Hardware_Init>
1c005a7c:	02819004 	addi.w	$r4,$r0,100(0x64)
1c005a80:	57db9fff 	bl	-9316(0xfffdb9c) # 1c00361c <delay_ms>
1c005a84:	57ff4bff 	bl	-184(0xfffff48) # 1c0059cc <OLED_Clear>
1c005a88:	00150005 	move	$r5,$r0
1c005a8c:	00150004 	move	$r4,$r0
1c005a90:	57feb7ff 	bl	-332(0xffffeb4) # 1c005944 <OLED_Set_Pos>
1c005a94:	00150005 	move	$r5,$r0
1c005a98:	0282b804 	addi.w	$r4,$r0,174(0xae)
1c005a9c:	57fe3fff 	bl	-452(0xffffe3c) # 1c0058d8 <OLED_WR_Byte>
1c005aa0:	00150005 	move	$r5,$r0
1c005aa4:	00150004 	move	$r4,$r0
1c005aa8:	57fe33ff 	bl	-464(0xffffe30) # 1c0058d8 <OLED_WR_Byte>
1c005aac:	00150005 	move	$r5,$r0
1c005ab0:	02804004 	addi.w	$r4,$r0,16(0x10)
1c005ab4:	57fe27ff 	bl	-476(0xffffe24) # 1c0058d8 <OLED_WR_Byte>
1c005ab8:	00150005 	move	$r5,$r0
1c005abc:	02810004 	addi.w	$r4,$r0,64(0x40)
1c005ac0:	57fe1bff 	bl	-488(0xffffe18) # 1c0058d8 <OLED_WR_Byte>
1c005ac4:	00150005 	move	$r5,$r0
1c005ac8:	02820404 	addi.w	$r4,$r0,129(0x81)
1c005acc:	57fe0fff 	bl	-500(0xffffe0c) # 1c0058d8 <OLED_WR_Byte>
1c005ad0:	00150005 	move	$r5,$r0
1c005ad4:	02833c04 	addi.w	$r4,$r0,207(0xcf)
1c005ad8:	57fe03ff 	bl	-512(0xffffe00) # 1c0058d8 <OLED_WR_Byte>
1c005adc:	00150005 	move	$r5,$r0
1c005ae0:	02828404 	addi.w	$r4,$r0,161(0xa1)
1c005ae4:	57fdf7ff 	bl	-524(0xffffdf4) # 1c0058d8 <OLED_WR_Byte>
1c005ae8:	00150005 	move	$r5,$r0
1c005aec:	02832004 	addi.w	$r4,$r0,200(0xc8)
1c005af0:	57fdebff 	bl	-536(0xffffde8) # 1c0058d8 <OLED_WR_Byte>
1c005af4:	00150005 	move	$r5,$r0
1c005af8:	02829804 	addi.w	$r4,$r0,166(0xa6)
1c005afc:	57fddfff 	bl	-548(0xffffddc) # 1c0058d8 <OLED_WR_Byte>
1c005b00:	00150005 	move	$r5,$r0
1c005b04:	0282a004 	addi.w	$r4,$r0,168(0xa8)
1c005b08:	57fdd3ff 	bl	-560(0xffffdd0) # 1c0058d8 <OLED_WR_Byte>
1c005b0c:	00150005 	move	$r5,$r0
1c005b10:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c005b14:	57fdc7ff 	bl	-572(0xffffdc4) # 1c0058d8 <OLED_WR_Byte>
1c005b18:	00150005 	move	$r5,$r0
1c005b1c:	02820404 	addi.w	$r4,$r0,129(0x81)
1c005b20:	57fdbbff 	bl	-584(0xffffdb8) # 1c0058d8 <OLED_WR_Byte>
1c005b24:	00150005 	move	$r5,$r0
1c005b28:	0283fc04 	addi.w	$r4,$r0,255(0xff)
1c005b2c:	57fdafff 	bl	-596(0xffffdac) # 1c0058d8 <OLED_WR_Byte>
1c005b30:	00150005 	move	$r5,$r0
1c005b34:	02834c04 	addi.w	$r4,$r0,211(0xd3)
1c005b38:	57fda3ff 	bl	-608(0xffffda0) # 1c0058d8 <OLED_WR_Byte>
1c005b3c:	00150005 	move	$r5,$r0
1c005b40:	00150004 	move	$r4,$r0
1c005b44:	57fd97ff 	bl	-620(0xffffd94) # 1c0058d8 <OLED_WR_Byte>
1c005b48:	00150005 	move	$r5,$r0
1c005b4c:	02835404 	addi.w	$r4,$r0,213(0xd5)
1c005b50:	57fd8bff 	bl	-632(0xffffd88) # 1c0058d8 <OLED_WR_Byte>
1c005b54:	00150005 	move	$r5,$r0
1c005b58:	02820004 	addi.w	$r4,$r0,128(0x80)
1c005b5c:	57fd7fff 	bl	-644(0xffffd7c) # 1c0058d8 <OLED_WR_Byte>
1c005b60:	00150005 	move	$r5,$r0
1c005b64:	02836404 	addi.w	$r4,$r0,217(0xd9)
1c005b68:	57fd73ff 	bl	-656(0xffffd70) # 1c0058d8 <OLED_WR_Byte>
1c005b6c:	00150005 	move	$r5,$r0
1c005b70:	0283c404 	addi.w	$r4,$r0,241(0xf1)
1c005b74:	57fd67ff 	bl	-668(0xffffd64) # 1c0058d8 <OLED_WR_Byte>
1c005b78:	00150005 	move	$r5,$r0
1c005b7c:	02836804 	addi.w	$r4,$r0,218(0xda)
1c005b80:	57fd5bff 	bl	-680(0xffffd58) # 1c0058d8 <OLED_WR_Byte>
1c005b84:	00150005 	move	$r5,$r0
1c005b88:	02804804 	addi.w	$r4,$r0,18(0x12)
1c005b8c:	57fd4fff 	bl	-692(0xffffd4c) # 1c0058d8 <OLED_WR_Byte>
1c005b90:	00150005 	move	$r5,$r0
1c005b94:	02836c04 	addi.w	$r4,$r0,219(0xdb)
1c005b98:	57fd43ff 	bl	-704(0xffffd40) # 1c0058d8 <OLED_WR_Byte>
1c005b9c:	00150005 	move	$r5,$r0
1c005ba0:	02810004 	addi.w	$r4,$r0,64(0x40)
1c005ba4:	57fd37ff 	bl	-716(0xffffd34) # 1c0058d8 <OLED_WR_Byte>
1c005ba8:	00150005 	move	$r5,$r0
1c005bac:	02808004 	addi.w	$r4,$r0,32(0x20)
1c005bb0:	57fd2bff 	bl	-728(0xffffd28) # 1c0058d8 <OLED_WR_Byte>
1c005bb4:	00150005 	move	$r5,$r0
1c005bb8:	02800804 	addi.w	$r4,$r0,2(0x2)
1c005bbc:	57fd1fff 	bl	-740(0xffffd1c) # 1c0058d8 <OLED_WR_Byte>
1c005bc0:	00150005 	move	$r5,$r0
1c005bc4:	02823404 	addi.w	$r4,$r0,141(0x8d)
1c005bc8:	57fd13ff 	bl	-752(0xffffd10) # 1c0058d8 <OLED_WR_Byte>
1c005bcc:	00150005 	move	$r5,$r0
1c005bd0:	02805004 	addi.w	$r4,$r0,20(0x14)
1c005bd4:	57fd07ff 	bl	-764(0xffffd04) # 1c0058d8 <OLED_WR_Byte>
1c005bd8:	00150005 	move	$r5,$r0
1c005bdc:	02829004 	addi.w	$r4,$r0,164(0xa4)
1c005be0:	57fcfbff 	bl	-776(0xffffcf8) # 1c0058d8 <OLED_WR_Byte>
1c005be4:	00150005 	move	$r5,$r0
1c005be8:	02829804 	addi.w	$r4,$r0,166(0xa6)
1c005bec:	57fcefff 	bl	-788(0xffffcec) # 1c0058d8 <OLED_WR_Byte>
1c005bf0:	00150005 	move	$r5,$r0
1c005bf4:	0282bc04 	addi.w	$r4,$r0,175(0xaf)
1c005bf8:	57fce3ff 	bl	-800(0xffffce0) # 1c0058d8 <OLED_WR_Byte>
1c005bfc:	00150005 	move	$r5,$r0
1c005c00:	0282bc04 	addi.w	$r4,$r0,175(0xaf)
1c005c04:	57fcd7ff 	bl	-812(0xffffcd4) # 1c0058d8 <OLED_WR_Byte>
1c005c08:	57fdc7ff 	bl	-572(0xffffdc4) # 1c0059cc <OLED_Clear>
1c005c0c:	00150005 	move	$r5,$r0
1c005c10:	00150004 	move	$r4,$r0
1c005c14:	57fd33ff 	bl	-720(0xffffd30) # 1c005944 <OLED_Set_Pos>
1c005c18:	03400000 	andi	$r0,$r0,0x0
1c005c1c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005c20:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005c24:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005c28:	4c000020 	jirl	$r0,$r1,0

1c005c2c <OLED_ShowChar>:
OLED_ShowChar():
1c005c2c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c005c30:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c005c34:	2980a076 	st.w	$r22,$r3,40(0x28)
1c005c38:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c005c3c:	0015008c 	move	$r12,$r4
1c005c40:	001500af 	move	$r15,$r5
1c005c44:	001500ce 	move	$r14,$r6
1c005c48:	001500ed 	move	$r13,$r7
1c005c4c:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c005c50:	001501ec 	move	$r12,$r15
1c005c54:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c005c58:	001501cc 	move	$r12,$r14
1c005c5c:	293f6ecc 	st.b	$r12,$r22,-37(0xfdb)
1c005c60:	001501ac 	move	$r12,$r13
1c005c64:	293f6acc 	st.b	$r12,$r22,-38(0xfda)
1c005c68:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005c6c:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005c70:	2a3f6acd 	ld.bu	$r13,$r22,-38(0xfda)
1c005c74:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c005c78:	58000dac 	beq	$r13,$r12,12(0xc) # 1c005c84 <OLED_ShowChar+0x58>
1c005c7c:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c005c80:	293f6acc 	st.b	$r12,$r22,-38(0xfda)
1c005c84:	2a3f6ecc 	ld.bu	$r12,$r22,-37(0xfdb)
1c005c88:	02bf818c 	addi.w	$r12,$r12,-32(0xfe0)
1c005c8c:	293f6ecc 	st.b	$r12,$r22,-37(0xfdb)
1c005c90:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005c94:	50009800 	b	152(0x98) # 1c005d2c <OLED_ShowChar+0x100>
1c005c98:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c005c9c:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c005ca0:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c005ca4:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c005ca8:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005cac:	001031ac 	add.w	$r12,$r13,$r12
1c005cb0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005cb4:	00150185 	move	$r5,$r12
1c005cb8:	001501c4 	move	$r4,$r14
1c005cbc:	57fc8bff 	bl	-888(0xffffc88) # 1c005944 <OLED_Set_Pos>
1c005cc0:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005cc4:	50004800 	b	72(0x48) # 1c005d0c <OLED_ShowChar+0xe0>
1c005cc8:	2a3f6ecd 	ld.bu	$r13,$r22,-37(0xfdb)
1c005ccc:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005cd0:	00408d8e 	slli.w	$r14,$r12,0x3
1c005cd4:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005cd8:	001031cc 	add.w	$r12,$r14,$r12
1c005cdc:	1c00004e 	pcaddu12i	$r14,2(0x2)
1c005ce0:	029211ce 	addi.w	$r14,$r14,1156(0x484)
1c005ce4:	004091ad 	slli.w	$r13,$r13,0x4
1c005ce8:	001035cd 	add.w	$r13,$r14,$r13
1c005cec:	001031ac 	add.w	$r12,$r13,$r12
1c005cf0:	2a00018c 	ld.bu	$r12,$r12,0
1c005cf4:	02810005 	addi.w	$r5,$r0,64(0x40)
1c005cf8:	00150184 	move	$r4,$r12
1c005cfc:	57fbdfff 	bl	-1060(0xffffbdc) # 1c0058d8 <OLED_WR_Byte>
1c005d00:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005d04:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005d08:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c005d0c:	2a3f6acc 	ld.bu	$r12,$r22,-38(0xfda)
1c005d10:	0044858c 	srli.w	$r12,$r12,0x1
1c005d14:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005d18:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c005d1c:	6bffadac 	bltu	$r13,$r12,-84(0x3ffac) # 1c005cc8 <OLED_ShowChar+0x9c>
1c005d20:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005d24:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005d28:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005d2c:	2a3f6acc 	ld.bu	$r12,$r22,-38(0xfda)
1c005d30:	00448d8c 	srli.w	$r12,$r12,0x3
1c005d34:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005d38:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005d3c:	6bff5dac 	bltu	$r13,$r12,-164(0x3ff5c) # 1c005c98 <OLED_ShowChar+0x6c>
1c005d40:	03400000 	andi	$r0,$r0,0x0
1c005d44:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c005d48:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c005d4c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c005d50:	4c000020 	jirl	$r0,$r1,0

1c005d54 <OLED_ShowInt32Num>:
OLED_ShowInt32Num():
1c005d54:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c005d58:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c005d5c:	2980e076 	st.w	$r22,$r3,56(0x38)
1c005d60:	02810076 	addi.w	$r22,$r3,64(0x40)
1c005d64:	0015008c 	move	$r12,$r4
1c005d68:	001500af 	move	$r15,$r5
1c005d6c:	29bf22c6 	st.w	$r6,$r22,-56(0xfc8)
1c005d70:	001500ee 	move	$r14,$r7
1c005d74:	0015010d 	move	$r13,$r8
1c005d78:	297f3acc 	st.h	$r12,$r22,-50(0xfce)
1c005d7c:	001501ec 	move	$r12,$r15
1c005d80:	297f32cc 	st.h	$r12,$r22,-52(0xfcc)
1c005d84:	001501cc 	move	$r12,$r14
1c005d88:	293f1ecc 	st.b	$r12,$r22,-57(0xfc7)
1c005d8c:	001501ac 	move	$r12,$r13
1c005d90:	293f1acc 	st.b	$r12,$r22,-58(0xfc6)
1c005d94:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c005d98:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c005d9c:	29bf62c0 	st.w	$r0,$r22,-40(0xfd8)
1c005da0:	29bf72c0 	st.w	$r0,$r22,-36(0xfdc)
1c005da4:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c005da8:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005dac:	2a3f1ecd 	ld.bu	$r13,$r22,-57(0xfc7)
1c005db0:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c005db4:	6800bd8d 	bltu	$r12,$r13,188(0xbc) # 1c005e70 <OLED_ShowInt32Num+0x11c>
1c005db8:	2a3f1ecc 	ld.bu	$r12,$r22,-57(0xfc7)
1c005dbc:	02bf92cd 	addi.w	$r13,$r22,-28(0xfe4)
1c005dc0:	00150186 	move	$r6,$r12
1c005dc4:	1c000065 	pcaddu12i	$r5,3(0x3)
1c005dc8:	029990a5 	addi.w	$r5,$r5,1636(0x664)
1c005dcc:	001501a4 	move	$r4,$r13
1c005dd0:	57c757ff 	bl	-14508(0xfffc754) # 1c002524 <sprintf>
1c005dd4:	02bf92cd 	addi.w	$r13,$r22,-28(0xfe4)
1c005dd8:	02bf62cc 	addi.w	$r12,$r22,-40(0xfd8)
1c005ddc:	28bf22c6 	ld.w	$r6,$r22,-56(0xfc8)
1c005de0:	001501a5 	move	$r5,$r13
1c005de4:	00150184 	move	$r4,$r12
1c005de8:	57c73fff 	bl	-14532(0xfffc73c) # 1c002524 <sprintf>
1c005dec:	50006c00 	b	108(0x6c) # 1c005e58 <OLED_ShowInt32Num+0x104>
1c005df0:	2a3f1acc 	ld.bu	$r12,$r22,-58(0xfc6)
1c005df4:	0044858c 	srli.w	$r12,$r12,0x1
1c005df8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005dfc:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c005e00:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005e04:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c005e08:	001c31ac 	mul.w	$r12,$r13,$r12
1c005e0c:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c005e10:	2a7f3acc 	ld.hu	$r12,$r22,-50(0xfce)
1c005e14:	001031ac 	add.w	$r12,$r13,$r12
1c005e18:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c005e1c:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005e20:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c005e24:	001035cd 	add.w	$r13,$r14,$r13
1c005e28:	283fa1ad 	ld.b	$r13,$r13,-24(0xfe8)
1c005e2c:	006781ae 	bstrpick.w	$r14,$r13,0x7,0x0
1c005e30:	2a3f1acf 	ld.bu	$r15,$r22,-58(0xfc6)
1c005e34:	2a7f32cd 	ld.hu	$r13,$r22,-52(0xfcc)
1c005e38:	001501e7 	move	$r7,$r15
1c005e3c:	001501c6 	move	$r6,$r14
1c005e40:	001501a5 	move	$r5,$r13
1c005e44:	00150184 	move	$r4,$r12
1c005e48:	57fde7ff 	bl	-540(0xffffde4) # 1c005c2c <OLED_ShowChar>
1c005e4c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005e50:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005e54:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005e58:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005e5c:	02bf62cd 	addi.w	$r13,$r22,-40(0xfd8)
1c005e60:	001031ac 	add.w	$r12,$r13,$r12
1c005e64:	2800018c 	ld.b	$r12,$r12,0
1c005e68:	47ff899f 	bnez	$r12,-120(0x7fff88) # 1c005df0 <OLED_ShowInt32Num+0x9c>
1c005e6c:	50000800 	b	8(0x8) # 1c005e74 <OLED_ShowInt32Num+0x120>
1c005e70:	03400000 	andi	$r0,$r0,0x0
1c005e74:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c005e78:	2880e076 	ld.w	$r22,$r3,56(0x38)
1c005e7c:	02810063 	addi.w	$r3,$r3,64(0x40)
1c005e80:	4c000020 	jirl	$r0,$r1,0

1c005e84 <OLED_DrawFont16>:
OLED_DrawFont16():
1c005e84:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c005e88:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c005e8c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c005e90:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c005e94:	0015008c 	move	$r12,$r4
1c005e98:	001500ad 	move	$r13,$r5
1c005e9c:	29bf62c6 	st.w	$r6,$r22,-40(0xfd8)
1c005ea0:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c005ea4:	001501ac 	move	$r12,$r13
1c005ea8:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c005eac:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005eb0:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005eb4:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c005eb8:	297faac0 	st.h	$r0,$r22,-22(0xfea)
1c005ebc:	02804c0c 	addi.w	$r12,$r0,19(0x13)
1c005ec0:	297faacc 	st.h	$r12,$r22,-22(0xfea)
1c005ec4:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c005ec8:	50013800 	b	312(0x138) # 1c006000 <OLED_DrawFont16+0x17c>
1c005ecc:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c005ed0:	1c00006d 	pcaddu12i	$r13,3(0x3)
1c005ed4:	02a201ad 	addi.w	$r13,$r13,-1920(0x880)
1c005ed8:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005edc:	001c31cc 	mul.w	$r12,$r14,$r12
1c005ee0:	001031ac 	add.w	$r12,$r13,$r12
1c005ee4:	2a00018d 	ld.bu	$r13,$r12,0
1c005ee8:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005eec:	2a00018c 	ld.bu	$r12,$r12,0
1c005ef0:	5c0105ac 	bne	$r13,$r12,260(0x104) # 1c005ff4 <OLED_DrawFont16+0x170>
1c005ef4:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c005ef8:	1c00006d 	pcaddu12i	$r13,3(0x3)
1c005efc:	02a161ad 	addi.w	$r13,$r13,-1960(0x858)
1c005f00:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005f04:	001c31cc 	mul.w	$r12,$r14,$r12
1c005f08:	001031ac 	add.w	$r12,$r13,$r12
1c005f0c:	2a00058d 	ld.bu	$r13,$r12,1(0x1)
1c005f10:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005f14:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005f18:	2a00018c 	ld.bu	$r12,$r12,0
1c005f1c:	5c00d9ac 	bne	$r13,$r12,216(0xd8) # 1c005ff4 <OLED_DrawFont16+0x170>
1c005f20:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c005f24:	1c00006d 	pcaddu12i	$r13,3(0x3)
1c005f28:	02a0b1ad 	addi.w	$r13,$r13,-2004(0x82c)
1c005f2c:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005f30:	001c31cc 	mul.w	$r12,$r14,$r12
1c005f34:	001031ac 	add.w	$r12,$r13,$r12
1c005f38:	2a00098d 	ld.bu	$r13,$r12,2(0x2)
1c005f3c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005f40:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c005f44:	2a00018c 	ld.bu	$r12,$r12,0
1c005f48:	5c00adac 	bne	$r13,$r12,172(0xac) # 1c005ff4 <OLED_DrawFont16+0x170>
1c005f4c:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005f50:	50009400 	b	148(0x94) # 1c005fe4 <OLED_DrawFont16+0x160>
1c005f54:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c005f58:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c005f5c:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c005f60:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c005f64:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005f68:	001031ac 	add.w	$r12,$r13,$r12
1c005f6c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005f70:	00150185 	move	$r5,$r12
1c005f74:	001501c4 	move	$r4,$r14
1c005f78:	57f9cfff 	bl	-1588(0xffff9cc) # 1c005944 <OLED_Set_Pos>
1c005f7c:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005f80:	50004c00 	b	76(0x4c) # 1c005fcc <OLED_DrawFont16+0x148>
1c005f84:	2a7fb2cf 	ld.hu	$r15,$r22,-20(0xfec)
1c005f88:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005f8c:	0040918d 	slli.w	$r13,$r12,0x4
1c005f90:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005f94:	001031ad 	add.w	$r13,$r13,$r12
1c005f98:	1c00004e 	pcaddu12i	$r14,2(0x2)
1c005f9c:	029ee1ce 	addi.w	$r14,$r14,1976(0x7b8)
1c005fa0:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005fa4:	001c31ec 	mul.w	$r12,$r15,$r12
1c005fa8:	001031cc 	add.w	$r12,$r14,$r12
1c005fac:	0010358c 	add.w	$r12,$r12,$r13
1c005fb0:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c005fb4:	02810005 	addi.w	$r5,$r0,64(0x40)
1c005fb8:	00150184 	move	$r4,$r12
1c005fbc:	57f91fff 	bl	-1764(0xffff91c) # 1c0058d8 <OLED_WR_Byte>
1c005fc0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005fc4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005fc8:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005fcc:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005fd0:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c005fd4:	6fffb18d 	bgeu	$r12,$r13,-80(0x3ffb0) # 1c005f84 <OLED_DrawFont16+0x100>
1c005fd8:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005fdc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005fe0:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c005fe4:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c005fe8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005fec:	6fff698d 	bgeu	$r12,$r13,-152(0x3ff68) # 1c005f54 <OLED_DrawFont16+0xd0>
1c005ff0:	50001c00 	b	28(0x1c) # 1c00600c <OLED_DrawFont16+0x188>
1c005ff4:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c005ff8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005ffc:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c006000:	2a7fb2cd 	ld.hu	$r13,$r22,-20(0xfec)
1c006004:	2a7faacc 	ld.hu	$r12,$r22,-22(0xfea)
1c006008:	6bfec5ac 	bltu	$r13,$r12,-316(0x3fec4) # 1c005ecc <OLED_DrawFont16+0x48>
1c00600c:	03400000 	andi	$r0,$r0,0x0
1c006010:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c006014:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c006018:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00601c:	4c000020 	jirl	$r0,$r1,0

1c006020 <OLED_DrawFont32>:
OLED_DrawFont32():
1c006020:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c006024:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c006028:	2980a076 	st.w	$r22,$r3,40(0x28)
1c00602c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c006030:	0015008c 	move	$r12,$r4
1c006034:	001500ad 	move	$r13,$r5
1c006038:	29bf62c6 	st.w	$r6,$r22,-40(0xfd8)
1c00603c:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c006040:	001501ac 	move	$r12,$r13
1c006044:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c006048:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c00604c:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c006050:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c006054:	297faac0 	st.h	$r0,$r22,-22(0xfea)
1c006058:	0280500c 	addi.w	$r12,$r0,20(0x14)
1c00605c:	297faacc 	st.h	$r12,$r22,-22(0xfea)
1c006060:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c006064:	50014400 	b	324(0x144) # 1c0061a8 <OLED_DrawFont32+0x188>
1c006068:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c00606c:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c006070:	029b91ad 	addi.w	$r13,$r13,1764(0x6e4)
1c006074:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c006078:	001c31cc 	mul.w	$r12,$r14,$r12
1c00607c:	001031ac 	add.w	$r12,$r13,$r12
1c006080:	2a00018c 	ld.bu	$r12,$r12,0
1c006084:	0015018d 	move	$r13,$r12
1c006088:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00608c:	2800018c 	ld.b	$r12,$r12,0
1c006090:	5c010dac 	bne	$r13,$r12,268(0x10c) # 1c00619c <OLED_DrawFont32+0x17c>
1c006094:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c006098:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c00609c:	029ae1ad 	addi.w	$r13,$r13,1720(0x6b8)
1c0060a0:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c0060a4:	001c31cc 	mul.w	$r12,$r14,$r12
1c0060a8:	001031ac 	add.w	$r12,$r13,$r12
1c0060ac:	2a00058c 	ld.bu	$r12,$r12,1(0x1)
1c0060b0:	0015018d 	move	$r13,$r12
1c0060b4:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0060b8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0060bc:	2800018c 	ld.b	$r12,$r12,0
1c0060c0:	5c00ddac 	bne	$r13,$r12,220(0xdc) # 1c00619c <OLED_DrawFont32+0x17c>
1c0060c4:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c0060c8:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c0060cc:	029a21ad 	addi.w	$r13,$r13,1672(0x688)
1c0060d0:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c0060d4:	001c31cc 	mul.w	$r12,$r14,$r12
1c0060d8:	001031ac 	add.w	$r12,$r13,$r12
1c0060dc:	2a00098c 	ld.bu	$r12,$r12,2(0x2)
1c0060e0:	0015018d 	move	$r13,$r12
1c0060e4:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0060e8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0060ec:	2800018c 	ld.b	$r12,$r12,0
1c0060f0:	5c00adac 	bne	$r13,$r12,172(0xac) # 1c00619c <OLED_DrawFont32+0x17c>
1c0060f4:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c0060f8:	50009400 	b	148(0x94) # 1c00618c <OLED_DrawFont32+0x16c>
1c0060fc:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c006100:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c006104:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c006108:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c00610c:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c006110:	001031ac 	add.w	$r12,$r13,$r12
1c006114:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006118:	00150185 	move	$r5,$r12
1c00611c:	001501c4 	move	$r4,$r14
1c006120:	57f827ff 	bl	-2012(0xffff824) # 1c005944 <OLED_Set_Pos>
1c006124:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c006128:	50004c00 	b	76(0x4c) # 1c006174 <OLED_DrawFont32+0x154>
1c00612c:	2a7fb2cf 	ld.hu	$r15,$r22,-20(0xfec)
1c006130:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c006134:	0040958d 	slli.w	$r13,$r12,0x5
1c006138:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00613c:	001031ad 	add.w	$r13,$r13,$r12
1c006140:	1c00006e 	pcaddu12i	$r14,3(0x3)
1c006144:	02a2b1ce 	addi.w	$r14,$r14,-1876(0x8ac)
1c006148:	02820c0c 	addi.w	$r12,$r0,131(0x83)
1c00614c:	001c31ec 	mul.w	$r12,$r15,$r12
1c006150:	001031cc 	add.w	$r12,$r14,$r12
1c006154:	0010358c 	add.w	$r12,$r12,$r13
1c006158:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c00615c:	02810005 	addi.w	$r5,$r0,64(0x40)
1c006160:	00150184 	move	$r4,$r12
1c006164:	57f777ff 	bl	-2188(0xffff774) # 1c0058d8 <OLED_WR_Byte>
1c006168:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00616c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006170:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c006174:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c006178:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c00617c:	6fffb18d 	bgeu	$r12,$r13,-80(0x3ffb0) # 1c00612c <OLED_DrawFont32+0x10c>
1c006180:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c006184:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006188:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c00618c:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c006190:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c006194:	6fff698d 	bgeu	$r12,$r13,-152(0x3ff68) # 1c0060fc <OLED_DrawFont32+0xdc>
1c006198:	50001c00 	b	28(0x1c) # 1c0061b4 <OLED_DrawFont32+0x194>
1c00619c:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c0061a0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0061a4:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c0061a8:	2a7fb2cd 	ld.hu	$r13,$r22,-20(0xfec)
1c0061ac:	2a7faacc 	ld.hu	$r12,$r22,-22(0xfea)
1c0061b0:	6bfeb9ac 	bltu	$r13,$r12,-328(0x3feb8) # 1c006068 <OLED_DrawFont32+0x48>
1c0061b4:	03400000 	andi	$r0,$r0,0x0
1c0061b8:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0061bc:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0061c0:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0061c4:	4c000020 	jirl	$r0,$r1,0

1c0061c8 <OLED_Show_Str>:
OLED_Show_Str():
1c0061c8:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0061cc:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0061d0:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0061d4:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0061d8:	0015008c 	move	$r12,$r4
1c0061dc:	001500ae 	move	$r14,$r5
1c0061e0:	29bf62c6 	st.w	$r6,$r22,-40(0xfd8)
1c0061e4:	001500ed 	move	$r13,$r7
1c0061e8:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c0061ec:	001501cc 	move	$r12,$r14
1c0061f0:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c0061f4:	001501ac 	move	$r12,$r13
1c0061f8:	293f5ecc 	st.b	$r12,$r22,-41(0xfd7)
1c0061fc:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c006200:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c006204:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c006208:	2a3f5ecd 	ld.bu	$r13,$r22,-41(0xfd7)
1c00620c:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c006210:	580209ac 	beq	$r13,$r12,520(0x208) # 1c006418 <OLED_Show_Str+0x250>
1c006214:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c006218:	293f5ecc 	st.b	$r12,$r22,-41(0xfd7)
1c00621c:	5001fc00 	b	508(0x1fc) # 1c006418 <OLED_Show_Str+0x250>
1c006220:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c006224:	44012580 	bnez	$r12,292(0x124) # 1c006348 <OLED_Show_Str+0x180>
1c006228:	2a7f7acd 	ld.hu	$r13,$r22,-34(0xfde)
1c00622c:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006230:	0044858c 	srli.w	$r12,$r12,0x1
1c006234:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006238:	0015018e 	move	$r14,$r12
1c00623c:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c006240:	0011398c 	sub.w	$r12,$r12,$r14
1c006244:	64002d8d 	bge	$r12,$r13,44(0x2c) # 1c006270 <OLED_Show_Str+0xa8>
1c006248:	297f7ac0 	st.h	$r0,$r22,-34(0xfde)
1c00624c:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006250:	00448d8c 	srli.w	$r12,$r12,0x3
1c006254:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006258:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c00625c:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c006260:	001031ac 	add.w	$r12,$r13,$r12
1c006264:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c006268:	03401d8c 	andi	$r12,$r12,0x7
1c00626c:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c006270:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c006274:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006278:	00448d8c 	srli.w	$r12,$r12,0x3
1c00627c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006280:	0015018e 	move	$r14,$r12
1c006284:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c006288:	0011398c 	sub.w	$r12,$r12,$r14
1c00628c:	6400098d 	bge	$r12,$r13,8(0x8) # 1c006294 <OLED_Show_Str+0xcc>
1c006290:	297f72c0 	st.h	$r0,$r22,-36(0xfdc)
1c006294:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c006298:	2800018c 	ld.b	$r12,$r12,0
1c00629c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0062a0:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c0062a4:	6c00118d 	bgeu	$r12,$r13,16(0x10) # 1c0062b4 <OLED_Show_Str+0xec>
1c0062a8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0062ac:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0062b0:	50016800 	b	360(0x168) # 1c006418 <OLED_Show_Str+0x250>
1c0062b4:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0062b8:	2800018d 	ld.b	$r13,$r12,0
1c0062bc:	0280340c 	addi.w	$r12,$r0,13(0xd)
1c0062c0:	5c0031ac 	bne	$r13,$r12,48(0x30) # 1c0062f0 <OLED_Show_Str+0x128>
1c0062c4:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c0062c8:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c0062cc:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c0062d0:	001031ac 	add.w	$r12,$r13,$r12
1c0062d4:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c0062d8:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c0062dc:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c0062e0:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0062e4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0062e8:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c0062ec:	50004c00 	b	76(0x4c) # 1c006338 <OLED_Show_Str+0x170>
1c0062f0:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0062f4:	2800018c 	ld.b	$r12,$r12,0
1c0062f8:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c0062fc:	2a3f5ecf 	ld.bu	$r15,$r22,-41(0xfd7)
1c006300:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c006304:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c006308:	001501e7 	move	$r7,$r15
1c00630c:	001501c6 	move	$r6,$r14
1c006310:	001501a5 	move	$r5,$r13
1c006314:	00150184 	move	$r4,$r12
1c006318:	57f917ff 	bl	-1772(0xffff914) # 1c005c2c <OLED_ShowChar>
1c00631c:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006320:	0044858c 	srli.w	$r12,$r12,0x1
1c006324:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006328:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c00632c:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c006330:	001031ac 	add.w	$r12,$r13,$r12
1c006334:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c006338:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00633c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006340:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c006344:	5000d400 	b	212(0xd4) # 1c006418 <OLED_Show_Str+0x250>
1c006348:	2a7f7acd 	ld.hu	$r13,$r22,-34(0xfde)
1c00634c:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006350:	0282000e 	addi.w	$r14,$r0,128(0x80)
1c006354:	001131cc 	sub.w	$r12,$r14,$r12
1c006358:	64002d8d 	bge	$r12,$r13,44(0x2c) # 1c006384 <OLED_Show_Str+0x1bc>
1c00635c:	297f7ac0 	st.h	$r0,$r22,-34(0xfde)
1c006360:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006364:	00448d8c 	srli.w	$r12,$r12,0x3
1c006368:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00636c:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c006370:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c006374:	001031ac 	add.w	$r12,$r13,$r12
1c006378:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c00637c:	03401d8c 	andi	$r12,$r12,0x7
1c006380:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c006384:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c006388:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c00638c:	00448d8c 	srli.w	$r12,$r12,0x3
1c006390:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006394:	0015018e 	move	$r14,$r12
1c006398:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c00639c:	0011398c 	sub.w	$r12,$r12,$r14
1c0063a0:	6400098d 	bge	$r12,$r13,8(0x8) # 1c0063a8 <OLED_Show_Str+0x1e0>
1c0063a4:	297f72c0 	st.h	$r0,$r22,-36(0xfdc)
1c0063a8:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0063ac:	2a3f5ecd 	ld.bu	$r13,$r22,-41(0xfd7)
1c0063b0:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c0063b4:	5c0021ac 	bne	$r13,$r12,32(0x20) # 1c0063d4 <OLED_Show_Str+0x20c>
1c0063b8:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c0063bc:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c0063c0:	28bf62c6 	ld.w	$r6,$r22,-40(0xfd8)
1c0063c4:	001501a5 	move	$r5,$r13
1c0063c8:	00150184 	move	$r4,$r12
1c0063cc:	57fc57ff 	bl	-940(0xffffc54) # 1c006020 <OLED_DrawFont32>
1c0063d0:	50002800 	b	40(0x28) # 1c0063f8 <OLED_Show_Str+0x230>
1c0063d4:	2a3f5ecd 	ld.bu	$r13,$r22,-41(0xfd7)
1c0063d8:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c0063dc:	5c001dac 	bne	$r13,$r12,28(0x1c) # 1c0063f8 <OLED_Show_Str+0x230>
1c0063e0:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c0063e4:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c0063e8:	28bf62c6 	ld.w	$r6,$r22,-40(0xfd8)
1c0063ec:	001501a5 	move	$r5,$r13
1c0063f0:	00150184 	move	$r4,$r12
1c0063f4:	57fa93ff 	bl	-1392(0xffffa90) # 1c005e84 <OLED_DrawFont16>
1c0063f8:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0063fc:	02800d8c 	addi.w	$r12,$r12,3(0x3)
1c006400:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c006404:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006408:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c00640c:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c006410:	001031ac 	add.w	$r12,$r13,$r12
1c006414:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c006418:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00641c:	2800018c 	ld.b	$r12,$r12,0
1c006420:	47fe019f 	bnez	$r12,-512(0x7ffe00) # 1c006220 <OLED_Show_Str+0x58>
1c006424:	03400000 	andi	$r0,$r0,0x0
1c006428:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c00642c:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c006430:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c006434:	4c000020 	jirl	$r0,$r1,0

1c006438 <infrared>:
infrared():
1c006438:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00643c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c006440:	29806076 	st.w	$r22,$r3,24(0x18)
1c006444:	02808076 	addi.w	$r22,$r3,32(0x20)
1c006448:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00644c:	02809404 	addi.w	$r4,$r0,37(0x25)
1c006450:	57b13fff 	bl	-20164(0xfffb13c) # 1c00158c <gpio_get_pin>
1c006454:	0015008c 	move	$r12,$r4
1c006458:	40002580 	beqz	$r12,36(0x24) # 1c00647c <infrared+0x44>
1c00645c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c006460:	0280580c 	addi.w	$r12,$r0,22(0x16)
1c006464:	6000118d 	blt	$r12,$r13,16(0x10) # 1c006474 <infrared+0x3c>
1c006468:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c00646c:	0280180c 	addi.w	$r12,$r0,6(0x6)
1c006470:	6000218d 	blt	$r12,$r13,32(0x20) # 1c006490 <infrared+0x58>
1c006474:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006478:	50001800 	b	24(0x18) # 1c006490 <infrared+0x58>
1c00647c:	00150005 	move	$r5,$r0
1c006480:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c006484:	57b15bff 	bl	-20136(0xfffb158) # 1c0015dc <gpio_write_pin>
1c006488:	0015000c 	move	$r12,$r0
1c00648c:	50000400 	b	4(0x4) # 1c006490 <infrared+0x58>
1c006490:	00150184 	move	$r4,$r12
1c006494:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c006498:	28806076 	ld.w	$r22,$r3,24(0x18)
1c00649c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0064a0:	4c000020 	jirl	$r0,$r1,0

1c0064a4 <adc_config>:
adc_config():
1c0064a4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0064a8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0064ac:	29802076 	st.w	$r22,$r3,8(0x8)
1c0064b0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0064b4:	00150006 	move	$r6,$r0
1c0064b8:	02804405 	addi.w	$r5,$r0,17(0x11)
1c0064bc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0064c0:	03806184 	ori	$r4,$r12,0x18
1c0064c4:	57afffff 	bl	-20484(0xfffaffc) # 1c0014c0 <AFIO_RemapConfig>
1c0064c8:	57d44bff 	bl	-11192(0xfffd448) # 1c003910 <Adc_powerOn>
1c0064cc:	03400000 	andi	$r0,$r0,0x0
1c0064d0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0064d4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0064d8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0064dc:	4c000020 	jirl	$r0,$r1,0

1c0064e0 <Sunshine_Init>:
Sunshine_Init():
1c0064e0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0064e4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0064e8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0064ec:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0064f0:	57ffb7ff 	bl	-76(0xfffffb4) # 1c0064a4 <adc_config>
1c0064f4:	03400000 	andi	$r0,$r0,0x0
1c0064f8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0064fc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c006500:	02804063 	addi.w	$r3,$r3,16(0x10)
1c006504:	4c000020 	jirl	$r0,$r1,0

1c006508 <Sunshine_Test>:
Sunshine_Test():
1c006508:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00650c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c006510:	29806076 	st.w	$r22,$r3,24(0x18)
1c006514:	02808076 	addi.w	$r22,$r3,32(0x20)
1c006518:	02801c04 	addi.w	$r4,$r0,7(0x7)
1c00651c:	57d44bff 	bl	-11192(0xfffd448) # 1c003964 <Adc_open>
1c006520:	02801804 	addi.w	$r4,$r0,6(0x6)
1c006524:	57d4f3ff 	bl	-11024(0xfffd4f0) # 1c003a14 <Adc_close>
1c006528:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00652c:	02801c04 	addi.w	$r4,$r0,7(0x7)
1c006530:	57d5cbff 	bl	-10808(0xfffd5c8) # 1c003af8 <Adc_Measure>
1c006534:	0015008c 	move	$r12,$r4
1c006538:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00653c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006540:	02804008 	addi.w	$r8,$r0,16(0x10)
1c006544:	02801007 	addi.w	$r7,$r0,4(0x4)
1c006548:	00150186 	move	$r6,$r12
1c00654c:	02800805 	addi.w	$r5,$r0,2(0x2)
1c006550:	02814004 	addi.w	$r4,$r0,80(0x50)
1c006554:	57f803ff 	bl	-2048(0xffff800) # 1c005d54 <OLED_ShowInt32Num>
1c006558:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00655c:	00150184 	move	$r4,$r12
1c006560:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c006564:	28806076 	ld.w	$r22,$r3,24(0x18)
1c006568:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00656c:	4c000020 	jirl	$r0,$r1,0

1c006570 <FLAME_Init>:
FLAME_Init():
1c006570:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c006574:	29803061 	st.w	$r1,$r3,12(0xc)
1c006578:	29802076 	st.w	$r22,$r3,8(0x8)
1c00657c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c006580:	00150005 	move	$r5,$r0
1c006584:	0280a004 	addi.w	$r4,$r0,40(0x28)
1c006588:	57b2dbff 	bl	-19752(0xfffb2d8) # 1c001860 <gpio_set_direction>
1c00658c:	03400000 	andi	$r0,$r0,0x0
1c006590:	28803061 	ld.w	$r1,$r3,12(0xc)
1c006594:	28802076 	ld.w	$r22,$r3,8(0x8)
1c006598:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00659c:	4c000020 	jirl	$r0,$r1,0

1c0065a0 <FLAME_Test>:
FLAME_Test():
1c0065a0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0065a4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0065a8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0065ac:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0065b0:	0280a004 	addi.w	$r4,$r0,40(0x28)
1c0065b4:	57afdbff 	bl	-20520(0xfffafd8) # 1c00158c <gpio_get_pin>
1c0065b8:	0015008c 	move	$r12,$r4
1c0065bc:	40000d80 	beqz	$r12,12(0xc) # 1c0065c8 <FLAME_Test+0x28>
1c0065c0:	0015000c 	move	$r12,$r0
1c0065c4:	50000800 	b	8(0x8) # 1c0065cc <FLAME_Test+0x2c>
1c0065c8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0065cc:	00150184 	move	$r4,$r12
1c0065d0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0065d4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0065d8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0065dc:	4c000020 	jirl	$r0,$r1,0

1c0065e0 <HONG_Init>:
HONG_Init():
1c0065e0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0065e4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0065e8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0065ec:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0065f0:	00150005 	move	$r5,$r0
1c0065f4:	02809404 	addi.w	$r4,$r0,37(0x25)
1c0065f8:	57b26bff 	bl	-19864(0xfffb268) # 1c001860 <gpio_set_direction>
1c0065fc:	03400000 	andi	$r0,$r0,0x0
1c006600:	28803061 	ld.w	$r1,$r3,12(0xc)
1c006604:	28802076 	ld.w	$r22,$r3,8(0x8)
1c006608:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00660c:	4c000020 	jirl	$r0,$r1,0

1c006610 <Serial_Pow>:
Serial_Pow():
1c006610:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c006614:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c006618:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00661c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c006620:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c006624:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006628:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00662c:	50001400 	b	20(0x14) # 1c006640 <Serial_Pow+0x30>
1c006630:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c006634:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c006638:	001c31ac 	mul.w	$r12,$r13,$r12
1c00663c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c006640:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c006644:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c006648:	29bf62cd 	st.w	$r13,$r22,-40(0xfd8)
1c00664c:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c006630 <Serial_Pow+0x20>
1c006650:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006654:	00150184 	move	$r4,$r12
1c006658:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c00665c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c006660:	4c000020 	jirl	$r0,$r1,0

1c006664 <ftrans>:
ftrans():
1c006664:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c006668:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c00666c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c006670:	29809077 	st.w	$r23,$r3,36(0x24)
1c006674:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c006678:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00667c:	1400038c 	lu12i.w	$r12,28(0x1c)
1c006680:	03880184 	ori	$r4,$r12,0x200
1c006684:	57c3bbff 	bl	-15432(0xfffc3b8) # 1c002a3c <Uart0_init>
1c006688:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00668c:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c006690:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c006694:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c006698:	50002800 	b	40(0x28) # 1c0066c0 <ftrans+0x5c>
1c00669c:	28bfb2ce 	ld.w	$r14,$r22,-20(0xfec)
1c0066a0:	0280280d 	addi.w	$r13,$r0,10(0xa)
1c0066a4:	002035cc 	div.w	$r12,$r14,$r13
1c0066a8:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c0066b0 <ftrans+0x4c>
1c0066ac:	002a0007 	break	0x7
1c0066b0:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0066b4:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0066b8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0066bc:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0066c0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0066c4:	63ffd80c 	blt	$r0,$r12,-40(0x3ffd8) # 1c00669c <ftrans+0x38>
1c0066c8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0066cc:	50006800 	b	104(0x68) # 1c006734 <ftrans+0xd0>
1c0066d0:	28bf72d7 	ld.w	$r23,$r22,-36(0xfdc)
1c0066d4:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c0066d8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0066dc:	001131ac 	sub.w	$r12,$r13,$r12
1c0066e0:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c0066e4:	00150185 	move	$r5,$r12
1c0066e8:	02802804 	addi.w	$r4,$r0,10(0xa)
1c0066ec:	57ff27ff 	bl	-220(0xfffff24) # 1c006610 <Serial_Pow>
1c0066f0:	0015008c 	move	$r12,$r4
1c0066f4:	002132ed 	div.wu	$r13,$r23,$r12
1c0066f8:	5c000980 	bne	$r12,$r0,8(0x8) # 1c006700 <ftrans+0x9c>
1c0066fc:	002a0007 	break	0x7
1c006700:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c006704:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c006708:	5c000980 	bne	$r12,$r0,8(0x8) # 1c006710 <ftrans+0xac>
1c00670c:	002a0007 	break	0x7
1c006710:	006781cc 	bstrpick.w	$r12,$r14,0x7,0x0
1c006714:	0280c18c 	addi.w	$r12,$r12,48(0x30)
1c006718:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00671c:	00150185 	move	$r5,$r12
1c006720:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c006724:	57c26fff 	bl	-15764(0xfffc26c) # 1c002990 <UART_SendData>
1c006728:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00672c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006730:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c006734:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c006738:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c00673c:	63ff95ac 	blt	$r13,$r12,-108(0x3ff94) # 1c0066d0 <ftrans+0x6c>
1c006740:	03400000 	andi	$r0,$r0,0x0
1c006744:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c006748:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c00674c:	28809077 	ld.w	$r23,$r3,36(0x24)
1c006750:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c006754:	4c000020 	jirl	$r0,$r1,0

1c006758 <send>:
send():
1c006758:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00675c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c006760:	29806076 	st.w	$r22,$r3,24(0x18)
1c006764:	02808076 	addi.w	$r22,$r3,32(0x20)
1c006768:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00676c:	28bfb2c4 	ld.w	$r4,$r22,-20(0xfec)
1c006770:	57fef7ff 	bl	-268(0xffffef4) # 1c006664 <ftrans>
1c006774:	02808005 	addi.w	$r5,$r0,32(0x20)
1c006778:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c00677c:	57c217ff 	bl	-15852(0xfffc214) # 1c002990 <UART_SendData>
1c006780:	03400000 	andi	$r0,$r0,0x0
1c006784:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c006788:	28806076 	ld.w	$r22,$r3,24(0x18)
1c00678c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c006790:	4c000020 	jirl	$r0,$r1,0

1c006794 <Smoke_Init>:
Smoke_Init():
1c006794:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c006798:	29807061 	st.w	$r1,$r3,28(0x1c)
1c00679c:	29806076 	st.w	$r22,$r3,24(0x18)
1c0067a0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0067a4:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c0067a8:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c0067ac:	297fa2c0 	st.h	$r0,$r22,-24(0xfe8)
1c0067b0:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c0067b4:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0067b8:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c0067bc:	02801804 	addi.w	$r4,$r0,6(0x6)
1c0067c0:	57d1a7ff 	bl	-11868(0xfffd1a4) # 1c003964 <Adc_open>
1c0067c4:	02801c04 	addi.w	$r4,$r0,7(0x7)
1c0067c8:	57d24fff 	bl	-11700(0xfffd24c) # 1c003a14 <Adc_close>
1c0067cc:	02801804 	addi.w	$r4,$r0,6(0x6)
1c0067d0:	57d407ff 	bl	-11260(0xfffd404) # 1c003bd4 <Adc_getVoltage>
1c0067d4:	0015008c 	move	$r12,$r4
1c0067d8:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c0067dc:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c0067e0:	50008800 	b	136(0x88) # 1c006868 <Smoke_Init+0xd4>
1c0067e4:	2a7fb2cd 	ld.hu	$r13,$r22,-20(0xfec)
1c0067e8:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0067ec:	0040858c 	slli.w	$r12,$r12,0x1
1c0067f0:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c0067f4:	001031cc 	add.w	$r12,$r14,$r12
1c0067f8:	2a7fc18c 	ld.hu	$r12,$r12,-16(0xff0)
1c0067fc:	001131ad 	sub.w	$r13,$r13,$r12
1c006800:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c006804:	28a0e18c 	ld.w	$r12,$r12,-1992(0x838)
1c006808:	2980018d 	st.w	$r13,$r12,0
1c00680c:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c006810:	02a1018c 	addi.w	$r12,$r12,-1984(0x840)
1c006814:	2880018c 	ld.w	$r12,$r12,0
1c006818:	0011300d 	sub.w	$r13,$r0,$r12
1c00681c:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c006820:	28a0718c 	ld.w	$r12,$r12,-2020(0x81c)
1c006824:	2880018c 	ld.w	$r12,$r12,0
1c006828:	6000358d 	blt	$r12,$r13,52(0x34) # 1c00685c <Smoke_Init+0xc8>
1c00682c:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c006830:	28a0318c 	ld.w	$r12,$r12,-2036(0x80c)
1c006834:	2880018d 	ld.w	$r13,$r12,0
1c006838:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c00683c:	02a0518c 	addi.w	$r12,$r12,-2028(0x814)
1c006840:	2880018c 	ld.w	$r12,$r12,0
1c006844:	6000198d 	blt	$r12,$r13,24(0x18) # 1c00685c <Smoke_Init+0xc8>
1c006848:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c00684c:	029f218c 	addi.w	$r12,$r12,1992(0x7c8)
1c006850:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c006854:	2980018d 	st.w	$r13,$r12,0
1c006858:	50001c00 	b	28(0x1c) # 1c006874 <Smoke_Init+0xe0>
1c00685c:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c006860:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006864:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c006868:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c00686c:	0280100c 	addi.w	$r12,$r0,4(0x4)
1c006870:	6fff758d 	bgeu	$r12,$r13,-140(0x3ff74) # 1c0067e4 <Smoke_Init+0x50>
1c006874:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006878:	029e718c 	addi.w	$r12,$r12,1948(0x79c)
1c00687c:	2880018c 	ld.w	$r12,$r12,0
1c006880:	44004d80 	bnez	$r12,76(0x4c) # 1c0068cc <Smoke_Init+0x138>
1c006884:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c006888:	0040858c 	slli.w	$r12,$r12,0x1
1c00688c:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c006890:	001031ac 	add.w	$r12,$r13,$r12
1c006894:	2a7fb2cd 	ld.hu	$r13,$r22,-20(0xfec)
1c006898:	297fc18d 	st.h	$r13,$r12,-16(0xff0)
1c00689c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0068a0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0068a4:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0068a8:	2a3fbece 	ld.bu	$r14,$r22,-17(0xfef)
1c0068ac:	0280140d 	addi.w	$r13,$r0,5(0x5)
1c0068b0:	0021b5cc 	mod.wu	$r12,$r14,$r13
1c0068b4:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c0068bc <Smoke_Init+0x128>
1c0068b8:	002a0007 	break	0x7
1c0068bc:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0068c0:	0287d004 	addi.w	$r4,$r0,500(0x1f4)
1c0068c4:	57cd5bff 	bl	-12968(0xfffcd58) # 1c00361c <delay_ms>
1c0068c8:	53ff07ff 	b	-252(0xfffff04) # 1c0067cc <Smoke_Init+0x38>
1c0068cc:	03400000 	andi	$r0,$r0,0x0
1c0068d0:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c0068d4:	0287f80d 	addi.w	$r13,$r0,510(0x1fe)
1c0068d8:	001131ad 	sub.w	$r13,$r13,$r12
1c0068dc:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c0068e0:	029cc18c 	addi.w	$r12,$r12,1840(0x730)
1c0068e4:	2980018d 	st.w	$r13,$r12,0
1c0068e8:	03400000 	andi	$r0,$r0,0x0
1c0068ec:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0068f0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0068f4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0068f8:	4c000020 	jirl	$r0,$r1,0

1c0068fc <Median_Read_Data>:
Median_Read_Data():
1c0068fc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c006900:	29807076 	st.w	$r22,$r3,28(0x1c)
1c006904:	02808076 	addi.w	$r22,$r3,32(0x20)
1c006908:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00690c:	29bfa2c5 	st.w	$r5,$r22,-24(0xfe8)
1c006910:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c006914:	0340058c 	andi	$r12,$r12,0x1
1c006918:	44006980 	bnez	$r12,104(0x68) # 1c006980 <Median_Read_Data+0x84>
1c00691c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c006920:	0044fd8d 	srli.w	$r13,$r12,0x1f
1c006924:	001031ac 	add.w	$r12,$r13,$r12
1c006928:	0048858c 	srai.w	$r12,$r12,0x1
1c00692c:	0015018d 	move	$r13,$r12
1c006930:	147fffec 	lu12i.w	$r12,262143(0x3ffff)
1c006934:	03bffd8c 	ori	$r12,$r12,0xfff
1c006938:	001031ac 	add.w	$r12,$r13,$r12
1c00693c:	0040898c 	slli.w	$r12,$r12,0x2
1c006940:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c006944:	001031ac 	add.w	$r12,$r13,$r12
1c006948:	2880018d 	ld.w	$r13,$r12,0
1c00694c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c006950:	0044fd8e 	srli.w	$r14,$r12,0x1f
1c006954:	001031cc 	add.w	$r12,$r14,$r12
1c006958:	0048858c 	srai.w	$r12,$r12,0x1
1c00695c:	0040898c 	slli.w	$r12,$r12,0x2
1c006960:	28bfb2ce 	ld.w	$r14,$r22,-20(0xfec)
1c006964:	001031cc 	add.w	$r12,$r14,$r12
1c006968:	2880018c 	ld.w	$r12,$r12,0
1c00696c:	001031ac 	add.w	$r12,$r13,$r12
1c006970:	0044fd8d 	srli.w	$r13,$r12,0x1f
1c006974:	001031ac 	add.w	$r12,$r13,$r12
1c006978:	0048858c 	srai.w	$r12,$r12,0x1
1c00697c:	50002400 	b	36(0x24) # 1c0069a0 <Median_Read_Data+0xa4>
1c006980:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c006984:	0044fd8d 	srli.w	$r13,$r12,0x1f
1c006988:	001031ac 	add.w	$r12,$r13,$r12
1c00698c:	0048858c 	srai.w	$r12,$r12,0x1
1c006990:	0040898c 	slli.w	$r12,$r12,0x2
1c006994:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c006998:	001031ac 	add.w	$r12,$r13,$r12
1c00699c:	2880018c 	ld.w	$r12,$r12,0
1c0069a0:	00150184 	move	$r4,$r12
1c0069a4:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0069a8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0069ac:	4c000020 	jirl	$r0,$r1,0

1c0069b0 <Smoke_Read_Data>:
Smoke_Read_Data():
1c0069b0:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c0069b4:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c0069b8:	2980e076 	st.w	$r22,$r3,56(0x38)
1c0069bc:	02810076 	addi.w	$r22,$r3,64(0x40)
1c0069c0:	29bf32c4 	st.w	$r4,$r22,-52(0xfcc)
1c0069c4:	02801804 	addi.w	$r4,$r0,6(0x6)
1c0069c8:	57cf9fff 	bl	-12388(0xfffcf9c) # 1c003964 <Adc_open>
1c0069cc:	02801c04 	addi.w	$r4,$r0,7(0x7)
1c0069d0:	57d047ff 	bl	-12220(0xfffd044) # 1c003a14 <Adc_close>
1c0069d4:	29bf62c0 	st.w	$r0,$r22,-40(0xfd8)
1c0069d8:	29bf72c0 	st.w	$r0,$r22,-36(0xfdc)
1c0069dc:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c0069e0:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c0069e4:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c0069e8:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0069ec:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0069f0:	50004000 	b	64(0x40) # 1c006a30 <Smoke_Read_Data+0x80>
1c0069f4:	02801804 	addi.w	$r4,$r0,6(0x6)
1c0069f8:	57d1dfff 	bl	-11812(0xfffd1dc) # 1c003bd4 <Adc_getVoltage>
1c0069fc:	0015008c 	move	$r12,$r4
1c006a00:	0015018d 	move	$r13,$r12
1c006a04:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c006a08:	004085ad 	slli.w	$r13,$r13,0x1
1c006a0c:	0040898c 	slli.w	$r12,$r12,0x2
1c006a10:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c006a14:	001031cc 	add.w	$r12,$r14,$r12
1c006a18:	29bfa18d 	st.w	$r13,$r12,-24(0xfe8)
1c006a1c:	02819004 	addi.w	$r4,$r0,100(0x64)
1c006a20:	57cbffff 	bl	-13316(0xfffcbfc) # 1c00361c <delay_ms>
1c006a24:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c006a28:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006a2c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c006a30:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c006a34:	0280100c 	addi.w	$r12,$r0,4(0x4)
1c006a38:	6fffbd8d 	bgeu	$r12,$r13,-68(0x3ffbc) # 1c0069f4 <Smoke_Read_Data+0x44>
1c006a3c:	02bf62cc 	addi.w	$r12,$r22,-40(0xfd8)
1c006a40:	02801405 	addi.w	$r5,$r0,5(0x5)
1c006a44:	00150184 	move	$r4,$r12
1c006a48:	57feb7ff 	bl	-332(0xffffeb4) # 1c0068fc <Median_Read_Data>
1c006a4c:	0015008d 	move	$r13,$r4
1c006a50:	28bf32cc 	ld.w	$r12,$r22,-52(0xfcc)
1c006a54:	2980018d 	st.w	$r13,$r12,0
1c006a58:	28bf32cc 	ld.w	$r12,$r22,-52(0xfcc)
1c006a5c:	2880018e 	ld.w	$r14,$r12,0
1c006a60:	0280640c 	addi.w	$r12,$r0,25(0x19)
1c006a64:	002031cd 	div.w	$r13,$r14,$r12
1c006a68:	5c000980 	bne	$r12,$r0,8(0x8) # 1c006a70 <Smoke_Read_Data+0xc0>
1c006a6c:	002a0007 	break	0x7
1c006a70:	28bf32cc 	ld.w	$r12,$r22,-52(0xfcc)
1c006a74:	2980018d 	st.w	$r13,$r12,0
1c006a78:	03400000 	andi	$r0,$r0,0x0
1c006a7c:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c006a80:	2880e076 	ld.w	$r22,$r3,56(0x38)
1c006a84:	02810063 	addi.w	$r3,$r3,64(0x40)
1c006a88:	4c000020 	jirl	$r0,$r1,0

1c006a8c <VL53L0X_WriteByte>:
VL53L0X_WriteByte():
1c006a8c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c006a90:	29807061 	st.w	$r1,$r3,28(0x1c)
1c006a94:	29806076 	st.w	$r22,$r3,24(0x18)
1c006a98:	02808076 	addi.w	$r22,$r3,32(0x20)
1c006a9c:	0015008c 	move	$r12,$r4
1c006aa0:	001500ad 	move	$r13,$r5
1c006aa4:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c006aa8:	001501ac 	move	$r12,$r13
1c006aac:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c006ab0:	57eb0fff 	bl	-5364(0xfffeb0c) # 1c0055bc <Sensor_IIC_Start>
1c006ab4:	02814804 	addi.w	$r4,$r0,82(0x52)
1c006ab8:	57ec63ff 	bl	-5024(0xfffec60) # 1c005718 <Sensor_IIC_Send_Byte>
1c006abc:	57ebd3ff 	bl	-5168(0xfffebd0) # 1c00568c <Sensor_IIC_Wait_Ack>
1c006ac0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c006ac4:	00150184 	move	$r4,$r12
1c006ac8:	57ec53ff 	bl	-5040(0xfffec50) # 1c005718 <Sensor_IIC_Send_Byte>
1c006acc:	57ebc3ff 	bl	-5184(0xfffebc0) # 1c00568c <Sensor_IIC_Wait_Ack>
1c006ad0:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c006ad4:	00150184 	move	$r4,$r12
1c006ad8:	57ec43ff 	bl	-5056(0xfffec40) # 1c005718 <Sensor_IIC_Send_Byte>
1c006adc:	57ebb3ff 	bl	-5200(0xfffebb0) # 1c00568c <Sensor_IIC_Wait_Ack>
1c006ae0:	57eb47ff 	bl	-5308(0xfffeb44) # 1c005624 <Sensor_IIC_Stop>
1c006ae4:	03400000 	andi	$r0,$r0,0x0
1c006ae8:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c006aec:	28806076 	ld.w	$r22,$r3,24(0x18)
1c006af0:	02808063 	addi.w	$r3,$r3,32(0x20)
1c006af4:	4c000020 	jirl	$r0,$r1,0

1c006af8 <VL53L0X_GetDistance>:
VL53L0X_GetDistance():
1c006af8:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c006afc:	29807061 	st.w	$r1,$r3,28(0x1c)
1c006b00:	29806076 	st.w	$r22,$r3,24(0x18)
1c006b04:	02808076 	addi.w	$r22,$r3,32(0x20)
1c006b08:	02800405 	addi.w	$r5,$r0,1(0x1)
1c006b0c:	00150004 	move	$r4,$r0
1c006b10:	57ff7fff 	bl	-132(0xfffff7c) # 1c006a8c <VL53L0X_WriteByte>
1c006b14:	0280c804 	addi.w	$r4,$r0,50(0x32)
1c006b18:	57cb07ff 	bl	-13564(0xfffcb04) # 1c00361c <delay_ms>
1c006b1c:	57eaa3ff 	bl	-5472(0xfffeaa0) # 1c0055bc <Sensor_IIC_Start>
1c006b20:	02814804 	addi.w	$r4,$r0,82(0x52)
1c006b24:	57ebf7ff 	bl	-5132(0xfffebf4) # 1c005718 <Sensor_IIC_Send_Byte>
1c006b28:	57eb67ff 	bl	-5276(0xfffeb64) # 1c00568c <Sensor_IIC_Wait_Ack>
1c006b2c:	02805004 	addi.w	$r4,$r0,20(0x14)
1c006b30:	57ebebff 	bl	-5144(0xfffebe8) # 1c005718 <Sensor_IIC_Send_Byte>
1c006b34:	57eb5bff 	bl	-5288(0xfffeb58) # 1c00568c <Sensor_IIC_Wait_Ack>
1c006b38:	57ea87ff 	bl	-5500(0xfffea84) # 1c0055bc <Sensor_IIC_Start>
1c006b3c:	02814c04 	addi.w	$r4,$r0,83(0x53)
1c006b40:	57ebdbff 	bl	-5160(0xfffebd8) # 1c005718 <Sensor_IIC_Send_Byte>
1c006b44:	57eb4bff 	bl	-5304(0xfffeb48) # 1c00568c <Sensor_IIC_Wait_Ack>
1c006b48:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c006b4c:	50002c00 	b	44(0x2c) # 1c006b78 <VL53L0X_GetDistance+0x80>
1c006b50:	02800404 	addi.w	$r4,$r0,1(0x1)
1c006b54:	57ec67ff 	bl	-5020(0xfffec64) # 1c0057b8 <Sensor_IIC_Read_Byte>
1c006b58:	0015008c 	move	$r12,$r4
1c006b5c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c006b60:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c006b64:	001035cd 	add.w	$r13,$r14,$r13
1c006b68:	293fc1ac 	st.b	$r12,$r13,-16(0xff0)
1c006b6c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006b70:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006b74:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c006b78:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c006b7c:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c006b80:	67ffd18d 	bge	$r12,$r13,-48(0x3ffd0) # 1c006b50 <VL53L0X_GetDistance+0x58>
1c006b84:	00150004 	move	$r4,$r0
1c006b88:	57ec33ff 	bl	-5072(0xfffec30) # 1c0057b8 <Sensor_IIC_Read_Byte>
1c006b8c:	0015008c 	move	$r12,$r4
1c006b90:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c006b94:	57ea93ff 	bl	-5488(0xfffea90) # 1c005624 <Sensor_IIC_Stop>
1c006b98:	2a3faacc 	ld.bu	$r12,$r22,-22(0xfea)
1c006b9c:	0040a18c 	slli.w	$r12,$r12,0x8
1c006ba0:	0000598d 	ext.w.h	$r13,$r12
1c006ba4:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c006ba8:	0000598c 	ext.w.h	$r12,$r12
1c006bac:	001531ac 	or	$r12,$r13,$r12
1c006bb0:	0000598c 	ext.w.h	$r12,$r12
1c006bb4:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c006bb8:	00150184 	move	$r4,$r12
1c006bbc:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c006bc0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c006bc4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c006bc8:	4c000020 	jirl	$r0,$r1,0

1c006bcc <main>:
main():
1c006bcc:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c006bd0:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c006bd4:	2980e076 	st.w	$r22,$r3,56(0x38)
1c006bd8:	02810076 	addi.w	$r22,$r3,64(0x40)
1c006bdc:	29bf32c4 	st.w	$r4,$r22,-52(0xfcc)
1c006be0:	29bf22c5 	st.w	$r5,$r22,-56(0xfc8)
1c006be4:	57c51fff 	bl	-15076(0xfffc51c) # 1c003100 <SystemClockInit>
1c006be8:	57a747ff 	bl	-22716(0xfffa744) # 1c00132c <GPIOInit>
1c006bec:	57e6ffff 	bl	-6404(0xfffe6fc) # 1c0052e8 <IIC_Init>
1c006bf0:	57e963ff 	bl	-5792(0xfffe960) # 1c005550 <Sensor_IIC_Init>
1c006bf4:	57ee77ff 	bl	-4492(0xfffee74) # 1c005a68 <OLED_Init>
1c006bf8:	57edd7ff 	bl	-4652(0xfffedd4) # 1c0059cc <OLED_Clear>
1c006bfc:	57c5ffff 	bl	-14852(0xfffc5fc) # 1c0031f8 <EnableInt>
1c006c00:	00150005 	move	$r5,$r0
1c006c04:	02805804 	addi.w	$r4,$r0,22(0x16)
1c006c08:	57ac5bff 	bl	-21416(0xfffac58) # 1c001860 <gpio_set_direction>
1c006c0c:	1400004c 	lu12i.w	$r12,2(0x2)
1c006c10:	03960184 	ori	$r4,$r12,0x580
1c006c14:	57beefff 	bl	-16660(0xfffbeec) # 1c002b00 <Uart1_init>
1c006c18:	1400038c 	lu12i.w	$r12,28(0x1c)
1c006c1c:	03880184 	ori	$r4,$r12,0x200
1c006c20:	57be1fff 	bl	-16868(0xfffbe1c) # 1c002a3c <Uart0_init>
1c006c24:	54098800 	bl	2440(0x988) # 1c0075ac <BEEP_Init>
1c006c28:	54080800 	bl	2056(0x808) # 1c007430 <LED_Init>
1c006c2c:	54085800 	bl	2136(0x858) # 1c007484 <KEY_Init>
1c006c30:	57f9b3ff 	bl	-1616(0xffff9b0) # 1c0065e0 <HONG_Init>
1c006c34:	57fb63ff 	bl	-1184(0xffffb60) # 1c006794 <Smoke_Init>
1c006c38:	57c5c3ff 	bl	-14912(0xfffc5c0) # 1c0031f8 <EnableInt>
1c006c3c:	57f937ff 	bl	-1740(0xffff934) # 1c006570 <FLAME_Init>
1c006c40:	1cc7ff44 	pcaddu12i	$r4,409594(0x63ffa)
1c006c44:	288fc084 	ld.w	$r4,$r4,1008(0x3f0)
1c006c48:	54091800 	bl	2328(0x918) # 1c007560 <Queue_Init>
1c006c4c:	02801804 	addi.w	$r4,$r0,6(0x6)
1c006c50:	57d537ff 	bl	-10956(0xfffd534) # 1c004184 <timer_init>
1c006c54:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006c58:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006c5c:	029f60c6 	addi.w	$r6,$r6,2008(0x7d8)
1c006c60:	02801805 	addi.w	$r5,$r0,6(0x6)
1c006c64:	00150004 	move	$r4,$r0
1c006c68:	57f563ff 	bl	-2720(0xffff560) # 1c0061c8 <OLED_Show_Str>
1c006c6c:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006c70:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006c74:	029f20c6 	addi.w	$r6,$r6,1992(0x7c8)
1c006c78:	02801805 	addi.w	$r5,$r0,6(0x6)
1c006c7c:	02810004 	addi.w	$r4,$r0,64(0x40)
1c006c80:	57f54bff 	bl	-2744(0xffff548) # 1c0061c8 <OLED_Show_Str>
1c006c84:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006c88:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006c8c:	029ec0c6 	addi.w	$r6,$r6,1968(0x7b0)
1c006c90:	02801805 	addi.w	$r5,$r0,6(0x6)
1c006c94:	02816404 	addi.w	$r4,$r0,89(0x59)
1c006c98:	57f533ff 	bl	-2768(0xffff530) # 1c0061c8 <OLED_Show_Str>
1c006c9c:	57f847ff 	bl	-1980(0xffff844) # 1c0064e0 <Sunshine_Init>
1c006ca0:	00150005 	move	$r5,$r0
1c006ca4:	02804804 	addi.w	$r4,$r0,18(0x12)
1c006ca8:	57a937ff 	bl	-22220(0xfffa934) # 1c0015dc <gpio_write_pin>
1c006cac:	00150005 	move	$r5,$r0
1c006cb0:	02804804 	addi.w	$r4,$r0,18(0x12)
1c006cb4:	57abafff 	bl	-21588(0xfffabac) # 1c001860 <gpio_set_direction>
1c006cb8:	1c000045 	pcaddu12i	$r5,2(0x2)
1c006cbc:	029e10a5 	addi.w	$r5,$r5,1924(0x784)
1c006cc0:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c006cc4:	57bd1bff 	bl	-17128(0xfffbd18) # 1c0029dc <UART_SendString>
1c006cc8:	028fa004 	addi.w	$r4,$r0,1000(0x3e8)
1c006ccc:	57c953ff 	bl	-14000(0xfffc950) # 1c00361c <delay_ms>
1c006cd0:	1c000045 	pcaddu12i	$r5,2(0x2)
1c006cd4:	029dd0a5 	addi.w	$r5,$r5,1908(0x774)
1c006cd8:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c006cdc:	57bd03ff 	bl	-17152(0xfffbd00) # 1c0029dc <UART_SendString>
1c006ce0:	028fa004 	addi.w	$r4,$r0,1000(0x3e8)
1c006ce4:	57c93bff 	bl	-14024(0xfffc938) # 1c00361c <delay_ms>
1c006ce8:	02804804 	addi.w	$r4,$r0,18(0x12)
1c006cec:	57a8a3ff 	bl	-22368(0xfffa8a0) # 1c00158c <gpio_get_pin>
1c006cf0:	0015008c 	move	$r12,$r4
1c006cf4:	0015018d 	move	$r13,$r12
1c006cf8:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006cfc:	028ca18c 	addi.w	$r12,$r12,808(0x328)
1c006d00:	2980018d 	st.w	$r13,$r12,0
1c006d04:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006d08:	028d318c 	addi.w	$r12,$r12,844(0x34c)
1c006d0c:	2880018c 	ld.w	$r12,$r12,0
1c006d10:	02804008 	addi.w	$r8,$r0,16(0x10)
1c006d14:	02800807 	addi.w	$r7,$r0,2(0x2)
1c006d18:	00150186 	move	$r6,$r12
1c006d1c:	02801805 	addi.w	$r5,$r0,6(0x6)
1c006d20:	0280c004 	addi.w	$r4,$r0,48(0x30)
1c006d24:	57f033ff 	bl	-4048(0xffff030) # 1c005d54 <OLED_ShowInt32Num>
1c006d28:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006d2c:	028cb18c 	addi.w	$r12,$r12,812(0x32c)
1c006d30:	2880018c 	ld.w	$r12,$r12,0
1c006d34:	02804008 	addi.w	$r8,$r0,16(0x10)
1c006d38:	02800807 	addi.w	$r7,$r0,2(0x2)
1c006d3c:	00150186 	move	$r6,$r12
1c006d40:	02801805 	addi.w	$r5,$r0,6(0x6)
1c006d44:	02812004 	addi.w	$r4,$r0,72(0x48)
1c006d48:	57f00fff 	bl	-4084(0xffff00c) # 1c005d54 <OLED_ShowInt32Num>
1c006d4c:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006d50:	028b218c 	addi.w	$r12,$r12,712(0x2c8)
1c006d54:	2880018c 	ld.w	$r12,$r12,0
1c006d58:	02804008 	addi.w	$r8,$r0,16(0x10)
1c006d5c:	02800807 	addi.w	$r7,$r0,2(0x2)
1c006d60:	00150186 	move	$r6,$r12
1c006d64:	02801805 	addi.w	$r5,$r0,6(0x6)
1c006d68:	02818004 	addi.w	$r4,$r0,96(0x60)
1c006d6c:	57efebff 	bl	-4120(0xfffefe8) # 1c005d54 <OLED_ShowInt32Num>
1c006d70:	54076800 	bl	1896(0x768) # 1c0074d8 <KEY_Check>
1c006d74:	0015008d 	move	$r13,$r4
1c006d78:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006d7c:	028ad18c 	addi.w	$r12,$r12,692(0x2b4)
1c006d80:	2980018d 	st.w	$r13,$r12,0
1c006d84:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006d88:	028aa18c 	addi.w	$r12,$r12,680(0x2a8)
1c006d8c:	2880018c 	ld.w	$r12,$r12,0
1c006d90:	00150184 	move	$r4,$r12
1c006d94:	57e413ff 	bl	-7152(0xfffe410) # 1c0051a4 <tiaojie>
1c006d98:	5405c800 	bl	1480(0x5c8) # 1c007360 <DHT11_Test>
1c006d9c:	57f76fff 	bl	-2196(0xffff76c) # 1c006508 <Sunshine_Test>
1c006da0:	0015008d 	move	$r13,$r4
1c006da4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006da8:	0289d18c 	addi.w	$r12,$r12,628(0x274)
1c006dac:	2980018d 	st.w	$r13,$r12,0
1c006db0:	1cc7ff44 	pcaddu12i	$r4,409594(0x63ffa)
1c006db4:	28897084 	ld.w	$r4,$r4,604(0x25c)
1c006db8:	57fbfbff 	bl	-1032(0xffffbf8) # 1c0069b0 <Smoke_Read_Data>
1c006dbc:	57f7e7ff 	bl	-2076(0xffff7e4) # 1c0065a0 <FLAME_Test>
1c006dc0:	0015008d 	move	$r13,$r4
1c006dc4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006dc8:	0289818c 	addi.w	$r12,$r12,608(0x260)
1c006dcc:	2980018d 	st.w	$r13,$r12,0
1c006dd0:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006dd4:	028a018c 	addi.w	$r12,$r12,640(0x280)
1c006dd8:	2880018c 	ld.w	$r12,$r12,0
1c006ddc:	00150184 	move	$r4,$r12
1c006de0:	57f65bff 	bl	-2472(0xffff658) # 1c006438 <infrared>
1c006de4:	0015008d 	move	$r13,$r4
1c006de8:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006dec:	0289018c 	addi.w	$r12,$r12,576(0x240)
1c006df0:	2980018d 	st.w	$r13,$r12,0
1c006df4:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006df8:	2889318c 	ld.w	$r12,$r12,588(0x24c)
1c006dfc:	2a40018d 	ld.hu	$r13,$r12,0
1c006e00:	02804c0c 	addi.w	$r12,$r0,19(0x13)
1c006e04:	6c005d8d 	bgeu	$r12,$r13,92(0x5c) # 1c006e60 <main+0x294>
1c006e08:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006e0c:	2888e18c 	ld.w	$r12,$r12,568(0x238)
1c006e10:	2a40018d 	ld.hu	$r13,$r12,0
1c006e14:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c006e18:	6800498d 	bltu	$r12,$r13,72(0x48) # 1c006e60 <main+0x294>
1c006e1c:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006e20:	2887b18c 	ld.w	$r12,$r12,492(0x1ec)
1c006e24:	2a40018d 	ld.hu	$r13,$r12,0
1c006e28:	02809c0c 	addi.w	$r12,$r0,39(0x27)
1c006e2c:	6c00358d 	bgeu	$r12,$r13,52(0x34) # 1c006e60 <main+0x294>
1c006e30:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006e34:	2887618c 	ld.w	$r12,$r12,472(0x1d8)
1c006e38:	2a40018d 	ld.hu	$r13,$r12,0
1c006e3c:	0281400c 	addi.w	$r12,$r0,80(0x50)
1c006e40:	6800218d 	bltu	$r12,$r13,32(0x20) # 1c006e60 <main+0x294>
1c006e44:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006e48:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006e4c:	029820c6 	addi.w	$r6,$r6,1544(0x608)
1c006e50:	02801005 	addi.w	$r5,$r0,4(0x4)
1c006e54:	02810004 	addi.w	$r4,$r0,64(0x40)
1c006e58:	57f373ff 	bl	-3216(0xffff370) # 1c0061c8 <OLED_Show_Str>
1c006e5c:	50004400 	b	68(0x44) # 1c006ea0 <main+0x2d4>
1c006e60:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006e64:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006e68:	0297d0c6 	addi.w	$r6,$r6,1524(0x5f4)
1c006e6c:	02801005 	addi.w	$r5,$r0,4(0x4)
1c006e70:	02810004 	addi.w	$r4,$r0,64(0x40)
1c006e74:	57f357ff 	bl	-3244(0xffff354) # 1c0061c8 <OLED_Show_Str>
1c006e78:	02800405 	addi.w	$r5,$r0,1(0x1)
1c006e7c:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c006e80:	57a75fff 	bl	-22692(0xfffa75c) # 1c0015dc <gpio_write_pin>
1c006e84:	0287d004 	addi.w	$r4,$r0,500(0x1f4)
1c006e88:	57c797ff 	bl	-14444(0xfffc794) # 1c00361c <delay_ms>
1c006e8c:	00150005 	move	$r5,$r0
1c006e90:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c006e94:	57a74bff 	bl	-22712(0xfffa748) # 1c0015dc <gpio_write_pin>
1c006e98:	0287d004 	addi.w	$r4,$r0,500(0x1f4)
1c006e9c:	57c783ff 	bl	-14464(0xfffc780) # 1c00361c <delay_ms>
1c006ea0:	57fc5bff 	bl	-936(0xffffc58) # 1c006af8 <VL53L0X_GetDistance>
1c006ea4:	0015008c 	move	$r12,$r4
1c006ea8:	297faacc 	st.h	$r12,$r22,-22(0xfea)
1c006eac:	2a7faacc 	ld.hu	$r12,$r22,-22(0xfea)
1c006eb0:	02bf52cd 	addi.w	$r13,$r22,-44(0xfd4)
1c006eb4:	00150186 	move	$r6,$r12
1c006eb8:	1c000045 	pcaddu12i	$r5,2(0x2)
1c006ebc:	0296a0a5 	addi.w	$r5,$r5,1448(0x5a8)
1c006ec0:	001501a4 	move	$r4,$r13
1c006ec4:	57b663ff 	bl	-18848(0xfffb660) # 1c002524 <sprintf>
1c006ec8:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c006ecc:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006ed0:	00150186 	move	$r6,$r12
1c006ed4:	00150005 	move	$r5,$r0
1c006ed8:	00150004 	move	$r4,$r0
1c006edc:	57f2efff 	bl	-3348(0xffff2ec) # 1c0061c8 <OLED_Show_Str>
1c006ee0:	2a7faacc 	ld.hu	$r12,$r22,-22(0xfea)
1c006ee4:	00150185 	move	$r5,$r12
1c006ee8:	1c000044 	pcaddu12i	$r4,2(0x2)
1c006eec:	02962084 	addi.w	$r4,$r4,1416(0x588)
1c006ef0:	57aca7ff 	bl	-21340(0xfffaca4) # 1c001b94 <myprintf>
1c006ef4:	54051400 	bl	1300(0x514) # 1c007408 <hum>
1c006ef8:	0015008c 	move	$r12,$r4
1c006efc:	0015018d 	move	$r13,$r12
1c006f00:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f04:	2884218c 	ld.w	$r12,$r12,264(0x108)
1c006f08:	2940018d 	st.h	$r13,$r12,0
1c006f0c:	5404d400 	bl	1236(0x4d4) # 1c0073e0 <tem>
1c006f10:	0015008c 	move	$r12,$r4
1c006f14:	0015018d 	move	$r13,$r12
1c006f18:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f1c:	2884a18c 	ld.w	$r12,$r12,296(0x128)
1c006f20:	2940018d 	st.h	$r13,$r12,0
1c006f24:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f28:	2884718c 	ld.w	$r12,$r12,284(0x11c)
1c006f2c:	2a40018c 	ld.hu	$r12,$r12,0
1c006f30:	0015018d 	move	$r13,$r12
1c006f34:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f38:	2883e18c 	ld.w	$r12,$r12,248(0xf8)
1c006f3c:	2980018d 	st.w	$r13,$r12,0
1c006f40:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f44:	2883218c 	ld.w	$r12,$r12,200(0xc8)
1c006f48:	2a40018c 	ld.hu	$r12,$r12,0
1c006f4c:	0015018d 	move	$r13,$r12
1c006f50:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f54:	2883718c 	ld.w	$r12,$r12,220(0xdc)
1c006f58:	2980118d 	st.w	$r13,$r12,4(0x4)
1c006f5c:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f60:	2882c18c 	ld.w	$r12,$r12,176(0xb0)
1c006f64:	2880018d 	ld.w	$r13,$r12,0
1c006f68:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f6c:	2883118c 	ld.w	$r12,$r12,196(0xc4)
1c006f70:	2980218d 	st.w	$r13,$r12,8(0x8)
1c006f74:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f78:	2882e18c 	ld.w	$r12,$r12,184(0xb8)
1c006f7c:	29803180 	st.w	$r0,$r12,12(0xc)
1c006f80:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f84:	2882b18c 	ld.w	$r12,$r12,172(0xac)
1c006f88:	2880218c 	ld.w	$r12,$r12,8(0x8)
1c006f8c:	02804008 	addi.w	$r8,$r0,16(0x10)
1c006f90:	02800c07 	addi.w	$r7,$r0,3(0x3)
1c006f94:	00150186 	move	$r6,$r12
1c006f98:	02801005 	addi.w	$r5,$r0,4(0x4)
1c006f9c:	00150004 	move	$r4,$r0
1c006fa0:	57edb7ff 	bl	-4684(0xfffedb4) # 1c005d54 <OLED_ShowInt32Num>
1c006fa4:	02808c05 	addi.w	$r5,$r0,35(0x23)
1c006fa8:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c006fac:	57b9e7ff 	bl	-17948(0xfffb9e4) # 1c002990 <UART_SendData>
1c006fb0:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c006fb4:	50003000 	b	48(0x30) # 1c006fe4 <main+0x418>
1c006fb8:	1cc7ff4d 	pcaddu12i	$r13,409594(0x63ffa)
1c006fbc:	2881d1ad 	ld.w	$r13,$r13,116(0x74)
1c006fc0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006fc4:	0040898c 	slli.w	$r12,$r12,0x2
1c006fc8:	001031ac 	add.w	$r12,$r13,$r12
1c006fcc:	2880018c 	ld.w	$r12,$r12,0
1c006fd0:	00150184 	move	$r4,$r12
1c006fd4:	57f787ff 	bl	-2172(0xffff784) # 1c006758 <send>
1c006fd8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006fdc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006fe0:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c006fe4:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c006fe8:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c006fec:	67ffcd8d 	bge	$r12,$r13,-52(0x3ffcc) # 1c006fb8 <main+0x3ec>
1c006ff0:	02809005 	addi.w	$r5,$r0,36(0x24)
1c006ff4:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c006ff8:	57b99bff 	bl	-18024(0xfffb998) # 1c002990 <UART_SendData>
1c006ffc:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c007000:	0280818c 	addi.w	$r12,$r12,32(0x20)
1c007004:	0280280d 	addi.w	$r13,$r0,10(0xa)
1c007008:	2980018d 	st.w	$r13,$r12,0
1c00700c:	53fcdfff 	b	-804(0xffffcdc) # 1c006ce8 <main+0x11c>

1c007010 <DHT11_Rst>:
DHT11_Rst():
1c007010:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c007014:	29803061 	st.w	$r1,$r3,12(0xc)
1c007018:	29802076 	st.w	$r22,$r3,8(0x8)
1c00701c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c007020:	5402e000 	bl	736(0x2e0) # 1c007300 <DQ_OUT>
1c007024:	00150005 	move	$r5,$r0
1c007028:	02809004 	addi.w	$r4,$r0,36(0x24)
1c00702c:	57a5b3ff 	bl	-23120(0xfffa5b0) # 1c0015dc <gpio_write_pin>
1c007030:	02805004 	addi.w	$r4,$r0,20(0x14)
1c007034:	57c5ebff 	bl	-14872(0xfffc5e8) # 1c00361c <delay_ms>
1c007038:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00703c:	02809004 	addi.w	$r4,$r0,36(0x24)
1c007040:	57a59fff 	bl	-23140(0xfffa59c) # 1c0015dc <gpio_write_pin>
1c007044:	02807804 	addi.w	$r4,$r0,30(0x1e)
1c007048:	57c59fff 	bl	-14948(0xfffc59c) # 1c0035e4 <delay_us>
1c00704c:	03400000 	andi	$r0,$r0,0x0
1c007050:	28803061 	ld.w	$r1,$r3,12(0xc)
1c007054:	28802076 	ld.w	$r22,$r3,8(0x8)
1c007058:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00705c:	4c000020 	jirl	$r0,$r1,0

1c007060 <DHT11_Check>:
DHT11_Check():
1c007060:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c007064:	29807061 	st.w	$r1,$r3,28(0x1c)
1c007068:	29806076 	st.w	$r22,$r3,24(0x18)
1c00706c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c007070:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c007074:	5402bc00 	bl	700(0x2bc) # 1c007330 <DQ_IN>
1c007078:	50001000 	b	16(0x10) # 1c007088 <DHT11_Check+0x28>
1c00707c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c007080:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c007084:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c007088:	02809004 	addi.w	$r4,$r0,36(0x24)
1c00708c:	57a503ff 	bl	-23296(0xfffa500) # 1c00158c <gpio_get_pin>
1c007090:	0015008c 	move	$r12,$r4
1c007094:	40001180 	beqz	$r12,16(0x10) # 1c0070a4 <DHT11_Check+0x44>
1c007098:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00709c:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c0070a0:	6fffdd8d 	bgeu	$r12,$r13,-36(0x3ffdc) # 1c00707c <DHT11_Check+0x1c>
1c0070a4:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0070a8:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c0070ac:	6c000d8d 	bgeu	$r12,$r13,12(0xc) # 1c0070b8 <DHT11_Check+0x58>
1c0070b0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0070b4:	50004c00 	b	76(0x4c) # 1c007100 <DHT11_Check+0xa0>
1c0070b8:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0070bc:	50001000 	b	16(0x10) # 1c0070cc <DHT11_Check+0x6c>
1c0070c0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0070c4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0070c8:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0070cc:	02809004 	addi.w	$r4,$r0,36(0x24)
1c0070d0:	57a4bfff 	bl	-23364(0xfffa4bc) # 1c00158c <gpio_get_pin>
1c0070d4:	0015008c 	move	$r12,$r4
1c0070d8:	44001180 	bnez	$r12,16(0x10) # 1c0070e8 <DHT11_Check+0x88>
1c0070dc:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0070e0:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c0070e4:	6fffdd8d 	bgeu	$r12,$r13,-36(0x3ffdc) # 1c0070c0 <DHT11_Check+0x60>
1c0070e8:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0070ec:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c0070f0:	6c000d8d 	bgeu	$r12,$r13,12(0xc) # 1c0070fc <DHT11_Check+0x9c>
1c0070f4:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0070f8:	50000800 	b	8(0x8) # 1c007100 <DHT11_Check+0xa0>
1c0070fc:	0015000c 	move	$r12,$r0
1c007100:	00150184 	move	$r4,$r12
1c007104:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c007108:	28806076 	ld.w	$r22,$r3,24(0x18)
1c00710c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c007110:	4c000020 	jirl	$r0,$r1,0

1c007114 <DHT11_Read_Bit>:
DHT11_Read_Bit():
1c007114:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c007118:	29807061 	st.w	$r1,$r3,28(0x1c)
1c00711c:	29806076 	st.w	$r22,$r3,24(0x18)
1c007120:	02808076 	addi.w	$r22,$r3,32(0x20)
1c007124:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c007128:	50001000 	b	16(0x10) # 1c007138 <DHT11_Read_Bit+0x24>
1c00712c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c007130:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c007134:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c007138:	02809004 	addi.w	$r4,$r0,36(0x24)
1c00713c:	57a453ff 	bl	-23472(0xfffa450) # 1c00158c <gpio_get_pin>
1c007140:	0015008c 	move	$r12,$r4
1c007144:	40001180 	beqz	$r12,16(0x10) # 1c007154 <DHT11_Read_Bit+0x40>
1c007148:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00714c:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c007150:	6fffdd8d 	bgeu	$r12,$r13,-36(0x3ffdc) # 1c00712c <DHT11_Read_Bit+0x18>
1c007154:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c007158:	50001000 	b	16(0x10) # 1c007168 <DHT11_Read_Bit+0x54>
1c00715c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c007160:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c007164:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c007168:	02809004 	addi.w	$r4,$r0,36(0x24)
1c00716c:	57a423ff 	bl	-23520(0xfffa420) # 1c00158c <gpio_get_pin>
1c007170:	0015008c 	move	$r12,$r4
1c007174:	44001180 	bnez	$r12,16(0x10) # 1c007184 <DHT11_Read_Bit+0x70>
1c007178:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00717c:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c007180:	6fffdd8d 	bgeu	$r12,$r13,-36(0x3ffdc) # 1c00715c <DHT11_Read_Bit+0x48>
1c007184:	0280a004 	addi.w	$r4,$r0,40(0x28)
1c007188:	57c45fff 	bl	-15268(0xfffc45c) # 1c0035e4 <delay_us>
1c00718c:	02809004 	addi.w	$r4,$r0,36(0x24)
1c007190:	57a3ffff 	bl	-23556(0xfffa3fc) # 1c00158c <gpio_get_pin>
1c007194:	0015008c 	move	$r12,$r4
1c007198:	40000d80 	beqz	$r12,12(0xc) # 1c0071a4 <DHT11_Read_Bit+0x90>
1c00719c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0071a0:	50000800 	b	8(0x8) # 1c0071a8 <DHT11_Read_Bit+0x94>
1c0071a4:	0015000c 	move	$r12,$r0
1c0071a8:	00150184 	move	$r4,$r12
1c0071ac:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0071b0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0071b4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0071b8:	4c000020 	jirl	$r0,$r1,0

1c0071bc <DHT11_Read_Byte>:
DHT11_Read_Byte():
1c0071bc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0071c0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0071c4:	29806076 	st.w	$r22,$r3,24(0x18)
1c0071c8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0071cc:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c0071d0:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0071d4:	50003400 	b	52(0x34) # 1c007208 <DHT11_Read_Byte+0x4c>
1c0071d8:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0071dc:	0040858c 	slli.w	$r12,$r12,0x1
1c0071e0:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c0071e4:	57ff33ff 	bl	-208(0xfffff30) # 1c007114 <DHT11_Read_Bit>
1c0071e8:	0015008c 	move	$r12,$r4
1c0071ec:	0015018d 	move	$r13,$r12
1c0071f0:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0071f4:	001531ac 	or	$r12,$r13,$r12
1c0071f8:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c0071fc:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c007200:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c007204:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c007208:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00720c:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c007210:	6fffc98d 	bgeu	$r12,$r13,-56(0x3ffc8) # 1c0071d8 <DHT11_Read_Byte+0x1c>
1c007214:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c007218:	00150184 	move	$r4,$r12
1c00721c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c007220:	28806076 	ld.w	$r22,$r3,24(0x18)
1c007224:	02808063 	addi.w	$r3,$r3,32(0x20)
1c007228:	4c000020 	jirl	$r0,$r1,0

1c00722c <DHT11_Read_Data>:
DHT11_Read_Data():
1c00722c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c007230:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c007234:	2980a076 	st.w	$r22,$r3,40(0x28)
1c007238:	29809077 	st.w	$r23,$r3,36(0x24)
1c00723c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c007240:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c007244:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c007248:	57fdcbff 	bl	-568(0xffffdc8) # 1c007010 <DHT11_Rst>
1c00724c:	57fe17ff 	bl	-492(0xffffe14) # 1c007060 <DHT11_Check>
1c007250:	0015008c 	move	$r12,$r4
1c007254:	44008980 	bnez	$r12,136(0x88) # 1c0072dc <DHT11_Read_Data+0xb0>
1c007258:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c00725c:	50002800 	b	40(0x28) # 1c007284 <DHT11_Read_Data+0x58>
1c007260:	2a3fbed7 	ld.bu	$r23,$r22,-17(0xfef)
1c007264:	57ff5bff 	bl	-168(0xfffff58) # 1c0071bc <DHT11_Read_Byte>
1c007268:	0015008c 	move	$r12,$r4
1c00726c:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c007270:	00105dad 	add.w	$r13,$r13,$r23
1c007274:	293fe1ac 	st.b	$r12,$r13,-8(0xff8)
1c007278:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00727c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c007280:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c007284:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c007288:	0280100c 	addi.w	$r12,$r0,4(0x4)
1c00728c:	6fffd58d 	bgeu	$r12,$r13,-44(0x3ffd4) # 1c007260 <DHT11_Read_Data+0x34>
1c007290:	2a3fa2cc 	ld.bu	$r12,$r22,-24(0xfe8)
1c007294:	0015018d 	move	$r13,$r12
1c007298:	2a3fa6cc 	ld.bu	$r12,$r22,-23(0xfe9)
1c00729c:	001031ac 	add.w	$r12,$r13,$r12
1c0072a0:	2a3faacd 	ld.bu	$r13,$r22,-22(0xfea)
1c0072a4:	0010358c 	add.w	$r12,$r12,$r13
1c0072a8:	2a3faecd 	ld.bu	$r13,$r22,-21(0xfeb)
1c0072ac:	0010358c 	add.w	$r12,$r12,$r13
1c0072b0:	2a3fb2cd 	ld.bu	$r13,$r22,-20(0xfec)
1c0072b4:	5c00318d 	bne	$r12,$r13,48(0x30) # 1c0072e4 <DHT11_Read_Data+0xb8>
1c0072b8:	2a3fa2cc 	ld.bu	$r12,$r22,-24(0xfe8)
1c0072bc:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c0072c0:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0072c4:	2940018d 	st.h	$r13,$r12,0
1c0072c8:	2a3faacc 	ld.bu	$r12,$r22,-22(0xfea)
1c0072cc:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c0072d0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0072d4:	2940018d 	st.h	$r13,$r12,0
1c0072d8:	50000c00 	b	12(0xc) # 1c0072e4 <DHT11_Read_Data+0xb8>
1c0072dc:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0072e0:	50000800 	b	8(0x8) # 1c0072e8 <DHT11_Read_Data+0xbc>
1c0072e4:	0015000c 	move	$r12,$r0
1c0072e8:	00150184 	move	$r4,$r12
1c0072ec:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0072f0:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0072f4:	28809077 	ld.w	$r23,$r3,36(0x24)
1c0072f8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0072fc:	4c000020 	jirl	$r0,$r1,0

1c007300 <DQ_OUT>:
DQ_OUT():
1c007300:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c007304:	29803061 	st.w	$r1,$r3,12(0xc)
1c007308:	29802076 	st.w	$r22,$r3,8(0x8)
1c00730c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c007310:	02800405 	addi.w	$r5,$r0,1(0x1)
1c007314:	02809004 	addi.w	$r4,$r0,36(0x24)
1c007318:	57a54bff 	bl	-23224(0xfffa548) # 1c001860 <gpio_set_direction>
1c00731c:	03400000 	andi	$r0,$r0,0x0
1c007320:	28803061 	ld.w	$r1,$r3,12(0xc)
1c007324:	28802076 	ld.w	$r22,$r3,8(0x8)
1c007328:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00732c:	4c000020 	jirl	$r0,$r1,0

1c007330 <DQ_IN>:
DQ_IN():
1c007330:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c007334:	29803061 	st.w	$r1,$r3,12(0xc)
1c007338:	29802076 	st.w	$r22,$r3,8(0x8)
1c00733c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c007340:	00150005 	move	$r5,$r0
1c007344:	02809004 	addi.w	$r4,$r0,36(0x24)
1c007348:	57a51bff 	bl	-23272(0xfffa518) # 1c001860 <gpio_set_direction>
1c00734c:	03400000 	andi	$r0,$r0,0x0
1c007350:	28803061 	ld.w	$r1,$r3,12(0xc)
1c007354:	28802076 	ld.w	$r22,$r3,8(0x8)
1c007358:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00735c:	4c000020 	jirl	$r0,$r1,0

1c007360 <DHT11_Test>:
DHT11_Test():
1c007360:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c007364:	29803061 	st.w	$r1,$r3,12(0xc)
1c007368:	29802076 	st.w	$r22,$r3,8(0x8)
1c00736c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c007370:	1cc7ff45 	pcaddu12i	$r5,409594(0x63ffa)
1c007374:	28b2e0a5 	ld.w	$r5,$r5,-840(0xcb8)
1c007378:	1cc7ff44 	pcaddu12i	$r4,409594(0x63ffa)
1c00737c:	28b2b084 	ld.w	$r4,$r4,-852(0xcac)
1c007380:	57feafff 	bl	-340(0xffffeac) # 1c00722c <DHT11_Read_Data>
1c007384:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c007388:	28b2818c 	ld.w	$r12,$r12,-864(0xca0)
1c00738c:	2a40018c 	ld.hu	$r12,$r12,0
1c007390:	02804008 	addi.w	$r8,$r0,16(0x10)
1c007394:	02800c07 	addi.w	$r7,$r0,3(0x3)
1c007398:	00150186 	move	$r6,$r12
1c00739c:	02800805 	addi.w	$r5,$r0,2(0x2)
1c0073a0:	00150004 	move	$r4,$r0
1c0073a4:	57e9b3ff 	bl	-5712(0xfffe9b0) # 1c005d54 <OLED_ShowInt32Num>
1c0073a8:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c0073ac:	28b2018c 	ld.w	$r12,$r12,-896(0xc80)
1c0073b0:	2a40018c 	ld.hu	$r12,$r12,0
1c0073b4:	02804008 	addi.w	$r8,$r0,16(0x10)
1c0073b8:	02800c07 	addi.w	$r7,$r0,3(0x3)
1c0073bc:	00150186 	move	$r6,$r12
1c0073c0:	02800805 	addi.w	$r5,$r0,2(0x2)
1c0073c4:	0280c004 	addi.w	$r4,$r0,48(0x30)
1c0073c8:	57e98fff 	bl	-5748(0xfffe98c) # 1c005d54 <OLED_ShowInt32Num>
1c0073cc:	03400000 	andi	$r0,$r0,0x0
1c0073d0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0073d4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0073d8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0073dc:	4c000020 	jirl	$r0,$r1,0

1c0073e0 <tem>:
tem():
1c0073e0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0073e4:	29803076 	st.w	$r22,$r3,12(0xc)
1c0073e8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0073ec:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c0073f0:	28b0e18c 	ld.w	$r12,$r12,-968(0xc38)
1c0073f4:	2a40018c 	ld.hu	$r12,$r12,0
1c0073f8:	00150184 	move	$r4,$r12
1c0073fc:	28803076 	ld.w	$r22,$r3,12(0xc)
1c007400:	02804063 	addi.w	$r3,$r3,16(0x10)
1c007404:	4c000020 	jirl	$r0,$r1,0

1c007408 <hum>:
hum():
1c007408:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00740c:	29803076 	st.w	$r22,$r3,12(0xc)
1c007410:	02804076 	addi.w	$r22,$r3,16(0x10)
1c007414:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c007418:	28b0518c 	ld.w	$r12,$r12,-1004(0xc14)
1c00741c:	2a40018c 	ld.hu	$r12,$r12,0
1c007420:	00150184 	move	$r4,$r12
1c007424:	28803076 	ld.w	$r22,$r3,12(0xc)
1c007428:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00742c:	4c000020 	jirl	$r0,$r1,0

1c007430 <LED_Init>:
LED_Init():
1c007430:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c007434:	29803061 	st.w	$r1,$r3,12(0xc)
1c007438:	29802076 	st.w	$r22,$r3,8(0x8)
1c00743c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c007440:	02800405 	addi.w	$r5,$r0,1(0x1)
1c007444:	02805004 	addi.w	$r4,$r0,20(0x14)
1c007448:	57a41bff 	bl	-23528(0xfffa418) # 1c001860 <gpio_set_direction>
1c00744c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c007450:	02807004 	addi.w	$r4,$r0,28(0x1c)
1c007454:	57a40fff 	bl	-23540(0xfffa40c) # 1c001860 <gpio_set_direction>
1c007458:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00745c:	02806c04 	addi.w	$r4,$r0,27(0x1b)
1c007460:	57a403ff 	bl	-23552(0xfffa400) # 1c001860 <gpio_set_direction>
1c007464:	02800405 	addi.w	$r5,$r0,1(0x1)
1c007468:	02806804 	addi.w	$r4,$r0,26(0x1a)
1c00746c:	57a3f7ff 	bl	-23564(0xfffa3f4) # 1c001860 <gpio_set_direction>
1c007470:	03400000 	andi	$r0,$r0,0x0
1c007474:	28803061 	ld.w	$r1,$r3,12(0xc)
1c007478:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00747c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c007480:	4c000020 	jirl	$r0,$r1,0

1c007484 <KEY_Init>:
KEY_Init():
1c007484:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c007488:	29803061 	st.w	$r1,$r3,12(0xc)
1c00748c:	29802076 	st.w	$r22,$r3,8(0x8)
1c007490:	02804076 	addi.w	$r22,$r3,16(0x10)
1c007494:	00150005 	move	$r5,$r0
1c007498:	02805804 	addi.w	$r4,$r0,22(0x16)
1c00749c:	57a3c7ff 	bl	-23612(0xfffa3c4) # 1c001860 <gpio_set_direction>
1c0074a0:	00150005 	move	$r5,$r0
1c0074a4:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c0074a8:	57a3bbff 	bl	-23624(0xfffa3b8) # 1c001860 <gpio_set_direction>
1c0074ac:	00150005 	move	$r5,$r0
1c0074b0:	02806004 	addi.w	$r4,$r0,24(0x18)
1c0074b4:	57a3afff 	bl	-23636(0xfffa3ac) # 1c001860 <gpio_set_direction>
1c0074b8:	00150005 	move	$r5,$r0
1c0074bc:	02806404 	addi.w	$r4,$r0,25(0x19)
1c0074c0:	57a3a3ff 	bl	-23648(0xfffa3a0) # 1c001860 <gpio_set_direction>
1c0074c4:	03400000 	andi	$r0,$r0,0x0
1c0074c8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0074cc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0074d0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0074d4:	4c000020 	jirl	$r0,$r1,0

1c0074d8 <KEY_Check>:
KEY_Check():
1c0074d8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0074dc:	29803061 	st.w	$r1,$r3,12(0xc)
1c0074e0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0074e4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0074e8:	02805804 	addi.w	$r4,$r0,22(0x16)
1c0074ec:	57a0a3ff 	bl	-24416(0xfffa0a0) # 1c00158c <gpio_get_pin>
1c0074f0:	0015008c 	move	$r12,$r4
1c0074f4:	44000d80 	bnez	$r12,12(0xc) # 1c007500 <KEY_Check+0x28>
1c0074f8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0074fc:	50005000 	b	80(0x50) # 1c00754c <KEY_Check+0x74>
1c007500:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c007504:	57a08bff 	bl	-24440(0xfffa088) # 1c00158c <gpio_get_pin>
1c007508:	0015008c 	move	$r12,$r4
1c00750c:	44000d80 	bnez	$r12,12(0xc) # 1c007518 <KEY_Check+0x40>
1c007510:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c007514:	50003800 	b	56(0x38) # 1c00754c <KEY_Check+0x74>
1c007518:	02806004 	addi.w	$r4,$r0,24(0x18)
1c00751c:	57a073ff 	bl	-24464(0xfffa070) # 1c00158c <gpio_get_pin>
1c007520:	0015008c 	move	$r12,$r4
1c007524:	44000d80 	bnez	$r12,12(0xc) # 1c007530 <KEY_Check+0x58>
1c007528:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c00752c:	50002000 	b	32(0x20) # 1c00754c <KEY_Check+0x74>
1c007530:	02806404 	addi.w	$r4,$r0,25(0x19)
1c007534:	57a05bff 	bl	-24488(0xfffa058) # 1c00158c <gpio_get_pin>
1c007538:	0015008c 	move	$r12,$r4
1c00753c:	44000d80 	bnez	$r12,12(0xc) # 1c007548 <KEY_Check+0x70>
1c007540:	0280100c 	addi.w	$r12,$r0,4(0x4)
1c007544:	50000800 	b	8(0x8) # 1c00754c <KEY_Check+0x74>
1c007548:	0015000c 	move	$r12,$r0
1c00754c:	00150184 	move	$r4,$r12
1c007550:	28803061 	ld.w	$r1,$r3,12(0xc)
1c007554:	28802076 	ld.w	$r22,$r3,8(0x8)
1c007558:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00755c:	4c000020 	jirl	$r0,$r1,0

1c007560 <Queue_Init>:
Queue_Init():
1c007560:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c007564:	29807061 	st.w	$r1,$r3,28(0x1c)
1c007568:	29806076 	st.w	$r22,$r3,24(0x18)
1c00756c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c007570:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c007574:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c007578:	44000d80 	bnez	$r12,12(0xc) # 1c007584 <Queue_Init+0x24>
1c00757c:	0015000c 	move	$r12,$r0
1c007580:	50001800 	b	24(0x18) # 1c007598 <Queue_Init+0x38>
1c007584:	0284c006 	addi.w	$r6,$r0,304(0x130)
1c007588:	00150005 	move	$r5,$r0
1c00758c:	28bfb2c4 	ld.w	$r4,$r22,-20(0xfec)
1c007590:	57c0cfff 	bl	-16180(0xfffc0cc) # 1c00365c <memset>
1c007594:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c007598:	00150184 	move	$r4,$r12
1c00759c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0075a0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0075a4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0075a8:	4c000020 	jirl	$r0,$r1,0

1c0075ac <BEEP_Init>:
BEEP_Init():
1c0075ac:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0075b0:	29803061 	st.w	$r1,$r3,12(0xc)
1c0075b4:	29802076 	st.w	$r22,$r3,8(0x8)
1c0075b8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0075bc:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0075c0:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c0075c4:	57a29fff 	bl	-23908(0xfffa29c) # 1c001860 <gpio_set_direction>
1c0075c8:	03400000 	andi	$r0,$r0,0x0
1c0075cc:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0075d0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0075d4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0075d8:	4c000020 	jirl	$r0,$r1,0

Disassembly of section .rodata:

1c0075e0 <msg_wakeup>:
msg_wakeup():
1c0075e0:	656b6177 	bge	$r11,$r23,93024(0x16b60) # 1c01e140 <_sidata+0x14cc0>
1c0075e4:	0a217075 	xvfmadd.d	$xr21,$xr3,$xr28,$xr2
	...

1c0075e9 <hexdecarr>:
hexdecarr():
1c0075e9:	33323130 	xvstelm.w	$xr16,$r9,-464(0x230),0x4
1c0075ed:	37363534 	0x37363534
1c0075f1:	62613938 	blt	$r9,$r24,-106184(0x26138) # 1bfed729 <_start-0x128d7>
1c0075f5:	66656463 	bge	$r3,$r3,-105116(0x26564) # 1bfedb59 <_start-0x124a7>
1c0075f9:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c0075fd:	79654b0a 	0x79654b0a
1c007601:	73657220 	vssrani.wu.d	$vr0,$vr17,0x1c
1c007605:	0d217465 	xvbitsel.v	$xr5,$xr3,$xr29,$xr2
1c007609:	0d00000a 	fsel	$f10,$f0,$f0,$fcc0
1c00760d:	6970730a 	bltu	$r24,$r10,94320(0x17070) # 1c01e67d <_sidata+0x151fd>
1c007611:	6f6f6220 	bgeu	$r17,$r0,-37024(0x36f60) # 1bffe571 <_start-0x1a8f>
1c007615:	0d000074 	fsel	$f20,$f3,$f0,$fcc0
1c007619:	676f640a 	bge	$r0,$r10,-37020(0x36f64) # 1bffe57d <_start-0x1a83>
1c00761d:	72616220 	0x72616220
1c007621:	0a0d216b 	0x0a0d216b
1c007625:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c007629:	6b61770a 	bltu	$r24,$r10,-40588(0x36174) # 1bffd79d <_start-0x2863>
1c00762d:	21705565 	sc.w	$r5,$r11,28756(0x7054)
1c007631:	b4000a0d 	0xb4000a0d
1c007635:	d01c001d 	0xd01c001d
1c007639:	d01c001e 	0xd01c001e
1c00763d:	d01c001e 	0xd01c001e
1c007641:	d01c001e 	0xd01c001e
1c007645:	d01c001e 	0xd01c001e
1c007649:	d01c001e 	0xd01c001e
1c00764d:	d01c001e 	0xd01c001e
1c007651:	d01c001e 	0xd01c001e
1c007655:	d01c001e 	0xd01c001e
1c007659:	d01c001e 	0xd01c001e
1c00765d:	cc1c001e 	0xcc1c001e
1c007661:	541c001d 	bl	7609344(0x741c00) # 1c749261 <_sidata+0x73fde1>
1c007665:	541c001e 	bl	7871488(0x781c00) # 1c789265 <_sidata+0x77fde5>
1c007669:	541c001e 	bl	7871488(0x781c00) # 1c789269 <_sidata+0x77fde9>
1c00766d:	541c001e 	bl	7871488(0x781c00) # 1c78926d <_sidata+0x77fded>
1c007671:	541c001e 	bl	7871488(0x781c00) # 1c789271 <_sidata+0x77fdf1>
1c007675:	541c001e 	bl	7871488(0x781c00) # 1c789275 <_sidata+0x77fdf5>
1c007679:	541c001e 	bl	7871488(0x781c00) # 1c789279 <_sidata+0x77fdf9>
1c00767d:	541c001e 	bl	7871488(0x781c00) # 1c78927d <_sidata+0x77fdfd>
1c007681:	541c001e 	bl	7871488(0x781c00) # 1c789281 <_sidata+0x77fe01>
1c007685:	d01c001e 	0xd01c001e
1c007689:	d01c001e 	0xd01c001e
1c00768d:	d01c001e 	0xd01c001e
1c007691:	d01c001e 	0xd01c001e
1c007695:	d01c001e 	0xd01c001e
1c007699:	d01c001e 	0xd01c001e
1c00769d:	d01c001e 	0xd01c001e
1c0076a1:	d01c001e 	0xd01c001e
1c0076a5:	d01c001e 	0xd01c001e
1c0076a9:	d01c001e 	0xd01c001e
1c0076ad:	d01c001e 	0xd01c001e
1c0076b1:	d01c001e 	0xd01c001e
1c0076b5:	d01c001e 	0xd01c001e
1c0076b9:	d01c001e 	0xd01c001e
1c0076bd:	d01c001e 	0xd01c001e
1c0076c1:	d01c001e 	0xd01c001e
1c0076c5:	d01c001e 	0xd01c001e
1c0076c9:	d01c001e 	0xd01c001e
1c0076cd:	d01c001e 	0xd01c001e
1c0076d1:	d01c001e 	0xd01c001e
1c0076d5:	d01c001e 	0xd01c001e
1c0076d9:	d01c001e 	0xd01c001e
1c0076dd:	d01c001e 	0xd01c001e
1c0076e1:	d01c001e 	0xd01c001e
1c0076e5:	d01c001e 	0xd01c001e
1c0076e9:	d01c001e 	0xd01c001e
1c0076ed:	d01c001e 	0xd01c001e
1c0076f1:	d01c001e 	0xd01c001e
1c0076f5:	d01c001e 	0xd01c001e
1c0076f9:	d01c001e 	0xd01c001e
1c0076fd:	d01c001e 	0xd01c001e
1c007701:	d01c001e 	0xd01c001e
1c007705:	d01c001e 	0xd01c001e
1c007709:	d01c001e 	0xd01c001e
1c00770d:	d01c001e 	0xd01c001e
1c007711:	d01c001e 	0xd01c001e
1c007715:	d01c001e 	0xd01c001e
1c007719:	d01c001e 	0xd01c001e
1c00771d:	d01c001e 	0xd01c001e
1c007721:	d01c001e 	0xd01c001e
1c007725:	441c001e 	bnez	$r0,-517120(0x781c00) # 1bf89325 <_start-0x76cdb>
1c007729:	6c1c001d 	bgeu	$r0,$r29,7168(0x1c00) # 1c009329 <tfont32+0x93d>
1c00772d:	d41c001c 	0xd41c001c
1c007731:	d01c001c 	0xd01c001c
1c007735:	d01c001e 	0xd01c001e
1c007739:	d01c001e 	0xd01c001e
1c00773d:	d01c001e 	0xd01c001e
1c007741:	d01c001e 	0xd01c001e
1c007745:	d01c001e 	0xd01c001e
1c007749:	d01c001e 	0xd01c001e
1c00774d:	d01c001e 	0xd01c001e
1c007751:	d01c001e 	0xd01c001e
1c007755:	d01c001e 	0xd01c001e
1c007759:	0c1c001e 	0x0c1c001e
1c00775d:	7c1c001d 	0x7c1c001d
1c007761:	d01c001d 	0xd01c001d
1c007765:	d01c001e 	0xd01c001e
1c007769:	401c001e 	beqz	$r0,-517120(0x781c00) # 1bf89369 <_start-0x76c97>
1c00776d:	d01c001c 	0xd01c001c
1c007771:	9c1c001e 	0x9c1c001e
1c007775:	d01c001c 	0xd01c001c
1c007779:	d01c001e 	0xd01c001e
1c00777d:	7c1c001e 	0x7c1c001e
1c007781:	681c001d 	bltu	$r0,$r29,7168(0x1c00) # 1c009381 <tfont32+0x995>
1c007785:	8c1c0023 	0x8c1c0023
1c007789:	8c1c0024 	0x8c1c0024
1c00778d:	8c1c0024 	0x8c1c0024
1c007791:	8c1c0024 	0x8c1c0024
1c007795:	8c1c0024 	0x8c1c0024
1c007799:	8c1c0024 	0x8c1c0024
1c00779d:	8c1c0024 	0x8c1c0024
1c0077a1:	8c1c0024 	0x8c1c0024
1c0077a5:	8c1c0024 	0x8c1c0024
1c0077a9:	8c1c0024 	0x8c1c0024
1c0077ad:	881c0024 	0x881c0024
1c0077b1:	101c0023 	addu16i.d	$r3,$r1,1792(0x700)
1c0077b5:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0077b9:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0077bd:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0077c1:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0077c5:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0077c9:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0077cd:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0077d1:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0077d5:	8c1c0024 	0x8c1c0024
1c0077d9:	8c1c0024 	0x8c1c0024
1c0077dd:	8c1c0024 	0x8c1c0024
1c0077e1:	8c1c0024 	0x8c1c0024
1c0077e5:	8c1c0024 	0x8c1c0024
1c0077e9:	8c1c0024 	0x8c1c0024
1c0077ed:	8c1c0024 	0x8c1c0024
1c0077f1:	8c1c0024 	0x8c1c0024
1c0077f5:	8c1c0024 	0x8c1c0024
1c0077f9:	8c1c0024 	0x8c1c0024
1c0077fd:	8c1c0024 	0x8c1c0024
1c007801:	8c1c0024 	0x8c1c0024
1c007805:	8c1c0024 	0x8c1c0024
1c007809:	8c1c0024 	0x8c1c0024
1c00780d:	8c1c0024 	0x8c1c0024
1c007811:	8c1c0024 	0x8c1c0024
1c007815:	8c1c0024 	0x8c1c0024
1c007819:	8c1c0024 	0x8c1c0024
1c00781d:	8c1c0024 	0x8c1c0024
1c007821:	8c1c0024 	0x8c1c0024
1c007825:	8c1c0024 	0x8c1c0024
1c007829:	8c1c0024 	0x8c1c0024
1c00782d:	8c1c0024 	0x8c1c0024
1c007831:	8c1c0024 	0x8c1c0024
1c007835:	8c1c0024 	0x8c1c0024
1c007839:	8c1c0024 	0x8c1c0024
1c00783d:	8c1c0024 	0x8c1c0024
1c007841:	8c1c0024 	0x8c1c0024
1c007845:	8c1c0024 	0x8c1c0024
1c007849:	8c1c0024 	0x8c1c0024
1c00784d:	8c1c0024 	0x8c1c0024
1c007851:	8c1c0024 	0x8c1c0024
1c007855:	8c1c0024 	0x8c1c0024
1c007859:	8c1c0024 	0x8c1c0024
1c00785d:	8c1c0024 	0x8c1c0024
1c007861:	8c1c0024 	0x8c1c0024
1c007865:	8c1c0024 	0x8c1c0024
1c007869:	8c1c0024 	0x8c1c0024
1c00786d:	8c1c0024 	0x8c1c0024
1c007871:	8c1c0024 	0x8c1c0024
1c007875:	f01c0024 	0xf01c0024
1c007879:	081c0022 	fmadd.s	$f2,$f1,$f0,$f24
1c00787d:	781c0022 	0x781c0022
1c007881:	8c1c0022 	0x8c1c0022
1c007885:	8c1c0024 	0x8c1c0024
1c007889:	8c1c0024 	0x8c1c0024
1c00788d:	8c1c0024 	0x8c1c0024
1c007891:	8c1c0024 	0x8c1c0024
1c007895:	8c1c0024 	0x8c1c0024
1c007899:	8c1c0024 	0x8c1c0024
1c00789d:	8c1c0024 	0x8c1c0024
1c0078a1:	8c1c0024 	0x8c1c0024
1c0078a5:	8c1c0024 	0x8c1c0024
1c0078a9:	b41c0024 	0xb41c0024
1c0078ad:	2c1c0022 	vld	$vr2,$r1,1792(0x700)
1c0078b1:	8c1c0023 	0x8c1c0023
1c0078b5:	8c1c0024 	0x8c1c0024
1c0078b9:	d81c0024 	0xd81c0024
1c0078bd:	8c1c0021 	0x8c1c0021
1c0078c1:	3c1c0024 	0x3c1c0024
1c0078c5:	8c1c0022 	0x8c1c0022
1c0078c9:	8c1c0024 	0x8c1c0024
1c0078cd:	2c1c0024 	vld	$vr4,$r1,1792(0x700)
1c0078d1:	0a1c0023 	xvfmadd.s	$xr3,$xr1,$xr0,$xr24
1c0078d5:	7c000000 	0x7c000000
1c0078d9:	7c7c7c7c 	0x7c7c7c7c
1c0078dd:	7c7c7c7c 	0x7c7c7c7c
1c0078e1:	7c7c7c7c 	0x7c7c7c7c
1c0078e5:	7c7c7c7c 	0x7c7c7c7c
1c0078e9:	7c7c7c7c 	0x7c7c7c7c
1c0078ed:	7c7c7c7c 	0x7c7c7c7c
1c0078f1:	7c7c7c7c 	0x7c7c7c7c
1c0078f5:	7c7c7c7c 	0x7c7c7c7c
1c0078f9:	7c7c7c7c 	0x7c7c7c7c
1c0078fd:	7c7c7c7c 	0x7c7c7c7c
1c007901:	7c7c7c7c 	0x7c7c7c7c
1c007905:	7c7c7c7c 	0x7c7c7c7c
1c007909:	7c7c7c7c 	0x7c7c7c7c
1c00790d:	7c7c7c7c 	0x7c7c7c7c
1c007911:	7c7c7c7c 	0x7c7c7c7c
1c007915:	7c7c7c7c 	0x7c7c7c7c
1c007919:	7c7c7c7c 	0x7c7c7c7c
1c00791d:	7c7c7c7c 	0x7c7c7c7c
1c007921:	7c7c7c7c 	0x7c7c7c7c
1c007925:	7c7c7c7c 	0x7c7c7c7c
1c007929:	7c7c7c7c 	0x7c7c7c7c
1c00792d:	7c7c7c7c 	0x7c7c7c7c
1c007931:	7c7c7c7c 	0x7c7c7c7c
1c007935:	7c7c7c7c 	0x7c7c7c7c
1c007939:	7c00000a 	0x7c00000a
1c00793d:	7c20207c 	0x7c20207c
1c007941:	7c7c7c7c 	0x7c7c7c7c
1c007945:	7c7c7c7c 	0x7c7c7c7c
1c007949:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00794d:	7c202020 	0x7c202020
1c007951:	7c7c7c7c 	0x7c7c7c7c
1c007955:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007959:	7c202020 	0x7c202020
1c00795d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007961:	7c7c2020 	0x7c7c2020
1c007965:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007969:	7c7c7c20 	0x7c7c7c20
1c00796d:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007971:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007975:	7c7c7c7c 	0x7c7c7c7c
1c007979:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c00797d:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007981:	7c7c7c7c 	0x7c7c7c7c
1c007985:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007989:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00798d:	7c7c7c7c 	0x7c7c7c7c
1c007991:	7c202020 	0x7c202020
1c007995:	7c7c7c7c 	0x7c7c7c7c
1c007999:	7c7c2020 	0x7c7c2020
1c00799d:	7c00000a 	0x7c00000a
1c0079a1:	7c20207c 	0x7c20207c
1c0079a5:	7c7c7c7c 	0x7c7c7c7c
1c0079a9:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0079ad:	7c7c2020 	0x7c7c2020
1c0079b1:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c0079b5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0079b9:	7c7c2020 	0x7c7c2020
1c0079bd:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c0079c1:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0079c5:	7c202020 	0x7c202020
1c0079c9:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0079cd:	7c7c7c20 	0x7c7c7c20
1c0079d1:	7c20207c 	0x7c20207c
1c0079d5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0079d9:	7c7c7c20 	0x7c7c7c20
1c0079dd:	7c202020 	0x7c202020
1c0079e1:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0079e5:	7c7c7c20 	0x7c7c7c20
1c0079e9:	7c202020 	0x7c202020
1c0079ed:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0079f1:	7c7c7c20 	0x7c7c7c20
1c0079f5:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0079f9:	7c7c7c7c 	0x7c7c7c7c
1c0079fd:	7c7c2020 	0x7c7c2020
1c007a01:	7c00000a 	0x7c00000a
1c007a05:	7c20207c 	0x7c20207c
1c007a09:	7c7c7c7c 	0x7c7c7c7c
1c007a0d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a11:	7c7c7c20 	0x7c7c7c20
1c007a15:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a19:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a1d:	7c7c7c20 	0x7c7c7c20
1c007a21:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a25:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a29:	20207c20 	ll.w	$r0,$r1,8316(0x207c)
1c007a2d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a31:	7c7c7c20 	0x7c7c7c20
1c007a35:	7c7c2020 	0x7c7c2020
1c007a39:	7c7c7c7c 	0x7c7c7c7c
1c007a3d:	7c7c7c7c 	0x7c7c7c7c
1c007a41:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007a45:	7c7c7c20 	0x7c7c7c20
1c007a49:	7c7c7c7c 	0x7c7c7c7c
1c007a4d:	7c7c2020 	0x7c7c2020
1c007a51:	7c7c7c7c 	0x7c7c7c7c
1c007a55:	7c7c7c20 	0x7c7c7c20
1c007a59:	207c2020 	ll.w	$r0,$r1,31776(0x7c20)
1c007a5d:	7c7c7c20 	0x7c7c7c20
1c007a61:	7c7c2020 	0x7c7c2020
1c007a65:	7c00000a 	0x7c00000a
1c007a69:	7c20207c 	0x7c20207c
1c007a6d:	7c7c7c7c 	0x7c7c7c7c
1c007a71:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a75:	7c7c7c20 	0x7c7c7c20
1c007a79:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a7d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a81:	7c7c7c20 	0x7c7c7c20
1c007a85:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a89:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007a8d:	207c7c20 	ll.w	$r0,$r1,31868(0x7c7c)
1c007a91:	207c7c20 	ll.w	$r0,$r1,31868(0x7c7c)
1c007a95:	7c7c7c20 	0x7c7c7c20
1c007a99:	7c7c2020 	0x7c7c2020
1c007a9d:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007aa1:	7c7c7c20 	0x7c7c7c20
1c007aa5:	7c7c7c7c 	0x7c7c7c7c
1c007aa9:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007aad:	7c7c7c7c 	0x7c7c7c7c
1c007ab1:	7c7c2020 	0x7c7c2020
1c007ab5:	7c7c7c7c 	0x7c7c7c7c
1c007ab9:	7c7c7c20 	0x7c7c7c20
1c007abd:	7c7c2020 	0x7c7c2020
1c007ac1:	7c7c2020 	0x7c7c2020
1c007ac5:	7c7c2020 	0x7c7c2020
1c007ac9:	7c00000a 	0x7c00000a
1c007acd:	7c20207c 	0x7c20207c
1c007ad1:	7c7c7c7c 	0x7c7c7c7c
1c007ad5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007ad9:	7c7c7c20 	0x7c7c7c20
1c007add:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007ae1:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007ae5:	7c7c7c20 	0x7c7c7c20
1c007ae9:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007aed:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007af1:	7c7c7c20 	0x7c7c7c20
1c007af5:	207c2020 	ll.w	$r0,$r1,31776(0x7c20)
1c007af9:	7c7c7c20 	0x7c7c7c20
1c007afd:	7c7c2020 	0x7c7c2020
1c007b01:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007b05:	7c7c7c20 	0x7c7c7c20
1c007b09:	7c7c7c7c 	0x7c7c7c7c
1c007b0d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007b11:	7c7c7c20 	0x7c7c7c20
1c007b15:	7c7c2020 	0x7c7c2020
1c007b19:	7c7c7c7c 	0x7c7c7c7c
1c007b1d:	7c7c7c20 	0x7c7c7c20
1c007b21:	7c7c2020 	0x7c7c2020
1c007b25:	7c20207c 	0x7c20207c
1c007b29:	7c7c2020 	0x7c7c2020
1c007b2d:	7c00000a 	0x7c00000a
1c007b31:	7c20207c 	0x7c20207c
1c007b35:	7c7c7c7c 	0x7c7c7c7c
1c007b39:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007b3d:	7c7c2020 	0x7c7c2020
1c007b41:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007b45:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007b49:	7c7c2020 	0x7c7c2020
1c007b4d:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007b51:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007b55:	7c7c7c20 	0x7c7c7c20
1c007b59:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007b5d:	7c7c7c20 	0x7c7c7c20
1c007b61:	7c202020 	0x7c202020
1c007b65:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007b69:	7c7c7c20 	0x7c7c7c20
1c007b6d:	7c202020 	0x7c202020
1c007b71:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007b75:	7c7c7c7c 	0x7c7c7c7c
1c007b79:	7c202020 	0x7c202020
1c007b7d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007b81:	7c7c7c20 	0x7c7c7c20
1c007b85:	7c7c2020 	0x7c7c2020
1c007b89:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007b8d:	7c7c2020 	0x7c7c2020
1c007b91:	7c00000a 	0x7c00000a
1c007b95:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007b99:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007b9d:	7c7c7c7c 	0x7c7c7c7c
1c007ba1:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007ba5:	7c202020 	0x7c202020
1c007ba9:	7c7c7c7c 	0x7c7c7c7c
1c007bad:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007bb1:	7c202020 	0x7c202020
1c007bb5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007bb9:	7c7c7c20 	0x7c7c7c20
1c007bbd:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007bc1:	7c7c7c20 	0x7c7c7c20
1c007bc5:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007bc9:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007bcd:	7c7c7c7c 	0x7c7c7c7c
1c007bd1:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007bd5:	7c202020 	0x7c202020
1c007bd9:	7c7c7c7c 	0x7c7c7c7c
1c007bdd:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007be1:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007be5:	7c7c7c7c 	0x7c7c7c7c
1c007be9:	7c7c2020 	0x7c7c2020
1c007bed:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007bf1:	7c7c2020 	0x7c7c2020
1c007bf5:	7c00000a 	0x7c00000a
1c007bf9:	7c7c7c7c 	0x7c7c7c7c
1c007bfd:	7c7c7c7c 	0x7c7c7c7c
1c007c01:	7c7c7c7c 	0x7c7c7c7c
1c007c05:	7c7c7c7c 	0x7c7c7c7c
1c007c09:	7c7c7c7c 	0x7c7c7c7c
1c007c0d:	7c7c7c7c 	0x7c7c7c7c
1c007c11:	7c7c7c7c 	0x7c7c7c7c
1c007c15:	7c7c7c7c 	0x7c7c7c7c
1c007c19:	7c7c7c7c 	0x7c7c7c7c
1c007c1d:	325b7c7c 	xvldrepl.h	$xr28,$r3,-578(0xdbe)
1c007c21:	20343230 	ll.w	$r16,$r17,13360(0x3430)
1c007c25:	4e4f4f4c 	jirl	$r12,$r26,-110772(0x24f4c)
1c007c29:	4e4f5347 	jirl	$r7,$r26,-110768(0x24f50)
1c007c2d:	7c7c7c5d 	0x7c7c7c5d
1c007c31:	7c7c7c7c 	0x7c7c7c7c
1c007c35:	7c7c7c7c 	0x7c7c7c7c
1c007c39:	7c7c7c7c 	0x7c7c7c7c
1c007c3d:	7c7c7c7c 	0x7c7c7c7c
1c007c41:	7c7c7c7c 	0x7c7c7c7c
1c007c45:	7c7c7c7c 	0x7c7c7c7c
1c007c49:	7c7c7c7c 	0x7c7c7c7c
1c007c4d:	7c7c7c7c 	0x7c7c7c7c
1c007c51:	7c7c7c7c 	0x7c7c7c7c
1c007c55:	7c7c7c7c 	0x7c7c7c7c
1c007c59:	0900000a 	0x0900000a
1c007c5d:	0a006425 	0x0a006425
1c007c61:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c007c65:	776f440a 	xvssrarni.du.q	$xr10,$xr0,0x51
1c007c69:	0d00006e 	fsel	$f14,$f3,$f0,$fcc0
1c007c6d:	0050550a 	0x0050550a
1c007c71:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c007c75:	6c754d0a 	bgeu	$r8,$r10,30028(0x754c) # 1c00f1c1 <_sidata+0x5d41>
1c007c79:	776f4469 	xvssrarni.du.q	$xr9,$xr3,0x51
1c007c7d:	0d00006e 	fsel	$f14,$f3,$f0,$fcc0
1c007c81:	756f430a 	0x756f430a
1c007c85:	4f20746e 	jirl	$r14,$r3,-57228(0x32074)
1c007c89:	0d000056 	fsel	$f22,$f2,$f0,$fcc0
1c007c8d:	3030090a 	0x3030090a
1c007c91:	09313009 	0x09313009
1c007c95:	30093230 	0x30093230
1c007c99:	34300933 	0x34300933
1c007c9d:	09353009 	0x09353009
1c007ca1:	30093630 	0x30093630
1c007ca5:	38300937 	fldx.s	$f23,$r9,$r2
1c007ca9:	09393009 	0x09393009
1c007cad:	31093031 	0x31093031
1c007cb1:	0d000031 	fsel	$f17,$f1,$f0,$fcc0
1c007cb5:	746e630a 	0x746e630a
1c007cb9:	09000000 	0x09000000
1c007cbd:	00643425 	bstrins.w	$r5,$r1,0x4,0xd
1c007cc1:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c007cc5:	7361420a 	vssrani.w.d	$vr10,$vr16,0x10
1c007cc9:	6c615665 	bgeu	$r19,$r5,24916(0x6154) # 1c00de1d <_sidata+0x499d>
1c007ccd:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c007cd1:	6275530a 	blt	$r24,$r10,-101040(0x27550) # 1bfef221 <_start-0x10ddf>
1c007cd5:	006c6156 	bstrins.w	$r22,$r10,0xc,0x18
1c007cd9:	09000000 	0x09000000
1c007cdd:	00643225 	bstrins.w	$r5,$r17,0x4,0xc
1c007ce1:	09000000 	0x09000000
1c007ce5:	00643325 	bstrins.w	$r5,$r25,0x4,0xc
1c007ce9:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c007ced:	203c200a 	ll.w	$r10,$r0,15392(0x3c20)
1c007cf1:	3a515249 	0x3a515249
1c007cf5:	20642520 	ll.w	$r0,$r9,25636(0x6424)
1c007cf9:	636e7566 	blt	$r11,$r6,-37260(0x36e74) # 1bffeb6d <_start-0x1493>
1c007cfd:	2073253a 	ll.w	$r26,$r9,29476(0x7324)
1c007d01:	0d3e2020 	0x0d3e2020
1c007d05:	0a00000a 	0x0a00000a
1c007d09:	2e2e2e2e 	0x2e2e2e2e
1c007d0d:	2e2e2e2e 	0x2e2e2e2e
1c007d11:	2e2e2e2e 	0x2e2e2e2e
1c007d15:	464f532e 	bnez	$r25,3821392(0x3a4f50) # 1c3acc65 <_sidata+0x3a37e5>
1c007d19:	4e495f54 	jirl	$r20,$r26,-112292(0x2495c)
1c007d1d:	2e2e2e54 	0x2e2e2e54
1c007d21:	2e2e2e2e 	0x2e2e2e2e
1c007d25:	2e2e2e2e 	0x2e2e2e2e
1c007d29:	0a2e2e2e 	xvfmadd.d	$xr14,$xr17,$xr11,$xr28
1c007d2d:	0d00000d 	fsel	$f13,$f0,$f0,$fcc0
1c007d31:	2e2e2e0a 	0x2e2e2e0a
1c007d35:	2e2e2e2e 	0x2e2e2e2e
1c007d39:	2e2e2e2e 	0x2e2e2e2e
1c007d3d:	41422e2e 	beqz	$r17,3752492(0x39422c) # 1c39bf69 <_sidata+0x392ae9>
1c007d41:	41465f54 	beqz	$r26,-3062180(0x51465c) # 1bd1c39d <_start-0x2e3c63>
1c007d45:	2e2e4c49 	0x2e2e4c49
1c007d49:	2e2e2e2e 	0x2e2e2e2e
1c007d4d:	2e2e2e2e 	0x2e2e2e2e
1c007d51:	2e2e2e2e 	0x2e2e2e2e
1c007d55:	0d000a0d 	fsel	$f13,$f16,$f2,$fcc0
1c007d59:	2e2e2e0a 	0x2e2e2e0a
1c007d5d:	2e2e2e2e 	0x2e2e2e2e
1c007d61:	2e2e2e2e 	0x2e2e2e2e
1c007d65:	44412e2e 	bnez	$r17,3686700(0x38412c) # 1c38be91 <_sidata+0x382a11>
1c007d69:	2e2e2e43 	0x2e2e2e43
1c007d6d:	2e2e2e2e 	0x2e2e2e2e
1c007d71:	2e2e2e2e 	0x2e2e2e2e
1c007d75:	0d2e2e2e 	xvbitsel.v	$xr14,$xr17,$xr11,$xr28
1c007d79:	4300000a 	beqz	$r0,2818048(0x2b0000) # 1c2b7d79 <_sidata+0x2ae8f9>
1c007d7d:	2065726f 	ll.w	$r15,$r19,25968(0x6570)
1c007d81:	656d6954 	bge	$r10,$r20,93544(0x16d68) # 1c01eae9 <_sidata+0x15669>
1c007d85:	6c632072 	bgeu	$r3,$r18,25376(0x6320) # 1c00e0a5 <_sidata+0x4c25>
1c007d89:	20726165 	ll.w	$r5,$r11,29280(0x7260)
1c007d8d:	65746e69 	bge	$r19,$r9,95340(0x1746c) # 1c01f1f9 <_sidata+0x15d79>
1c007d91:	70757272 	vmax.wu	$vr18,$vr19,$vr28
1c007d95:	0d2e2e74 	xvbitsel.v	$xr20,$xr19,$xr11,$xr28
1c007d99:	 	0x8000000a

1c007d9c <Ext_IrqHandle>:
1c007d9c:	1c004280 	pcaddu12i	$r0,532(0x214)
1c007da0:	1c0042cc 	pcaddu12i	$r12,534(0x216)
1c007da4:	1c004318 	pcaddu12i	$r24,536(0x218)
1c007da8:	1c004364 	pcaddu12i	$r4,539(0x21b)
1c007dac:	1c0043b0 	pcaddu12i	$r16,541(0x21d)
1c007db0:	1c0043fc 	pcaddu12i	$r28,543(0x21f)
1c007db4:	1c004448 	pcaddu12i	$r8,546(0x222)
1c007db8:	1c004494 	pcaddu12i	$r20,548(0x224)
1c007dbc:	1c0044e0 	pcaddu12i	$r0,551(0x227)
1c007dc0:	1c00452c 	pcaddu12i	$r12,553(0x229)
1c007dc4:	1c004578 	pcaddu12i	$r24,555(0x22b)
1c007dc8:	1c0045c4 	pcaddu12i	$r4,558(0x22e)
1c007dcc:	1c004610 	pcaddu12i	$r16,560(0x230)
1c007dd0:	1c00465c 	pcaddu12i	$r28,562(0x232)
1c007dd4:	1c0046a8 	pcaddu12i	$r8,565(0x235)
1c007dd8:	1c0046f4 	pcaddu12i	$r20,567(0x237)
1c007ddc:	1c004740 	pcaddu12i	$r0,570(0x23a)
1c007de0:	1c00478c 	pcaddu12i	$r12,572(0x23c)
1c007de4:	1c0047d8 	pcaddu12i	$r24,574(0x23e)
1c007de8:	1c004824 	pcaddu12i	$r4,577(0x241)
1c007dec:	1c004870 	pcaddu12i	$r16,579(0x243)
1c007df0:	1c0048bc 	pcaddu12i	$r28,581(0x245)
1c007df4:	1c004908 	pcaddu12i	$r8,584(0x248)
1c007df8:	1c004954 	pcaddu12i	$r20,586(0x24a)
1c007dfc:	1c0049a0 	pcaddu12i	$r0,589(0x24d)
1c007e00:	1c0049ec 	pcaddu12i	$r12,591(0x24f)
1c007e04:	1c004a38 	pcaddu12i	$r24,593(0x251)
1c007e08:	1c004a84 	pcaddu12i	$r4,596(0x254)
1c007e0c:	1c004ad0 	pcaddu12i	$r16,598(0x256)
1c007e10:	1c004b1c 	pcaddu12i	$r28,600(0x258)
1c007e14:	1c004b68 	pcaddu12i	$r8,603(0x25b)
1c007e18:	1c004bb4 	pcaddu12i	$r20,605(0x25d)
1c007e1c:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e20:	1c004e48 	pcaddu12i	$r8,626(0x272)
1c007e24:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e28:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e2c:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e30:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e34:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e38:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e3c:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e40:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e44:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e48:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e4c:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e50:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e54:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e58:	1c004e98 	pcaddu12i	$r24,628(0x274)
1c007e5c:	1c004e64 	pcaddu12i	$r4,627(0x273)

1c007e60 <__FUNCTION__.1655>:
1c007e60:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f2d8 <_sidata+0x15e58>
1c007e64:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eec8 <_sidata+0x15a48>
1c007e68:	5f30616f 	bne	$r11,$r15,-53152(0x33060) # 1bffaec8 <_start-0x5138>
1c007e6c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffefdc <_start-0x1024>
1c007e70:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ecd0 <_sidata+0x5850>
1c007e74:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007e78 <__FUNCTION__.1659>:
1c007e78:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f2f0 <_sidata+0x15e70>
1c007e7c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eee0 <_sidata+0x15a60>
1c007e80:	5f31616f 	bne	$r11,$r15,-52896(0x33160) # 1bffafe0 <_start-0x5020>
1c007e84:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeff4 <_start-0x100c>
1c007e88:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ece8 <_sidata+0x5868>
1c007e8c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007e90 <__FUNCTION__.1663>:
1c007e90:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f308 <_sidata+0x15e88>
1c007e94:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eef8 <_sidata+0x15a78>
1c007e98:	5f32616f 	bne	$r11,$r15,-52640(0x33260) # 1bffb0f8 <_start-0x4f08>
1c007e9c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff00c <_start-0xff4>
1c007ea0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ed00 <_sidata+0x5880>
1c007ea4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007ea8 <__FUNCTION__.1667>:
1c007ea8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f320 <_sidata+0x15ea0>
1c007eac:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ef10 <_sidata+0x15a90>
1c007eb0:	5f33616f 	bne	$r11,$r15,-52384(0x33360) # 1bffb210 <_start-0x4df0>
1c007eb4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff024 <_start-0xfdc>
1c007eb8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ed18 <_sidata+0x5898>
1c007ebc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007ec0 <__FUNCTION__.1671>:
1c007ec0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f338 <_sidata+0x15eb8>
1c007ec4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ef28 <_sidata+0x15aa8>
1c007ec8:	5f34616f 	bne	$r11,$r15,-52128(0x33460) # 1bffb328 <_start-0x4cd8>
1c007ecc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff03c <_start-0xfc4>
1c007ed0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ed30 <_sidata+0x58b0>
1c007ed4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007ed8 <__FUNCTION__.1675>:
1c007ed8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f350 <_sidata+0x15ed0>
1c007edc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ef40 <_sidata+0x15ac0>
1c007ee0:	5f35616f 	bne	$r11,$r15,-51872(0x33560) # 1bffb440 <_start-0x4bc0>
1c007ee4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff054 <_start-0xfac>
1c007ee8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ed48 <_sidata+0x58c8>
1c007eec:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007ef0 <__FUNCTION__.1679>:
1c007ef0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f368 <_sidata+0x15ee8>
1c007ef4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ef58 <_sidata+0x15ad8>
1c007ef8:	5f36616f 	bne	$r11,$r15,-51616(0x33660) # 1bffb558 <_start-0x4aa8>
1c007efc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff06c <_start-0xf94>
1c007f00:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ed60 <_sidata+0x58e0>
1c007f04:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007f08 <__FUNCTION__.1683>:
1c007f08:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f380 <_sidata+0x15f00>
1c007f0c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ef70 <_sidata+0x15af0>
1c007f10:	5f37616f 	bne	$r11,$r15,-51360(0x33760) # 1bffb670 <_start-0x4990>
1c007f14:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff084 <_start-0xf7c>
1c007f18:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ed78 <_sidata+0x58f8>
1c007f1c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007f20 <__FUNCTION__.1687>:
1c007f20:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f398 <_sidata+0x15f18>
1c007f24:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ef88 <_sidata+0x15b08>
1c007f28:	5f30626f 	bne	$r19,$r15,-53152(0x33060) # 1bffaf88 <_start-0x5078>
1c007f2c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff09c <_start-0xf64>
1c007f30:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ed90 <_sidata+0x5910>
1c007f34:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007f38 <__FUNCTION__.1691>:
1c007f38:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f3b0 <_sidata+0x15f30>
1c007f3c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01efa0 <_sidata+0x15b20>
1c007f40:	5f31626f 	bne	$r19,$r15,-52896(0x33160) # 1bffb0a0 <_start-0x4f60>
1c007f44:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff0b4 <_start-0xf4c>
1c007f48:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00eda8 <_sidata+0x5928>
1c007f4c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007f50 <__FUNCTION__.1695>:
1c007f50:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f3c8 <_sidata+0x15f48>
1c007f54:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01efb8 <_sidata+0x15b38>
1c007f58:	5f32626f 	bne	$r19,$r15,-52640(0x33260) # 1bffb1b8 <_start-0x4e48>
1c007f5c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff0cc <_start-0xf34>
1c007f60:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00edc0 <_sidata+0x5940>
1c007f64:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007f68 <__FUNCTION__.1699>:
1c007f68:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f3e0 <_sidata+0x15f60>
1c007f6c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01efd0 <_sidata+0x15b50>
1c007f70:	5f33626f 	bne	$r19,$r15,-52384(0x33360) # 1bffb2d0 <_start-0x4d30>
1c007f74:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff0e4 <_start-0xf1c>
1c007f78:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00edd8 <_sidata+0x5958>
1c007f7c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007f80 <__FUNCTION__.1703>:
1c007f80:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f3f8 <_sidata+0x15f78>
1c007f84:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01efe8 <_sidata+0x15b68>
1c007f88:	5f34626f 	bne	$r19,$r15,-52128(0x33460) # 1bffb3e8 <_start-0x4c18>
1c007f8c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff0fc <_start-0xf04>
1c007f90:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00edf0 <_sidata+0x5970>
1c007f94:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007f98 <__FUNCTION__.1707>:
1c007f98:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f410 <_sidata+0x15f90>
1c007f9c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f000 <_sidata+0x15b80>
1c007fa0:	5f35626f 	bne	$r19,$r15,-51872(0x33560) # 1bffb500 <_start-0x4b00>
1c007fa4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff114 <_start-0xeec>
1c007fa8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ee08 <_sidata+0x5988>
1c007fac:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007fb0 <__FUNCTION__.1711>:
1c007fb0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f428 <_sidata+0x15fa8>
1c007fb4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f018 <_sidata+0x15b98>
1c007fb8:	5f36626f 	bne	$r19,$r15,-51616(0x33660) # 1bffb618 <_start-0x49e8>
1c007fbc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff12c <_start-0xed4>
1c007fc0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ee20 <_sidata+0x59a0>
1c007fc4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007fc8 <__FUNCTION__.1715>:
1c007fc8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f440 <_sidata+0x15fc0>
1c007fcc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f030 <_sidata+0x15bb0>
1c007fd0:	5f37626f 	bne	$r19,$r15,-51360(0x33760) # 1bffb730 <_start-0x48d0>
1c007fd4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff144 <_start-0xebc>
1c007fd8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ee38 <_sidata+0x59b8>
1c007fdc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007fe0 <__FUNCTION__.1719>:
1c007fe0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f458 <_sidata+0x15fd8>
1c007fe4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f048 <_sidata+0x15bc8>
1c007fe8:	5f30636f 	bne	$r27,$r15,-53152(0x33060) # 1bffb048 <_start-0x4fb8>
1c007fec:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff15c <_start-0xea4>
1c007ff0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ee50 <_sidata+0x59d0>
1c007ff4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007ff8 <__FUNCTION__.1723>:
1c007ff8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f470 <_sidata+0x15ff0>
1c007ffc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f060 <_sidata+0x15be0>
1c008000:	5f31636f 	bne	$r27,$r15,-52896(0x33160) # 1bffb160 <_start-0x4ea0>
1c008004:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff174 <_start-0xe8c>
1c008008:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ee68 <_sidata+0x59e8>
1c00800c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008010 <__FUNCTION__.1727>:
1c008010:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f488 <_sidata+0x16008>
1c008014:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f078 <_sidata+0x15bf8>
1c008018:	5f32636f 	bne	$r27,$r15,-52640(0x33260) # 1bffb278 <_start-0x4d88>
1c00801c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff18c <_start-0xe74>
1c008020:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ee80 <_sidata+0x5a00>
1c008024:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008028 <__FUNCTION__.1731>:
1c008028:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f4a0 <_sidata+0x16020>
1c00802c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f090 <_sidata+0x15c10>
1c008030:	5f33636f 	bne	$r27,$r15,-52384(0x33360) # 1bffb390 <_start-0x4c70>
1c008034:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff1a4 <_start-0xe5c>
1c008038:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ee98 <_sidata+0x5a18>
1c00803c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008040 <__FUNCTION__.1735>:
1c008040:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f4b8 <_sidata+0x16038>
1c008044:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f0a8 <_sidata+0x15c28>
1c008048:	5f34636f 	bne	$r27,$r15,-52128(0x33460) # 1bffb4a8 <_start-0x4b58>
1c00804c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff1bc <_start-0xe44>
1c008050:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00eeb0 <_sidata+0x5a30>
1c008054:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008058 <__FUNCTION__.1739>:
1c008058:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f4d0 <_sidata+0x16050>
1c00805c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f0c0 <_sidata+0x15c40>
1c008060:	5f35636f 	bne	$r27,$r15,-51872(0x33560) # 1bffb5c0 <_start-0x4a40>
1c008064:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff1d4 <_start-0xe2c>
1c008068:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00eec8 <_sidata+0x5a48>
1c00806c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008070 <__FUNCTION__.1743>:
1c008070:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f4e8 <_sidata+0x16068>
1c008074:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f0d8 <_sidata+0x15c58>
1c008078:	5f36636f 	bne	$r27,$r15,-51616(0x33660) # 1bffb6d8 <_start-0x4928>
1c00807c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff1ec <_start-0xe14>
1c008080:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00eee0 <_sidata+0x5a60>
1c008084:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008088 <__FUNCTION__.1747>:
1c008088:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f500 <_sidata+0x16080>
1c00808c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f0f0 <_sidata+0x15c70>
1c008090:	5f37636f 	bne	$r27,$r15,-51360(0x33760) # 1bffb7f0 <_start-0x4810>
1c008094:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff204 <_start-0xdfc>
1c008098:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00eef8 <_sidata+0x5a78>
1c00809c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0080a0 <__FUNCTION__.1751>:
1c0080a0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f518 <_sidata+0x16098>
1c0080a4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f108 <_sidata+0x15c88>
1c0080a8:	5f30646f 	bne	$r3,$r15,-53148(0x33064) # 1bffb10c <_start-0x4ef4>
1c0080ac:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff21c <_start-0xde4>
1c0080b0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ef10 <_sidata+0x5a90>
1c0080b4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0080b8 <__FUNCTION__.1755>:
1c0080b8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f530 <_sidata+0x160b0>
1c0080bc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f120 <_sidata+0x15ca0>
1c0080c0:	5f31646f 	bne	$r3,$r15,-52892(0x33164) # 1bffb224 <_start-0x4ddc>
1c0080c4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff234 <_start-0xdcc>
1c0080c8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ef28 <_sidata+0x5aa8>
1c0080cc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0080d0 <__FUNCTION__.1759>:
1c0080d0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f548 <_sidata+0x160c8>
1c0080d4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f138 <_sidata+0x15cb8>
1c0080d8:	5f32646f 	bne	$r3,$r15,-52636(0x33264) # 1bffb33c <_start-0x4cc4>
1c0080dc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff24c <_start-0xdb4>
1c0080e0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ef40 <_sidata+0x5ac0>
1c0080e4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0080e8 <__FUNCTION__.1763>:
1c0080e8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f560 <_sidata+0x160e0>
1c0080ec:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f150 <_sidata+0x15cd0>
1c0080f0:	5f33646f 	bne	$r3,$r15,-52380(0x33364) # 1bffb454 <_start-0x4bac>
1c0080f4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff264 <_start-0xd9c>
1c0080f8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ef58 <_sidata+0x5ad8>
1c0080fc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008100 <__FUNCTION__.1767>:
1c008100:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f578 <_sidata+0x160f8>
1c008104:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f168 <_sidata+0x15ce8>
1c008108:	5f34646f 	bne	$r3,$r15,-52124(0x33464) # 1bffb56c <_start-0x4a94>
1c00810c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff27c <_start-0xd84>
1c008110:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ef70 <_sidata+0x5af0>
1c008114:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008118 <__FUNCTION__.1771>:
1c008118:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f590 <_sidata+0x16110>
1c00811c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f180 <_sidata+0x15d00>
1c008120:	5f35646f 	bne	$r3,$r15,-51868(0x33564) # 1bffb684 <_start-0x497c>
1c008124:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff294 <_start-0xd6c>
1c008128:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ef88 <_sidata+0x5b08>
1c00812c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008130 <__FUNCTION__.1775>:
1c008130:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f5a8 <_sidata+0x16128>
1c008134:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f198 <_sidata+0x15d18>
1c008138:	5f36646f 	bne	$r3,$r15,-51612(0x33664) # 1bffb79c <_start-0x4864>
1c00813c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff2ac <_start-0xd54>
1c008140:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00efa0 <_sidata+0x5b20>
1c008144:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008148 <__FUNCTION__.1779>:
1c008148:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f5c0 <_sidata+0x16140>
1c00814c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01f1b0 <_sidata+0x15d30>
1c008150:	5f37646f 	bne	$r3,$r15,-51356(0x33764) # 1bffb8b4 <_start-0x474c>
1c008154:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bfff2c4 <_start-0xd3c>
1c008158:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00efb8 <_sidata+0x5b38>
1c00815c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c008160 <asc2_1608>:
	...
1c008170:	f8000000 	0xf8000000
1c008174:	00000000 	0x00000000
1c008178:	33000000 	0x33000000
1c00817c:	00000000 	0x00000000
1c008180:	020c1000 	slti	$r0,$r0,772(0x304)
1c008184:	00020c10 	0x00020c10
	...
1c008190:	78c04000 	0x78c04000
1c008194:	0078c040 	bstrpick.w	$r0,$r2,0x18,0x10
1c008198:	043f0400 	csrrd	$r0,0xfc1
1c00819c:	00043f04 	alsl.w	$r4,$r24,$r15,0x1
1c0081a0:	88887000 	0x88887000
1c0081a4:	003008fc 	0x003008fc
1c0081a8:	20201800 	ll.w	$r0,$r0,8216(0x2018)
1c0081ac:	001e21ff 	mulh.d	$r31,$r15,$r8
1c0081b0:	80f008f0 	0x80f008f0
1c0081b4:	00001860 	cto.w	$r0,$r3
1c0081b8:	030c3100 	lu52i.d	$r0,$r8,780(0x30c)
1c0081bc:	001e211e 	mulh.d	$r30,$r8,$r8
1c0081c0:	8808f000 	0x8808f000
1c0081c4:	00000070 	0x00000070
1c0081c8:	2c23211e 	vld	$vr30,$r8,-1848(0x8c8)
1c0081cc:	10212719 	addu16i.d	$r25,$r24,2121(0x849)
1c0081d0:	000e1200 	bytepick.d	$r0,$r16,$r4,0x4
	...
1c0081e0:	e0000000 	0xe0000000
1c0081e4:	00020418 	0x00020418
1c0081e8:	07000000 	0x07000000
1c0081ec:	00402018 	0x00402018
1c0081f0:	18040200 	pcaddi	$r0,8208(0x2010)
1c0081f4:	000000e0 	0x000000e0
1c0081f8:	18204000 	pcaddi	$r0,66048(0x10200)
1c0081fc:	00000007 	0x00000007
1c008200:	f0804040 	0xf0804040
1c008204:	00404080 	0x00404080
1c008208:	0f010202 	0x0f010202
1c00820c:	00020201 	0x00020201
1c008210:	00000000 	0x00000000
1c008214:	000000e0 	0x000000e0
1c008218:	01010100 	fadd.d	$f0,$f8,$f0
1c00821c:	0101010f 	fadd.d	$f15,$f8,$f0
	...
1c008228:	00709000 	bstrpick.w	$r0,$r0,0x10,0x4
	...
1c008238:	01010100 	fadd.d	$f0,$f8,$f0
1c00823c:	00010101 	0x00010101
	...
1c008248:	00303000 	0x00303000
	...
1c008254:	000438c0 	alsl.w	$r0,$r6,$r14,0x1
1c008258:	07186000 	0x07186000
1c00825c:	00000000 	0x00000000
1c008260:	0810e000 	fmadd.s	$f0,$f0,$f24,$f1
1c008264:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c008268:	20100f00 	ll.w	$r0,$r24,4108(0x100c)
1c00826c:	000f1020 	bytepick.d	$r0,$r1,$r4,0x6
1c008270:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c008274:	000000f8 	0x000000f8
1c008278:	20200000 	ll.w	$r0,$r0,8192(0x2000)
1c00827c:	0020203f 	div.w	$r31,$r1,$r8
1c008280:	08087000 	0x08087000
1c008284:	00f00808 	bstrpick.d	$r8,$r0,0x30,0x2
1c008288:	24283000 	ldptr.w	$r0,$r0,10288(0x2830)
1c00828c:	00302122 	0x00302122
1c008290:	08083000 	0x08083000
1c008294:	00708808 	bstrpick.w	$r8,$r0,0x10,0x2
1c008298:	21201800 	sc.w	$r0,$r0,8216(0x2018)
1c00829c:	001c2221 	mul.w	$r1,$r17,$r8
1c0082a0:	40800000 	beqz	$r0,32768(0x8000) # 1c0102a0 <_sidata+0x6e20>
1c0082a4:	0000f830 	0x0000f830
1c0082a8:	24050600 	ldptr.w	$r0,$r16,1284(0x504)
1c0082ac:	24243f24 	ldptr.w	$r4,$r25,9276(0x243c)
1c0082b0:	8888f800 	0x8888f800
1c0082b4:	00080888 	bytepick.w	$r8,$r4,$r2,0x0
1c0082b8:	20201900 	ll.w	$r0,$r8,8216(0x2018)
1c0082bc:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c0082c0:	8810e000 	0x8810e000
1c0082c4:	00009088 	0x00009088
1c0082c8:	20110f00 	ll.w	$r0,$r24,4364(0x110c)
1c0082cc:	001f2020 	mulw.d.w	$r0,$r1,$r8
1c0082d0:	08081800 	0x08081800
1c0082d4:	00186888 	sra.w	$r8,$r4,$r26
1c0082d8:	3e000000 	0x3e000000
1c0082dc:	00000001 	0x00000001
1c0082e0:	08887000 	0x08887000
1c0082e4:	00708808 	bstrpick.w	$r8,$r0,0x10,0x2
1c0082e8:	21221c00 	sc.w	$r0,$r0,8732(0x221c)
1c0082ec:	001c2221 	mul.w	$r1,$r17,$r8
1c0082f0:	0808f000 	0x0808f000
1c0082f4:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c0082f8:	22120100 	ll.d	$r0,$r8,4608(0x1200)
1c0082fc:	000f1122 	bytepick.d	$r2,$r9,$r4,0x6
1c008300:	c0000000 	0xc0000000
1c008304:	000000c0 	0x000000c0
1c008308:	30000000 	0x30000000
1c00830c:	00000030 	0x00000030
1c008310:	80000000 	0x80000000
1c008314:	00000000 	0x00000000
1c008318:	e0000000 	0xe0000000
1c00831c:	00000000 	0x00000000
1c008320:	40800000 	beqz	$r0,32768(0x8000) # 1c010320 <_sidata+0x6ea0>
1c008324:	00081020 	bytepick.w	$r0,$r1,$r4,0x0
1c008328:	04020100 	csrxchg	$r0,$r8,0x80
1c00832c:	00201008 	div.w	$r8,$r0,$r4
1c008330:	40404000 	beqz	$r0,16448(0x4040) # 1c00c370 <_sidata+0x2ef0>
1c008334:	00404040 	0x00404040
1c008338:	02020200 	slti	$r0,$r16,128(0x80)
1c00833c:	00020202 	0x00020202
1c008340:	20100800 	ll.w	$r0,$r0,4104(0x1008)
1c008344:	00008040 	0x00008040
1c008348:	08102000 	fmadd.s	$f0,$f0,$f8,$f0
1c00834c:	00010204 	0x00010204
1c008350:	08487000 	0x08487000
1c008354:	00708808 	bstrpick.w	$r8,$r0,0x10,0x2
1c008358:	30000000 	0x30000000
1c00835c:	00000037 	0x00000037
1c008360:	28c830c0 	ld.d	$r0,$r6,524(0x20c)
1c008364:	00e010e8 	bstrpick.d	$r8,$r7,0x20,0x4
1c008368:	28271807 	ld.b	$r7,$r0,-1594(0x9c6)
1c00836c:	0017282f 	sll.w	$r15,$r1,$r10
1c008370:	38c00000 	0x38c00000
1c008374:	000000e0 	0x000000e0
1c008378:	02233c20 	slti	$r0,$r1,-1841(0x8cf)
1c00837c:	20382702 	ll.w	$r2,$r24,14372(0x3824)
1c008380:	8888f808 	0x8888f808
1c008384:	00007088 	0x00007088
1c008388:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c00838c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c008390:	080830c0 	0x080830c0
1c008394:	00380808 	0x00380808
1c008398:	20201807 	ll.w	$r7,$r0,8216(0x2018)
1c00839c:	00081020 	bytepick.w	$r0,$r1,$r4,0x0
1c0083a0:	0808f808 	0x0808f808
1c0083a4:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c0083a8:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c0083ac:	000f1020 	bytepick.d	$r0,$r1,$r4,0x6
1c0083b0:	8888f808 	0x8888f808
1c0083b4:	001008e8 	add.w	$r8,$r7,$r2
1c0083b8:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c0083bc:	00182023 	sra.w	$r3,$r1,$r8
1c0083c0:	8888f808 	0x8888f808
1c0083c4:	001008e8 	add.w	$r8,$r7,$r2
1c0083c8:	00203f20 	div.w	$r0,$r25,$r15
1c0083cc:	00000003 	0x00000003
1c0083d0:	080830c0 	0x080830c0
1c0083d4:	00003808 	revb.2w	$r8,$r0
1c0083d8:	20201807 	ll.w	$r7,$r0,8216(0x2018)
1c0083dc:	00021e22 	0x00021e22
1c0083e0:	0008f808 	bytepick.w	$r8,$r0,$r30,0x1
1c0083e4:	08f80800 	0x08f80800
1c0083e8:	01213f20 	0x01213f20
1c0083ec:	203f2101 	ll.w	$r1,$r8,16160(0x3f20)
1c0083f0:	f8080800 	0xf8080800
1c0083f4:	00000808 	0x00000808
1c0083f8:	3f202000 	0x3f202000
1c0083fc:	00002020 	clo.d	$r0,$r1
1c008400:	08080000 	0x08080000
1c008404:	000808f8 	bytepick.w	$r24,$r7,$r2,0x0
1c008408:	808080c0 	0x808080c0
1c00840c:	0000007f 	0x0000007f
1c008410:	c088f808 	0xc088f808
1c008414:	00081828 	bytepick.w	$r8,$r1,$r6,0x0
1c008418:	01203f20 	0x01203f20
1c00841c:	00203826 	div.w	$r6,$r1,$r14
1c008420:	0008f808 	bytepick.w	$r8,$r0,$r30,0x1
1c008424:	00000000 	0x00000000
1c008428:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c00842c:	00302020 	0x00302020
1c008430:	00f8f808 	bstrpick.d	$r8,$r0,0x38,0x3e
1c008434:	0008f8f8 	bytepick.w	$r24,$r7,$r30,0x1
1c008438:	3e013f20 	0x3e013f20
1c00843c:	00203f01 	div.w	$r1,$r24,$r15
1c008440:	c030f808 	0xc030f808
1c008444:	08f80800 	0x08f80800
1c008448:	00203f20 	div.w	$r0,$r25,$r15
1c00844c:	003f1807 	0x003f1807
1c008450:	080810e0 	0x080810e0
1c008454:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c008458:	2020100f 	ll.w	$r15,$r0,8208(0x2010)
1c00845c:	000f1020 	bytepick.d	$r0,$r1,$r4,0x6
1c008460:	0808f808 	0x0808f808
1c008464:	00f00808 	bstrpick.d	$r8,$r0,0x30,0x2
1c008468:	01213f20 	0x01213f20
1c00846c:	00000101 	0x00000101
1c008470:	080810e0 	0x080810e0
1c008474:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c008478:	2828100f 	ld.b	$r15,$r0,-1532(0xa04)
1c00847c:	004f5030 	0x004f5030
1c008480:	8888f808 	0x8888f808
1c008484:	00708888 	bstrpick.w	$r8,$r4,0x10,0x2
1c008488:	00203f20 	div.w	$r0,$r25,$r15
1c00848c:	20300c03 	ll.w	$r3,$r0,12300(0x300c)
1c008490:	08887000 	0x08887000
1c008494:	00380808 	0x00380808
1c008498:	21203800 	sc.w	$r0,$r0,8248(0x2038)
1c00849c:	001c2221 	mul.w	$r1,$r17,$r8
1c0084a0:	f8080818 	0xf8080818
1c0084a4:	00180808 	sra.w	$r8,$r0,$r2
1c0084a8:	3f200000 	0x3f200000
1c0084ac:	00000020 	0x00000020
1c0084b0:	0008f808 	bytepick.w	$r8,$r0,$r30,0x1
1c0084b4:	08f80800 	0x08f80800
1c0084b8:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c0084bc:	001f2020 	mulw.d.w	$r0,$r1,$r8
1c0084c0:	00887808 	bstrins.d	$r8,$r0,0x8,0x1e
1c0084c4:	0838c800 	0x0838c800
1c0084c8:	38070000 	0x38070000
1c0084cc:	0000010e 	0x0000010e
1c0084d0:	f800f808 	0xf800f808
1c0084d4:	0008f800 	bytepick.w	$r0,$r0,$r30,0x1
1c0084d8:	013e0300 	0x013e0300
1c0084dc:	0000033e 	0x0000033e
1c0084e0:	80681808 	0x80681808
1c0084e4:	08186880 	fmadd.s	$f0,$f4,$f26,$f16
1c0084e8:	032c3020 	lu52i.d	$r0,$r1,-1268(0xb0c)
1c0084ec:	20302c03 	ll.w	$r3,$r0,12332(0x302c)
1c0084f0:	00c83808 	bstrpick.d	$r8,$r0,0x8,0xe
1c0084f4:	000838c8 	bytepick.w	$r8,$r6,$r14,0x0
1c0084f8:	3f200000 	0x3f200000
1c0084fc:	00000020 	0x00000020
1c008500:	08080810 	0x08080810
1c008504:	000838c8 	bytepick.w	$r8,$r6,$r14,0x0
1c008508:	21263820 	sc.w	$r0,$r1,9784(0x2638)
1c00850c:	00182020 	sra.w	$r0,$r1,$r8
1c008510:	fe000000 	0xfe000000
1c008514:	00020202 	0x00020202
1c008518:	7f000000 	0x7f000000
1c00851c:	00404040 	0x00404040
1c008520:	c0380400 	0xc0380400
1c008524:	00000000 	0x00000000
1c008528:	01000000 	0x01000000
1c00852c:	00c03806 	bstrpick.d	$r6,$r0,0x0,0xe
1c008530:	02020200 	slti	$r0,$r16,128(0x80)
1c008534:	000000fe 	0x000000fe
1c008538:	40404000 	beqz	$r0,16448(0x4040) # 1c00c578 <_sidata+0x30f8>
1c00853c:	0000007f 	0x0000007f
1c008540:	02040000 	slti	$r0,$r0,256(0x100)
1c008544:	00000402 	0x00000402
	...
1c008558:	80808080 	0x80808080
1c00855c:	80808080 	0x80808080
1c008560:	04020200 	csrxchg	$r0,$r16,0x80
	...
1c008570:	80800000 	0x80800000
1c008574:	00000080 	0x00000080
1c008578:	24241900 	ldptr.w	$r0,$r8,9240(0x2418)
1c00857c:	00203f12 	div.w	$r18,$r24,$r15
1c008580:	8000f010 	0x8000f010
1c008584:	00000080 	0x00000080
1c008588:	20113f00 	ll.w	$r0,$r24,4412(0x113c)
1c00858c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c008590:	80000000 	0x80000000
1c008594:	00008080 	0x00008080
1c008598:	20110e00 	ll.w	$r0,$r16,4364(0x110c)
1c00859c:	00112020 	sub.w	$r0,$r1,$r8
1c0085a0:	80800000 	0x80800000
1c0085a4:	00f09080 	bstrpick.d	$r0,$r4,0x30,0x24
1c0085a8:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c0085ac:	203f1020 	ll.w	$r0,$r1,16144(0x3f10)
1c0085b0:	80800000 	0x80800000
1c0085b4:	00008080 	0x00008080
1c0085b8:	24241f00 	ldptr.w	$r0,$r24,9244(0x241c)
1c0085bc:	00172424 	sll.w	$r4,$r1,$r9
1c0085c0:	e0808000 	0xe0808000
1c0085c4:	00209090 	mod.w	$r16,$r4,$r4
1c0085c8:	3f202000 	0x3f202000
1c0085cc:	00002020 	clo.d	$r0,$r1
1c0085d0:	80800000 	0x80800000
1c0085d4:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0085d8:	94946b00 	0x94946b00
1c0085dc:	00609394 	bstrpick.w	$r20,$r28,0x0,0x4
1c0085e0:	8000f010 	0x8000f010
1c0085e4:	00008080 	0x00008080
1c0085e8:	00213f20 	div.wu	$r0,$r25,$r15
1c0085ec:	203f2000 	ll.w	$r0,$r0,16160(0x3f20)
1c0085f0:	98988000 	0x98988000
1c0085f4:	00000000 	0x00000000
1c0085f8:	3f202000 	0x3f202000
1c0085fc:	00002020 	clo.d	$r0,$r1
1c008600:	80000000 	0x80000000
1c008604:	00009898 	0x00009898
1c008608:	8080c000 	0x8080c000
1c00860c:	00007f80 	0x00007f80
1c008610:	0000f010 	0x0000f010
1c008614:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008618:	06243f20 	cacop	0x0,$r25,-1777(0x90f)
1c00861c:	00203029 	div.w	$r9,$r1,$r12
1c008620:	f8101000 	0xf8101000
1c008624:	00000000 	0x00000000
1c008628:	3f202000 	0x3f202000
1c00862c:	00002020 	clo.d	$r0,$r1
1c008630:	80808080 	0x80808080
1c008634:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008638:	00203f20 	div.w	$r0,$r25,$r15
1c00863c:	3f00203f 	0x3f00203f
1c008640:	80008080 	0x80008080
1c008644:	00008080 	0x00008080
1c008648:	00213f20 	div.wu	$r0,$r25,$r15
1c00864c:	203f2000 	ll.w	$r0,$r0,16160(0x3f20)
1c008650:	80800000 	0x80800000
1c008654:	00008080 	0x00008080
1c008658:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c00865c:	001f2020 	mulw.d.w	$r0,$r1,$r8
1c008660:	80008080 	0x80008080
1c008664:	00000080 	0x00000080
1c008668:	2091ff80 	ll.w	$r0,$r28,-28164(0x91fc)
1c00866c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c008670:	80000000 	0x80000000
1c008674:	00800080 	bstrins.d	$r0,$r4,0x0,0x0
1c008678:	20110e00 	ll.w	$r0,$r16,4364(0x110c)
1c00867c:	80ff9120 	0x80ff9120
1c008680:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008684:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008688:	213f2020 	sc.w	$r0,$r1,16160(0x3f20)
1c00868c:	00010020 	asrtle.d	$r1,$r0
1c008690:	80800000 	0x80800000
1c008694:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008698:	24243300 	ldptr.w	$r0,$r24,9264(0x2430)
1c00869c:	00192424 	srl.d	$r4,$r1,$r9
1c0086a0:	e0808000 	0xe0808000
1c0086a4:	00008080 	0x00008080
1c0086a8:	1f000000 	pcaddu18i	$r0,-524288(0x80000)
1c0086ac:	00102020 	add.w	$r0,$r1,$r8
1c0086b0:	00008080 	0x00008080
1c0086b4:	00808000 	bstrins.d	$r0,$r0,0x0,0x20
1c0086b8:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c0086bc:	203f1020 	ll.w	$r0,$r1,16144(0x3f10)
1c0086c0:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0086c4:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0086c8:	300c0300 	0x300c0300
1c0086cc:	0000030c 	0x0000030c
1c0086d0:	80008080 	0x80008080
1c0086d4:	80800080 	0x80800080
1c0086d8:	0c300e01 	0x0c300e01
1c0086dc:	01063807 	0x01063807
1c0086e0:	80808000 	0x80808000
1c0086e4:	00808000 	bstrins.d	$r0,$r0,0x0,0x20
1c0086e8:	0e312000 	0x0e312000
1c0086ec:	0020312e 	div.w	$r14,$r9,$r12
1c0086f0:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0086f4:	80808000 	0x80808000
1c0086f8:	78868100 	0x78868100
1c0086fc:	00010618 	0x00010618
1c008700:	80808000 	0x80808000
1c008704:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008708:	2c302100 	vld	$vr0,$r8,-1016(0xc08)
1c00870c:	00302122 	0x00302122
1c008710:	00000000 	0x00000000
1c008714:	0202fc00 	slti	$r0,$r0,191(0xbf)
1c008718:	00000000 	0x00000000
1c00871c:	40403e01 	beqz	$r16,278588(0x4403c) # 1c04c758 <_sidata+0x432d8>
1c008720:	00000000 	0x00000000
1c008724:	000000ff 	0x000000ff
1c008728:	00000000 	0x00000000
1c00872c:	000000ff 	0x000000ff
1c008730:	00fc0202 	bstrpick.d	$r2,$r16,0x3c,0x0
1c008734:	00000000 	0x00000000
1c008738:	013e4040 	0x013e4040
1c00873c:	00000000 	0x00000000
1c008740:	02010200 	slti	$r0,$r16,64(0x40)
1c008744:	00020402 	0x00020402
	...

1c008750 <tfont16>:
1c008750:	40baa4e7 	beqz	$r7,1882788(0x1cbaa4) # 1c1d41f4 <_sidata+0x1cad74>
1c008754:	42424240 	beqz	$r18,148032(0x24240) # 1c02c994 <_sidata+0x23514>
1c008758:	42c24242 	beqz	$r18,705088(0xac240) # 1c0b4998 <_sidata+0xab518>
1c00875c:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ac99c <_sidata+0xa351c>
1c008760:	20004040 	ll.w	$r0,$r2,64(0x40)
1c008764:	00060810 	alsl.wu	$r16,$r0,$r2,0x1
1c008768:	007f8040 	bstrpick.w	$r0,$r2,0x1f,0x0
1c00876c:	04020000 	csrrd	$r0,0x80
1c008770:	e6003008 	0xe6003008
1c008774:	0000be98 	0x0000be98
1c008778:	9292fe00 	0x9292fe00
1c00877c:	92929292 	0x92929292
1c008780:	0000fe92 	0x0000fe92
1c008784:	42400000 	beqz	$r0,147456(0x24000) # 1c02c784 <_sidata+0x23304>
1c008788:	7f405844 	0x7f405844
1c00878c:	7f404040 	0x7f404040
1c008790:	46485040 	bnez	$r2,149584(0x24850) # 1c02cfe0 <_sidata+0x23b60>
1c008794:	aee50040 	0xaee50040
1c008798:	040c109e 	csrxchg	$r30,$r4,0x304
1c00879c:	05641484 	0x05641484
1c0087a0:	0404f406 	csrrd	$r6,0x13d
1c0087a4:	0c140404 	fcmp.cun.s	$fcc4,$f0,$f1
1c0087a8:	84840400 	0x84840400
1c0087ac:	14244744 	lu12i.w	$r4,74298(0x1223a)
1c0087b0:	140c070c 	lu12i.w	$r12,24632(0x6038)
1c0087b4:	04844424 	csrwr	$r4,0x2111
1c0087b8:	8caae900 	0x8caae900
1c0087bc:	8282fa02 	0x8282fa02
1c0087c0:	204080fe 	ll.w	$r30,$r7,16512(0x4080)
1c0087c4:	4c434c50 	jirl	$r16,$r2,17228(0x434c)
1c0087c8:	00402050 	0x00402050
1c0087cc:	84481808 	0x84481808
1c0087d0:	44403f44 	bnez	$r26,1065020(0x10403c) # 1c10c80c <_sidata+0x10338c>
1c0087d4:	604e4158 	blt	$r10,$r24,20032(0x4e40) # 1c00d614 <_sidata+0x4194>
1c0087d8:	00404758 	0x00404758
1c0087dc:	10a9b8e6 	addu16i.d	$r6,$r7,10862(0x2a6e)
1c0087e0:	008c0260 	bstrins.d	$r0,$r19,0xc,0x0
1c0087e4:	9292fe00 	0x9292fe00
1c0087e8:	fe929292 	0xfe929292
1c0087ec:	04000000 	csrrd	$r0,0x0
1c0087f0:	40017e04 	beqz	$r16,1048956(0x10017c) # 1c10896c <_sidata+0xff4ec>
1c0087f4:	7e42427e 	0x7e42427e
1c0087f8:	42427e42 	beqz	$r18,672380(0xa427c) # 1c0aca74 <_sidata+0xa35f4>
1c0087fc:	e600407e 	0xe600407e
1c008800:	6010bfb9 	blt	$r29,$r25,4284(0x10bc) # 1c0098bc <_sidata+0x43c>
1c008804:	fe008c02 	0xfe008c02
1c008808:	92929292 	0x92929292
1c00880c:	00fe9292 	bstrpick.d	$r18,$r20,0x3e,0x24
1c008810:	04040000 	csrrd	$r0,0x100
1c008814:	4844017e 	bcnez	$fcc3,-506880(0x784400) # 1bf8cc14 <_start-0x733ec>
1c008818:	40407f50 	beqz	$r26,-4177796(0x40407c) # 1bc0c894 <_start-0x3f376c>
1c00881c:	4448507f 	bnez	$r3,-243632(0x7c4850) # 1bfcd06c <_start-0x32f94>
1c008820:	bae50040 	0xbae50040
1c008824:	fc0000a6 	0xfc0000a6
1c008828:	fc242424 	0xfc242424
1c00882c:	fc242625 	0xfc242625
1c008830:	04242424 	csrwr	$r4,0x909
1c008834:	8f304000 	0x8f304000
1c008838:	554c8480 	bl	33639556(0x2014c84) # 1e01d4bc <_sidata+0x201403c>
1c00883c:	55252525 	bl	76883236(0x4952524) # 2095ad60 <_sidata+0x49518e0>
1c008840:	8080804c 	0x8080804c
1c008844:	8985e500 	0x8985e500
1c008848:	44424040 	bnez	$r2,16960(0x4240) # 1c00ca88 <_sidata+0x3608>
1c00884c:	7f40c058 	0x7f40c058
1c008850:	4850c040 	bceqz	$fcc2,20672(0x50c0) # 1c00d910 <_sidata+0x4490>
1c008854:	00404046 	0x00404046
1c008858:	20408080 	ll.w	$r0,$r4,16512(0x4080)
1c00885c:	00000718 	0x00000718
1c008860:	40403f00 	beqz	$r24,16444(0x403c) # 1c00c89c <_sidata+0x341c>
1c008864:	00784040 	bstrins.w	$r0,$r2,0x18,0x10
1c008868:	00a785e7 	bstrins.d	$r7,$r15,0x27,0x21
1c00886c:	424242fe 	beqz	$r23,-376256(0x7a4240) # 1bfacaac <_start-0x53554>
1c008870:	a24200fe 	0xa24200fe
1c008874:	c2a2829e 	0xc2a2829e
1c008878:	800000be 	0x800000be
1c00887c:	2808086f 	ld.b	$r15,$r3,514(0x202)
1c008880:	2f0000cf 	0x2f0000cf
1c008884:	280808c8 	ld.b	$r8,$r6,514(0x202)
1c008888:	e50000cf 	0xe50000cf
1c00888c:	8000bc80 	0x8000bc80
1c008890:	0407f860 	csrxchg	$r0,$r3,0x1fe
1c008894:	bfa4a4e4 	0xbfa4a4e4
1c008898:	04e4a4a4 	csrxchg	$r4,$r5,0x3929
1c00889c:	00010000 	asrtle.d	$r0,$r0
1c0088a0:	4040ff00 	beqz	$r24,16636(0x40fc) # 1c00c99c <_sidata+0x351c>
1c0088a4:	4a4a4a7f 	0x4a4a4a7f
1c0088a8:	407f4a4a 	beqz	$r18,2654024(0x287f48) # 1c2907f0 <_sidata+0x287370>
1c0088ac:	84e20040 	0x84e20040
1c0088b0:	09090683 	0x09090683
1c0088b4:	040cf8e6 	csrxchg	$r6,$r7,0x33e
1c0088b8:	02020202 	slti	$r2,$r16,128(0x80)
1c0088bc:	001e0402 	mulh.d	$r2,$r0,$r1
1c0088c0:	00000000 	0x00000000
1c0088c4:	20301f07 	ll.w	$r7,$r24,12316(0x301c)
1c0088c8:	40404040 	beqz	$r2,16448(0x4040) # 1c00c908 <_sidata+0x3488>
1c0088cc:	00102040 	add.w	$r0,$r2,$r8
1c0088d0:	80a3e600 	0x80a3e600
1c0088d4:	ffd01010 	0xffd01010
1c0088d8:	50205090 	b	37757008(0x2402050) # 1e40a928 <_sidata+0x24014a8>
1c0088dc:	504c434c 	b	-47166400(0xd304c40) # 1930d51c <_start-0x2cf2ae4>
1c0088e0:	00404020 	0x00404020
1c0088e4:	ff000304 	0xff000304
1c0088e8:	58444100 	beq	$r8,$r0,17472(0x4440) # 1c00cd28 <_sidata+0x38a8>
1c0088ec:	58604e41 	beq	$r18,$r1,24652(0x604c) # 1c00e938 <_sidata+0x54b8>
1c0088f0:	00404047 	0x00404047
1c0088f4:	108bb5e6 	addu16i.d	$r6,$r15,8941(0x22ed)
1c0088f8:	008c0260 	bstrins.d	$r0,$r19,0xc,0x0
1c0088fc:	02f202fe 	addi.d	$r30,$r23,-896(0xc80)
1c008900:	00f800fe 	bstrpick.d	$r30,$r7,0x38,0x0
1c008904:	040000ff 	csrxchg	$r31,$r7,0x0
1c008908:	80017e04 	0x80017e04
1c00890c:	100f3047 	addu16i.d	$r7,$r2,972(0x3cc)
1c008910:	80470027 	0x80470027
1c008914:	e600007f 	0xe600007f
1c008918:	0404899c 	csrxchg	$r28,$r12,0x122
1c00891c:	3ce48404 	0x3ce48404
1c008920:	24242427 	ldptr.w	$r7,$r1,9252(0x2424)
1c008924:	0404e424 	csrwr	$r4,0x139
1c008928:	02040004 	slti	$r4,$r0,256(0x100)
1c00892c:	09ff0001 	0x09ff0001
1c008930:	49090909 	bcnez	$fcc0,2427144(0x250908) # 1c259238 <_sidata+0x24fdb8>
1c008934:	00007f89 	0x00007f89
1c008938:	bae40000 	0xbae40000
1c00893c:	000000ba 	0x000000ba
1c008940:	c0000000 	0xc0000000
1c008944:	0000c03f 	0x0000c03f
1c008948:	00000000 	0x00000000
1c00894c:	20408000 	ll.w	$r0,$r0,16512(0x4080)
1c008950:	00030c10 	0x00030c10
1c008954:	0c030000 	0x0c030000
1c008958:	80402010 	0x80402010
1c00895c:	a097e600 	0xa097e600
1c008960:	42424000 	beqz	$r0,148032(0x24240) # 1c02cba0 <_sidata+0x23720>
1c008964:	427ec242 	beqz	$r18,687808(0xa7ec0) # 1c0b0824 <_sidata+0xa73a4>
1c008968:	424242c2 	beqz	$r22,672320(0xa4240) # 1c0acba8 <_sidata+0xa3728>
1c00896c:	00004040 	revh.2w	$r0,$r2
1c008970:	10204080 	addu16i.d	$r0,$r4,2064(0x810)
1c008974:	0000030c 	0x0000030c
1c008978:	4040403f 	beqz	$r1,-245696(0x7c4040) # 1bfcc9b8 <_start-0x33648>
1c00897c:	00007040 	0x00007040
1c008980:	00b68ae7 	bstrins.d	$r7,$r23,0x36,0x22
1c008984:	ff003008 	0xff003008
1c008988:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00898c:	222020ff 	ll.d	$r31,$r7,8224(0x2020)
1c008990:	0400202c 	csrwr	$r12,0x8
1c008994:	ff010204 	0xff010204
1c008998:	0e304080 	0x0e304080
1c00899c:	20180601 	ll.w	$r1,$r16,6148(0x1804)
1c0089a0:	e6008040 	0xe6008040
1c0089a4:	04008180 	csrxchg	$r0,$r12,0x20
1c0089a8:	24448484 	ldptr.w	$r4,$r4,17540(0x4484)
1c0089ac:	24148f54 	ldptr.w	$r20,$r26,5260(0x148c)
1c0089b0:	04848444 	csrxchg	$r4,$r2,0x2121
1c0089b4:	39410000 	0x39410000
1c0089b8:	403c0000 	beqz	$r0,15360(0x3c00) # 1c00c5b8 <_sidata+0x3138>
1c0089bc:	404c4240 	beqz	$r18,19520(0x4c40) # 1c00d5fc <_sidata+0x417c>
1c0089c0:	09047040 	0x09047040
1c0089c4:	bde40031 	0xbde40031
1c0089c8:	60800093 	blt	$r4,$r19,32768(0x8000) # 1c0109c8 <_sidata+0x7548>
1c0089cc:	101007f8 	addu16i.d	$r24,$r31,1025(0x401)
1c0089d0:	d0ffd010 	0xd0ffd010
1c0089d4:	00101010 	add.w	$r16,$r0,$r4
1c0089d8:	00000100 	0x00000100
1c0089dc:	040810ff 	csrxchg	$r31,$r7,0x204
1c0089e0:	08ff080b 	0x08ff080b
1c0089e4:	1008040b 	addu16i.d	$r11,$r0,513(0x201)
1c0089e8:	00000000 	0x00000000

1c0089ec <tfont32>:
1c0089ec:	00be99e7 	bstrins.d	$r7,$r15,0x3e,0x26
1c0089f0:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c0089f4:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0089f8:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0089fc:	70f0f010 	vsrlr.h	$vr16,$vr0,$vr28
1c008a00:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008a04:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008a08:	10181010 	addu16i.d	$r16,$r0,1540(0x604)
	...
1c008a14:	f8fc0000 	0xf8fc0000
1c008a18:	08080808 	0x08080808
1c008a1c:	08080b0c 	0x08080b0c
1c008a20:	08080808 	0x08080808
1c008a24:	f8fc0808 	0xf8fc0808
	...
1c008a34:	ffff0000 	0xffff0000
1c008a38:	08080808 	0x08080808
1c008a3c:	08080808 	0x08080808
1c008a40:	08080808 	0x08080808
1c008a44:	ffff0808 	0xffff0808
	...
1c008a54:	3f7f0000 	0x3f7f0000
1c008a58:	08080808 	0x08080808
1c008a5c:	08080808 	0x08080808
1c008a60:	08080808 	0x08080808
1c008a64:	3f7f0808 	0x3f7f0808
1c008a68:	00000000 	0x00000000
1c008a6c:	e7000000 	0xe7000000
1c008a70:	000091a7 	0x000091a7
1c008a74:	20404040 	ll.w	$r0,$r2,16448(0x4040)
1c008a78:	e0e02020 	0xe0e02020
1c008a7c:	18181030 	pcaddi	$r16,49281(0xc081)
1c008a80:	80000000 	0x80000000
1c008a84:	00000080 	0x00000080
1c008a88:	f8fc0000 	0xf8fc0000
1c008a8c:	00000008 	0x00000008
1c008a90:	00000000 	0x00000000
1c008a94:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008a98:	ffff9010 	0xffff9010
1c008a9c:	18101010 	pcaddi	$r16,32896(0x8080)
1c008aa0:	c0000010 	0xc0000010
1c008aa4:	00060781 	alsl.wu	$r1,$r28,$r1,0x1
1c008aa8:	ffff0000 	0xffff0000
	...
1c008ab4:	18204080 	pcaddi	$r0,66052(0x10204)
1c008ab8:	ffff030e 	0xffff030e
1c008abc:	5e060301 	bne	$r24,$r1,-129536(0x20600) # 1bfe90bc <_start-0x16f44>
1c008ac0:	20202040 	ll.w	$r0,$r2,8224(0x2020)
1c008ac4:	10102321 	addu16i.d	$r1,$r25,1032(0x408)
1c008ac8:	ffff1010 	0xffff1010
1c008acc:	0c0c0808 	0x0c0c0808
1c008ad0:	01000000 	0x01000000
1c008ad4:	00000000 	0x00000000
1c008ad8:	3f7f0000 	0x3f7f0000
	...
1c008ae8:	3f7f0000 	0x3f7f0000
1c008aec:	00000000 	0x00000000
1c008af0:	8de80000 	0x8de80000
1c008af4:	000000a3 	0x000000a3
1c008af8:	80808080 	0x80808080
1c008afc:	80808080 	0x80808080
1c008b00:	8088f8fc 	0x8088f8fc
1c008b04:	80808080 	0x80808080
1c008b08:	8088f8fc 	0x8088f8fc
1c008b0c:	e0c08080 	0xe0c08080
1c008b10:	000080c0 	0x000080c0
1c008b14:	00000000 	0x00000000
1c008b18:	10f8c080 	addu16i.d	$r0,$r4,15920(0x3e30)
1c008b1c:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008b20:	10101717 	addu16i.d	$r23,$r24,1029(0x405)
1c008b24:	1050f0f0 	addu16i.d	$r16,$r7,5180(0x143c)
1c008b28:	10101317 	addu16i.d	$r23,$r24,1028(0x404)
1c008b2c:	f0d01010 	0xf0d01010
1c008b30:	00001038 	clo.w	$r24,$r1
1c008b34:	00000000 	0x00000000
1c008b38:	02020200 	slti	$r0,$r16,128(0x80)
1c008b3c:	c2820202 	0xc2820202
1c008b40:	061e3a62 	cacop	0x2,$r19,1934(0x78e)
1c008b44:	0e02ffff 	0x0e02ffff
1c008b48:	82c26212 	0x82c26212
1c008b4c:	03020282 	lu52i.d	$r2,$r20,128(0x80)
1c008b50:	00000203 	0x00000203
1c008b54:	10000000 	addu16i.d	$r0,$r0,0
1c008b58:	06040808 	cacop	0x8,$r0,258(0x102)
1c008b5c:	00010102 	0x00010102
1c008b60:	00000000 	0x00000000
1c008b64:	00003f7f 	revb.d	$r31,$r27
1c008b68:	01000000 	0x01000000
1c008b6c:	0e060303 	0x0e060303
1c008b70:	0004040e 	alsl.w	$r14,$r0,$r1,0x1
1c008b74:	9b88e500 	0x9b88e500
1c008b78:	00000000 	0x00000000
1c008b7c:	c0000000 	0xc0000000
1c008b80:	28183cf0 	ld.b	$r16,$r7,1551(0x60f)
1c008b84:	80c04060 	0x80c04060
	...
1c008b90:	f8000000 	0xf8000000
1c008b94:	000000f8 	0x000000f8
1c008b98:	40800000 	beqz	$r0,32768(0x8000) # 1c010b98 <_sidata+0x7718>
1c008b9c:	23e6f830 	sc.d	$r16,$r1,-6408(0xe6f8)
1c008ba0:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008ba4:	23f0e020 	sc.d	$r0,$r1,-3872(0xf0e0)
1c008ba8:	00000207 	0x00000207
1c008bac:	0002ff00 	0x0002ff00
1c008bb0:	ff000000 	0xff000000
1c008bb4:	000000ff 	0x000000ff
1c008bb8:	00000100 	0x00000100
1c008bbc:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
1c008bc0:	60200000 	blt	$r0,$r0,8192(0x2000) # 1c00abc0 <_sidata+0x1740>
1c008bc4:	001f3f60 	mulw.d.w	$r0,$r27,$r15
1c008bc8:	00008000 	0x00008000
1c008bcc:	00007f00 	0x00007f00
1c008bd0:	ff000000 	0xff000000
1c008bd4:	000000ff 	0x000000ff
1c008bd8:	00000000 	0x00000000
1c008bdc:	303f0700 	0x303f0700
1c008be0:	30303030 	0x30303030
1c008be4:	30303030 	0x30303030
1c008be8:	00103f38 	add.w	$r24,$r25,$r15
1c008bec:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c008bf0:	3f703030 	0x3f703030
1c008bf4:	0000001f 	0x0000001f
1c008bf8:	0088bcef 	bstrins.d	$r15,$r7,0x8,0x2f
	...
1c008c10:	40800000 	beqz	$r0,32768(0x8000) # 1c010c10 <_sidata+0x7790>
1c008c14:	00102040 	add.w	$r0,$r2,$r8
	...
1c008c2c:	1cf00000 	pcaddu12i	$r0,491520(0x78000)
1c008c30:	00000306 	0x00000306
	...
1c008c4c:	701f0000 	vaddwev.d.w	$vr0,$vr0,$vr0
1c008c50:	000000c0 	0x000000c0
	...
1c008c70:	04020100 	csrxchg	$r0,$r8,0x80
1c008c74:	0010080c 	add.w	$r12,$r0,$r2
1c008c78:	e5000000 	0xe5000000
1c008c7c:	0000978c 	0x0000978c
	...
1c008c88:	08f8fc00 	0x08f8fc00
1c008c8c:	00000000 	0x00000000
1c008c90:	0008f8fc 	bytepick.w	$r28,$r7,$r30,0x1
	...
1c008ca0:	08080808 	0x08080808
1c008ca4:	08080808 	0x08080808
1c008ca8:	00ffff08 	bstrpick.d	$r8,$r24,0x3f,0x3f
1c008cac:	00000000 	0x00000000
1c008cb0:	4040ffff 	beqz	$r31,-245508(0x7c40fc) # 1bfccdac <_start-0x33254>
1c008cb4:	18103020 	pcaddi	$r0,33153(0x8181)
1c008cb8:	00040e0c 	alsl.w	$r12,$r16,$r3,0x1
	...
1c008cc4:	80000000 	0x80000000
1c008cc8:	00ffff80 	bstrpick.d	$r0,$r28,0x3f,0x3f
1c008ccc:	00000000 	0x00000000
1c008cd0:	0000ffff 	0x0000ffff
1c008cd4:	00000000 	0x00000000
1c008cd8:	00c00000 	bstrpick.d	$r0,$r0,0x0,0x0
1c008cdc:	00000000 	0x00000000
1c008ce0:	03060606 	lu52i.d	$r6,$r16,385(0x181)
1c008ce4:	00010103 	0x00010103
1c008ce8:	003f7f00 	0x003f7f00
1c008cec:	00000000 	0x00000000
1c008cf0:	30303f1f 	0x30303f1f
1c008cf4:	30303030 	0x30303030
1c008cf8:	183f3830 	pcaddi	$r16,129473(0x1f9c1)
1c008cfc:	bae40000 	0xbae40000
1c008d00:	800000ac 	0x800000ac
1c008d04:	80808080 	0x80808080
1c008d08:	80808080 	0x80808080
1c008d0c:	8c808080 	0x8c808080
1c008d10:	80b0f898 	0x80b0f898
1c008d14:	80808080 	0x80808080
1c008d18:	c0808080 	0xc0808080
1c008d1c:	0080c0e0 	bstrins.d	$r0,$r7,0x0,0x30
	...
1c008d28:	08f8f800 	0x08f8f800
1c008d2c:	08080808 	0x08080808
1c008d30:	08080808 	0x08080808
1c008d34:	f8080808 	0xf8080808
1c008d38:	000008fc 	0x000008fc
	...
1c008d48:	e4cf0f00 	0xe4cf0f00
1c008d4c:	04040444 	csrxchg	$r4,$r2,0x101
1c008d50:	0404fcfc 	csrxchg	$r28,$r7,0x13f
1c008d54:	cf442404 	0xcf442404
1c008d58:	0000008f 	0x0000008f
1c008d5c:	00000000 	0x00000000
1c008d60:	20000000 	ll.w	$r0,$r0,0
1c008d64:	04081010 	csrrd	$r16,0x204
1c008d68:	00010306 	0x00010306
1c008d6c:	70301010 	vsubwev.h.bu	$vr16,$vr0,$vr4
1c008d70:	00003f3f 	revb.d	$r31,$r25
1c008d74:	00000000 	0x00000000
1c008d78:	1e0e0301 	pcaddu18i	$r1,28696(0x7018)
1c008d7c:	00000018 	0x00000018
1c008d80:	89bcef00 	0x89bcef00
1c008d84:	00000000 	0x00000000
1c008d88:	20100800 	ll.w	$r0,$r0,4104(0x1008)
1c008d8c:	0080c060 	bstrins.d	$r0,$r3,0x0,0x30
	...
1c008dac:	06010000 	cacop	0x0,$r0,64(0x40)
1c008db0:	0000f03c 	0x0000f03c
	...
1c008dcc:	c0800000 	0xc0800000
1c008dd0:	00000f78 	0x00000f78
	...
1c008de8:	0c081000 	0x0c081000
1c008dec:	00010306 	0x00010306
	...
1c008e04:	0091a7e7 	bstrins.d	$r7,$r31,0x11,0x29
1c008e08:	40404000 	beqz	$r0,16448(0x4040) # 1c00ce48 <_sidata+0x39c8>
1c008e0c:	e0202020 	0xe0202020
1c008e10:	181030e0 	pcaddi	$r0,33159(0x8187)
1c008e14:	00000018 	0x00000018
1c008e18:	00008080 	0x00008080
1c008e1c:	fc000000 	0xfc000000
1c008e20:	000008f8 	0x000008f8
1c008e24:	00000000 	0x00000000
1c008e28:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c008e2c:	ff901010 	0xff901010
1c008e30:	101010ff 	addu16i.d	$r31,$r7,1028(0x404)
1c008e34:	00001018 	clo.w	$r24,$r0
1c008e38:	060781c0 	cacop	0x0,$r14,480(0x1e0)
1c008e3c:	ff000000 	0xff000000
1c008e40:	000000ff 	0x000000ff
1c008e44:	00000000 	0x00000000
1c008e48:	20408000 	ll.w	$r0,$r0,16512(0x4080)
1c008e4c:	ff030e18 	0xff030e18
1c008e50:	060301ff 	cacop	0x1f,$r15,192(0xc0)
1c008e54:	2020405e 	ll.w	$r30,$r2,8256(0x2040)
1c008e58:	10232120 	addu16i.d	$r0,$r9,2248(0x8c8)
1c008e5c:	ff101010 	0xff101010
1c008e60:	0c0808ff 	0x0c0808ff
1c008e64:	0000000c 	0x0000000c
1c008e68:	00000001 	0x00000001
1c008e6c:	7f000000 	0x7f000000
1c008e70:	0000003f 	0x0000003f
	...
1c008e7c:	7f000000 	0x7f000000
1c008e80:	0000003f 	0x0000003f
1c008e84:	e6000000 	0xe6000000
1c008e88:	0000808a 	0x0000808a
1c008e8c:	00000000 	0x00000000
1c008e90:	08f8fc00 	0x08f8fc00
	...
1c008e9c:	f8fc0000 	0xf8fc0000
1c008ea0:	00000008 	0x00000008
	...
1c008eac:	02020202 	slti	$r2,$r16,128(0x80)
1c008eb0:	02ffff02 	addi.d	$r2,$r24,-1(0xfff)
1c008eb4:	42438382 	beqz	$r28,672640(0xa4380) # 1c0ad234 <_sidata+0xa3db4>
1c008eb8:	82828282 	0x82828282
1c008ebc:	ffff8282 	0xffff8282
1c008ec0:	82828282 	0x82828282
1c008ec4:	020383c2 	slti	$r2,$r30,224(0xe0)
1c008ec8:	00000000 	0x00000000
1c008ecc:	06060c0c 	cacop	0xc,$r0,387(0x183)
1c008ed0:	01ffff02 	0x01ffff02
1c008ed4:	00000000 	0x00000000
1c008ed8:	1c030000 	pcaddu12i	$r0,6144(0x1800)
1c008edc:	8000c070 	0x8000c070
1c008ee0:	0f3c70c0 	0x0f3c70c0
1c008ee4:	00000003 	0x00000003
1c008ee8:	00000000 	0x00000000
1c008eec:	30101000 	vldrepl.d	$vr0,$r0,32(0x20)
1c008ef0:	003f3f70 	0x003f3f70
1c008ef4:	20204040 	ll.w	$r0,$r2,8256(0x2040)
1c008ef8:	08181020 	fmadd.s	$f0,$f1,$f4,$f16
1c008efc:	0703060c 	0x0703060c
1c008f00:	38180c0f 	stx.w	$r15,$r0,$r3
1c008f04:	20303030 	ll.w	$r16,$r1,12336(0x3030)
1c008f08:	8fe50000 	0x8fe50000
1c008f0c:	00000091 	0x00000091
1c008f10:	f0800000 	0xf0800000
1c008f14:	00000070 	0x00000070
1c008f18:	18fcc000 	pcaddi	$r0,517632(0x7e600)
1c008f1c:	00000000 	0x00000000
1c008f20:	70100800 	0x70100800
1c008f24:	0000c0e0 	0x0000c0e0
	...
1c008f30:	05070e04 	0x05070e04
1c008f34:	84040404 	0x84040404
1c008f38:	8487fff4 	0x8487fff4
1c008f3c:	84848484 	0x84848484
1c008f40:	84848484 	0x84848484
1c008f44:	0484c584 	csrxchg	$r4,$r12,0x2131
1c008f48:	00040606 	alsl.w	$r6,$r16,$r1,0x1
	...
1c008f54:	0f3ce080 	0x0f3ce080
1c008f58:	06010003 	cacop	0x3,$r0,64(0x40)
1c008f5c:	80e03018 	0x80e03018
1c008f60:	1e3860c0 	pcaddu18i	$r0,115462(0x1c306)
1c008f64:	00000307 	0x00000307
1c008f68:	00000000 	0x00000000
1c008f6c:	20000000 	ll.w	$r0,$r0,0
1c008f70:	03040810 	lu52i.d	$r16,$r0,258(0x102)
1c008f74:	20204041 	ll.w	$r1,$r2,8256(0x2040)
1c008f78:	08181020 	fmadd.s	$f0,$f1,$f4,$f16
1c008f7c:	0303060c 	lu52i.d	$r12,$r16,193(0xc1)
1c008f80:	0c060703 	0x0c060703
1c008f84:	3038181c 	0x3038181c
1c008f88:	00103030 	add.w	$r16,$r1,$r12
1c008f8c:	95b1e500 	0x95b1e500
1c008f90:	00000000 	0x00000000
1c008f94:	08f80400 	0x08f80400
1c008f98:	08080808 	0x08080808
1c008f9c:	08080808 	0x08080808
1c008fa0:	08080808 	0x08080808
1c008fa4:	08080808 	0x08080808
1c008fa8:	08f8fc08 	0x08f8fc08
	...
1c008fb4:	21ff0000 	sc.w	$r0,$r0,-256(0xff00)
1c008fb8:	21212121 	sc.w	$r1,$r9,8480(0x2120)
1c008fbc:	21fdff21 	sc.w	$r1,$r25,-516(0xfdfc)
1c008fc0:	21212121 	sc.w	$r1,$r9,8480(0x2120)
1c008fc4:	2121fdff 	sc.w	$r31,$r15,8700(0x21fc)
1c008fc8:	00233321 	div.du	$r1,$r25,$r12
	...
1c008fd4:	043fff00 	csrxchg	$r0,$r24,0xfff
1c008fd8:	fc040404 	0xfc040404
1c008fdc:	040707fc 	csrxchg	$r28,$r31,0x1c1
1c008fe0:	04c4740c 	csrrd	$r12,0x311d
1c008fe4:	64448707 	bge	$r24,$r7,17540(0x4484) # 1c00d468 <_sidata+0x3fe8>
1c008fe8:	06062434 	cacop	0x14,$r1,393(0x189)
1c008fec:	00000004 	0x00000004
1c008ff0:	18204000 	pcaddi	$r0,66048(0x10200)
1c008ff4:	00000107 	0x00000107
1c008ff8:	3f000000 	0x3f000000
1c008ffc:	0818103f 	fmadd.s	$f31,$f1,$f4,$f16
1c009000:	03000004 	lu52i.d	$r4,$r0,0
1c009004:	180c0607 	pcaddi	$r7,24624(0x6030)
1c009008:	30383818 	0x30383818
1c00900c:	00001010 	clo.w	$r16,$r0
1c009010:	00899ce6 	bstrins.d	$r6,$r7,0x9,0x27
1c009014:	80808000 	0x80808000
1c009018:	80808080 	0x80808080
1c00901c:	80808080 	0x80808080
1c009020:	88b8fce0 	0x88b8fce0
1c009024:	80808080 	0x80808080
1c009028:	80808080 	0x80808080
1c00902c:	c0e0c080 	0xc0e0c080
1c009030:	00000080 	0x00000080
1c009034:	00000000 	0x00000000
1c009038:	c0800000 	0xc0800000
1c00903c:	171cf8e0 	lu32i.d	$r0,-464953(0x8e7c7)
1c009040:	10101013 	addu16i.d	$r19,$r0,1028(0x404)
1c009044:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c009048:	10f81010 	addu16i.d	$r16,$r0,15876(0x3e04)
	...
1c009054:	04081000 	csrrd	$r0,0x204
1c009058:	00010306 	0x00010306
1c00905c:	4242ffff 	beqz	$r31,-113924(0x7e42fc) # 1bfed358 <_start-0x12ca8>
1c009060:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ad2a0 <_sidata+0xa3e20>
1c009064:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ad2a4 <_sidata+0xa3e24>
1c009068:	00ff4242 	bstrpick.d	$r2,$r18,0x3f,0x10
	...
1c00907c:	00003f7f 	revb.d	$r31,$r27
1c009080:	00000000 	0x00000000
1c009084:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c009088:	003f7030 	0x003f7030
1c00908c:	00000000 	0x00000000
1c009090:	e9000000 	0xe9000000
1c009094:	00009099 	0x00009099
1c009098:	10f00800 	addu16i.d	$r0,$r0,15362(0x3c02)
1c00909c:	f0101010 	0xf0101010
1c0090a0:	00001078 	clo.w	$r24,$r3
1c0090a4:	1010f0f8 	addu16i.d	$r24,$r7,1084(0x43c)
1c0090a8:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0090ac:	f8101010 	0xf8101010
1c0090b0:	00000010 	0x00000010
1c0090b4:	00000000 	0x00000000
1c0090b8:	00ff0000 	bstrpick.d	$r0,$r0,0x3f,0x0
1c0090bc:	c33e0000 	0xc33e0000
1c0090c0:	00000000 	0x00000000
1c0090c4:	8484ffff 	0x8484ffff
1c0090c8:	84848484 	0x84848484
1c0090cc:	ff848484 	0xff848484
	...
1c0090d8:	00ff0000 	bstrpick.d	$r0,$r0,0x3f,0x0
1c0090dc:	c0c04000 	0xc0c04000
1c0090e0:	00007eff 	0x00007eff
1c0090e4:	0000ffff 	0x0000ffff
1c0090e8:	c0701e01 	0xc0701e01
1c0090ec:	0d1030a0 	vbitsel.v	$vr0,$vr5,$vr12,$vr0
1c0090f0:	0000040e 	0x0000040e
1c0090f4:	00000000 	0x00000000
1c0090f8:	007f0000 	bstrins.w	$r0,$r0,0x1f,0x0
1c0090fc:	00010000 	asrtle.d	$r0,$r0
1c009100:	00000000 	0x00000000
1c009104:	08183f1f 	fmadd.s	$f31,$f24,$f15,$f16
1c009108:	01020204 	0x01020204
1c00910c:	1c0e0703 	pcaddu12i	$r3,28728(0x7038)
1c009110:	00183818 	sra.w	$r24,$r0,$r14
1c009114:	85e50000 	0x85e50000
1c009118:	000000ac 	0x000000ac
1c00911c:	00000000 	0x00000000
1c009120:	80000000 	0x80000000
1c009124:	001078e0 	add.w	$r0,$r7,$r30
1c009128:	1c000000 	pcaddu12i	$r0,0
1c00912c:	000080e0 	0x000080e0
	...
1c00913c:	c0800000 	0xc0800000
1c009140:	070e3860 	0x070e3860
1c009144:	00000001 	0x00000001
1c009148:	0080c0e0 	bstrins.d	$r0,$r7,0x0,0x30
1c00914c:	1c0e0300 	pcaddu12i	$r0,28696(0x7018)
1c009150:	c0c0e070 	0xc0c0e070
1c009154:	00000080 	0x00000080
1c009158:	04000000 	csrrd	$r0,0x0
1c00915c:	00010302 	0x00010302
1c009160:	c0000000 	0xc0000000
1c009164:	071c3860 	0x071c3860
1c009168:	00000103 	0x00000103
1c00916c:	0080c020 	bstrins.d	$r0,$r1,0x0,0x30
1c009170:	03010000 	lu52i.d	$r0,$r0,64(0x40)
1c009174:	00010103 	0x00010103
1c009178:	00000000 	0x00000000
1c00917c:	38080000 	ldx.w	$r0,$r0,$r0
1c009180:	191b1e3c 	pcaddi	$r28,-468751(0x8d8f1)
1c009184:	08081818 	0x08081818
1c009188:	08080808 	0x08080808
1c00918c:	0f090808 	0x0f090808
1c009190:	00307c1e 	0x00307c1e
1c009194:	00000000 	0x00000000
1c009198:	b88fe500 	0xb88fe500
1c00919c:	00000000 	0x00000000
1c0091a0:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c0091a4:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0091a8:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0091ac:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0091b0:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0091b4:	00f0f810 	bstrpick.d	$r16,$r0,0x30,0x3e
1c0091b8:	00000000 	0x00000000
1c0091bc:	04000000 	csrrd	$r0,0x0
1c0091c0:	84c40404 	0x84c40404
1c0091c4:	84848484 	0x84848484
1c0091c8:	84848484 	0x84848484
1c0091cc:	0684c484 	0x0684c484
1c0091d0:	00000406 	0x00000406
1c0091d4:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
	...
1c0091e0:	ffff0000 	0xffff0000
1c0091e4:	40404040 	beqz	$r2,16448(0x4040) # 1c00d224 <_sidata+0x3da4>
1c0091e8:	40404040 	beqz	$r2,16448(0x4040) # 1c00d228 <_sidata+0x3da8>
1c0091ec:	0000ff40 	0x0000ff40
1c0091f0:	00000000 	0x00000000
1c0091f4:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
	...
1c009200:	01030000 	fsub.d	$f0,$f0,$f0
	...
1c00920c:	00010100 	asrtle.d	$r8,$r0
1c009210:	30101010 	vldrepl.d	$vr16,$r0,32(0x20)
1c009214:	000f3f70 	bytepick.d	$r16,$r27,$r15,0x6
1c009218:	00000000 	0x00000000
1c00921c:	00be98e6 	bstrins.d	$r6,$r7,0x3e,0x26
1c009220:	00000000 	0x00000000
1c009224:	f0080000 	0xf0080000
1c009228:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c00922c:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c009230:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c009234:	f0f81010 	0xf0f81010
	...
1c009244:	ff000000 	0xff000000
1c009248:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ad488 <_sidata+0xa4008>
1c00924c:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ad48c <_sidata+0xa400c>
1c009250:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ad490 <_sidata+0xa4010>
1c009254:	ffff4242 	0xffff4242
	...
1c009260:	08000000 	0x08000000
1c009264:	c0e17030 	0xc0e17030
1c009268:	fe000000 	0xfe000000
1c00926c:	000000fe 	0x000000fe
1c009270:	00fefe00 	bstrpick.d	$r0,$r16,0x3e,0x3f
1c009274:	60c08000 	blt	$r0,$r0,49280(0xc080) # 1c0152f4 <_sidata+0xbe74>
1c009278:	00081c38 	bytepick.w	$r24,$r1,$r7,0x0
1c00927c:	00000000 	0x00000000
1c009280:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c009284:	13111010 	addu16i.d	$r16,$r0,-15292(0xc444)
1c009288:	1f101010 	pcaddu18i	$r16,-491392(0x88080)
1c00928c:	1010101f 	addu16i.d	$r31,$r0,1028(0x404)
1c009290:	141f1f10 	lu12i.w	$r16,63736(0xf8f8)
1c009294:	10101112 	addu16i.d	$r18,$r8,1028(0x404)
1c009298:	10181810 	addu16i.d	$r16,$r0,1542(0x606)
1c00929c:	e7000000 	0xe7000000
1c0092a0:	0000baa4 	0x0000baa4
1c0092a4:	00000000 	0x00000000
1c0092a8:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0092ac:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0092b0:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0092b4:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0092b8:	30382020 	0x30382020
1c0092bc:	00000020 	0x00000020
1c0092c0:	00000000 	0x00000000
1c0092c4:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0092c8:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0092cc:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0092d0:	20e0e020 	ll.w	$r0,$r1,-7968(0xe0e0)
1c0092d4:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0092d8:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0092dc:	20303020 	ll.w	$r0,$r1,12336(0x3030)
1c0092e0:	00000000 	0x00000000
1c0092e4:	80000000 	0x80000000
1c0092e8:	1e3c70c0 	pcaddu18i	$r0,123782(0x1e386)
1c0092ec:	00000406 	0x00000406
1c0092f0:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
1c0092f4:	04020000 	csrrd	$r0,0x80
1c0092f8:	e0701808 	0xe0701808
1c0092fc:	000080c0 	0x000080c0
1c009300:	00000000 	0x00000000
1c009304:	01030408 	fsub.d	$f8,$f0,$f1
1c009308:	08000000 	0x08000000
1c00930c:	30101008 	vldrepl.d	$vr8,$r0,32(0x20)
1c009310:	001f3f70 	mulw.d.w	$r16,$r27,$r15
	...
1c00931c:	00030701 	0x00030701
1c009320:	aee50000 	0xaee50000
1c009324:	0000009e 	0x0000009e
1c009328:	00800000 	bstrins.d	$r0,$r0,0x0,0x0
1c00932c:	00000000 	0x00000000
1c009330:	04000000 	csrrd	$r0,0x0
1c009334:	0070f818 	bstrpick.w	$r24,$r0,0x10,0x1e
	...
1c009340:	00000080 	0x00000080
1c009344:	00000000 	0x00000000
1c009348:	810f1c18 	0x810f1c18
1c00934c:	09010101 	0x09010101
1c009350:	01713919 	0x01713919
1c009354:	fdff0101 	0xfdff0101
1c009358:	01010105 	fadd.d	$f5,$f8,$f0
1c00935c:	07090101 	0x07090101
1c009360:	00020307 	0x00020307
1c009364:	10000000 	addu16i.d	$r0,$r0,0
1c009368:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c00936c:	1e171311 	pcaddu18i	$r17,47256(0xb898)
1c009370:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c009374:	93bffcd0 	0x93bffcd0
1c009378:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c00937c:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c009380:	00101818 	add.w	$r24,$r0,$r6
1c009384:	40000000 	beqz	$r0,0 # 1c009384 <tfont32+0x998>
1c009388:	20404040 	ll.w	$r0,$r2,16448(0x4040)
1c00938c:	10102020 	addu16i.d	$r0,$r1,1032(0x408)
1c009390:	070e0c18 	0x070e0c18
1c009394:	01000003 	0x01000003
1c009398:	06020301 	cacop	0x1,$r24,128(0x80)
1c00939c:	383c1c0e 	fstx.d	$f14,$r0,$r7
1c0093a0:	00000030 	0x00000030
1c0093a4:	8caae900 	0x8caae900
1c0093a8:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c0093ac:	10109090 	addu16i.d	$r16,$r4,1060(0x424)
1c0093b0:	10f81010 	addu16i.d	$r16,$r0,15876(0x3e04)
1c0093b4:	00000000 	0x00000000
1c0093b8:	f0800000 	0xf0800000
1c0093bc:	80e8183c 	0x80e8183c
	...
1c0093c8:	80000000 	0x80000000
1c0093cc:	00001fff 	ctz.w	$r31,$r31
1c0093d0:	003fff00 	0x003fff00
1c0093d4:	50204080 	b	33562688(0x2002040) # 1e00b414 <_sidata+0x2001f94>
1c0093d8:	4043474c 	beqz	$r26,3162948(0x304344) # 1c30d71c <_sidata+0x30429c>
1c0093dc:	43404040 	beqz	$r2,213056(0x34040) # 1c03d41c <_sidata+0x33f9c>
1c0093e0:	70784c66 	0x70784c66
1c0093e4:	00202070 	div.w	$r16,$r3,$r8
1c0093e8:	c1c14000 	0xc1c14000
1c0093ec:	21214143 	sc.w	$r3,$r10,8512(0x2140)
1c0093f0:	ff810121 	0xff810121
1c0093f4:	1c00000f 	pcaddu12i	$r15,0
1c0093f8:	0c02c0f0 	0x0c02c0f0
1c0093fc:	0000e0f8 	0x0000e0f8
1c009400:	061f7cc0 	cacop	0x0,$r6,2015(0x7df)
	...
1c00940c:	18080800 	pcaddi	$r0,16448(0x4040)
1c009410:	070f1838 	0x070f1838
1c009414:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c009418:	10101113 	addu16i.d	$r19,$r8,1028(0x404)
1c00941c:	1e101011 	pcaddu18i	$r17,32896(0x8080)
1c009420:	18101013 	pcaddi	$r19,32896(0x8080)
1c009424:	00001018 	clo.w	$r24,$r0
1c009428:	64252525 	bge	$r9,$r5,9508(0x2524) # 1c00b94c <_sidata+0x24cc>
1c00942c:	00000064 	0x00000064
1c009430:	636f6c43 	blt	$r2,$r3,-37012(0x36f6c) # 1c00039c <cpu_wait+0x2f0>
1c009434:	0000006b 	0x0000006b
1c009438:	0000003a 	0x0000003a
1c00943c:	0a0d5441 	0x0a0d5441
1c009440:	00000000 	0x00000000
1c009444:	432b5441 	beqz	$r2,469844(0x72b54) # 1c07bf98 <_sidata+0x72b18>
1c009448:	0a0d5153 	0x0a0d5153
1c00944c:	00000000 	0x00000000
1c009450:	646f6f67 	bge	$r27,$r7,28524(0x6f6c) # 1c0103bc <_sidata+0x6f3c>
1c009454:	00000000 	0x00000000
1c009458:	20646162 	ll.w	$r2,$r11,25696(0x6460)
1c00945c:	00766e65 	bstrins.w	$r5,$r19,0x16,0x1b
1c009460:	74736944 	xvmin.w	$xr4,$xr10,$xr26
1c009464:	3425203a 	0x3425203a
1c009468:	6d6d2064 	bgeu	$r3,$r4,93472(0x16d20) # 1c020188 <_sidata+0x16d08>
1c00946c:	00000000 	0x00000000
1c009470:	74736944 	xvmin.w	$xr4,$xr10,$xr26
1c009474:	6425203a 	bge	$r1,$r26,9504(0x2520) # 1c00b994 <_sidata+0x2514>
1c009478:	0a6d6d20 	xvfmsub.d	$xr0,$xr9,$xr27,$xr26
1c00947c:	00000000 	0x00000000

Disassembly of section .data:

80001000 <_sdata>:
_sdata():
80001000:	00000000 	0x00000000
80001004:	1c0075e9 	pcaddu12i	$r9,943(0x3af)
80001008:	80000038 	0x80000038
8000100c:	80000068 	0x80000068
80001010:	80001054 	0x80001054
80001014:	80000030 	0x80000030
80001018:	80001050 	0x80001050
8000101c:	80001044 	0x80001044
80001020:	80000014 	0x80000014
80001024:	800000a2 	0x800000a2
80001028:	800000a4 	0x800000a4
8000102c:	80000070 	0x80000070
80001030:	800000a8 	0x800000a8
80001034:	8000001c 	0x8000001c
80001038:	80000034 	0x80000034
8000103c:	1c0075e0 	pcaddu12i	$r0,943(0x3af)
80001040:	8000009e 	0x8000009e

80001044 <g_SystemFreq>:
80001044:	007a1200 	bstrins.w	$r0,$r16,0x1a,0x4

80001048 <flag>:
80001048:	00000001 	0x00000001

8000104c <tolerance>:
8000104c:	00000005 	0x00000005

80001050 <Hour>:
80001050:	00000011 	0x00000011

80001054 <Min>:
80001054:	00000032 	0x00000032

Disassembly of section .bss:

80000000 <count>:
_sbss():
80000000:	00000000 	0x00000000

80000004 <state>:
80000004:	00000000 	0x00000000

80000008 <temp>:
80000008:	00000000 	0x00000000

8000000c <cvalue>:
8000000c:	00000000 	0x00000000

80000010 <found>:
80000010:	00000000 	0x00000000

80000014 <Sec>:
80000014:	00000000 	0x00000000

80000018 <sunshine_temp>:
80000018:	00000000 	0x00000000

8000001c <flag_yuyin>:
8000001c:	00000000 	0x00000000

80000020 <flag_camera>:
80000020:	00000000 	0x00000000

80000024 <flag_fire>:
80000024:	00000000 	0x00000000

80000028 <flag_infrared>:
80000028:	00000000 	0x00000000

8000002c <keynum>:
8000002c:	00000000 	0x00000000

80000030 <flag_door>:
80000030:	00000000 	0x00000000

80000034 <diff>:
80000034:	00000000 	0x00000000

80000038 <hum1>:
80000038:	00000000 	0x00000000

8000003c <License_Plate>:
	...

80000048 <arr>:
	...

80000068 <smoke_temp>:
80000068:	00000000 	0x00000000

8000006c <sec1>:
8000006c:	00000000 	0x00000000

80000070 <buffer>:
	...

80000080 <str>:
	...

8000009e <tem1>:
	...

800000a0 <Read_length2>:
	...

800000a2 <temperature>:
	...

800000a4 <humidity>:
800000a4:	00000000 	0x00000000

800000a8 <Circular_queue>:
	...

800001d8 <Circular_queue2>:
	...

Disassembly of section .comment:

00000000 <.comment>:
   0:	3a434347 	0x3a434347
   4:	4e472820 	jirl	$r0,$r1,-112856(0x24728)
   8:	38202955 	ldx.bu	$r21,$r10,$r10
   c:	302e332e 	vldrepl.w	$vr14,$r25,-464(0xe30)
	...
