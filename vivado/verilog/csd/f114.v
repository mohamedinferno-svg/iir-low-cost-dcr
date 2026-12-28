// x : 14 bits dont 6 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [13:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] x6;
  reg signed [13:0] x7;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  reg signed [13:0] y4;
  reg signed [13:0] y5;
  reg signed [13:0] y6;
  wire signed [17:0] p0; // 1 / 2^2
  wire signed [17:0] e0 = x0;
  assign p0 = (e0 <<< 0);
  wire signed [19:0] e_0 = p0;
  wire signed [19:0] t0 = e_0 <<< 3;
  wire signed [18:0] p2; // 7 / 2^3
  wire signed [18:0] e2 = x2;
  assign p2 = (e2 <<< 3) - (e2 <<< 0);
  wire signed [19:0] e_2 = p2;
  wire signed [19:0] t2 = e_2 <<< 2;
  wire signed [16:0] p4; // 1 / 2^0
  wire signed [16:0] e4 = x4;
  assign p4 = (e4 <<< 0);
  wire signed [19:0] e_4 = p4;
  wire signed [19:0] t4 = e_4 <<< 5;
  wire signed [18:0] p6; // 3 / 2^3
  wire signed [18:0] e6 = x6;
  assign p6 = (e6 <<< 2) - (e6 <<< 0);
  wire signed [19:0] e_6 = p6;
  wire signed [19:0] t6 = e_6 <<< 2;
  wire signed [18:0] p9; // -7 / 2^3
  wire signed [18:0] e9 = y1;
  assign p9 = (e9 <<< 0) - (e9 <<< 3);
  wire signed [19:0] e_9 = p9;
  wire signed [19:0] t9 = e_9 <<< 3;
  wire signed [18:0] p11; // -5 / 2^3
  wire signed [18:0] e11 = y3;
  assign p11 = - (e11 <<< 0) - (e11 <<< 2);
  wire signed [19:0] e_11 = p11;
  wire signed [19:0] t11 = e_11 <<< 3;
  wire signed [19:0] s = t0 + t2 + t4 + t6 + t9 + t11;
  wire signed [19:0] sr = s + 20'sd32;
  wire signed [13:0] yn = sr >>> 6;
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
      x7 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
      y5 <= 0;
      y6 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      x6 <= x5;
      x7 <= x6;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
      y5 <= y4;
      y6 <= y5;
    end
endmodule
