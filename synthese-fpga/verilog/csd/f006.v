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
  wire signed [25:0] p0; // 25 / 2^9
  wire signed [25:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 5) - (e0 <<< 3);
  wire signed [26:0] r0 = p0 + 27'sd32;
  wire signed [19:0] t0 = r0 >>> 6;
  wire signed [23:0] p1; // -51 / 2^7
  wire signed [23:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 4) - (e1 <<< 2) - (e1 <<< 6);
  wire signed [24:0] r1 = p1 + 25'sd8;
  wire signed [19:0] t1 = r1 >>> 4;
  wire signed [29:0] p2; // 2317 / 2^11
  wire signed [29:0] e2 = y0;
  assign p2 = (e2 <<< 0) + (e2 <<< 4) + (e2 <<< 8) + (e2 <<< 11) - (e2 <<< 2);
  wire signed [30:0] r2 = p2 + 31'sd64;
  wire signed [19:0] t2 = r2 >>> 7;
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
