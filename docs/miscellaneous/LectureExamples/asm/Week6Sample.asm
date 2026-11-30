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
	lw s3, delay_val
.data
DMEM:
delay_val: .word 4
