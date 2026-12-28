// x : 16 bits dont 8 de fraction ; y : 19 bits dont 8 de fraction ; accumulateur : 14 bits de fraction
module filtre (
  input clk, input rst,
  input signed [1:0] c0, // 1 / 2^0
  input signed [0:0] c1, // 0 / 2^0
  input signed [11:0] c2, // -819 / 2^11
  input signed [0:0] c3, // 0 / 2^0
  input signed [11:0] c4, // -1331 / 2^11
  input signed [0:0] c5, // 0 / 2^0
  input signed [9:0] c6, // 133 / 2^9
  input signed [0:0] c7, // 0 / 2^0
  input signed [11:0] c8, // 1577 / 2^11
  input signed [0:0] c9, // 0 / 2^0
  input signed [9:0] c10, // 435 / 2^9
  input signed [0:0] c11, // 0 / 2^0
  input signed [7:0] c12, // -83 / 2^7
  input signed [15:0] x,
  output signed [18:0] y
);
  reg signed [15:0] x0;
  reg signed [15:0] x1;
  reg signed [15:0] x2;
  reg signed [15:0] x3;
  reg signed [15:0] x4;
  reg signed [15:0] x5;
  reg signed [15:0] x6;
  reg signed [18:0] y0;
  reg signed [18:0] y1;
  reg signed [18:0] y2;
  reg signed [18:0] y3;
  reg signed [18:0] y4;
  reg signed [18:0] y5;
  wire signed [18:0] p0; // 1 / 2^0
  assign p0 = x0 * c0;
  wire signed [24:0] e_0 = p0;
  wire signed [24:0] t0 = e_0 <<< 6;
  wire signed [17:0] p1; // 0 / 2^0
  assign p1 = x1 * c1;
  wire signed [24:0] e_1 = p1;
  wire signed [24:0] t1 = e_1 <<< 6;
  wire signed [28:0] p2; // -819 / 2^11
  assign p2 = x2 * c2;
  wire signed [29:0] r2 = p2 + 30'sd16;
  wire signed [24:0] t2 = r2 >>> 5;
  wire signed [17:0] p3; // 0 / 2^0
  assign p3 = x3 * c3;
  wire signed [24:0] e_3 = p3;
  wire signed [24:0] t3 = e_3 <<< 6;
  wire signed [28:0] p4; // -1331 / 2^11
  assign p4 = x4 * c4;
  wire signed [29:0] r4 = p4 + 30'sd16;
  wire signed [24:0] t4 = r4 >>> 5;
  wire signed [17:0] p5; // 0 / 2^0
  assign p5 = x5 * c5;
  wire signed [24:0] e_5 = p5;
  wire signed [24:0] t5 = e_5 <<< 6;
  wire signed [26:0] p6; // 133 / 2^9
  assign p6 = x6 * c6;
  wire signed [27:0] r6 = p6 + 28'sd4;
  wire signed [24:0] t6 = r6 >>> 3;
  wire signed [20:0] p7; // 0 / 2^0
  assign p7 = y0 * c7;
  wire signed [24:0] e_7 = p7;
  wire signed [24:0] t7 = e_7 <<< 6;
  wire signed [31:0] p8; // 1577 / 2^11
  assign p8 = y1 * c8;
  wire signed [32:0] r8 = p8 + 33'sd16;
  wire signed [24:0] t8 = r8 >>> 5;
  wire signed [20:0] p9; // 0 / 2^0
  assign p9 = y2 * c9;
  wire signed [24:0] e_9 = p9;
  wire signed [24:0] t9 = e_9 <<< 6;
  wire signed [29:0] p10; // 435 / 2^9
  assign p10 = y3 * c10;
  wire signed [30:0] r10 = p10 + 31'sd4;
  wire signed [24:0] t10 = r10 >>> 3;
  wire signed [20:0] p11; // 0 / 2^0
  assign p11 = y4 * c11;
  wire signed [24:0] e_11 = p11;
  wire signed [24:0] t11 = e_11 <<< 6;
  wire signed [27:0] p12; // -83 / 2^7
  assign p12 = y5 * c12;
  wire signed [28:0] r12 = p12 + 29'sd1;
  wire signed [24:0] t12 = r12 >>> 1;
  wire signed [24:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
  wire signed [24:0] sr = s + 25'sd32;
  wire signed [18:0] yn = sr >>> 6;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      x4 <= 0;
      x5 <= 0;
      x6 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
      y5 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      x6 <= x5;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
      y5 <= y4;
    end
endmodule
