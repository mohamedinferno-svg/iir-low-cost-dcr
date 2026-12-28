// x : 15 bits dont 7 de fraction ; y : 17 bits dont 7 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] c0, // -1253 / 2^12
  input signed [14:0] c1, // 14897 / 2^14
  input signed [14:0] x,
  output signed [16:0] y
);
  reg signed [14:0] x0;
  reg signed [16:0] y0;
  wire signed [28:0] p0; // -1253 / 2^12
  assign p0 = x0 * c0;
  wire signed [29:0] r0 = p0 + 30'sd256;
  wire signed [19:0] t0 = r0 >>> 9;
  wire signed [32:0] p1; // 14897 / 2^14
  assign p1 = y0 * c1;
  wire signed [33:0] r1 = p1 + 34'sd1024;
  wire signed [19:0] t1 = r1 >>> 11;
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
