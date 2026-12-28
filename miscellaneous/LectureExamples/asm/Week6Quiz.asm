#----------------------------------------------------------------------------------
#--	Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International
#--
#--	Copyright (c) 2020 Rajesh Panicker
#--	SPDX-License-Identifier: CC-BY-NC-SA-4.0
#--	https://creativecommons.org/licenses/by-nc-sa/4.0/
#--
#--	Not a condition of the license, but if you find this code useful, an email to
#--	rajesh.panicker <at> u.nus.edu briefly mentioning its use would be appreciated.
#----------------------------------------------------------------------------------

.text
main:
    addi t0, zero, 4	// could be li
loop:
    lw   t1, 0(a0)
    add  t2, t1, t3
    sw   t2, 0(a0)
    addi a0, a0, 4
    addi t0, t0, -1
    bne  t0, zero, loop

halt:	
	j halt							
