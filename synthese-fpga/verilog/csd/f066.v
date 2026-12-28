// x : 16 bits dont 8 de fraction ; y : 19 bits dont 7 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [18:0] y
);
  reg signed [15:0] x0;
  reg signed [18:0] y0;
  reg signed [18:0] y1;
  wire signed [27:0] p0; // 525 / 2^9
  wire signed [27:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 4) + (e0 <<< 9) - (e0 <<< 2);
  wire signed [28:0] r0 = p0 + 29'sd32;
  wire signed [22:0] t0 = r0 >>> 6;
  wire signed [34:0] p1; // 11327 / 2^13
  wire signed [34:0] e1 = y0;
  assign p1 = (e1 <<< 6) + (e1 <<< 14) - (e1 <<< 0) - (e1 <<< 10) - (e1 <<< 12);
  wire signed [35:0] r1 = p1 + 36'sd256;
  wire signed [22:0] t1 = r1 >>> 9;
  wire signed [27:0] p2; // -61 / 2^7
  wire signed [27:0] e2 = y1;
  assign p2 = (e2 <<< 2) - (e2 <<< 0) - (e2 <<< 6);
  wire signed [28:0] r2 = p2 + 29'sd4;
  wire signed [22:0] t2 = r2 >>> 3;
  wire signed [22:0] s = t0 + t1 + t2;
  wire signed [22:0] sr = s + 23'sd8;
  wire signed [18:0] yn = sr >>> 4;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      y0 <= 0;
      y1 <= 0;
    end else begin
      x0 <= x;
      y0 <= yn;
      y1 <= y0;
    end
endmodule
