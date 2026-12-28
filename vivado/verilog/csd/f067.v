// x : 15 bits dont 7 de fraction ; y : 19 bits dont 7 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [18:0] y
);
  reg signed [14:0] x0;
  reg signed [18:0] y0;
  reg signed [18:0] y1;
  wire signed [17:0] p0; // 1 / 2^0
  wire signed [17:0] e0 = x0;
  assign p0 = (e0 <<< 0);
  wire signed [21:0] e_0 = p0;
  wire signed [21:0] t0 = e_0 <<< 3;
  wire signed [28:0] p1; // 179 / 2^7
  wire signed [28:0] e1 = y0;
  assign p1 = (e1 <<< 2) + (e1 <<< 8) - (e1 <<< 0) - (e1 <<< 4) - (e1 <<< 6);
  wire signed [29:0] r1 = p1 + 30'sd8;
  wire signed [21:0] t1 = r1 >>> 4;
  wire signed [27:0] p2; // -63 / 2^7
  wire signed [27:0] e2 = y1;
  assign p2 = (e2 <<< 0) - (e2 <<< 6);
  wire signed [28:0] r2 = p2 + 29'sd8;
  wire signed [21:0] t2 = r2 >>> 4;
  wire signed [21:0] s = t0 + t1 + t2;
  wire signed [21:0] sr = s + 22'sd4;
  wire signed [18:0] yn = sr >>> 3;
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
