// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 9 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [13:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  wire signed [21:0] p0; // -27 / 2^7
  wire signed [21:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 2) - (e0 <<< 5);
  wire signed [22:0] r0 = p0 + 23'sd4;
  wire signed [17:0] t0 = r0 >>> 3;
  wire signed [18:0] p1; // -9 / 2^4
  wire signed [18:0] e1 = x1;
  assign p1 = - (e1 <<< 0) - (e1 <<< 3);
  wire signed [17:0] e_1 = p1;
  wire signed [17:0] t1 = e_1 <<< 0;
  wire signed [20:0] p2; // -5 / 2^5
  wire signed [20:0] e2 = y0;
  assign p2 = - (e2 <<< 0) - (e2 <<< 2);
  wire signed [21:0] r2 = p2 + 22'sd1;
  wire signed [17:0] t2 = r2 >>> 1;
  wire signed [18:0] p3; // -3 / 2^3
  wire signed [18:0] e3 = y1;
  assign p3 = (e3 <<< 0) - (e3 <<< 2);
  wire signed [17:0] e_3 = p3;
  wire signed [17:0] t3 = e_3 <<< 1;
  wire signed [17:0] s = t0 + t1 + t2 + t3;
  wire signed [17:0] sr = s + 18'sd8;
  wire signed [13:0] yn = sr >>> 4;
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
