// x : 16 bits dont 8 de fraction ; y : 18 bits dont 8 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [17:0] y
);
  reg signed [15:0] x0;
  reg signed [17:0] y0;
  wire signed [21:0] p0; // -5 / 2^4
  wire signed [21:0] e0 = x0;
  assign p0 = - (e0 <<< 0) - (e0 <<< 2);
  wire signed [22:0] r0 = p0 + 23'sd1;
  wire signed [20:0] t0 = r0 >>> 1;
  wire signed [24:0] p1; // 29 / 2^5
  wire signed [24:0] e1 = y0;
  assign p1 = (e1 <<< 0) + (e1 <<< 5) - (e1 <<< 2);
  wire signed [25:0] r1 = p1 + 26'sd2;
  wire signed [20:0] t1 = r1 >>> 2;
  wire signed [20:0] s = t0 + t1;
  wire signed [20:0] sr = s + 21'sd4;
  wire signed [17:0] yn = sr >>> 3;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      y0 <= 0;
    end else begin
      x0 <= x;
      y0 <= yn;
    end
endmodule
