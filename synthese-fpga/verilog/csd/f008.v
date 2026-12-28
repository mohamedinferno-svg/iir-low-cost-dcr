// x : 14 bits dont 6 de fraction ; y : 17 bits dont 7 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [16:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  wire signed [24:0] p0; // 29 / 2^9
  wire signed [24:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 5) - (e0 <<< 2);
  wire signed [25:0] r0 = p0 + 26'sd8;
  wire signed [20:0] t0 = r0 >>> 4;
  wire signed [21:0] p1; // -25 / 2^6
  wire signed [21:0] e1 = x1;
  assign p1 = (e1 <<< 3) - (e1 <<< 0) - (e1 <<< 5);
  wire signed [22:0] r1 = p1 + 23'sd1;
  wire signed [20:0] t1 = r1 >>> 1;
  wire signed [30:0] p2; // 2401 / 2^11
  wire signed [30:0] e2 = y0;
  assign p2 = (e2 <<< 0) + (e2 <<< 9) + (e2 <<< 11) - (e2 <<< 5) - (e2 <<< 7);
  wire signed [31:0] r2 = p2 + 32'sd64;
  wire signed [20:0] t2 = r2 >>> 7;
  wire signed [26:0] p3; // -73 / 2^8
  wire signed [26:0] e3 = y1;
  assign p3 = - (e3 <<< 0) - (e3 <<< 3) - (e3 <<< 6);
  wire signed [27:0] r3 = p3 + 28'sd8;
  wire signed [20:0] t3 = r3 >>> 4;
  wire signed [20:0] s = t0 + t1 + t2 + t3;
  wire signed [20:0] sr = s + 21'sd8;
  wire signed [16:0] yn = sr >>> 4;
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
