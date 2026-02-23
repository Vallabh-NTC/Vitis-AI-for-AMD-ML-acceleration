module width_converter(
    input link_in_clk,
    input [39:0] link_in_tdata,
    input link_in_tvalid,
    input out_clk,
    output reg [7:0] out_data
);

// Internal signals
reg [39:0] buffer;
reg [39:0] buffer2;
reg [39:0] buffer3;
reg [2:0] bit_count;

// Initialization
initial begin
    buffer <= 40'b0;
    bit_count <= 3'b0;
    out_data <= 8'b0;
end

always @(posedge out_clk) begin      
      // Generate output
    case(bit_count)
        3'd4: out_data <= buffer3[39:32];
        3'd3: out_data <= buffer3[31:24];
        3'd2: out_data <= buffer3[23:16];
        3'd1: out_data <= buffer3[15:8];
        3'd0: out_data <= buffer3[7:0];
    endcase
    if (bit_count == 3'd4) begin
        bit_count <= 3'd0;
        buffer3 <= buffer2;
    end else begin
        bit_count <= bit_count + 1'b1;
    end
    buffer2 <= buffer;
end

always @(posedge link_in_clk) begin
  if (link_in_tvalid == 1'b1) begin
    buffer <= link_in_tdata;
  end else begin
    buffer <= 40'b0;
  end
end

endmodule
