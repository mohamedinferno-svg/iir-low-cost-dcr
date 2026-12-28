// x : 14 bits dont 6 de fraction ; y : 15 bits dont 5 de fraction ; accumulateur : 9 bits de fraction
module filtre (
  input clk, input rst,
  input signed [1:0] c0, // 1 / 2^0
  input signed [5:0] c1, // -29 / 2^5
  input signed [4:0] c2, // 13 / 2^4
  input signed [2:0] c3, // -3 / 2^2
  input signed [5:0] c4, // -1 / 2^5
  input signed [5:0] c5, // -9 / 2^5
  input signed [5:0] c6, // 7 / 2^5
  input signed [3:0] c7, // -1 / 2^3
  input signed [13:0] x,
  output signed [14:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  wire signed [16:0] p0; // 1 / 2^0
  assign p0 = x0 * c0;
  wire signed [18:0] e_0 = p0;
  wire signed [18:0] t0 = e_0 <<< 3;
  wire signed [20:0] p1; // -29 / 2^5
  assign p1 = x1 * c1;
  wire signed [21:0] r1 = p1 + 22'sd2;
  wire signed [18:0] t1 = r1 >>> 2;
  wire signed [19:0] p2; // 13 / 2^4
  assign p2 = x2 * c2;
  wire signed [20:0] r2 = p2 + 21'sd1;
  wire signed [18:0] t2 = r2 >>> 1;
  wire signed [17:0] p3; // -3 / 2^2
  assign p3 = x3 * c3;
  wire signed [18:0] e_3 = p3;
  wire signed [18:0] t3 = e_3 <<< 1;
  wire signed [21:0] p4; // -1 / 2^5
  assign p4 = y0 * c4;
  wire signed [22:0] r4 = p4 + 23'sd1;
  wire signed [18:0] t4 = r4 >>> 1;
  wire signed [21:0] p5; // -9 / 2^5
  assign p5 = y1 * c5;
  wire signed [22:0] r5 = p5 + 23'sd1;
  wire signed [18:0] t5 = r5 >>> 1;
  wire signed [21:0] p6; // 7 / 2^5
  assign p6 = y2 * c6;
  wire signed [22:0] r6 = p6 + 23'sd1;
  wire signed [18:0] t6 = r6 >>> 1;
  wire signed [19:0] p7; // -1 / 2^3
  assign p7 = y3 * c7;
  wire signed [18:0] e_7 = p7;
  wire signed [18:0] t7 = e_7 <<< 1;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7;
  wire signed [18:0] sr = s + 19'sd8;
  wire signed [14:0] yn = sr >>> 4;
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
