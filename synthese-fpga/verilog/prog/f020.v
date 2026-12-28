// x : 13 bits dont 5 de fraction ; y : 13 bits dont 4 de fraction ; accumulateur : 9 bits de fraction
module filtre (
  input clk, input rst,
  input signed [4:0] c0, // -3 / 2^4
  input signed [5:0] c1, // -13 / 2^5
  input signed [1:0] c2, // 1 / 2^1
  input signed [5:0] c3, // 19 / 2^5
  input signed [2:0] c4, // -1 / 2^2
  input signed [4:0] c5, // 3 / 2^4
  input signed [12:0] x,
  output signed [12:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] y0;
  reg signed [12:0] y1;
  reg signed [12:0] y2;
  wire signed [18:0] p0; // -3 / 2^4
  assign p0 = x0 * c0;
  wire signed [17:0] e_0 = p0;
  wire signed [17:0] t0 = e_0 <<< 0;
  wire signed [19:0] p1; // -13 / 2^5
  assign p1 = x1 * c1;
  wire signed [20:0] r1 = p1 + 21'sd1;
  wire signed [17:0] t1 = r1 >>> 1;
  wire signed [15:0] p2; // 1 / 2^1
  assign p2 = x2 * c2;
  wire signed [17:0] e_2 = p2;
  wire signed [17:0] t2 = e_2 <<< 3;
  wire signed [19:0] p3; // 19 / 2^5
  assign p3 = y0 * c3;
  wire signed [17:0] e_3 = p3;
  wire signed [17:0] t3 = e_3 <<< 0;
  wire signed [16:0] p4; // -1 / 2^2
  assign p4 = y1 * c4;
  wire signed [17:0] e_4 = p4;
  wire signed [17:0] t4 = e_4 <<< 3;
  wire signed [18:0] p5; // 3 / 2^4
  assign p5 = y2 * c5;
  wire signed [17:0] e_5 = p5;
  wire signed [17:0] t5 = e_5 <<< 1;
  wire signed [17:0] s = t0 + t1 + t2 + t3 + t4 + t5;
  wire signed [17:0] sr = s + 18'sd16;
  wire signed [12:0] yn = sr >>> 5;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
    end
endmodule
