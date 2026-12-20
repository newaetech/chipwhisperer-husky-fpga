`include "includes.v"
`timescale 1 ns / 1 ps
`default_nettype none

/***********************************************************************
This file is part of the ChipWhisperer Project. See www.newae.com for more
details, or the codebase at http://www.chipwhisperer.com

Copyright (c) 2021, NewAE Technology Inc. All rights reserved.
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

module reg_husky_adc #(
   parameter pBYTECNT_SIZE = 7
)(
   input  wire         clk_usb,
   input  wire [7:0]   reg_address,  // Address of register
   input  wire [7:0]   reg_datai,    // Data to write
   output wire [7:0]   reg_datao,    // Data to read
   input  wire         reg_read,     // Read flag
   input  wire         reg_write,    // Write flag

   output wire         ADC_RESET,
   output wire         ADC_SDATA,
   output wire         ADC_SEN,
   output wire         ADC_DFS,
   output wire         ADC_OE,
   output wire         ADC_SCLK,
   input wire          ADC_OVR_SDOUT,

   output wire [4:0]   VMAG_D
); 


   // Bit-bang access to the ADC (ADS4128) registers.
   // Focus is on simplicity.
   // Every write of the CW_ADC_CTRL register sets the outputs to the ADC as follows:
   // 
   // bit 7: ADC_RESET
   // bit 6: ADC_SEN
   // bit 5: unused
   // bit 4: ADC_SDATA
   // bit 3: ADC_DFS
   // bit 2: ~ADC_OE
   // bit 0: ADC_SCLK
   // 
   // When bit 1 is set, the value on ADC_OVR_SDOUT is shifted into the 8-bit register which 
   // can be read at the same CW_ADC_CTRL address.
   // Refer to ADS4128 data sheet for further details.
   //
   // Register write example: 
   // To write 0xAA to address 0x55, do the following sequence of writes to CW_ADC_CTRL (all values hex):
   // 41,01,00,11,10,01,00,11,10,01,00,11,10,01,00,11,10,11,10,01,00,11,10,01,00,11,10,01,00,11,10,01,00,41
   //SEN|  A7 |  A6 |  A5 |  A4 |  A3 |  A2 |  A1 |  A0 |  D7 |  D6 |  D5 |  D4 |  D3 |  D2 |  D1 |  D0 | SEN
   //
   // Register read example: 
   // To read from address 0x55, do the following sequence of writes to CW_ADC_CTRL (all values hex):
   // 41,01,00,11,10,01,00,11,10,01,00,11,10,01,00,11,10,01,02,01,02,01,02,01,02,01,02,01,02,01,02,01,02,41
   //SEN|  A7 |  A6 |  A5 |  A4 |  A3 |  A2 |  A1 |  A0 |  D7 |  D6 |  D5 |  D4 |  D3 |  D2 |  D1 |  D0 | SEN
   // Followed by reading CW_ADC_CTRL to obtain the read data byte.


   reg [7:0] reg_datao_reg = 8'd0;
   reg [7:0] data_reg = 8'd0;
   reg reg_write_r = 1'b0;
   assign reg_datao = reg_datao_reg;

   reg adc_reset_reg = 1'b0;
   reg adc_sdata_reg = 1'b0;
   reg adc_sen_reg = 1'b0;
   reg adc_dfs_reg = 1'b0;
   reg adc_oe_reg = 1'b0;
   reg adc_sclk_reg = 1'b0;
   reg [4:0] vmag_d_reg = 5'd0;

   assign ADC_RESET = adc_reset_reg;
   assign ADC_SDATA = adc_sdata_reg;
   assign ADC_SEN = adc_sen_reg;
   assign ADC_DFS = adc_dfs_reg;
   assign ADC_OE = adc_oe_reg;
   assign ADC_SCLK = adc_sclk_reg;
   assign VMAG_D = vmag_d_reg;

   always @(*) begin
      if (reg_read) begin
         case (reg_address)
           `CW_ADC_CTRL: reg_datao_reg = data_reg;
           `CW_VMAG_CTRL: reg_datao_reg = VMAG_D;
           default: reg_datao_reg = 0;
         endcase
      end
      else
         reg_datao_reg = 0;
   end  

   always @(posedge clk_usb) begin
      reg_write_r <= reg_write;
      if (reg_write && ~reg_write_r && (reg_address == `CW_ADC_CTRL)) begin
         adc_reset_reg  <= reg_datai[7];
         adc_sen_reg    <= reg_datai[6];
         adc_sdata_reg  <= reg_datai[4];
         adc_dfs_reg    <= reg_datai[3];
         adc_oe_reg     <= ~reg_datai[2];
         adc_sclk_reg   <= reg_datai[0];
         if (reg_datai[1])
            data_reg <= {data_reg[6:0], ADC_OVR_SDOUT};
      end
      else if (reg_write && (reg_address == `CW_VMAG_CTRL))
         vmag_d_reg <= reg_datai[4:0];
   end

   `ifdef ILA_ADC
       ila_adc U_ila_adc (
	.clk            (clk_usb),      // input wire clk
	.probe0         (ADC_RESET),    // input wire [0:0]  probe0  
	.probe1         (ADC_SEN),      // input wire [0:0]  probe1 
	.probe2         (ADC_SDATA),    // input wire [0:0]  probe2 
	.probe3         (ADC_DFS),      // input wire [0:0]  probe3 
	.probe4         (ADC_OE),       // input wire [0:0]  probe4 
	.probe5         (ADC_SCLK),     // input wire [0:0]  probe5 
	.probe6         (data_reg),     // input wire [7:0]  probe6 
	.probe7         (1'b0),         // input wire [0:0]  probe7 
	.probe8         (reg_write),    // input wire [0:0]  probe8 
	.probe9         (reg_write_r),  // input wire [0:0]  probe9
        .probe10        (ADC_OVR_SDOUT) // input wire [0:0]  probe10
       );
   `endif


endmodule
`default_nettype wire
