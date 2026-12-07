module switch_rtl (
  input clk,
  input rst,
  
  // Single 18-bit input
  input [17:0] inp,

  // Four output ports
  output reg [3:0] out_valid,
  output reg [7:0] out_data [0:3],
  output reg [3:0] out_sop,
  output reg [3:0] out_eop
);
  
  wire       sop;
  wire       valid;
  wire       ready;
  wire [1:0] dest;
  wire [3:0] len;
  wire [7:0] data;
  wire       eop;
  
  // Input field mapping
  assign sop     = inp[17];
  assign valid   = inp[16];
  assign ready   = inp[15];
  assign dest    = inp[14:13];
  assign len     = inp[12:9];
  assign data    = inp[8:1];
  assign eop     = inp[0];
 
  always @(posedge clk (or) posedge rst) begin

    if(rst)begin
      out_sop   = 4'b0000;
      out_valid = 4'b0000;
      out_data  = 8'b0000_0000;
      out_eop   = 4'b0000;
    end
    else begin
      if(valid && ready)begin
        out_sop   = sop;
        out_valid = valid;
        out_data  = data;
        out_eop   = eop;
      end
      else begin 
        out_sop   = 4'b0000;
        out_valid = 4'b0000;
        out_data  = 8'b0000_0000;
        out_eop   = 4'b0000;
      end
    end
endmodule
