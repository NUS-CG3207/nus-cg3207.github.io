`timescale 1ns / 1ps
/*
----------------------------------------------------------------------------------
-- Description: RISC-V Processor Program Counter Module.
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

module ProgramCounter #(
    parameter PC_INIT = 32'h00400000
)(
    input CLK,
    input RESET,
    input WE_PC,    // write enable, for multi-cycle operations and pipelining
    input [31:0] PC_IN,
    output reg [31:0] PC = PC_INIT
    );
    
    always@( posedge CLK )
    begin
        if(RESET)
            PC <= PC_INIT;
        else if(WE_PC)
            PC <= PC_IN ;        
    end
    
endmodule










