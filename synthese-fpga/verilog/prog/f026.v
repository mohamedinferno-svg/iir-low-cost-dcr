// x : 15 bits dont 7 de fraction ; y : 16 bits dont 6 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] c0, // 4101 / 2^12
  input signed [10:0] c1, // -907 / 2^10
  input signed [12:0] c2, // 3313 / 2^12
  input signed [13:0] c3, // -5935 / 2^13
  input signed [12:0] c4, // -211 / 2^12
  input signed [12:0] c5, // -1175 / 2^12
  input signed [9:0] c6, // 105 / 2^9
  input signed [13:0] c7, // -1143 / 2^13
  input signed [14:0] x,
  output signed [15:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  wire signed [29:0] p0; // 4101 / 2^12
  assign p0 = x0 * c0;
  wire signed [30:0] r0 = p0 + 31'sd256;
  wire signed [19:0] t0 = r0 >>> 9;
  wire signed [26:0] p1; // -907 / 2^10
  assign p1 = x1 * c1;
  wire signed [27:0] r1 = p1 + 28'sd64;
  wire signed [19:0] t1 = r1 >>> 7;
  wire signed [28:0] p2; // 3313 / 2^12
  assign p2 = x2 * c2;
  wire signed [29:0] r2 = p2 + 30'sd256;
  wire signed [19:0] t2 = r2 >>> 9;
  wire signed [29:0] p3; // -5935 / 2^13
  assign p3 = x3 * c3;
  wire signed [30:0] r3 = p3 + 31'sd512;
  wire signed [19:0] t3 = r3 >>> 10;
  wire signed [29:0] p4; // -211 / 2^12
  assign p4 = y0 * c4;
  wire signed [30:0] r4 = p4 + 31'sd128;
  wire signed [19:0] t4 = r4 >>> 8;
  wire signed [29:0] p5; // -1175 / 2^12
  assign p5 = y1 * c5;
  wire signed [30:0] r5 = p5 + 31'sd128;
  wire signed [19:0] t5 = r5 >>> 8;
  wire signed [26:0] p6; // 105 / 2^9
  assign p6 = y2 * c6;
  wire signed [27:0] r6 = p6 + 28'sd16;
  wire signed [19:0] t6 = r6 >>> 5;
  wire signed [30:0] p7; // -1143 / 2^13
  assign p7 = y3 * c7;
  wire signed [31:0] r7 = p7 + 32'sd256;
  wire signed [19:0] t7 = r7 >>> 9;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7;
  wire signed [19:0] sr = s + 20'sd8;
  wire signed [15:0] yn = sr >>> 4;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
    end
endmodule
