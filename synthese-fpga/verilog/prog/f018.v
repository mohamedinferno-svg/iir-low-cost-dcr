// x : 12 bits dont 4 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 9 bits de fraction
module filtre (
  input clk, input rst,
  input signed [9:0] c0, // -103 / 2^9
  input signed [7:0] c1, // -51 / 2^7
  input signed [1:0] c2, // 1 / 2^1
  input signed [7:0] c3, // 77 / 2^7
  input signed [2:0] c4, // -1 / 2^2
  input signed [9:0] c5, // 103 / 2^9
  input signed [11:0] x,
  output signed [13:0] y
);
  reg signed [11:0] x0;
  reg signed [11:0] x1;
  reg signed [11:0] x2;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  wire signed [22:0] p0; // -103 / 2^9
  assign p0 = x0 * c0;
  wire signed [23:0] r0 = p0 + 24'sd8;
  wire signed [17:0] t0 = r0 >>> 4;
  wire signed [20:0] p1; // -51 / 2^7
  assign p1 = x1 * c1;
  wire signed [21:0] r1 = p1 + 22'sd2;
  wire signed [17:0] t1 = r1 >>> 2;
  wire signed [14:0] p2; // 1 / 2^1
  assign p2 = x2 * c2;
  wire signed [17:0] e_2 = p2;
  wire signed [17:0] t2 = e_2 <<< 4;
  wire signed [22:0] p3; // 77 / 2^7
  assign p3 = y0 * c3;
  wire signed [23:0] r3 = p3 + 24'sd4;
  wire signed [17:0] t3 = r3 >>> 3;
  wire signed [17:0] p4; // -1 / 2^2
  assign p4 = y1 * c4;
  wire signed [17:0] e_4 = p4;
  wire signed [17:0] t4 = e_4 <<< 2;
  wire signed [24:0] p5; // 103 / 2^9
  assign p5 = y2 * c5;
  wire signed [25:0] r5 = p5 + 26'sd16;
  wire signed [17:0] t5 = r5 >>> 5;
  wire signed [17:0] s = t0 + t1 + t2 + t3 + t4 + t5;
  wire signed [17:0] sr = s + 18'sd8;
  wire signed [13:0] yn = sr >>> 4;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
    end
endmodule
