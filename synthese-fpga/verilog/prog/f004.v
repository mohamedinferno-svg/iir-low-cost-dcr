// x : 15 bits dont 7 de fraction ; y : 17 bits dont 7 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] c0, // 819 / 2^14
  input signed [13:0] c1, // -3277 / 2^13
  input signed [12:0] c2, // 2317 / 2^11
  input signed [14:0] c3, // -4095 / 2^14
  input signed [14:0] x,
  output signed [16:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  wire signed [30:0] p0; // 819 / 2^14
  assign p0 = x0 * c0;
  wire signed [31:0] r0 = p0 + 32'sd512;
  wire signed [20:0] t0 = r0 >>> 10;
  wire signed [29:0] p1; // -3277 / 2^13
  assign p1 = x1 * c1;
  wire signed [30:0] r1 = p1 + 31'sd256;
  wire signed [20:0] t1 = r1 >>> 9;
  wire signed [30:0] p2; // 2317 / 2^11
  assign p2 = y0 * c2;
  wire signed [31:0] r2 = p2 + 32'sd64;
  wire signed [20:0] t2 = r2 >>> 7;
  wire signed [32:0] p3; // -4095 / 2^14
  assign p3 = y1 * c3;
  wire signed [33:0] r3 = p3 + 34'sd512;
  wire signed [20:0] t3 = r3 >>> 10;
  wire signed [20:0] s = t0 + t1 + t2 + t3;
  wire signed [20:0] sr = s + 21'sd8;
  wire signed [16:0] yn = sr >>> 4;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      y0 <= 0;
      y1 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      y0 <= yn;
      y1 <= y0;
    end
endmodule
