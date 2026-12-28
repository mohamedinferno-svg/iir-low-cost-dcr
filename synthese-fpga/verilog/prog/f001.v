// x : 14 bits dont 6 de fraction ; y : 17 bits dont 7 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [7:0] c0, // -39 / 2^7
  input signed [6:0] c1, // 57 / 2^6
  input signed [13:0] x,
  output signed [16:0] y
);
  reg signed [13:0] x0;
  reg signed [16:0] y0;
  wire signed [22:0] p0; // -39 / 2^7
  assign p0 = x0 * c0;
  wire signed [23:0] r0 = p0 + 24'sd4;
  wire signed [19:0] t0 = r0 >>> 3;
  wire signed [24:0] p1; // 57 / 2^6
  assign p1 = y0 * c1;
  wire signed [25:0] r1 = p1 + 26'sd4;
  wire signed [19:0] t1 = r1 >>> 3;
  wire signed [19:0] s = t0 + t1;
  wire signed [19:0] sr = s + 20'sd4;
  wire signed [16:0] yn = sr >>> 3;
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
