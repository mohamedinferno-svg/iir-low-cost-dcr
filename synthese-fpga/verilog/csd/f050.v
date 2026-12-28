// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [13:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  reg signed [13:0] y4;
  wire signed [17:0] p0; // 1 / 2^3
  wire signed [17:0] e0 = x0;
  assign p0 = (e0 <<< 0);
  wire signed [18:0] e_0 = p0;
  wire signed [18:0] t0 = e_0 <<< 2;
  wire signed [20:0] p1; // 27 / 2^6
  wire signed [20:0] e1 = x1;
  assign p1 = (e1 <<< 5) - (e1 <<< 0) - (e1 <<< 2);
  wire signed [21:0] r1 = p1 + 22'sd1;
  wire signed [18:0] t1 = r1 >>> 1;
  wire signed [19:0] p2; // 15 / 2^5
  wire signed [19:0] e2 = x2;
  assign p2 = (e2 <<< 4) - (e2 <<< 0);
  wire signed [18:0] e_2 = p2;
  wire signed [18:0] t2 = e_2 <<< 0;
  wire signed [17:0] p4; // -3 / 2^3
  wire signed [17:0] e4 = x4;
  assign p4 = (e4 <<< 0) - (e4 <<< 2);
  wire signed [18:0] e_4 = p4;
  wire signed [18:0] t4 = e_4 <<< 2;
  wire signed [18:0] p5; // -3 / 2^4
  wire signed [18:0] e5 = x5;
  assign p5 = (e5 <<< 0) - (e5 <<< 2);
  wire signed [18:0] e_5 = p5;
  wire signed [18:0] t5 = e_5 <<< 1;
  wire signed [17:0] p6; // 1 / 2^2
  wire signed [17:0] e6 = y0;
  assign p6 = (e6 <<< 0);
  wire signed [18:0] e_6 = p6;
  wire signed [18:0] t6 = e_6 <<< 3;
  wire signed [17:0] p7; // -1 / 2^2
  wire signed [17:0] e7 = y1;
  assign p7 = - (e7 <<< 0);
  wire signed [18:0] e_7 = p7;
  wire signed [18:0] t7 = e_7 <<< 3;
  wire signed [16:0] p8; // 1 / 2^1
  wire signed [16:0] e8 = y2;
  assign p8 = (e8 <<< 0);
  wire signed [18:0] e_8 = p8;
  wire signed [18:0] t8 = e_8 <<< 4;
  wire signed [19:0] p10; // 1 / 2^4
  wire signed [19:0] e10 = y4;
  assign p10 = (e10 <<< 0);
  wire signed [18:0] e_10 = p10;
  wire signed [18:0] t10 = e_10 <<< 1;
  wire signed [18:0] s = t0 + t1 + t2 + t4 + t5 + t6 + t7 + t8 + t10;
  wire signed [18:0] sr = s + 19'sd16;
  wire signed [13:0] yn = sr >>> 5;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      x4 <= 0;
      x5 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
    end
endmodule
