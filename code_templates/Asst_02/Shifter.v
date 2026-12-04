`timescale 1ns / 1ps
/*
----------------------------------------------------------------------------------
-- Description: RISC-V Processor Shifter Module.
--              Interface and implementation can be modified.
----------------------------------------------------------------------------------

----------------------------------------------------------------------------------
--	Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International
--
--	Copyright (c) 2020 Rajesh Panicker
--	SPDX-License-Identifier: CC-BY-NC-SA-4.0
--	https://creativecommons.org/licenses/by-nc-sa/4.0/
--
--	Not a condition of the license, but if you find this code useful, an email to
--	rajesh.panicker <at> u.nus.edu briefly mentioning its use would be appreciated.
----------------------------------------------------------------------------------
*/

module Shifter(
    input [1:0] Sh,
    input [4:0] Shamt5,
    input [31:0] ShIn,
    output reg [31:0] ShOut
    );

    // Sh is {ALUControl[3], ALUControl[0]}: 00 sll, 10 srl, 11 sra.
    // 01 would be a rotate, which RISC-V does not have.
    always@(*) begin
        case(Sh)
            2'b00: ShOut = ShIn << Shamt5 ;                 // sll
            2'b10: ShOut = ShIn >> Shamt5 ;                 // srl
            2'b11: ShOut = $signed(ShIn) >>> Shamt5 ;       // sra
            default: ShOut = ShIn ;
        endcase
    end

endmodule
