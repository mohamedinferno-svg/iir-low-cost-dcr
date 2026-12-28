// x : 16 bits dont 8 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [15:0] y
);
  reg signed [15:0] x0;
  reg signed [15:0] x1;
  reg signed [15:0] x2;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  wire signed [20:0] p1; // 5 / 2^2
  wire signed [20:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 2);
  wire signed [19:0] e_1 = p1;
  wire signed [19:0] t1 = e_1 <<< 1;
  wire signed [19:0] p2; // -1 / 2^2
  wire signed [19:0] e2 = x2;
  assign p2 = - (e2 <<< 0);
  wire signed [19:0] e_2 = p2;
  wire signed [19:0] t2 = e_2 <<< 1;
  wire signed [27:0] p3; // 307 / 2^10
  wire signed [27:0] e3 = y0;
  assign p3 = (e3 <<< 2) + (e3 <<< 6) + (e3 <<< 8) - (e3 <<< 0) - (e3 <<< 4);
  wire signed [28:0] r3 = p3 + 29'sd32;
  wire signed [19:0] t3 = r3 >>> 6;
  wire signed [28:0] p4; // -819 / 2^11
  wire signed [28:0] e4 = y1;
  assign p4 = (e4 <<< 0) + (e4 <<< 4) + (e4 <<< 8) - (e4 <<< 2) - (e4 <<< 6) - (e4 <<< 10);
  wire signed [29:0] r4 = p4 + 30'sd64;
  wire signed [19:0] t4 = r4 >>> 7;
  wire signed [19:0] s = t1 + t2 + t3 + t4;
  wire signed [19:0] sr = s + 20'sd8;
  wire signed [15:0] yn = sr >>> 4;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      y0 <= 0;
      y1 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      y0 <= yn;
      y1 <= y0;
    end
endmodule
