`timescale 1ns / 1ps
`default_nettype none
`include "includes.v"

/***********************************************************************
This file is part of the ChipWhisperer Project. See www.newae.com for more
details, or the codebase at http://www.chipwhisperer.com

Copyright (c) 2026, NewAE Technology Inc. All rights reserved.
Author: Jean-Pierre Thibault <jpthibault@newae.com>

  chipwhisperer is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  chipwhisperer is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU Lesser General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with chipwhisperer.  If not, see <http://www.gnu.org/licenses/>.
*************************************************************************/

module reg_custom_example #(
   parameter pBYTECNT_SIZE = 7
)(
   input  wire         clk_usb,
   input  wire [7:0]   reg_address,  // Address of register
   input  wire [pBYTECNT_SIZE-1:0]  reg_bytecnt,  // Current byte count
   input  wire [7:0]   reg_datai,    // Data to write
   output reg  [7:0]   reg_datao,    // Data to read
   input  wire         reg_read,     // Read flag
   input  wire         reg_write     // Write flag
);

// a single-bit register:
reg reg1 = 1'b0;

// a single-byte register:
reg [7:0] reg2 = 8'hA5;

// a multi-byte register:
// We keep it relatively small because we are very tight on LUTs, but making
// it larger is just a matter of increasing the register's width. It can go up
// to 2**pBYTECNT_SIZE = 128 bytes = 1024 bits.
reg [15:0] reg3 = 16'd0;


////////////////////////////////////////////////////////////////////////////
// register reads:
   always @(*) begin
       if (reg_read) begin
           case (reg_address)
               `UNUSED_USER_ADDRESS_1: reg_datao = {7'b0, reg1};
               `UNUSED_USER_ADDRESS_2: reg_datao = reg2;
               `UNUSED_USER_ADDRESS_3: reg_datao = reg3[reg_bytecnt*8 +: 8];
               default:                reg_datao = 0;
           endcase
       end
       else
           reg_datao = 0;
   end


////////////////////////////////////////////////////////////////////////////
// register writes:
   always @(posedge clk_usb) begin
       if (reg_write) begin
           case (reg_address)
               `UNUSED_USER_ADDRESS_1: reg1 <= reg_datai[0];
               `UNUSED_USER_ADDRESS_2: reg2 <= reg_datai;
               `UNUSED_USER_ADDRESS_3: reg3[reg_bytecnt*8 +: 8] <= reg_datai;
           endcase
       end
   end


endmodule

`default_nettype wire
