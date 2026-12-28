// x : 12 bits dont 4 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 9 bits de fraction
module filtre (
  input clk, input rst,
  input signed [11:0] x,
  output signed [13:0] y
);
  reg signed [11:0] x0;
  reg signed [11:0] x1;
  reg signed [11:0] x2;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  wire signed [21:0] p0; // -51 / 2^8
  wire signed [21:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 4) - (e0 <<< 2) - (e0 <<< 6);
  wire signed [22:0] r0 = p0 + 23'sd4;
  wire signed [17:0] t0 = r0 >>> 3;
  wire signed [22:0] p1; // -205 / 2^9
  wire signed [22:0] e1 = x1;
  assign p1 = (e1 <<< 2) + (e1 <<< 6) - (e1 <<< 0) - (e1 <<< 4) - (e1 <<< 8);
  wire signed [23:0] r1 = p1 + 24'sd8;
  wire signed [17:0] t1 = r1 >>> 4;
  wire signed [14:0] p2; // 1 / 2^1
  wire signed [14:0] e2 = x2;
  assign p2 = (e2 <<< 0);
  wire signed [17:0] e_2 = p2;
  wire signed [17:0] t2 = e_2 <<< 4;
  wire signed [24:0] p3; // 307 / 2^9
  wire signed [24:0] e3 = y0;
  assign p3 = (e3 <<< 2) + (e3 <<< 6) + (e3 <<< 8) - (e3 <<< 0) - (e3 <<< 4);
  wire signed [25:0] r3 = p3 + 26'sd16;
  wire signed [17:0] t3 = r3 >>> 5;
  wire signed [17:0] p4; // -1 / 2^2
  wire signed [17:0] e4 = y1;
  assign p4 = - (e4 <<< 0);
  wire signed [17:0] e_4 = p4;
  wire signed [17:0] t4 = e_4 <<< 2;
  wire signed [23:0] p5; // 51 / 2^8
  wire signed [23:0] e5 = y2;
  assign p5 = (e5 <<< 2) + (e5 <<< 6) - (e5 <<< 0) - (e5 <<< 4);
  wire signed [24:0] r5 = p5 + 25'sd8;
  wire signed [17:0] t5 = r5 >>> 4;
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
