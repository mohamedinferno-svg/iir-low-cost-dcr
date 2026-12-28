// x : 13 bits dont 5 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [14:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  wire signed [18:0] p1; // 1 / 2^4
  wire signed [18:0] e1 = x1;
  assign p1 = (e1 <<< 0);
  wire signed [19:0] e_1 = p1;
  wire signed [19:0] t1 = e_1 <<< 2;
  wire signed [19:0] p2; // 5 / 2^5
  wire signed [19:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 2);
  wire signed [19:0] e_2 = p2;
  wire signed [19:0] t2 = e_2 <<< 1;
  wire signed [18:0] p3; // 3 / 2^4
  wire signed [18:0] e3 = x3;
  assign p3 = (e3 <<< 2) - (e3 <<< 0);
  wire signed [19:0] e_3 = p3;
  wire signed [19:0] t3 = e_3 <<< 2;
  wire signed [17:0] p4; // 1 / 2^3
  wire signed [17:0] e4 = x4;
  assign p4 = (e4 <<< 0);
  wire signed [19:0] e_4 = p4;
  wire signed [19:0] t4 = e_4 <<< 3;
  wire signed [18:0] p5; // 1 / 2^4
  wire signed [18:0] e5 = x5;
  assign p5 = (e5 <<< 0);
  wire signed [19:0] e_5 = p5;
  wire signed [19:0] t5 = e_5 <<< 2;
  wire signed [22:0] p6; // 41 / 2^5
  wire signed [22:0] e6 = y0;
  assign p6 = (e6 <<< 0) + (e6 <<< 3) + (e6 <<< 5);
  wire signed [19:0] e_6 = p6;
  wire signed [19:0] t6 = e_6 <<< 0;
  wire signed [20:0] p7; // -11 / 2^3
  wire signed [20:0] e7 = y1;
  assign p7 = (e7 <<< 0) + (e7 <<< 2) - (e7 <<< 4);
  wire signed [19:0] e_7 = p7;
  wire signed [19:0] t7 = e_7 <<< 2;
  wire signed [21:0] p8; // 23 / 2^5
  wire signed [21:0] e8 = y2;
  assign p8 = (e8 <<< 5) - (e8 <<< 0) - (e8 <<< 3);
  wire signed [19:0] e_8 = p8;
  wire signed [19:0] t8 = e_8 <<< 0;
  wire signed [18:0] p9; // -1 / 2^2
  wire signed [18:0] e9 = y3;
  assign p9 = - (e9 <<< 0);
  wire signed [19:0] e_9 = p9;
  wire signed [19:0] t9 = e_9 <<< 3;
  wire signed [21:0] p10; // 1 / 2^5
  wire signed [21:0] e10 = y4;
  assign p10 = (e10 <<< 0);
  wire signed [19:0] e_10 = p10;
  wire signed [19:0] t10 = e_10 <<< 0;
  wire signed [19:0] s = t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
  wire signed [19:0] sr = s + 20'sd16;
  wire signed [14:0] yn = sr >>> 5;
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
