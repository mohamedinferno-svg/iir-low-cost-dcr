// x : 15 bits dont 7 de fraction ; y : 16 bits dont 6 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [15:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  wire signed [22:0] p0; // 3 / 2^6
  wire signed [22:0] e0 = x0;
  assign p0 = (e0 <<< 2) - (e0 <<< 0);
  wire signed [23:0] r0 = p0 + 24'sd4;
  wire signed [19:0] t0 = r0 >>> 3;
  wire signed [21:0] p1; // -13 / 2^5
  wire signed [21:0] e1 = x1;
  assign p1 = (e1 <<< 2) - (e1 <<< 0) - (e1 <<< 4);
  wire signed [22:0] r1 = p1 + 23'sd2;
  wire signed [19:0] t1 = r1 >>> 2;
  wire signed [21:0] p2; // 9 / 2^3
  wire signed [21:0] e2 = y0;
  assign p2 = (e2 <<< 0) + (e2 <<< 3);
  wire signed [19:0] e_2 = p2;
  wire signed [19:0] t2 = e_2 <<< 1;
  wire signed [19:0] p3; // -1 / 2^2
  wire signed [19:0] e3 = y1;
  assign p3 = - (e3 <<< 0);
  wire signed [19:0] e_3 = p3;
  wire signed [19:0] t3 = e_3 <<< 2;
  wire signed [19:0] s = t0 + t1 + t2 + t3;
  wire signed [19:0] sr = s + 20'sd8;
  wire signed [15:0] yn = sr >>> 4;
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
