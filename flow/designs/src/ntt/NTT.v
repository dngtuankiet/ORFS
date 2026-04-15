module INTorusADD(
  input         clock,
  input  [26:0] io_A, // @[src/main/scala/INTorus.scala 13:16]
  input  [26:0] io_B, // @[src/main/scala/INTorus.scala 13:16]
  output [26:0] io_Y // @[src/main/scala/INTorus.scala 13:16]
);
  reg [27:0] sum; // @[src/main/scala/INTorus.scala 15:22]
  wire [27:0] _io_Y_T_3 = $signed(sum) - 28'sh2710001; // @[src/main/scala/INTorus.scala 16:34]
  wire [26:0] _io_Y_T_6 = 27'sh0 - 27'sh2710001; // @[src/main/scala/INTorus.scala 16:56]
  wire [27:0] _GEN_0 = {{1{_io_Y_T_6[26]}},_io_Y_T_6}; // @[src/main/scala/INTorus.scala 16:53]
  wire [27:0] _io_Y_T_10 = $signed(sum) + 28'sh2710001; // @[src/main/scala/INTorus.scala 16:71]
  wire [27:0] _io_Y_T_11 = $signed(sum) <= $signed(_GEN_0) ? $signed(_io_Y_T_10) : $signed(sum); // @[src/main/scala/INTorus.scala 16:48]
  wire [27:0] _io_Y_T_12 = $signed(sum) >= 28'sh2710001 ? $signed(_io_Y_T_3) : $signed(_io_Y_T_11); // @[src/main/scala/INTorus.scala 16:16]
  assign io_Y = _io_Y_T_12[26:0]; // @[src/main/scala/INTorus.scala 16:10]
  always @(posedge clock) begin
    sum <= $signed(io_A) + $signed(io_B); // @[src/main/scala/INTorus.scala 15:28]
  end
endmodule
module INTorusSUB(
  input         clock,
  input  [26:0] io_A, // @[src/main/scala/INTorus.scala 20:16]
  input  [26:0] io_B, // @[src/main/scala/INTorus.scala 20:16]
  output [26:0] io_Y // @[src/main/scala/INTorus.scala 20:16]
);
  reg [27:0] sub; // @[src/main/scala/INTorus.scala 21:22]
  wire [27:0] _io_Y_T_3 = $signed(sub) - 28'sh2710001; // @[src/main/scala/INTorus.scala 22:34]
  wire [26:0] _io_Y_T_6 = 27'sh0 - 27'sh2710001; // @[src/main/scala/INTorus.scala 22:56]
  wire [27:0] _GEN_0 = {{1{_io_Y_T_6[26]}},_io_Y_T_6}; // @[src/main/scala/INTorus.scala 22:53]
  wire [27:0] _io_Y_T_10 = $signed(sub) + 28'sh2710001; // @[src/main/scala/INTorus.scala 22:71]
  wire [27:0] _io_Y_T_11 = $signed(sub) <= $signed(_GEN_0) ? $signed(_io_Y_T_10) : $signed(sub); // @[src/main/scala/INTorus.scala 22:48]
  wire [27:0] _io_Y_T_12 = $signed(sub) >= 28'sh2710001 ? $signed(_io_Y_T_3) : $signed(_io_Y_T_11); // @[src/main/scala/INTorus.scala 22:16]
  assign io_Y = _io_Y_T_12[26:0]; // @[src/main/scala/INTorus.scala 22:10]
  always @(posedge clock) begin
    sub <= $signed(io_A) - $signed(io_B); // @[src/main/scala/INTorus.scala 21:28]
  end
endmodule
module ButterflyBothMod(
  input         clock,
  input  [26:0] io_A, // @[src/main/scala/ButterflyADD.scala 5:16]
  input  [26:0] io_B, // @[src/main/scala/ButterflyADD.scala 5:16]
  output [26:0] io_ADDY, // @[src/main/scala/ButterflyADD.scala 5:16]
  output [26:0] io_SUBY // @[src/main/scala/ButterflyADD.scala 5:16]
);
  wire  adder_clock; // @[src/main/scala/ButterflyADD.scala 12:23]
  wire [26:0] adder_io_A; // @[src/main/scala/ButterflyADD.scala 12:23]
  wire [26:0] adder_io_B; // @[src/main/scala/ButterflyADD.scala 12:23]
  wire [26:0] adder_io_Y; // @[src/main/scala/ButterflyADD.scala 12:23]
  wire  suber_clock; // @[src/main/scala/ButterflyADD.scala 17:23]
  wire [26:0] suber_io_A; // @[src/main/scala/ButterflyADD.scala 17:23]
  wire [26:0] suber_io_B; // @[src/main/scala/ButterflyADD.scala 17:23]
  wire [26:0] suber_io_Y; // @[src/main/scala/ButterflyADD.scala 17:23]
  INTorusADD adder ( // @[src/main/scala/ButterflyADD.scala 12:23]
    .clock(adder_clock),
    .io_A(adder_io_A),
    .io_B(adder_io_B),
    .io_Y(adder_io_Y)
  );
  INTorusSUB suber ( // @[src/main/scala/ButterflyADD.scala 17:23]
    .clock(suber_clock),
    .io_A(suber_io_A),
    .io_B(suber_io_B),
    .io_Y(suber_io_Y)
  );
  assign io_ADDY = adder_io_Y; // @[src/main/scala/ButterflyADD.scala 15:13]
  assign io_SUBY = suber_io_Y; // @[src/main/scala/ButterflyADD.scala 20:13]
  assign adder_clock = clock;
  assign adder_io_A = io_A; // @[src/main/scala/ButterflyADD.scala 13:16]
  assign adder_io_B = io_B; // @[src/main/scala/ButterflyADD.scala 14:16]
  assign suber_clock = clock;
  assign suber_io_A = io_A; // @[src/main/scala/ButterflyADD.scala 18:16]
  assign suber_io_B = io_B; // @[src/main/scala/ButterflyADD.scala 19:16]
endmodule
module ButterflyAddBothMod(
  input         clock,
  input  [26:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_2, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_3, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_4, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_5, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_6, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_7, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_8, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_9, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_10, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_11, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_12, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_13, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_14, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_15, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_0, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_1, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_2, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_3, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_4, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_5, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_6, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_7, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_8, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_9, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_10, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_11, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_12, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_13, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_14, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_15 // @[src/main/scala/ButterflyADD.scala 40:16]
);
  wire  butterflys_0_clock; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_0_io_A; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_0_io_B; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_0_io_ADDY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_0_io_SUBY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire  butterflys_1_clock; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_1_io_A; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_1_io_B; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_1_io_ADDY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_1_io_SUBY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire  butterflys_2_clock; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_2_io_A; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_2_io_B; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_2_io_ADDY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_2_io_SUBY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire  butterflys_3_clock; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_3_io_A; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_3_io_B; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_3_io_ADDY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_3_io_SUBY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire  butterflys_4_clock; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_4_io_A; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_4_io_B; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_4_io_ADDY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_4_io_SUBY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire  butterflys_5_clock; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_5_io_A; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_5_io_B; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_5_io_ADDY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_5_io_SUBY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire  butterflys_6_clock; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_6_io_A; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_6_io_B; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_6_io_ADDY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_6_io_SUBY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire  butterflys_7_clock; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_7_io_A; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_7_io_B; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_7_io_ADDY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_7_io_SUBY; // @[src/main/scala/ButterflyADD.scala 45:25]
  ButterflyBothMod butterflys_0 ( // @[src/main/scala/ButterflyADD.scala 45:25]
    .clock(butterflys_0_clock),
    .io_A(butterflys_0_io_A),
    .io_B(butterflys_0_io_B),
    .io_ADDY(butterflys_0_io_ADDY),
    .io_SUBY(butterflys_0_io_SUBY)
  );
  ButterflyBothMod butterflys_1 ( // @[src/main/scala/ButterflyADD.scala 45:25]
    .clock(butterflys_1_clock),
    .io_A(butterflys_1_io_A),
    .io_B(butterflys_1_io_B),
    .io_ADDY(butterflys_1_io_ADDY),
    .io_SUBY(butterflys_1_io_SUBY)
  );
  ButterflyBothMod butterflys_2 ( // @[src/main/scala/ButterflyADD.scala 45:25]
    .clock(butterflys_2_clock),
    .io_A(butterflys_2_io_A),
    .io_B(butterflys_2_io_B),
    .io_ADDY(butterflys_2_io_ADDY),
    .io_SUBY(butterflys_2_io_SUBY)
  );
  ButterflyBothMod butterflys_3 ( // @[src/main/scala/ButterflyADD.scala 45:25]
    .clock(butterflys_3_clock),
    .io_A(butterflys_3_io_A),
    .io_B(butterflys_3_io_B),
    .io_ADDY(butterflys_3_io_ADDY),
    .io_SUBY(butterflys_3_io_SUBY)
  );
  ButterflyBothMod butterflys_4 ( // @[src/main/scala/ButterflyADD.scala 45:25]
    .clock(butterflys_4_clock),
    .io_A(butterflys_4_io_A),
    .io_B(butterflys_4_io_B),
    .io_ADDY(butterflys_4_io_ADDY),
    .io_SUBY(butterflys_4_io_SUBY)
  );
  ButterflyBothMod butterflys_5 ( // @[src/main/scala/ButterflyADD.scala 45:25]
    .clock(butterflys_5_clock),
    .io_A(butterflys_5_io_A),
    .io_B(butterflys_5_io_B),
    .io_ADDY(butterflys_5_io_ADDY),
    .io_SUBY(butterflys_5_io_SUBY)
  );
  ButterflyBothMod butterflys_6 ( // @[src/main/scala/ButterflyADD.scala 45:25]
    .clock(butterflys_6_clock),
    .io_A(butterflys_6_io_A),
    .io_B(butterflys_6_io_B),
    .io_ADDY(butterflys_6_io_ADDY),
    .io_SUBY(butterflys_6_io_SUBY)
  );
  ButterflyBothMod butterflys_7 ( // @[src/main/scala/ButterflyADD.scala 45:25]
    .clock(butterflys_7_clock),
    .io_A(butterflys_7_io_A),
    .io_B(butterflys_7_io_B),
    .io_ADDY(butterflys_7_io_ADDY),
    .io_SUBY(butterflys_7_io_SUBY)
  );
  assign io_out_0 = butterflys_0_io_ADDY; // @[src/main/scala/ButterflyADD.scala 51:19]
  assign io_out_1 = butterflys_1_io_ADDY; // @[src/main/scala/ButterflyADD.scala 51:19]
  assign io_out_2 = butterflys_2_io_ADDY; // @[src/main/scala/ButterflyADD.scala 51:19]
  assign io_out_3 = butterflys_3_io_ADDY; // @[src/main/scala/ButterflyADD.scala 51:19]
  assign io_out_4 = butterflys_4_io_ADDY; // @[src/main/scala/ButterflyADD.scala 51:19]
  assign io_out_5 = butterflys_5_io_ADDY; // @[src/main/scala/ButterflyADD.scala 51:19]
  assign io_out_6 = butterflys_6_io_ADDY; // @[src/main/scala/ButterflyADD.scala 51:19]
  assign io_out_7 = butterflys_7_io_ADDY; // @[src/main/scala/ButterflyADD.scala 51:19]
  assign io_out_8 = butterflys_0_io_SUBY; // @[src/main/scala/ButterflyADD.scala 52:26]
  assign io_out_9 = butterflys_1_io_SUBY; // @[src/main/scala/ButterflyADD.scala 52:26]
  assign io_out_10 = butterflys_2_io_SUBY; // @[src/main/scala/ButterflyADD.scala 52:26]
  assign io_out_11 = butterflys_3_io_SUBY; // @[src/main/scala/ButterflyADD.scala 52:26]
  assign io_out_12 = butterflys_4_io_SUBY; // @[src/main/scala/ButterflyADD.scala 52:26]
  assign io_out_13 = butterflys_5_io_SUBY; // @[src/main/scala/ButterflyADD.scala 52:26]
  assign io_out_14 = butterflys_6_io_SUBY; // @[src/main/scala/ButterflyADD.scala 52:26]
  assign io_out_15 = butterflys_7_io_SUBY; // @[src/main/scala/ButterflyADD.scala 52:26]
  assign butterflys_0_clock = clock;
  assign butterflys_0_io_A = io_in_0; // @[src/main/scala/ButterflyADD.scala 49:18]
  assign butterflys_0_io_B = io_in_8; // @[src/main/scala/ButterflyADD.scala 50:18]
  assign butterflys_1_clock = clock;
  assign butterflys_1_io_A = io_in_1; // @[src/main/scala/ButterflyADD.scala 49:18]
  assign butterflys_1_io_B = io_in_9; // @[src/main/scala/ButterflyADD.scala 50:18]
  assign butterflys_2_clock = clock;
  assign butterflys_2_io_A = io_in_2; // @[src/main/scala/ButterflyADD.scala 49:18]
  assign butterflys_2_io_B = io_in_10; // @[src/main/scala/ButterflyADD.scala 50:18]
  assign butterflys_3_clock = clock;
  assign butterflys_3_io_A = io_in_3; // @[src/main/scala/ButterflyADD.scala 49:18]
  assign butterflys_3_io_B = io_in_11; // @[src/main/scala/ButterflyADD.scala 50:18]
  assign butterflys_4_clock = clock;
  assign butterflys_4_io_A = io_in_4; // @[src/main/scala/ButterflyADD.scala 49:18]
  assign butterflys_4_io_B = io_in_12; // @[src/main/scala/ButterflyADD.scala 50:18]
  assign butterflys_5_clock = clock;
  assign butterflys_5_io_A = io_in_5; // @[src/main/scala/ButterflyADD.scala 49:18]
  assign butterflys_5_io_B = io_in_13; // @[src/main/scala/ButterflyADD.scala 50:18]
  assign butterflys_6_clock = clock;
  assign butterflys_6_io_A = io_in_6; // @[src/main/scala/ButterflyADD.scala 49:18]
  assign butterflys_6_io_B = io_in_14; // @[src/main/scala/ButterflyADD.scala 50:18]
  assign butterflys_7_clock = clock;
  assign butterflys_7_io_A = io_in_7; // @[src/main/scala/ButterflyADD.scala 49:18]
  assign butterflys_7_io_B = io_in_15; // @[src/main/scala/ButterflyADD.scala 50:18]
endmodule
module INTorusConstTwiddleMul(
  input         clock,
  input  [27:0] io_A, // @[src/main/scala/INTorus.scala 45:16]
  output [53:0] io_Y // @[src/main/scala/INTorus.scala 45:16]
);
  reg [33:0] io_Y_REG; // @[src/main/scala/INTorus.scala 49:20]
  wire [41:0] _io_Y_T_1 = {$signed(io_Y_REG), 8'h0}; // @[src/main/scala/INTorus.scala 49:82]
  assign io_Y = {{12{_io_Y_T_1[41]}},_io_Y_T_1}; // @[src/main/scala/INTorus.scala 49:10]
  always @(posedge clock) begin
    io_Y_REG <= $signed(io_A) * 6'sh19; // @[src/main/scala/INTorus.scala 49:25]
  end
endmodule
module NTTradixButterflyUnitRadix4noSREDC(
  input         clock,
  input  [26:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_2, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_3, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_4, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_5, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_6, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_7, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_8, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_9, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_10, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_11, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_12, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_13, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_14, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_15, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_16, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_17, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_18, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_19, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_20, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_21, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_22, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_23, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_24, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_25, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_26, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_27, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_28, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_29, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_30, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_31, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_0_0, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_0_1, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_0_2, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_0_3, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_0_4, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_0_5, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_0_6, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_0_7, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_1_0, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_1_1, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_1_2, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_1_3, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_1_4, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_1_5, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_1_6, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_1_7, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_0_0, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_0_1, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_0_2, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_0_3, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_0_4, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_0_5, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_0_6, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_0_7, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_1_0, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_1_1, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_1_2, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_1_3, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_1_4, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_1_5, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_1_6, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_1_7 // @[src/main/scala/ButterflyADD.scala 210:16]
);
  wire  butadderbothmodupper_clock; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_0; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_1; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_2; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_3; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_4; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_5; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_6; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_7; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_8; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_9; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_10; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_11; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_12; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_13; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_14; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_15; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_0; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_1; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_2; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_3; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_4; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_5; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_6; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_7; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_8; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_9; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_10; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_11; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_12; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_13; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_14; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_15; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire  butadderbothmodlower_clock; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_0; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_1; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_2; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_3; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_4; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_5; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_6; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_7; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_8; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_9; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_10; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_11; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_12; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_13; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_14; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_15; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_0; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_1; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_2; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_3; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_4; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_5; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_6; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_7; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_8; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_9; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_10; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_11; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_12; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_13; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_14; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_15; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire  add_clock; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_io_A; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_io_B; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_io_Y; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire  sub_clock; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_io_A; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_io_B; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_io_Y; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire  consttwidmul_clock; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [27:0] consttwidmul_io_A; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [53:0] consttwidmul_io_Y; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire  add_1_clock; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_1_io_A; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_1_io_B; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_1_io_Y; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire  sub_1_clock; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_1_io_A; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_1_io_B; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_1_io_Y; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire  consttwidmul_1_clock; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [27:0] consttwidmul_1_io_A; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [53:0] consttwidmul_1_io_Y; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire  add_2_clock; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_2_io_A; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_2_io_B; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_2_io_Y; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire  sub_2_clock; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_2_io_A; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_2_io_B; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_2_io_Y; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire  consttwidmul_2_clock; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [27:0] consttwidmul_2_io_A; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [53:0] consttwidmul_2_io_Y; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire  add_3_clock; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_3_io_A; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_3_io_B; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_3_io_Y; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire  sub_3_clock; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_3_io_A; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_3_io_B; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_3_io_Y; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire  consttwidmul_3_clock; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [27:0] consttwidmul_3_io_A; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [53:0] consttwidmul_3_io_Y; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire  add_4_clock; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_4_io_A; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_4_io_B; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_4_io_Y; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire  sub_4_clock; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_4_io_A; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_4_io_B; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_4_io_Y; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire  consttwidmul_4_clock; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [27:0] consttwidmul_4_io_A; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [53:0] consttwidmul_4_io_Y; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire  add_5_clock; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_5_io_A; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_5_io_B; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_5_io_Y; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire  sub_5_clock; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_5_io_A; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_5_io_B; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_5_io_Y; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire  consttwidmul_5_clock; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [27:0] consttwidmul_5_io_A; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [53:0] consttwidmul_5_io_Y; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire  add_6_clock; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_6_io_A; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_6_io_B; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_6_io_Y; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire  sub_6_clock; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_6_io_A; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_6_io_B; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_6_io_Y; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire  consttwidmul_6_clock; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [27:0] consttwidmul_6_io_A; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [53:0] consttwidmul_6_io_Y; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire  add_7_clock; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_7_io_A; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_7_io_B; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_7_io_Y; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire  sub_7_clock; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_7_io_A; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_7_io_B; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_7_io_Y; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire  consttwidmul_7_clock; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [27:0] consttwidmul_7_io_A; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [53:0] consttwidmul_7_io_Y; // @[src/main/scala/ButterflyADD.scala 232:34]
  reg [26:0] butadderbothmodupper_io_in_0_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_0_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_1_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_1_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_2_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_2_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_3_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_3_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_4_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_4_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_5_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_5_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_6_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_6_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_7_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_7_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_8_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_8_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_9_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_9_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_10_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_10_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_11_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_11_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_12_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_12_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_13_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_13_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_14_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_14_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_15_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_15_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] io_outeven_0_0_r; // @[src/main/scala/ButterflyADD.scala 227:42]
  reg [26:0] io_outeven_1_0_r; // @[src/main/scala/ButterflyADD.scala 230:42]
  reg [26:0] io_outodd_0_0_r; // @[src/main/scala/ButterflyADD.scala 234:55]
  wire [53:0] _GEN_48 = {{27{io_outodd_0_0_r[26]}},io_outodd_0_0_r}; // @[src/main/scala/ButterflyADD.scala 234:115]
  reg [53:0] io_outodd_0_0_r_1; // @[src/main/scala/ButterflyADD.scala 234:41]
  reg [26:0] io_outodd_1_0_r; // @[src/main/scala/ButterflyADD.scala 235:55]
  wire [53:0] _GEN_49 = {{27{io_outodd_1_0_r[26]}},io_outodd_1_0_r}; // @[src/main/scala/ButterflyADD.scala 235:115]
  reg [53:0] io_outodd_1_0_r_1; // @[src/main/scala/ButterflyADD.scala 235:41]
  reg [26:0] io_outeven_0_1_r; // @[src/main/scala/ButterflyADD.scala 227:42]
  reg [26:0] io_outeven_1_1_r; // @[src/main/scala/ButterflyADD.scala 230:42]
  reg [26:0] io_outodd_0_1_r; // @[src/main/scala/ButterflyADD.scala 234:55]
  wire [53:0] _GEN_50 = {{27{io_outodd_0_1_r[26]}},io_outodd_0_1_r}; // @[src/main/scala/ButterflyADD.scala 234:115]
  reg [53:0] io_outodd_0_1_r_1; // @[src/main/scala/ButterflyADD.scala 234:41]
  reg [26:0] io_outodd_1_1_r; // @[src/main/scala/ButterflyADD.scala 235:55]
  wire [53:0] _GEN_51 = {{27{io_outodd_1_1_r[26]}},io_outodd_1_1_r}; // @[src/main/scala/ButterflyADD.scala 235:115]
  reg [53:0] io_outodd_1_1_r_1; // @[src/main/scala/ButterflyADD.scala 235:41]
  reg [26:0] io_outeven_0_2_r; // @[src/main/scala/ButterflyADD.scala 227:42]
  reg [26:0] io_outeven_1_2_r; // @[src/main/scala/ButterflyADD.scala 230:42]
  reg [26:0] io_outodd_0_2_r; // @[src/main/scala/ButterflyADD.scala 234:55]
  wire [53:0] _GEN_52 = {{27{io_outodd_0_2_r[26]}},io_outodd_0_2_r}; // @[src/main/scala/ButterflyADD.scala 234:115]
  reg [53:0] io_outodd_0_2_r_1; // @[src/main/scala/ButterflyADD.scala 234:41]
  reg [26:0] io_outodd_1_2_r; // @[src/main/scala/ButterflyADD.scala 235:55]
  wire [53:0] _GEN_53 = {{27{io_outodd_1_2_r[26]}},io_outodd_1_2_r}; // @[src/main/scala/ButterflyADD.scala 235:115]
  reg [53:0] io_outodd_1_2_r_1; // @[src/main/scala/ButterflyADD.scala 235:41]
  reg [26:0] io_outeven_0_3_r; // @[src/main/scala/ButterflyADD.scala 227:42]
  reg [26:0] io_outeven_1_3_r; // @[src/main/scala/ButterflyADD.scala 230:42]
  reg [26:0] io_outodd_0_3_r; // @[src/main/scala/ButterflyADD.scala 234:55]
  wire [53:0] _GEN_54 = {{27{io_outodd_0_3_r[26]}},io_outodd_0_3_r}; // @[src/main/scala/ButterflyADD.scala 234:115]
  reg [53:0] io_outodd_0_3_r_1; // @[src/main/scala/ButterflyADD.scala 234:41]
  reg [26:0] io_outodd_1_3_r; // @[src/main/scala/ButterflyADD.scala 235:55]
  wire [53:0] _GEN_55 = {{27{io_outodd_1_3_r[26]}},io_outodd_1_3_r}; // @[src/main/scala/ButterflyADD.scala 235:115]
  reg [53:0] io_outodd_1_3_r_1; // @[src/main/scala/ButterflyADD.scala 235:41]
  reg [26:0] io_outeven_0_4_r; // @[src/main/scala/ButterflyADD.scala 227:42]
  reg [26:0] io_outeven_1_4_r; // @[src/main/scala/ButterflyADD.scala 230:42]
  reg [26:0] io_outodd_0_4_r; // @[src/main/scala/ButterflyADD.scala 234:55]
  wire [53:0] _GEN_56 = {{27{io_outodd_0_4_r[26]}},io_outodd_0_4_r}; // @[src/main/scala/ButterflyADD.scala 234:115]
  reg [53:0] io_outodd_0_4_r_1; // @[src/main/scala/ButterflyADD.scala 234:41]
  reg [26:0] io_outodd_1_4_r; // @[src/main/scala/ButterflyADD.scala 235:55]
  wire [53:0] _GEN_57 = {{27{io_outodd_1_4_r[26]}},io_outodd_1_4_r}; // @[src/main/scala/ButterflyADD.scala 235:115]
  reg [53:0] io_outodd_1_4_r_1; // @[src/main/scala/ButterflyADD.scala 235:41]
  reg [26:0] io_outeven_0_5_r; // @[src/main/scala/ButterflyADD.scala 227:42]
  reg [26:0] io_outeven_1_5_r; // @[src/main/scala/ButterflyADD.scala 230:42]
  reg [26:0] io_outodd_0_5_r; // @[src/main/scala/ButterflyADD.scala 234:55]
  wire [53:0] _GEN_58 = {{27{io_outodd_0_5_r[26]}},io_outodd_0_5_r}; // @[src/main/scala/ButterflyADD.scala 234:115]
  reg [53:0] io_outodd_0_5_r_1; // @[src/main/scala/ButterflyADD.scala 234:41]
  reg [26:0] io_outodd_1_5_r; // @[src/main/scala/ButterflyADD.scala 235:55]
  wire [53:0] _GEN_59 = {{27{io_outodd_1_5_r[26]}},io_outodd_1_5_r}; // @[src/main/scala/ButterflyADD.scala 235:115]
  reg [53:0] io_outodd_1_5_r_1; // @[src/main/scala/ButterflyADD.scala 235:41]
  reg [26:0] io_outeven_0_6_r; // @[src/main/scala/ButterflyADD.scala 227:42]
  reg [26:0] io_outeven_1_6_r; // @[src/main/scala/ButterflyADD.scala 230:42]
  reg [26:0] io_outodd_0_6_r; // @[src/main/scala/ButterflyADD.scala 234:55]
  wire [53:0] _GEN_60 = {{27{io_outodd_0_6_r[26]}},io_outodd_0_6_r}; // @[src/main/scala/ButterflyADD.scala 234:115]
  reg [53:0] io_outodd_0_6_r_1; // @[src/main/scala/ButterflyADD.scala 234:41]
  reg [26:0] io_outodd_1_6_r; // @[src/main/scala/ButterflyADD.scala 235:55]
  wire [53:0] _GEN_61 = {{27{io_outodd_1_6_r[26]}},io_outodd_1_6_r}; // @[src/main/scala/ButterflyADD.scala 235:115]
  reg [53:0] io_outodd_1_6_r_1; // @[src/main/scala/ButterflyADD.scala 235:41]
  reg [26:0] io_outeven_0_7_r; // @[src/main/scala/ButterflyADD.scala 227:42]
  reg [26:0] io_outeven_1_7_r; // @[src/main/scala/ButterflyADD.scala 230:42]
  reg [26:0] io_outodd_0_7_r; // @[src/main/scala/ButterflyADD.scala 234:55]
  wire [53:0] _GEN_62 = {{27{io_outodd_0_7_r[26]}},io_outodd_0_7_r}; // @[src/main/scala/ButterflyADD.scala 234:115]
  reg [53:0] io_outodd_0_7_r_1; // @[src/main/scala/ButterflyADD.scala 234:41]
  reg [26:0] io_outodd_1_7_r; // @[src/main/scala/ButterflyADD.scala 235:55]
  wire [53:0] _GEN_63 = {{27{io_outodd_1_7_r[26]}},io_outodd_1_7_r}; // @[src/main/scala/ButterflyADD.scala 235:115]
  reg [53:0] io_outodd_1_7_r_1; // @[src/main/scala/ButterflyADD.scala 235:41]
  ButterflyAddBothMod butadderbothmodupper ( // @[src/main/scala/ButterflyADD.scala 216:38]
    .clock(butadderbothmodupper_clock),
    .io_in_0(butadderbothmodupper_io_in_0),
    .io_in_1(butadderbothmodupper_io_in_1),
    .io_in_2(butadderbothmodupper_io_in_2),
    .io_in_3(butadderbothmodupper_io_in_3),
    .io_in_4(butadderbothmodupper_io_in_4),
    .io_in_5(butadderbothmodupper_io_in_5),
    .io_in_6(butadderbothmodupper_io_in_6),
    .io_in_7(butadderbothmodupper_io_in_7),
    .io_in_8(butadderbothmodupper_io_in_8),
    .io_in_9(butadderbothmodupper_io_in_9),
    .io_in_10(butadderbothmodupper_io_in_10),
    .io_in_11(butadderbothmodupper_io_in_11),
    .io_in_12(butadderbothmodupper_io_in_12),
    .io_in_13(butadderbothmodupper_io_in_13),
    .io_in_14(butadderbothmodupper_io_in_14),
    .io_in_15(butadderbothmodupper_io_in_15),
    .io_out_0(butadderbothmodupper_io_out_0),
    .io_out_1(butadderbothmodupper_io_out_1),
    .io_out_2(butadderbothmodupper_io_out_2),
    .io_out_3(butadderbothmodupper_io_out_3),
    .io_out_4(butadderbothmodupper_io_out_4),
    .io_out_5(butadderbothmodupper_io_out_5),
    .io_out_6(butadderbothmodupper_io_out_6),
    .io_out_7(butadderbothmodupper_io_out_7),
    .io_out_8(butadderbothmodupper_io_out_8),
    .io_out_9(butadderbothmodupper_io_out_9),
    .io_out_10(butadderbothmodupper_io_out_10),
    .io_out_11(butadderbothmodupper_io_out_11),
    .io_out_12(butadderbothmodupper_io_out_12),
    .io_out_13(butadderbothmodupper_io_out_13),
    .io_out_14(butadderbothmodupper_io_out_14),
    .io_out_15(butadderbothmodupper_io_out_15)
  );
  ButterflyAddBothMod butadderbothmodlower ( // @[src/main/scala/ButterflyADD.scala 217:38]
    .clock(butadderbothmodlower_clock),
    .io_in_0(butadderbothmodlower_io_in_0),
    .io_in_1(butadderbothmodlower_io_in_1),
    .io_in_2(butadderbothmodlower_io_in_2),
    .io_in_3(butadderbothmodlower_io_in_3),
    .io_in_4(butadderbothmodlower_io_in_4),
    .io_in_5(butadderbothmodlower_io_in_5),
    .io_in_6(butadderbothmodlower_io_in_6),
    .io_in_7(butadderbothmodlower_io_in_7),
    .io_in_8(butadderbothmodlower_io_in_8),
    .io_in_9(butadderbothmodlower_io_in_9),
    .io_in_10(butadderbothmodlower_io_in_10),
    .io_in_11(butadderbothmodlower_io_in_11),
    .io_in_12(butadderbothmodlower_io_in_12),
    .io_in_13(butadderbothmodlower_io_in_13),
    .io_in_14(butadderbothmodlower_io_in_14),
    .io_in_15(butadderbothmodlower_io_in_15),
    .io_out_0(butadderbothmodlower_io_out_0),
    .io_out_1(butadderbothmodlower_io_out_1),
    .io_out_2(butadderbothmodlower_io_out_2),
    .io_out_3(butadderbothmodlower_io_out_3),
    .io_out_4(butadderbothmodlower_io_out_4),
    .io_out_5(butadderbothmodlower_io_out_5),
    .io_out_6(butadderbothmodlower_io_out_6),
    .io_out_7(butadderbothmodlower_io_out_7),
    .io_out_8(butadderbothmodlower_io_out_8),
    .io_out_9(butadderbothmodlower_io_out_9),
    .io_out_10(butadderbothmodlower_io_out_10),
    .io_out_11(butadderbothmodlower_io_out_11),
    .io_out_12(butadderbothmodlower_io_out_12),
    .io_out_13(butadderbothmodlower_io_out_13),
    .io_out_14(butadderbothmodlower_io_out_14),
    .io_out_15(butadderbothmodlower_io_out_15)
  );
  INTorusADD add ( // @[src/main/scala/ButterflyADD.scala 223:25]
    .clock(add_clock),
    .io_A(add_io_A),
    .io_B(add_io_B),
    .io_Y(add_io_Y)
  );
  INTorusSUB sub ( // @[src/main/scala/ButterflyADD.scala 224:25]
    .clock(sub_clock),
    .io_A(sub_io_A),
    .io_B(sub_io_B),
    .io_Y(sub_io_Y)
  );
  INTorusConstTwiddleMul consttwidmul ( // @[src/main/scala/ButterflyADD.scala 232:34]
    .clock(consttwidmul_clock),
    .io_A(consttwidmul_io_A),
    .io_Y(consttwidmul_io_Y)
  );
  INTorusADD add_1 ( // @[src/main/scala/ButterflyADD.scala 223:25]
    .clock(add_1_clock),
    .io_A(add_1_io_A),
    .io_B(add_1_io_B),
    .io_Y(add_1_io_Y)
  );
  INTorusSUB sub_1 ( // @[src/main/scala/ButterflyADD.scala 224:25]
    .clock(sub_1_clock),
    .io_A(sub_1_io_A),
    .io_B(sub_1_io_B),
    .io_Y(sub_1_io_Y)
  );
  INTorusConstTwiddleMul consttwidmul_1 ( // @[src/main/scala/ButterflyADD.scala 232:34]
    .clock(consttwidmul_1_clock),
    .io_A(consttwidmul_1_io_A),
    .io_Y(consttwidmul_1_io_Y)
  );
  INTorusADD add_2 ( // @[src/main/scala/ButterflyADD.scala 223:25]
    .clock(add_2_clock),
    .io_A(add_2_io_A),
    .io_B(add_2_io_B),
    .io_Y(add_2_io_Y)
  );
  INTorusSUB sub_2 ( // @[src/main/scala/ButterflyADD.scala 224:25]
    .clock(sub_2_clock),
    .io_A(sub_2_io_A),
    .io_B(sub_2_io_B),
    .io_Y(sub_2_io_Y)
  );
  INTorusConstTwiddleMul consttwidmul_2 ( // @[src/main/scala/ButterflyADD.scala 232:34]
    .clock(consttwidmul_2_clock),
    .io_A(consttwidmul_2_io_A),
    .io_Y(consttwidmul_2_io_Y)
  );
  INTorusADD add_3 ( // @[src/main/scala/ButterflyADD.scala 223:25]
    .clock(add_3_clock),
    .io_A(add_3_io_A),
    .io_B(add_3_io_B),
    .io_Y(add_3_io_Y)
  );
  INTorusSUB sub_3 ( // @[src/main/scala/ButterflyADD.scala 224:25]
    .clock(sub_3_clock),
    .io_A(sub_3_io_A),
    .io_B(sub_3_io_B),
    .io_Y(sub_3_io_Y)
  );
  INTorusConstTwiddleMul consttwidmul_3 ( // @[src/main/scala/ButterflyADD.scala 232:34]
    .clock(consttwidmul_3_clock),
    .io_A(consttwidmul_3_io_A),
    .io_Y(consttwidmul_3_io_Y)
  );
  INTorusADD add_4 ( // @[src/main/scala/ButterflyADD.scala 223:25]
    .clock(add_4_clock),
    .io_A(add_4_io_A),
    .io_B(add_4_io_B),
    .io_Y(add_4_io_Y)
  );
  INTorusSUB sub_4 ( // @[src/main/scala/ButterflyADD.scala 224:25]
    .clock(sub_4_clock),
    .io_A(sub_4_io_A),
    .io_B(sub_4_io_B),
    .io_Y(sub_4_io_Y)
  );
  INTorusConstTwiddleMul consttwidmul_4 ( // @[src/main/scala/ButterflyADD.scala 232:34]
    .clock(consttwidmul_4_clock),
    .io_A(consttwidmul_4_io_A),
    .io_Y(consttwidmul_4_io_Y)
  );
  INTorusADD add_5 ( // @[src/main/scala/ButterflyADD.scala 223:25]
    .clock(add_5_clock),
    .io_A(add_5_io_A),
    .io_B(add_5_io_B),
    .io_Y(add_5_io_Y)
  );
  INTorusSUB sub_5 ( // @[src/main/scala/ButterflyADD.scala 224:25]
    .clock(sub_5_clock),
    .io_A(sub_5_io_A),
    .io_B(sub_5_io_B),
    .io_Y(sub_5_io_Y)
  );
  INTorusConstTwiddleMul consttwidmul_5 ( // @[src/main/scala/ButterflyADD.scala 232:34]
    .clock(consttwidmul_5_clock),
    .io_A(consttwidmul_5_io_A),
    .io_Y(consttwidmul_5_io_Y)
  );
  INTorusADD add_6 ( // @[src/main/scala/ButterflyADD.scala 223:25]
    .clock(add_6_clock),
    .io_A(add_6_io_A),
    .io_B(add_6_io_B),
    .io_Y(add_6_io_Y)
  );
  INTorusSUB sub_6 ( // @[src/main/scala/ButterflyADD.scala 224:25]
    .clock(sub_6_clock),
    .io_A(sub_6_io_A),
    .io_B(sub_6_io_B),
    .io_Y(sub_6_io_Y)
  );
  INTorusConstTwiddleMul consttwidmul_6 ( // @[src/main/scala/ButterflyADD.scala 232:34]
    .clock(consttwidmul_6_clock),
    .io_A(consttwidmul_6_io_A),
    .io_Y(consttwidmul_6_io_Y)
  );
  INTorusADD add_7 ( // @[src/main/scala/ButterflyADD.scala 223:25]
    .clock(add_7_clock),
    .io_A(add_7_io_A),
    .io_B(add_7_io_B),
    .io_Y(add_7_io_Y)
  );
  INTorusSUB sub_7 ( // @[src/main/scala/ButterflyADD.scala 224:25]
    .clock(sub_7_clock),
    .io_A(sub_7_io_A),
    .io_B(sub_7_io_B),
    .io_Y(sub_7_io_Y)
  );
  INTorusConstTwiddleMul consttwidmul_7 ( // @[src/main/scala/ButterflyADD.scala 232:34]
    .clock(consttwidmul_7_clock),
    .io_A(consttwidmul_7_io_A),
    .io_Y(consttwidmul_7_io_Y)
  );
  assign io_outeven_0_0 = io_outeven_0_0_r; // @[src/main/scala/ButterflyADD.scala 227:26]
  assign io_outeven_0_1 = io_outeven_0_1_r; // @[src/main/scala/ButterflyADD.scala 227:26]
  assign io_outeven_0_2 = io_outeven_0_2_r; // @[src/main/scala/ButterflyADD.scala 227:26]
  assign io_outeven_0_3 = io_outeven_0_3_r; // @[src/main/scala/ButterflyADD.scala 227:26]
  assign io_outeven_0_4 = io_outeven_0_4_r; // @[src/main/scala/ButterflyADD.scala 227:26]
  assign io_outeven_0_5 = io_outeven_0_5_r; // @[src/main/scala/ButterflyADD.scala 227:26]
  assign io_outeven_0_6 = io_outeven_0_6_r; // @[src/main/scala/ButterflyADD.scala 227:26]
  assign io_outeven_0_7 = io_outeven_0_7_r; // @[src/main/scala/ButterflyADD.scala 227:26]
  assign io_outeven_1_0 = io_outeven_1_0_r; // @[src/main/scala/ButterflyADD.scala 230:26]
  assign io_outeven_1_1 = io_outeven_1_1_r; // @[src/main/scala/ButterflyADD.scala 230:26]
  assign io_outeven_1_2 = io_outeven_1_2_r; // @[src/main/scala/ButterflyADD.scala 230:26]
  assign io_outeven_1_3 = io_outeven_1_3_r; // @[src/main/scala/ButterflyADD.scala 230:26]
  assign io_outeven_1_4 = io_outeven_1_4_r; // @[src/main/scala/ButterflyADD.scala 230:26]
  assign io_outeven_1_5 = io_outeven_1_5_r; // @[src/main/scala/ButterflyADD.scala 230:26]
  assign io_outeven_1_6 = io_outeven_1_6_r; // @[src/main/scala/ButterflyADD.scala 230:26]
  assign io_outeven_1_7 = io_outeven_1_7_r; // @[src/main/scala/ButterflyADD.scala 230:26]
  assign io_outodd_0_0 = io_outodd_0_0_r_1; // @[src/main/scala/ButterflyADD.scala 234:25]
  assign io_outodd_0_1 = io_outodd_0_1_r_1; // @[src/main/scala/ButterflyADD.scala 234:25]
  assign io_outodd_0_2 = io_outodd_0_2_r_1; // @[src/main/scala/ButterflyADD.scala 234:25]
  assign io_outodd_0_3 = io_outodd_0_3_r_1; // @[src/main/scala/ButterflyADD.scala 234:25]
  assign io_outodd_0_4 = io_outodd_0_4_r_1; // @[src/main/scala/ButterflyADD.scala 234:25]
  assign io_outodd_0_5 = io_outodd_0_5_r_1; // @[src/main/scala/ButterflyADD.scala 234:25]
  assign io_outodd_0_6 = io_outodd_0_6_r_1; // @[src/main/scala/ButterflyADD.scala 234:25]
  assign io_outodd_0_7 = io_outodd_0_7_r_1; // @[src/main/scala/ButterflyADD.scala 234:25]
  assign io_outodd_1_0 = io_outodd_1_0_r_1; // @[src/main/scala/ButterflyADD.scala 235:25]
  assign io_outodd_1_1 = io_outodd_1_1_r_1; // @[src/main/scala/ButterflyADD.scala 235:25]
  assign io_outodd_1_2 = io_outodd_1_2_r_1; // @[src/main/scala/ButterflyADD.scala 235:25]
  assign io_outodd_1_3 = io_outodd_1_3_r_1; // @[src/main/scala/ButterflyADD.scala 235:25]
  assign io_outodd_1_4 = io_outodd_1_4_r_1; // @[src/main/scala/ButterflyADD.scala 235:25]
  assign io_outodd_1_5 = io_outodd_1_5_r_1; // @[src/main/scala/ButterflyADD.scala 235:25]
  assign io_outodd_1_6 = io_outodd_1_6_r_1; // @[src/main/scala/ButterflyADD.scala 235:25]
  assign io_outodd_1_7 = io_outodd_1_7_r_1; // @[src/main/scala/ButterflyADD.scala 235:25]
  assign butadderbothmodupper_clock = clock;
  assign butadderbothmodupper_io_in_0 = butadderbothmodupper_io_in_0_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_1 = butadderbothmodupper_io_in_1_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_2 = butadderbothmodupper_io_in_2_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_3 = butadderbothmodupper_io_in_3_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_4 = butadderbothmodupper_io_in_4_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_5 = butadderbothmodupper_io_in_5_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_6 = butadderbothmodupper_io_in_6_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_7 = butadderbothmodupper_io_in_7_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_8 = butadderbothmodupper_io_in_8_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_9 = butadderbothmodupper_io_in_9_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_10 = butadderbothmodupper_io_in_10_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_11 = butadderbothmodupper_io_in_11_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_12 = butadderbothmodupper_io_in_12_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_13 = butadderbothmodupper_io_in_13_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_14 = butadderbothmodupper_io_in_14_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_15 = butadderbothmodupper_io_in_15_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodlower_clock = clock;
  assign butadderbothmodlower_io_in_0 = butadderbothmodlower_io_in_0_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_1 = butadderbothmodlower_io_in_1_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_2 = butadderbothmodlower_io_in_2_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_3 = butadderbothmodlower_io_in_3_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_4 = butadderbothmodlower_io_in_4_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_5 = butadderbothmodlower_io_in_5_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_6 = butadderbothmodlower_io_in_6_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_7 = butadderbothmodlower_io_in_7_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_8 = butadderbothmodlower_io_in_8_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_9 = butadderbothmodlower_io_in_9_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_10 = butadderbothmodlower_io_in_10_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_11 = butadderbothmodlower_io_in_11_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_12 = butadderbothmodlower_io_in_12_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_13 = butadderbothmodlower_io_in_13_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_14 = butadderbothmodlower_io_in_14_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_15 = butadderbothmodlower_io_in_15_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign add_clock = clock;
  assign add_io_A = butadderbothmodupper_io_out_0; // @[src/main/scala/ButterflyADD.scala 225:18]
  assign add_io_B = butadderbothmodlower_io_out_0; // @[src/main/scala/ButterflyADD.scala 226:18]
  assign sub_clock = clock;
  assign sub_io_A = butadderbothmodupper_io_out_0; // @[src/main/scala/ButterflyADD.scala 228:18]
  assign sub_io_B = butadderbothmodlower_io_out_0; // @[src/main/scala/ButterflyADD.scala 229:18]
  assign consttwidmul_clock = clock;
  assign consttwidmul_io_A = {{1{butadderbothmodlower_io_out_8[26]}},butadderbothmodlower_io_out_8}; // @[src/main/scala/ButterflyADD.scala 233:27]
  assign add_1_clock = clock;
  assign add_1_io_A = butadderbothmodupper_io_out_1; // @[src/main/scala/ButterflyADD.scala 225:18]
  assign add_1_io_B = butadderbothmodlower_io_out_1; // @[src/main/scala/ButterflyADD.scala 226:18]
  assign sub_1_clock = clock;
  assign sub_1_io_A = butadderbothmodupper_io_out_1; // @[src/main/scala/ButterflyADD.scala 228:18]
  assign sub_1_io_B = butadderbothmodlower_io_out_1; // @[src/main/scala/ButterflyADD.scala 229:18]
  assign consttwidmul_1_clock = clock;
  assign consttwidmul_1_io_A = {{1{butadderbothmodlower_io_out_9[26]}},butadderbothmodlower_io_out_9}; // @[src/main/scala/ButterflyADD.scala 233:27]
  assign add_2_clock = clock;
  assign add_2_io_A = butadderbothmodupper_io_out_2; // @[src/main/scala/ButterflyADD.scala 225:18]
  assign add_2_io_B = butadderbothmodlower_io_out_2; // @[src/main/scala/ButterflyADD.scala 226:18]
  assign sub_2_clock = clock;
  assign sub_2_io_A = butadderbothmodupper_io_out_2; // @[src/main/scala/ButterflyADD.scala 228:18]
  assign sub_2_io_B = butadderbothmodlower_io_out_2; // @[src/main/scala/ButterflyADD.scala 229:18]
  assign consttwidmul_2_clock = clock;
  assign consttwidmul_2_io_A = {{1{butadderbothmodlower_io_out_10[26]}},butadderbothmodlower_io_out_10}; // @[src/main/scala/ButterflyADD.scala 233:27]
  assign add_3_clock = clock;
  assign add_3_io_A = butadderbothmodupper_io_out_3; // @[src/main/scala/ButterflyADD.scala 225:18]
  assign add_3_io_B = butadderbothmodlower_io_out_3; // @[src/main/scala/ButterflyADD.scala 226:18]
  assign sub_3_clock = clock;
  assign sub_3_io_A = butadderbothmodupper_io_out_3; // @[src/main/scala/ButterflyADD.scala 228:18]
  assign sub_3_io_B = butadderbothmodlower_io_out_3; // @[src/main/scala/ButterflyADD.scala 229:18]
  assign consttwidmul_3_clock = clock;
  assign consttwidmul_3_io_A = {{1{butadderbothmodlower_io_out_11[26]}},butadderbothmodlower_io_out_11}; // @[src/main/scala/ButterflyADD.scala 233:27]
  assign add_4_clock = clock;
  assign add_4_io_A = butadderbothmodupper_io_out_4; // @[src/main/scala/ButterflyADD.scala 225:18]
  assign add_4_io_B = butadderbothmodlower_io_out_4; // @[src/main/scala/ButterflyADD.scala 226:18]
  assign sub_4_clock = clock;
  assign sub_4_io_A = butadderbothmodupper_io_out_4; // @[src/main/scala/ButterflyADD.scala 228:18]
  assign sub_4_io_B = butadderbothmodlower_io_out_4; // @[src/main/scala/ButterflyADD.scala 229:18]
  assign consttwidmul_4_clock = clock;
  assign consttwidmul_4_io_A = {{1{butadderbothmodlower_io_out_12[26]}},butadderbothmodlower_io_out_12}; // @[src/main/scala/ButterflyADD.scala 233:27]
  assign add_5_clock = clock;
  assign add_5_io_A = butadderbothmodupper_io_out_5; // @[src/main/scala/ButterflyADD.scala 225:18]
  assign add_5_io_B = butadderbothmodlower_io_out_5; // @[src/main/scala/ButterflyADD.scala 226:18]
  assign sub_5_clock = clock;
  assign sub_5_io_A = butadderbothmodupper_io_out_5; // @[src/main/scala/ButterflyADD.scala 228:18]
  assign sub_5_io_B = butadderbothmodlower_io_out_5; // @[src/main/scala/ButterflyADD.scala 229:18]
  assign consttwidmul_5_clock = clock;
  assign consttwidmul_5_io_A = {{1{butadderbothmodlower_io_out_13[26]}},butadderbothmodlower_io_out_13}; // @[src/main/scala/ButterflyADD.scala 233:27]
  assign add_6_clock = clock;
  assign add_6_io_A = butadderbothmodupper_io_out_6; // @[src/main/scala/ButterflyADD.scala 225:18]
  assign add_6_io_B = butadderbothmodlower_io_out_6; // @[src/main/scala/ButterflyADD.scala 226:18]
  assign sub_6_clock = clock;
  assign sub_6_io_A = butadderbothmodupper_io_out_6; // @[src/main/scala/ButterflyADD.scala 228:18]
  assign sub_6_io_B = butadderbothmodlower_io_out_6; // @[src/main/scala/ButterflyADD.scala 229:18]
  assign consttwidmul_6_clock = clock;
  assign consttwidmul_6_io_A = {{1{butadderbothmodlower_io_out_14[26]}},butadderbothmodlower_io_out_14}; // @[src/main/scala/ButterflyADD.scala 233:27]
  assign add_7_clock = clock;
  assign add_7_io_A = butadderbothmodupper_io_out_7; // @[src/main/scala/ButterflyADD.scala 225:18]
  assign add_7_io_B = butadderbothmodlower_io_out_7; // @[src/main/scala/ButterflyADD.scala 226:18]
  assign sub_7_clock = clock;
  assign sub_7_io_A = butadderbothmodupper_io_out_7; // @[src/main/scala/ButterflyADD.scala 228:18]
  assign sub_7_io_B = butadderbothmodlower_io_out_7; // @[src/main/scala/ButterflyADD.scala 229:18]
  assign consttwidmul_7_clock = clock;
  assign consttwidmul_7_io_A = {{1{butadderbothmodlower_io_out_15[26]}},butadderbothmodlower_io_out_15}; // @[src/main/scala/ButterflyADD.scala 233:27]
  always @(posedge clock) begin
    butadderbothmodupper_io_in_0_REG <= io_in_0; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_0_REG <= io_in_16; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_1_REG <= io_in_1; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_1_REG <= io_in_17; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_2_REG <= io_in_2; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_2_REG <= io_in_18; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_3_REG <= io_in_3; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_3_REG <= io_in_19; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_4_REG <= io_in_4; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_4_REG <= io_in_20; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_5_REG <= io_in_5; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_5_REG <= io_in_21; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_6_REG <= io_in_6; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_6_REG <= io_in_22; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_7_REG <= io_in_7; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_7_REG <= io_in_23; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_8_REG <= io_in_8; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_8_REG <= io_in_24; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_9_REG <= io_in_9; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_9_REG <= io_in_25; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_10_REG <= io_in_10; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_10_REG <= io_in_26; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_11_REG <= io_in_11; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_11_REG <= io_in_27; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_12_REG <= io_in_12; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_12_REG <= io_in_28; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_13_REG <= io_in_13; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_13_REG <= io_in_29; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_14_REG <= io_in_14; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_14_REG <= io_in_30; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_15_REG <= io_in_15; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_15_REG <= io_in_31; // @[src/main/scala/ButterflyADD.scala 220:48]
    io_outeven_0_0_r <= add_io_Y; // @[src/main/scala/ButterflyADD.scala 227:{42,42,42}]
    io_outeven_1_0_r <= sub_io_Y; // @[src/main/scala/ButterflyADD.scala 230:{42,42,42}]
    io_outodd_0_0_r <= butadderbothmodupper_io_out_8; // @[src/main/scala/ButterflyADD.scala 234:{55,55,55}]
    io_outodd_0_0_r_1 <= $signed(_GEN_48) - $signed(consttwidmul_io_Y); // @[src/main/scala/ButterflyADD.scala 234:115]
    io_outodd_1_0_r <= butadderbothmodupper_io_out_8; // @[src/main/scala/ButterflyADD.scala 235:{55,55,55}]
    io_outodd_1_0_r_1 <= $signed(_GEN_49) + $signed(consttwidmul_io_Y); // @[src/main/scala/ButterflyADD.scala 235:115]
    io_outeven_0_1_r <= add_1_io_Y; // @[src/main/scala/ButterflyADD.scala 227:{42,42,42}]
    io_outeven_1_1_r <= sub_1_io_Y; // @[src/main/scala/ButterflyADD.scala 230:{42,42,42}]
    io_outodd_0_1_r <= butadderbothmodupper_io_out_9; // @[src/main/scala/ButterflyADD.scala 234:{55,55,55}]
    io_outodd_0_1_r_1 <= $signed(_GEN_50) - $signed(consttwidmul_1_io_Y); // @[src/main/scala/ButterflyADD.scala 234:115]
    io_outodd_1_1_r <= butadderbothmodupper_io_out_9; // @[src/main/scala/ButterflyADD.scala 235:{55,55,55}]
    io_outodd_1_1_r_1 <= $signed(_GEN_51) + $signed(consttwidmul_1_io_Y); // @[src/main/scala/ButterflyADD.scala 235:115]
    io_outeven_0_2_r <= add_2_io_Y; // @[src/main/scala/ButterflyADD.scala 227:{42,42,42}]
    io_outeven_1_2_r <= sub_2_io_Y; // @[src/main/scala/ButterflyADD.scala 230:{42,42,42}]
    io_outodd_0_2_r <= butadderbothmodupper_io_out_10; // @[src/main/scala/ButterflyADD.scala 234:{55,55,55}]
    io_outodd_0_2_r_1 <= $signed(_GEN_52) - $signed(consttwidmul_2_io_Y); // @[src/main/scala/ButterflyADD.scala 234:115]
    io_outodd_1_2_r <= butadderbothmodupper_io_out_10; // @[src/main/scala/ButterflyADD.scala 235:{55,55,55}]
    io_outodd_1_2_r_1 <= $signed(_GEN_53) + $signed(consttwidmul_2_io_Y); // @[src/main/scala/ButterflyADD.scala 235:115]
    io_outeven_0_3_r <= add_3_io_Y; // @[src/main/scala/ButterflyADD.scala 227:{42,42,42}]
    io_outeven_1_3_r <= sub_3_io_Y; // @[src/main/scala/ButterflyADD.scala 230:{42,42,42}]
    io_outodd_0_3_r <= butadderbothmodupper_io_out_11; // @[src/main/scala/ButterflyADD.scala 234:{55,55,55}]
    io_outodd_0_3_r_1 <= $signed(_GEN_54) - $signed(consttwidmul_3_io_Y); // @[src/main/scala/ButterflyADD.scala 234:115]
    io_outodd_1_3_r <= butadderbothmodupper_io_out_11; // @[src/main/scala/ButterflyADD.scala 235:{55,55,55}]
    io_outodd_1_3_r_1 <= $signed(_GEN_55) + $signed(consttwidmul_3_io_Y); // @[src/main/scala/ButterflyADD.scala 235:115]
    io_outeven_0_4_r <= add_4_io_Y; // @[src/main/scala/ButterflyADD.scala 227:{42,42,42}]
    io_outeven_1_4_r <= sub_4_io_Y; // @[src/main/scala/ButterflyADD.scala 230:{42,42,42}]
    io_outodd_0_4_r <= butadderbothmodupper_io_out_12; // @[src/main/scala/ButterflyADD.scala 234:{55,55,55}]
    io_outodd_0_4_r_1 <= $signed(_GEN_56) - $signed(consttwidmul_4_io_Y); // @[src/main/scala/ButterflyADD.scala 234:115]
    io_outodd_1_4_r <= butadderbothmodupper_io_out_12; // @[src/main/scala/ButterflyADD.scala 235:{55,55,55}]
    io_outodd_1_4_r_1 <= $signed(_GEN_57) + $signed(consttwidmul_4_io_Y); // @[src/main/scala/ButterflyADD.scala 235:115]
    io_outeven_0_5_r <= add_5_io_Y; // @[src/main/scala/ButterflyADD.scala 227:{42,42,42}]
    io_outeven_1_5_r <= sub_5_io_Y; // @[src/main/scala/ButterflyADD.scala 230:{42,42,42}]
    io_outodd_0_5_r <= butadderbothmodupper_io_out_13; // @[src/main/scala/ButterflyADD.scala 234:{55,55,55}]
    io_outodd_0_5_r_1 <= $signed(_GEN_58) - $signed(consttwidmul_5_io_Y); // @[src/main/scala/ButterflyADD.scala 234:115]
    io_outodd_1_5_r <= butadderbothmodupper_io_out_13; // @[src/main/scala/ButterflyADD.scala 235:{55,55,55}]
    io_outodd_1_5_r_1 <= $signed(_GEN_59) + $signed(consttwidmul_5_io_Y); // @[src/main/scala/ButterflyADD.scala 235:115]
    io_outeven_0_6_r <= add_6_io_Y; // @[src/main/scala/ButterflyADD.scala 227:{42,42,42}]
    io_outeven_1_6_r <= sub_6_io_Y; // @[src/main/scala/ButterflyADD.scala 230:{42,42,42}]
    io_outodd_0_6_r <= butadderbothmodupper_io_out_14; // @[src/main/scala/ButterflyADD.scala 234:{55,55,55}]
    io_outodd_0_6_r_1 <= $signed(_GEN_60) - $signed(consttwidmul_6_io_Y); // @[src/main/scala/ButterflyADD.scala 234:115]
    io_outodd_1_6_r <= butadderbothmodupper_io_out_14; // @[src/main/scala/ButterflyADD.scala 235:{55,55,55}]
    io_outodd_1_6_r_1 <= $signed(_GEN_61) + $signed(consttwidmul_6_io_Y); // @[src/main/scala/ButterflyADD.scala 235:115]
    io_outeven_0_7_r <= add_7_io_Y; // @[src/main/scala/ButterflyADD.scala 227:{42,42,42}]
    io_outeven_1_7_r <= sub_7_io_Y; // @[src/main/scala/ButterflyADD.scala 230:{42,42,42}]
    io_outodd_0_7_r <= butadderbothmodupper_io_out_15; // @[src/main/scala/ButterflyADD.scala 234:{55,55,55}]
    io_outodd_0_7_r_1 <= $signed(_GEN_62) - $signed(consttwidmul_7_io_Y); // @[src/main/scala/ButterflyADD.scala 234:115]
    io_outodd_1_7_r <= butadderbothmodupper_io_out_15; // @[src/main/scala/ButterflyADD.scala 235:{55,55,55}]
    io_outodd_1_7_r_1 <= $signed(_GEN_63) + $signed(consttwidmul_7_io_Y); // @[src/main/scala/ButterflyADD.scala 235:115]
  end
endmodule
module ButterflyAddMod(
  input         clock,
  input  [26:0] io_A, // @[src/main/scala/ButterflyADD.scala 24:16]
  input  [26:0] io_B, // @[src/main/scala/ButterflyADD.scala 24:16]
  output [26:0] io_ADDY, // @[src/main/scala/ButterflyADD.scala 24:16]
  output [27:0] io_SUBY // @[src/main/scala/ButterflyADD.scala 24:16]
);
  wire  adder_clock; // @[src/main/scala/ButterflyADD.scala 31:23]
  wire [26:0] adder_io_A; // @[src/main/scala/ButterflyADD.scala 31:23]
  wire [26:0] adder_io_B; // @[src/main/scala/ButterflyADD.scala 31:23]
  wire [26:0] adder_io_Y; // @[src/main/scala/ButterflyADD.scala 31:23]
  reg [27:0] io_SUBY_r; // @[src/main/scala/ButterflyADD.scala 36:29]
  INTorusADD adder ( // @[src/main/scala/ButterflyADD.scala 31:23]
    .clock(adder_clock),
    .io_A(adder_io_A),
    .io_B(adder_io_B),
    .io_Y(adder_io_Y)
  );
  assign io_ADDY = adder_io_Y; // @[src/main/scala/ButterflyADD.scala 34:13]
  assign io_SUBY = io_SUBY_r; // @[src/main/scala/ButterflyADD.scala 36:13]
  assign adder_clock = clock;
  assign adder_io_A = io_A; // @[src/main/scala/ButterflyADD.scala 32:16]
  assign adder_io_B = io_B; // @[src/main/scala/ButterflyADD.scala 33:16]
  always @(posedge clock) begin
    io_SUBY_r <= $signed(io_A) - $signed(io_B); // @[src/main/scala/ButterflyADD.scala 36:35]
  end
endmodule
module ButterflyAddAddMod(
  input         clock,
  input  [26:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_2, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_3, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_4, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_5, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_6, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_7, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_8, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_9, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_10, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_11, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_12, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_13, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_14, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_15, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [26:0] io_outadd_0, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [26:0] io_outadd_1, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [26:0] io_outadd_2, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [26:0] io_outadd_3, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [26:0] io_outadd_4, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [26:0] io_outadd_5, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [26:0] io_outadd_6, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [26:0] io_outadd_7, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [27:0] io_outsub_0, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [27:0] io_outsub_1, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [27:0] io_outsub_2, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [27:0] io_outsub_3, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [27:0] io_outsub_4, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [27:0] io_outsub_5, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [27:0] io_outsub_6, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [27:0] io_outsub_7 // @[src/main/scala/ButterflyADD.scala 72:16]
);
  wire  butterflys_0_clock; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_0_io_A; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_0_io_B; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_0_io_ADDY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [27:0] butterflys_0_io_SUBY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire  butterflys_1_clock; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_1_io_A; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_1_io_B; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_1_io_ADDY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [27:0] butterflys_1_io_SUBY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire  butterflys_2_clock; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_2_io_A; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_2_io_B; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_2_io_ADDY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [27:0] butterflys_2_io_SUBY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire  butterflys_3_clock; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_3_io_A; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_3_io_B; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_3_io_ADDY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [27:0] butterflys_3_io_SUBY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire  butterflys_4_clock; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_4_io_A; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_4_io_B; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_4_io_ADDY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [27:0] butterflys_4_io_SUBY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire  butterflys_5_clock; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_5_io_A; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_5_io_B; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_5_io_ADDY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [27:0] butterflys_5_io_SUBY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire  butterflys_6_clock; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_6_io_A; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_6_io_B; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_6_io_ADDY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [27:0] butterflys_6_io_SUBY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire  butterflys_7_clock; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_7_io_A; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_7_io_B; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_7_io_ADDY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [27:0] butterflys_7_io_SUBY; // @[src/main/scala/ButterflyADD.scala 78:25]
  ButterflyAddMod butterflys_0 ( // @[src/main/scala/ButterflyADD.scala 78:25]
    .clock(butterflys_0_clock),
    .io_A(butterflys_0_io_A),
    .io_B(butterflys_0_io_B),
    .io_ADDY(butterflys_0_io_ADDY),
    .io_SUBY(butterflys_0_io_SUBY)
  );
  ButterflyAddMod butterflys_1 ( // @[src/main/scala/ButterflyADD.scala 78:25]
    .clock(butterflys_1_clock),
    .io_A(butterflys_1_io_A),
    .io_B(butterflys_1_io_B),
    .io_ADDY(butterflys_1_io_ADDY),
    .io_SUBY(butterflys_1_io_SUBY)
  );
  ButterflyAddMod butterflys_2 ( // @[src/main/scala/ButterflyADD.scala 78:25]
    .clock(butterflys_2_clock),
    .io_A(butterflys_2_io_A),
    .io_B(butterflys_2_io_B),
    .io_ADDY(butterflys_2_io_ADDY),
    .io_SUBY(butterflys_2_io_SUBY)
  );
  ButterflyAddMod butterflys_3 ( // @[src/main/scala/ButterflyADD.scala 78:25]
    .clock(butterflys_3_clock),
    .io_A(butterflys_3_io_A),
    .io_B(butterflys_3_io_B),
    .io_ADDY(butterflys_3_io_ADDY),
    .io_SUBY(butterflys_3_io_SUBY)
  );
  ButterflyAddMod butterflys_4 ( // @[src/main/scala/ButterflyADD.scala 78:25]
    .clock(butterflys_4_clock),
    .io_A(butterflys_4_io_A),
    .io_B(butterflys_4_io_B),
    .io_ADDY(butterflys_4_io_ADDY),
    .io_SUBY(butterflys_4_io_SUBY)
  );
  ButterflyAddMod butterflys_5 ( // @[src/main/scala/ButterflyADD.scala 78:25]
    .clock(butterflys_5_clock),
    .io_A(butterflys_5_io_A),
    .io_B(butterflys_5_io_B),
    .io_ADDY(butterflys_5_io_ADDY),
    .io_SUBY(butterflys_5_io_SUBY)
  );
  ButterflyAddMod butterflys_6 ( // @[src/main/scala/ButterflyADD.scala 78:25]
    .clock(butterflys_6_clock),
    .io_A(butterflys_6_io_A),
    .io_B(butterflys_6_io_B),
    .io_ADDY(butterflys_6_io_ADDY),
    .io_SUBY(butterflys_6_io_SUBY)
  );
  ButterflyAddMod butterflys_7 ( // @[src/main/scala/ButterflyADD.scala 78:25]
    .clock(butterflys_7_clock),
    .io_A(butterflys_7_io_A),
    .io_B(butterflys_7_io_B),
    .io_ADDY(butterflys_7_io_ADDY),
    .io_SUBY(butterflys_7_io_SUBY)
  );
  assign io_outadd_0 = butterflys_0_io_ADDY; // @[src/main/scala/ButterflyADD.scala 84:22]
  assign io_outadd_1 = butterflys_1_io_ADDY; // @[src/main/scala/ButterflyADD.scala 84:22]
  assign io_outadd_2 = butterflys_2_io_ADDY; // @[src/main/scala/ButterflyADD.scala 84:22]
  assign io_outadd_3 = butterflys_3_io_ADDY; // @[src/main/scala/ButterflyADD.scala 84:22]
  assign io_outadd_4 = butterflys_4_io_ADDY; // @[src/main/scala/ButterflyADD.scala 84:22]
  assign io_outadd_5 = butterflys_5_io_ADDY; // @[src/main/scala/ButterflyADD.scala 84:22]
  assign io_outadd_6 = butterflys_6_io_ADDY; // @[src/main/scala/ButterflyADD.scala 84:22]
  assign io_outadd_7 = butterflys_7_io_ADDY; // @[src/main/scala/ButterflyADD.scala 84:22]
  assign io_outsub_0 = butterflys_0_io_SUBY; // @[src/main/scala/ButterflyADD.scala 85:22]
  assign io_outsub_1 = butterflys_1_io_SUBY; // @[src/main/scala/ButterflyADD.scala 85:22]
  assign io_outsub_2 = butterflys_2_io_SUBY; // @[src/main/scala/ButterflyADD.scala 85:22]
  assign io_outsub_3 = butterflys_3_io_SUBY; // @[src/main/scala/ButterflyADD.scala 85:22]
  assign io_outsub_4 = butterflys_4_io_SUBY; // @[src/main/scala/ButterflyADD.scala 85:22]
  assign io_outsub_5 = butterflys_5_io_SUBY; // @[src/main/scala/ButterflyADD.scala 85:22]
  assign io_outsub_6 = butterflys_6_io_SUBY; // @[src/main/scala/ButterflyADD.scala 85:22]
  assign io_outsub_7 = butterflys_7_io_SUBY; // @[src/main/scala/ButterflyADD.scala 85:22]
  assign butterflys_0_clock = clock;
  assign butterflys_0_io_A = io_in_0; // @[src/main/scala/ButterflyADD.scala 82:18]
  assign butterflys_0_io_B = io_in_8; // @[src/main/scala/ButterflyADD.scala 83:18]
  assign butterflys_1_clock = clock;
  assign butterflys_1_io_A = io_in_1; // @[src/main/scala/ButterflyADD.scala 82:18]
  assign butterflys_1_io_B = io_in_9; // @[src/main/scala/ButterflyADD.scala 83:18]
  assign butterflys_2_clock = clock;
  assign butterflys_2_io_A = io_in_2; // @[src/main/scala/ButterflyADD.scala 82:18]
  assign butterflys_2_io_B = io_in_10; // @[src/main/scala/ButterflyADD.scala 83:18]
  assign butterflys_3_clock = clock;
  assign butterflys_3_io_A = io_in_3; // @[src/main/scala/ButterflyADD.scala 82:18]
  assign butterflys_3_io_B = io_in_11; // @[src/main/scala/ButterflyADD.scala 83:18]
  assign butterflys_4_clock = clock;
  assign butterflys_4_io_A = io_in_4; // @[src/main/scala/ButterflyADD.scala 82:18]
  assign butterflys_4_io_B = io_in_12; // @[src/main/scala/ButterflyADD.scala 83:18]
  assign butterflys_5_clock = clock;
  assign butterflys_5_io_A = io_in_5; // @[src/main/scala/ButterflyADD.scala 82:18]
  assign butterflys_5_io_B = io_in_13; // @[src/main/scala/ButterflyADD.scala 83:18]
  assign butterflys_6_clock = clock;
  assign butterflys_6_io_A = io_in_6; // @[src/main/scala/ButterflyADD.scala 82:18]
  assign butterflys_6_io_B = io_in_14; // @[src/main/scala/ButterflyADD.scala 83:18]
  assign butterflys_7_clock = clock;
  assign butterflys_7_io_A = io_in_7; // @[src/main/scala/ButterflyADD.scala 82:18]
  assign butterflys_7_io_B = io_in_15; // @[src/main/scala/ButterflyADD.scala 83:18]
endmodule
module INTorusConstTwiddleMul_9(
  input         clock,
  input  [27:0] io_A, // @[src/main/scala/INTorus.scala 45:16]
  output [53:0] io_Y // @[src/main/scala/INTorus.scala 45:16]
);
  reg [35:0] io_Y_REG; // @[src/main/scala/INTorus.scala 49:20]
  wire [47:0] _io_Y_T_1 = {$signed(io_Y_REG), 12'h0}; // @[src/main/scala/INTorus.scala 49:82]
  assign io_Y = {{6{_io_Y_T_1[47]}},_io_Y_T_1}; // @[src/main/scala/INTorus.scala 49:10]
  always @(posedge clock) begin
    io_Y_REG <= $signed(io_A) * 8'sh7d; // @[src/main/scala/INTorus.scala 49:25]
  end
endmodule
module INTorusConstTwiddleMul_10(
  input         clock,
  input  [27:0] io_A, // @[src/main/scala/INTorus.scala 45:16]
  output [53:0] io_Y // @[src/main/scala/INTorus.scala 45:16]
);
  reg [31:0] io_Y_REG; // @[src/main/scala/INTorus.scala 49:20]
  wire [35:0] _io_Y_T_1 = {$signed(io_Y_REG), 4'h0}; // @[src/main/scala/INTorus.scala 49:82]
  assign io_Y = {{18{_io_Y_T_1[35]}},_io_Y_T_1}; // @[src/main/scala/INTorus.scala 49:10]
  always @(posedge clock) begin
    io_Y_REG <= $signed(io_A) * 4'sh5; // @[src/main/scala/INTorus.scala 49:25]
  end
endmodule
module INTorusSREDC(
  input         clock,
  input  [53:0] io_A, // @[src/main/scala/INTorus.scala 26:16]
  output [26:0] io_Y // @[src/main/scala/INTorus.scala 26:16]
);
  wire [26:0] a0 = io_A[26:0]; // @[src/main/scala/INTorus.scala 30:18]
  reg [26:0] a1; // @[src/main/scala/INTorus.scala 31:21]
  wire [27:0] _m_T = {1'b0,$signed(a0)}; // @[src/main/scala/INTorus.scala 32:20]
  wire [38:0] _m_T_1 = 11'sh271 * $signed(_m_T); // @[src/main/scala/INTorus.scala 32:20]
  wire [37:0] _m_T_3 = _m_T_1[37:0]; // @[src/main/scala/INTorus.scala 32:20]
  wire [53:0] _m_T_4 = {$signed(_m_T_3), 16'h0}; // @[src/main/scala/INTorus.scala 32:32]
  wire [53:0] _m_T_7 = 54'sh0 - $signed(_m_T_4); // @[src/main/scala/INTorus.scala 32:14]
  wire [27:0] _m_T_9 = {1'h0,a0}; // @[src/main/scala/INTorus.scala 32:72]
  wire [53:0] _GEN_0 = {{26{_m_T_9[27]}},_m_T_9}; // @[src/main/scala/INTorus.scala 32:53]
  wire [53:0] _m_T_12 = $signed(_m_T_7) + $signed(_GEN_0); // @[src/main/scala/INTorus.scala 32:53]
  wire [26:0] m = _m_T_12[26:0]; // @[src/main/scala/INTorus.scala 32:99]
  wire [37:0] _t1_T = $signed(m) * 11'sh271; // @[src/main/scala/INTorus.scala 33:27]
  wire [53:0] _t1_T_1 = {$signed(_t1_T), 16'h0}; // @[src/main/scala/INTorus.scala 33:39]
  wire [53:0] _GEN_1 = {{27{m[26]}},m}; // @[src/main/scala/INTorus.scala 33:60]
  wire [53:0] _t1_T_4 = $signed(_t1_T_1) + $signed(_GEN_1); // @[src/main/scala/INTorus.scala 33:60]
  reg [26:0] t1; // @[src/main/scala/INTorus.scala 33:21]
  assign io_Y = $signed(a1) - $signed(t1); // @[src/main/scala/INTorus.scala 34:15]
  always @(posedge clock) begin
    a1 <= io_A[53:27]; // @[src/main/scala/INTorus.scala 31:60]
    t1 <= _t1_T_4[53:27]; // @[src/main/scala/INTorus.scala 33:64]
  end
endmodule
module ButterflyAddBothSREDC(
  input         clock,
  input  [53:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_2, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_3, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_4, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_5, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_6, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_7, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_8, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_9, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_10, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_11, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_12, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_13, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_14, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_15, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_16, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_17, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_18, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_19, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_20, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_21, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_22, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_23, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_24, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_25, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_26, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_27, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_28, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_29, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_30, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_31, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_32, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_33, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_34, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_35, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_36, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_37, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_38, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_39, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_40, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_41, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_42, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_43, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_44, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_45, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_46, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_47, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_0, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_1, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_2, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_3, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_4, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_5, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_6, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_7, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_8, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_9, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_10, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_11, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_12, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_13, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_14, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_15, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_16, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_17, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_18, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_19, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_20, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_21, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_22, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_23, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_24, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_25, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_26, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_27, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_28, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_29, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_30, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_31, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_32, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_33, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_34, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_35, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_36, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_37, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_38, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_39, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_40, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_41, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_42, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_43, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_44, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_45, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_46, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_47 // @[src/main/scala/ButterflyADD.scala 57:16]
);
  wire  addSREDC_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_1_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_1_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_1_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_1_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_1_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_1_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_2_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_2_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_2_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_2_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_2_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_2_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_3_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_3_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_3_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_3_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_3_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_3_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_4_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_4_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_4_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_4_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_4_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_4_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_5_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_5_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_5_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_5_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_5_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_5_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_6_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_6_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_6_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_6_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_6_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_6_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_7_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_7_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_7_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_7_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_7_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_7_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_8_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_8_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_8_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_8_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_8_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_8_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_9_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_9_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_9_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_9_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_9_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_9_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_10_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_10_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_10_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_10_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_10_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_10_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_11_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_11_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_11_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_11_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_11_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_11_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_12_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_12_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_12_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_12_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_12_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_12_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_13_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_13_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_13_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_13_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_13_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_13_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_14_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_14_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_14_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_14_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_14_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_14_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_15_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_15_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_15_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_15_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_15_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_15_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_16_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_16_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_16_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_16_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_16_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_16_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_17_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_17_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_17_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_17_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_17_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_17_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_18_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_18_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_18_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_18_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_18_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_18_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_19_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_19_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_19_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_19_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_19_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_19_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_20_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_20_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_20_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_20_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_20_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_20_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_21_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_21_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_21_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_21_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_21_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_21_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_22_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_22_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_22_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_22_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_22_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_22_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_23_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_23_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_23_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_23_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_23_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_23_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  reg [53:0] addSREDC_io_A_r; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_1; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_1; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_2; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_2; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_3; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_3; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_4; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_4; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_5; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_5; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_6; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_6; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_7; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_7; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_8; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_8; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_9; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_9; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_10; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_10; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_11; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_11; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_12; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_12; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_13; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_13; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_14; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_14; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_15; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_15; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_16; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_16; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_17; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_17; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_18; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_18; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_19; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_19; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_20; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_20; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_21; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_21; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_22; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_22; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_23; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_23; // @[src/main/scala/ButterflyADD.scala 65:39]
  INTorusSREDC addSREDC ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_clock),
    .io_A(addSREDC_io_A),
    .io_Y(addSREDC_io_Y)
  );
  INTorusSREDC subSREDC ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_clock),
    .io_A(subSREDC_io_A),
    .io_Y(subSREDC_io_Y)
  );
  INTorusSREDC addSREDC_1 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_1_clock),
    .io_A(addSREDC_1_io_A),
    .io_Y(addSREDC_1_io_Y)
  );
  INTorusSREDC subSREDC_1 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_1_clock),
    .io_A(subSREDC_1_io_A),
    .io_Y(subSREDC_1_io_Y)
  );
  INTorusSREDC addSREDC_2 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_2_clock),
    .io_A(addSREDC_2_io_A),
    .io_Y(addSREDC_2_io_Y)
  );
  INTorusSREDC subSREDC_2 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_2_clock),
    .io_A(subSREDC_2_io_A),
    .io_Y(subSREDC_2_io_Y)
  );
  INTorusSREDC addSREDC_3 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_3_clock),
    .io_A(addSREDC_3_io_A),
    .io_Y(addSREDC_3_io_Y)
  );
  INTorusSREDC subSREDC_3 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_3_clock),
    .io_A(subSREDC_3_io_A),
    .io_Y(subSREDC_3_io_Y)
  );
  INTorusSREDC addSREDC_4 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_4_clock),
    .io_A(addSREDC_4_io_A),
    .io_Y(addSREDC_4_io_Y)
  );
  INTorusSREDC subSREDC_4 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_4_clock),
    .io_A(subSREDC_4_io_A),
    .io_Y(subSREDC_4_io_Y)
  );
  INTorusSREDC addSREDC_5 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_5_clock),
    .io_A(addSREDC_5_io_A),
    .io_Y(addSREDC_5_io_Y)
  );
  INTorusSREDC subSREDC_5 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_5_clock),
    .io_A(subSREDC_5_io_A),
    .io_Y(subSREDC_5_io_Y)
  );
  INTorusSREDC addSREDC_6 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_6_clock),
    .io_A(addSREDC_6_io_A),
    .io_Y(addSREDC_6_io_Y)
  );
  INTorusSREDC subSREDC_6 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_6_clock),
    .io_A(subSREDC_6_io_A),
    .io_Y(subSREDC_6_io_Y)
  );
  INTorusSREDC addSREDC_7 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_7_clock),
    .io_A(addSREDC_7_io_A),
    .io_Y(addSREDC_7_io_Y)
  );
  INTorusSREDC subSREDC_7 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_7_clock),
    .io_A(subSREDC_7_io_A),
    .io_Y(subSREDC_7_io_Y)
  );
  INTorusSREDC addSREDC_8 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_8_clock),
    .io_A(addSREDC_8_io_A),
    .io_Y(addSREDC_8_io_Y)
  );
  INTorusSREDC subSREDC_8 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_8_clock),
    .io_A(subSREDC_8_io_A),
    .io_Y(subSREDC_8_io_Y)
  );
  INTorusSREDC addSREDC_9 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_9_clock),
    .io_A(addSREDC_9_io_A),
    .io_Y(addSREDC_9_io_Y)
  );
  INTorusSREDC subSREDC_9 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_9_clock),
    .io_A(subSREDC_9_io_A),
    .io_Y(subSREDC_9_io_Y)
  );
  INTorusSREDC addSREDC_10 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_10_clock),
    .io_A(addSREDC_10_io_A),
    .io_Y(addSREDC_10_io_Y)
  );
  INTorusSREDC subSREDC_10 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_10_clock),
    .io_A(subSREDC_10_io_A),
    .io_Y(subSREDC_10_io_Y)
  );
  INTorusSREDC addSREDC_11 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_11_clock),
    .io_A(addSREDC_11_io_A),
    .io_Y(addSREDC_11_io_Y)
  );
  INTorusSREDC subSREDC_11 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_11_clock),
    .io_A(subSREDC_11_io_A),
    .io_Y(subSREDC_11_io_Y)
  );
  INTorusSREDC addSREDC_12 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_12_clock),
    .io_A(addSREDC_12_io_A),
    .io_Y(addSREDC_12_io_Y)
  );
  INTorusSREDC subSREDC_12 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_12_clock),
    .io_A(subSREDC_12_io_A),
    .io_Y(subSREDC_12_io_Y)
  );
  INTorusSREDC addSREDC_13 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_13_clock),
    .io_A(addSREDC_13_io_A),
    .io_Y(addSREDC_13_io_Y)
  );
  INTorusSREDC subSREDC_13 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_13_clock),
    .io_A(subSREDC_13_io_A),
    .io_Y(subSREDC_13_io_Y)
  );
  INTorusSREDC addSREDC_14 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_14_clock),
    .io_A(addSREDC_14_io_A),
    .io_Y(addSREDC_14_io_Y)
  );
  INTorusSREDC subSREDC_14 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_14_clock),
    .io_A(subSREDC_14_io_A),
    .io_Y(subSREDC_14_io_Y)
  );
  INTorusSREDC addSREDC_15 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_15_clock),
    .io_A(addSREDC_15_io_A),
    .io_Y(addSREDC_15_io_Y)
  );
  INTorusSREDC subSREDC_15 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_15_clock),
    .io_A(subSREDC_15_io_A),
    .io_Y(subSREDC_15_io_Y)
  );
  INTorusSREDC addSREDC_16 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_16_clock),
    .io_A(addSREDC_16_io_A),
    .io_Y(addSREDC_16_io_Y)
  );
  INTorusSREDC subSREDC_16 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_16_clock),
    .io_A(subSREDC_16_io_A),
    .io_Y(subSREDC_16_io_Y)
  );
  INTorusSREDC addSREDC_17 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_17_clock),
    .io_A(addSREDC_17_io_A),
    .io_Y(addSREDC_17_io_Y)
  );
  INTorusSREDC subSREDC_17 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_17_clock),
    .io_A(subSREDC_17_io_A),
    .io_Y(subSREDC_17_io_Y)
  );
  INTorusSREDC addSREDC_18 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_18_clock),
    .io_A(addSREDC_18_io_A),
    .io_Y(addSREDC_18_io_Y)
  );
  INTorusSREDC subSREDC_18 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_18_clock),
    .io_A(subSREDC_18_io_A),
    .io_Y(subSREDC_18_io_Y)
  );
  INTorusSREDC addSREDC_19 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_19_clock),
    .io_A(addSREDC_19_io_A),
    .io_Y(addSREDC_19_io_Y)
  );
  INTorusSREDC subSREDC_19 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_19_clock),
    .io_A(subSREDC_19_io_A),
    .io_Y(subSREDC_19_io_Y)
  );
  INTorusSREDC addSREDC_20 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_20_clock),
    .io_A(addSREDC_20_io_A),
    .io_Y(addSREDC_20_io_Y)
  );
  INTorusSREDC subSREDC_20 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_20_clock),
    .io_A(subSREDC_20_io_A),
    .io_Y(subSREDC_20_io_Y)
  );
  INTorusSREDC addSREDC_21 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_21_clock),
    .io_A(addSREDC_21_io_A),
    .io_Y(addSREDC_21_io_Y)
  );
  INTorusSREDC subSREDC_21 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_21_clock),
    .io_A(subSREDC_21_io_A),
    .io_Y(subSREDC_21_io_Y)
  );
  INTorusSREDC addSREDC_22 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_22_clock),
    .io_A(addSREDC_22_io_A),
    .io_Y(addSREDC_22_io_Y)
  );
  INTorusSREDC subSREDC_22 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_22_clock),
    .io_A(subSREDC_22_io_A),
    .io_Y(subSREDC_22_io_Y)
  );
  INTorusSREDC addSREDC_23 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_23_clock),
    .io_A(addSREDC_23_io_A),
    .io_Y(addSREDC_23_io_Y)
  );
  INTorusSREDC subSREDC_23 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_23_clock),
    .io_A(subSREDC_23_io_A),
    .io_Y(subSREDC_23_io_Y)
  );
  assign io_out_0 = addSREDC_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_1 = addSREDC_1_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_2 = addSREDC_2_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_3 = addSREDC_3_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_4 = addSREDC_4_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_5 = addSREDC_5_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_6 = addSREDC_6_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_7 = addSREDC_7_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_8 = addSREDC_8_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_9 = addSREDC_9_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_10 = addSREDC_10_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_11 = addSREDC_11_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_12 = addSREDC_12_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_13 = addSREDC_13_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_14 = addSREDC_14_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_15 = addSREDC_15_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_16 = addSREDC_16_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_17 = addSREDC_17_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_18 = addSREDC_18_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_19 = addSREDC_19_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_20 = addSREDC_20_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_21 = addSREDC_21_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_22 = addSREDC_22_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_23 = addSREDC_23_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_24 = subSREDC_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_25 = subSREDC_1_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_26 = subSREDC_2_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_27 = subSREDC_3_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_28 = subSREDC_4_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_29 = subSREDC_5_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_30 = subSREDC_6_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_31 = subSREDC_7_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_32 = subSREDC_8_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_33 = subSREDC_9_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_34 = subSREDC_10_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_35 = subSREDC_11_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_36 = subSREDC_12_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_37 = subSREDC_13_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_38 = subSREDC_14_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_39 = subSREDC_15_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_40 = subSREDC_16_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_41 = subSREDC_17_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_42 = subSREDC_18_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_43 = subSREDC_19_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_44 = subSREDC_20_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_45 = subSREDC_21_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_46 = subSREDC_22_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_47 = subSREDC_23_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign addSREDC_clock = clock;
  assign addSREDC_io_A = addSREDC_io_A_r; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_clock = clock;
  assign subSREDC_io_A = subSREDC_io_A_r; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_1_clock = clock;
  assign addSREDC_1_io_A = addSREDC_io_A_r_1; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_1_clock = clock;
  assign subSREDC_1_io_A = subSREDC_io_A_r_1; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_2_clock = clock;
  assign addSREDC_2_io_A = addSREDC_io_A_r_2; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_2_clock = clock;
  assign subSREDC_2_io_A = subSREDC_io_A_r_2; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_3_clock = clock;
  assign addSREDC_3_io_A = addSREDC_io_A_r_3; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_3_clock = clock;
  assign subSREDC_3_io_A = subSREDC_io_A_r_3; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_4_clock = clock;
  assign addSREDC_4_io_A = addSREDC_io_A_r_4; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_4_clock = clock;
  assign subSREDC_4_io_A = subSREDC_io_A_r_4; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_5_clock = clock;
  assign addSREDC_5_io_A = addSREDC_io_A_r_5; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_5_clock = clock;
  assign subSREDC_5_io_A = subSREDC_io_A_r_5; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_6_clock = clock;
  assign addSREDC_6_io_A = addSREDC_io_A_r_6; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_6_clock = clock;
  assign subSREDC_6_io_A = subSREDC_io_A_r_6; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_7_clock = clock;
  assign addSREDC_7_io_A = addSREDC_io_A_r_7; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_7_clock = clock;
  assign subSREDC_7_io_A = subSREDC_io_A_r_7; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_8_clock = clock;
  assign addSREDC_8_io_A = addSREDC_io_A_r_8; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_8_clock = clock;
  assign subSREDC_8_io_A = subSREDC_io_A_r_8; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_9_clock = clock;
  assign addSREDC_9_io_A = addSREDC_io_A_r_9; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_9_clock = clock;
  assign subSREDC_9_io_A = subSREDC_io_A_r_9; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_10_clock = clock;
  assign addSREDC_10_io_A = addSREDC_io_A_r_10; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_10_clock = clock;
  assign subSREDC_10_io_A = subSREDC_io_A_r_10; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_11_clock = clock;
  assign addSREDC_11_io_A = addSREDC_io_A_r_11; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_11_clock = clock;
  assign subSREDC_11_io_A = subSREDC_io_A_r_11; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_12_clock = clock;
  assign addSREDC_12_io_A = addSREDC_io_A_r_12; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_12_clock = clock;
  assign subSREDC_12_io_A = subSREDC_io_A_r_12; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_13_clock = clock;
  assign addSREDC_13_io_A = addSREDC_io_A_r_13; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_13_clock = clock;
  assign subSREDC_13_io_A = subSREDC_io_A_r_13; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_14_clock = clock;
  assign addSREDC_14_io_A = addSREDC_io_A_r_14; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_14_clock = clock;
  assign subSREDC_14_io_A = subSREDC_io_A_r_14; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_15_clock = clock;
  assign addSREDC_15_io_A = addSREDC_io_A_r_15; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_15_clock = clock;
  assign subSREDC_15_io_A = subSREDC_io_A_r_15; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_16_clock = clock;
  assign addSREDC_16_io_A = addSREDC_io_A_r_16; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_16_clock = clock;
  assign subSREDC_16_io_A = subSREDC_io_A_r_16; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_17_clock = clock;
  assign addSREDC_17_io_A = addSREDC_io_A_r_17; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_17_clock = clock;
  assign subSREDC_17_io_A = subSREDC_io_A_r_17; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_18_clock = clock;
  assign addSREDC_18_io_A = addSREDC_io_A_r_18; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_18_clock = clock;
  assign subSREDC_18_io_A = subSREDC_io_A_r_18; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_19_clock = clock;
  assign addSREDC_19_io_A = addSREDC_io_A_r_19; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_19_clock = clock;
  assign subSREDC_19_io_A = subSREDC_io_A_r_19; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_20_clock = clock;
  assign addSREDC_20_io_A = addSREDC_io_A_r_20; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_20_clock = clock;
  assign subSREDC_20_io_A = subSREDC_io_A_r_20; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_21_clock = clock;
  assign addSREDC_21_io_A = addSREDC_io_A_r_21; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_21_clock = clock;
  assign subSREDC_21_io_A = subSREDC_io_A_r_21; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_22_clock = clock;
  assign addSREDC_22_io_A = addSREDC_io_A_r_22; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_22_clock = clock;
  assign subSREDC_22_io_A = subSREDC_io_A_r_22; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_23_clock = clock;
  assign addSREDC_23_io_A = addSREDC_io_A_r_23; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_23_clock = clock;
  assign subSREDC_23_io_A = subSREDC_io_A_r_23; // @[src/main/scala/ButterflyADD.scala 65:23]
  always @(posedge clock) begin
    addSREDC_io_A_r <= $signed(io_in_0) + $signed(io_in_24); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r <= $signed(io_in_0) - $signed(io_in_24); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_1 <= $signed(io_in_1) + $signed(io_in_25); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_1 <= $signed(io_in_1) - $signed(io_in_25); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_2 <= $signed(io_in_2) + $signed(io_in_26); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_2 <= $signed(io_in_2) - $signed(io_in_26); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_3 <= $signed(io_in_3) + $signed(io_in_27); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_3 <= $signed(io_in_3) - $signed(io_in_27); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_4 <= $signed(io_in_4) + $signed(io_in_28); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_4 <= $signed(io_in_4) - $signed(io_in_28); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_5 <= $signed(io_in_5) + $signed(io_in_29); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_5 <= $signed(io_in_5) - $signed(io_in_29); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_6 <= $signed(io_in_6) + $signed(io_in_30); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_6 <= $signed(io_in_6) - $signed(io_in_30); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_7 <= $signed(io_in_7) + $signed(io_in_31); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_7 <= $signed(io_in_7) - $signed(io_in_31); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_8 <= $signed(io_in_8) + $signed(io_in_32); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_8 <= $signed(io_in_8) - $signed(io_in_32); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_9 <= $signed(io_in_9) + $signed(io_in_33); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_9 <= $signed(io_in_9) - $signed(io_in_33); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_10 <= $signed(io_in_10) + $signed(io_in_34); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_10 <= $signed(io_in_10) - $signed(io_in_34); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_11 <= $signed(io_in_11) + $signed(io_in_35); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_11 <= $signed(io_in_11) - $signed(io_in_35); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_12 <= $signed(io_in_12) + $signed(io_in_36); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_12 <= $signed(io_in_12) - $signed(io_in_36); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_13 <= $signed(io_in_13) + $signed(io_in_37); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_13 <= $signed(io_in_13) - $signed(io_in_37); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_14 <= $signed(io_in_14) + $signed(io_in_38); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_14 <= $signed(io_in_14) - $signed(io_in_38); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_15 <= $signed(io_in_15) + $signed(io_in_39); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_15 <= $signed(io_in_15) - $signed(io_in_39); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_16 <= $signed(io_in_16) + $signed(io_in_40); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_16 <= $signed(io_in_16) - $signed(io_in_40); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_17 <= $signed(io_in_17) + $signed(io_in_41); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_17 <= $signed(io_in_17) - $signed(io_in_41); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_18 <= $signed(io_in_18) + $signed(io_in_42); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_18 <= $signed(io_in_18) - $signed(io_in_42); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_19 <= $signed(io_in_19) + $signed(io_in_43); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_19 <= $signed(io_in_19) - $signed(io_in_43); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_20 <= $signed(io_in_20) + $signed(io_in_44); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_20 <= $signed(io_in_20) - $signed(io_in_44); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_21 <= $signed(io_in_21) + $signed(io_in_45); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_21 <= $signed(io_in_21) - $signed(io_in_45); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_22 <= $signed(io_in_22) + $signed(io_in_46); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_22 <= $signed(io_in_22) - $signed(io_in_46); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_23 <= $signed(io_in_23) + $signed(io_in_47); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_23 <= $signed(io_in_23) - $signed(io_in_47); // @[src/main/scala/ButterflyADD.scala 65:49]
  end
endmodule
module NTTradixButterflyUnitRadix8(
  input         clock,
  input  [26:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_2, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_3, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_4, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_5, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_6, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_7, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_8, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_9, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_10, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_11, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_12, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_13, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_14, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_15, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_16, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_17, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_18, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_19, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_20, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_21, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_22, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_23, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_24, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_25, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_26, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_27, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_28, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_29, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_30, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_31, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_32, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_33, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_34, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_35, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_36, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_37, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_38, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_39, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_40, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_41, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_42, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_43, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_44, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_45, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_46, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_47, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_48, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_49, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_50, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_51, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_52, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_53, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_54, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_55, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_56, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_57, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_58, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_59, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_60, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_61, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_62, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_63, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_0, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_1, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_2, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_3, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_4, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_5, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_6, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_7, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_8, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_9, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_10, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_11, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_12, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_13, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_14, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_15, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_16, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_17, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_18, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_19, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_20, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_21, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_22, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_23, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_24, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_25, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_26, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_27, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_28, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_29, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_30, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_31, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_32, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_33, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_34, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_35, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_36, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_37, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_38, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_39, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_40, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_41, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_42, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_43, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_44, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_45, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_46, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_47, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_48, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_49, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_50, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_51, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_52, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_53, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_54, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_55, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_56, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_57, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_58, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_59, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_60, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_61, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_62, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_63 // @[src/main/scala/ButterflyADD.scala 241:16]
);
  wire  radix4_clock; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_1; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_2; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_3; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_4; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_5; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_6; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_7; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_8; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_9; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_10; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_11; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_12; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_13; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_14; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_15; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_16; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_17; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_18; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_19; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_20; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_21; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_22; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_23; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_24; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_25; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_26; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_27; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_28; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_29; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_30; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_31; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_0_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_0_1; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_0_2; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_0_3; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_0_4; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_0_5; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_0_6; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_0_7; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_1_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_1_1; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_1_2; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_1_3; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_1_4; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_1_5; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_1_6; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_1_7; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_0_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_0_1; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_0_2; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_0_3; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_0_4; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_0_5; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_0_6; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_0_7; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_1_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_1_1; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_1_2; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_1_3; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_1_4; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_1_5; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_1_6; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_1_7; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire  radix2upper_clock; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_0; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_1; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_2; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_3; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_4; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_5; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_6; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_7; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_8; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_9; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_10; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_11; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_12; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_13; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_14; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_15; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_0; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_1; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_2; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_3; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_4; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_5; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_6; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_7; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_8; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_9; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_10; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_11; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_12; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_13; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_14; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_15; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire  radix2lower_clock; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_0; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_1; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_2; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_3; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_4; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_5; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_6; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_7; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_8; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_9; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_10; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_11; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_12; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_13; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_14; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_15; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_0; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_1; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_2; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_3; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_4; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_5; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_6; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_7; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_8; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_9; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_10; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_11; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_12; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_13; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_14; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_15; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire  butadderaddmod_clock; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_0; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_1; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_2; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_3; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_4; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_5; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_6; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_7; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_8; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_9; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_10; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_11; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_12; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_13; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_14; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_15; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_outadd_0; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_outadd_1; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_outadd_2; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_outadd_3; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_outadd_4; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_outadd_5; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_outadd_6; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_outadd_7; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [27:0] butadderaddmod_io_outsub_0; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [27:0] butadderaddmod_io_outsub_1; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [27:0] butadderaddmod_io_outsub_2; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [27:0] butadderaddmod_io_outsub_3; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [27:0] butadderaddmod_io_outsub_4; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [27:0] butadderaddmod_io_outsub_5; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [27:0] butadderaddmod_io_outsub_6; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [27:0] butadderaddmod_io_outsub_7; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire  consttwidmultwo_clock; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [27:0] consttwidmultwo_io_A; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [53:0] consttwidmultwo_io_Y; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire  consttwidmulthree_clock; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [27:0] consttwidmulthree_io_A; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [53:0] consttwidmulthree_io_Y; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire  consttwidmulone_clock; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [27:0] consttwidmulone_io_A; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [53:0] consttwidmulone_io_Y; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire  consttwidmulone_1_clock; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [27:0] consttwidmulone_1_io_A; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [53:0] consttwidmulone_1_io_Y; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire  consttwidmulthree_1_clock; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [27:0] consttwidmulthree_1_io_A; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [53:0] consttwidmulthree_1_io_Y; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire  consttwidmultwo_1_clock; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [27:0] consttwidmultwo_1_io_A; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [53:0] consttwidmultwo_1_io_Y; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire  consttwidmulthree_2_clock; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [27:0] consttwidmulthree_2_io_A; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [53:0] consttwidmulthree_2_io_Y; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire  consttwidmulone_2_clock; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [27:0] consttwidmulone_2_io_A; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [53:0] consttwidmulone_2_io_Y; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire  consttwidmulone_3_clock; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [27:0] consttwidmulone_3_io_A; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [53:0] consttwidmulone_3_io_Y; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire  consttwidmulthree_3_clock; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [27:0] consttwidmulthree_3_io_A; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [53:0] consttwidmulthree_3_io_Y; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire  consttwidmultwo_2_clock; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [27:0] consttwidmultwo_2_io_A; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [53:0] consttwidmultwo_2_io_Y; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire  consttwidmulthree_4_clock; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [27:0] consttwidmulthree_4_io_A; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [53:0] consttwidmulthree_4_io_Y; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire  consttwidmulone_4_clock; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [27:0] consttwidmulone_4_io_A; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [53:0] consttwidmulone_4_io_Y; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire  consttwidmulone_5_clock; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [27:0] consttwidmulone_5_io_A; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [53:0] consttwidmulone_5_io_Y; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire  consttwidmulthree_5_clock; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [27:0] consttwidmulthree_5_io_A; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [53:0] consttwidmulthree_5_io_Y; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire  consttwidmultwo_3_clock; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [27:0] consttwidmultwo_3_io_A; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [53:0] consttwidmultwo_3_io_Y; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire  consttwidmulthree_6_clock; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [27:0] consttwidmulthree_6_io_A; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [53:0] consttwidmulthree_6_io_Y; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire  consttwidmulone_6_clock; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [27:0] consttwidmulone_6_io_A; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [53:0] consttwidmulone_6_io_Y; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire  consttwidmulone_7_clock; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [27:0] consttwidmulone_7_io_A; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [53:0] consttwidmulone_7_io_Y; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire  consttwidmulthree_7_clock; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [27:0] consttwidmulthree_7_io_A; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [53:0] consttwidmulthree_7_io_Y; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire  consttwidmultwo_4_clock; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [27:0] consttwidmultwo_4_io_A; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [53:0] consttwidmultwo_4_io_Y; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire  consttwidmulthree_8_clock; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [27:0] consttwidmulthree_8_io_A; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [53:0] consttwidmulthree_8_io_Y; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire  consttwidmulone_8_clock; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [27:0] consttwidmulone_8_io_A; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [53:0] consttwidmulone_8_io_Y; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire  consttwidmulone_9_clock; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [27:0] consttwidmulone_9_io_A; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [53:0] consttwidmulone_9_io_Y; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire  consttwidmulthree_9_clock; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [27:0] consttwidmulthree_9_io_A; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [53:0] consttwidmulthree_9_io_Y; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire  consttwidmultwo_5_clock; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [27:0] consttwidmultwo_5_io_A; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [53:0] consttwidmultwo_5_io_Y; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire  consttwidmulthree_10_clock; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [27:0] consttwidmulthree_10_io_A; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [53:0] consttwidmulthree_10_io_Y; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire  consttwidmulone_10_clock; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [27:0] consttwidmulone_10_io_A; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [53:0] consttwidmulone_10_io_Y; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire  consttwidmulone_11_clock; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [27:0] consttwidmulone_11_io_A; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [53:0] consttwidmulone_11_io_Y; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire  consttwidmulthree_11_clock; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [27:0] consttwidmulthree_11_io_A; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [53:0] consttwidmulthree_11_io_Y; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire  consttwidmultwo_6_clock; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [27:0] consttwidmultwo_6_io_A; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [53:0] consttwidmultwo_6_io_Y; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire  consttwidmulthree_12_clock; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [27:0] consttwidmulthree_12_io_A; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [53:0] consttwidmulthree_12_io_Y; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire  consttwidmulone_12_clock; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [27:0] consttwidmulone_12_io_A; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [53:0] consttwidmulone_12_io_Y; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire  consttwidmulone_13_clock; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [27:0] consttwidmulone_13_io_A; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [53:0] consttwidmulone_13_io_Y; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire  consttwidmulthree_13_clock; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [27:0] consttwidmulthree_13_io_A; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [53:0] consttwidmulthree_13_io_Y; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire  consttwidmultwo_7_clock; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [27:0] consttwidmultwo_7_io_A; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [53:0] consttwidmultwo_7_io_Y; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire  consttwidmulthree_14_clock; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [27:0] consttwidmulthree_14_io_A; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [53:0] consttwidmulthree_14_io_Y; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire  consttwidmulone_14_clock; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [27:0] consttwidmulone_14_io_A; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [53:0] consttwidmulone_14_io_Y; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire  consttwidmulone_15_clock; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [27:0] consttwidmulone_15_io_A; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [53:0] consttwidmulone_15_io_Y; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire  consttwidmulthree_15_clock; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [27:0] consttwidmulthree_15_io_A; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [53:0] consttwidmulthree_15_io_Y; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire  butadderbothmod_clock; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_0; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_1; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_2; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_3; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_4; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_5; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_6; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_7; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_8; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_9; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_10; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_11; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_12; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_13; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_14; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_15; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_0; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_1; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_2; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_3; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_4; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_5; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_6; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_7; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_8; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_9; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_10; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_11; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_12; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_13; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_14; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_15; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire  butadderbothsredc_clock; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_0; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_1; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_2; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_3; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_4; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_5; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_6; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_7; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_8; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_9; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_10; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_11; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_12; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_13; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_14; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_15; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_16; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_17; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_18; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_19; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_20; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_21; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_22; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_23; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_24; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_25; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_26; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_27; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_28; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_29; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_30; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_31; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_32; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_33; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_34; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_35; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_36; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_37; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_38; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_39; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_40; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_41; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_42; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_43; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_44; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_45; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_46; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_47; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_0; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_1; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_2; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_3; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_4; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_5; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_6; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_7; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_8; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_9; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_10; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_11; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_12; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_13; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_14; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_15; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_16; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_17; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_18; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_19; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_20; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_21; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_22; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_23; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_24; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_25; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_26; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_27; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_28; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_29; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_30; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_31; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_32; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_33; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_34; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_35; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_36; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_37; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_38; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_39; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_40; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_41; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_42; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_43; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_44; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_45; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_46; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_47; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] _lowerwire_0_0_T_2 = 54'sh0 - $signed(consttwidmulthree_io_Y); // @[src/main/scala/ButterflyADD.scala 273:46]
  reg [53:0] lowerwire_0_0_r; // @[src/main/scala/ButterflyADD.scala 273:45]
  wire [53:0] _lowerwire_2_0_T_2 = 54'sh0 - $signed(consttwidmulone_1_io_Y); // @[src/main/scala/ButterflyADD.scala 280:46]
  reg [53:0] lowerwire_2_0_r; // @[src/main/scala/ButterflyADD.scala 280:45]
  wire [53:0] _lowerwire_0_1_T_2 = 54'sh0 - $signed(consttwidmulthree_2_io_Y); // @[src/main/scala/ButterflyADD.scala 273:46]
  reg [53:0] lowerwire_0_1_r; // @[src/main/scala/ButterflyADD.scala 273:45]
  wire [53:0] _lowerwire_2_1_T_2 = 54'sh0 - $signed(consttwidmulone_3_io_Y); // @[src/main/scala/ButterflyADD.scala 280:46]
  reg [53:0] lowerwire_2_1_r; // @[src/main/scala/ButterflyADD.scala 280:45]
  wire [53:0] _lowerwire_0_2_T_2 = 54'sh0 - $signed(consttwidmulthree_4_io_Y); // @[src/main/scala/ButterflyADD.scala 273:46]
  reg [53:0] lowerwire_0_2_r; // @[src/main/scala/ButterflyADD.scala 273:45]
  wire [53:0] _lowerwire_2_2_T_2 = 54'sh0 - $signed(consttwidmulone_5_io_Y); // @[src/main/scala/ButterflyADD.scala 280:46]
  reg [53:0] lowerwire_2_2_r; // @[src/main/scala/ButterflyADD.scala 280:45]
  wire [53:0] _lowerwire_0_3_T_2 = 54'sh0 - $signed(consttwidmulthree_6_io_Y); // @[src/main/scala/ButterflyADD.scala 273:46]
  reg [53:0] lowerwire_0_3_r; // @[src/main/scala/ButterflyADD.scala 273:45]
  wire [53:0] _lowerwire_2_3_T_2 = 54'sh0 - $signed(consttwidmulone_7_io_Y); // @[src/main/scala/ButterflyADD.scala 280:46]
  reg [53:0] lowerwire_2_3_r; // @[src/main/scala/ButterflyADD.scala 280:45]
  wire [53:0] _lowerwire_0_4_T_2 = 54'sh0 - $signed(consttwidmulthree_8_io_Y); // @[src/main/scala/ButterflyADD.scala 273:46]
  reg [53:0] lowerwire_0_4_r; // @[src/main/scala/ButterflyADD.scala 273:45]
  wire [53:0] _lowerwire_2_4_T_2 = 54'sh0 - $signed(consttwidmulone_9_io_Y); // @[src/main/scala/ButterflyADD.scala 280:46]
  reg [53:0] lowerwire_2_4_r; // @[src/main/scala/ButterflyADD.scala 280:45]
  wire [53:0] _lowerwire_0_5_T_2 = 54'sh0 - $signed(consttwidmulthree_10_io_Y); // @[src/main/scala/ButterflyADD.scala 273:46]
  reg [53:0] lowerwire_0_5_r; // @[src/main/scala/ButterflyADD.scala 273:45]
  wire [53:0] _lowerwire_2_5_T_2 = 54'sh0 - $signed(consttwidmulone_11_io_Y); // @[src/main/scala/ButterflyADD.scala 280:46]
  reg [53:0] lowerwire_2_5_r; // @[src/main/scala/ButterflyADD.scala 280:45]
  wire [53:0] _lowerwire_0_6_T_2 = 54'sh0 - $signed(consttwidmulthree_12_io_Y); // @[src/main/scala/ButterflyADD.scala 273:46]
  reg [53:0] lowerwire_0_6_r; // @[src/main/scala/ButterflyADD.scala 273:45]
  wire [53:0] _lowerwire_2_6_T_2 = 54'sh0 - $signed(consttwidmulone_13_io_Y); // @[src/main/scala/ButterflyADD.scala 280:46]
  reg [53:0] lowerwire_2_6_r; // @[src/main/scala/ButterflyADD.scala 280:45]
  wire [53:0] _lowerwire_0_7_T_2 = 54'sh0 - $signed(consttwidmulthree_14_io_Y); // @[src/main/scala/ButterflyADD.scala 273:46]
  reg [53:0] lowerwire_0_7_r; // @[src/main/scala/ButterflyADD.scala 273:45]
  wire [53:0] _lowerwire_2_7_T_2 = 54'sh0 - $signed(consttwidmulone_15_io_Y); // @[src/main/scala/ButterflyADD.scala 280:46]
  reg [53:0] lowerwire_2_7_r; // @[src/main/scala/ButterflyADD.scala 280:45]
  reg [26:0] butadderbothmod_io_in_8_r; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] butadderbothmod_io_in_8_r_1; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] io_out_0_r; // @[src/main/scala/ButterflyADD.scala 290:39]
  reg [26:0] io_out_32_r; // @[src/main/scala/ButterflyADD.scala 291:46]
  reg [26:0] butadderbothmod_io_in_9_r; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] butadderbothmod_io_in_9_r_1; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] io_out_1_r; // @[src/main/scala/ButterflyADD.scala 290:39]
  reg [26:0] io_out_33_r; // @[src/main/scala/ButterflyADD.scala 291:46]
  reg [26:0] butadderbothmod_io_in_10_r; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] butadderbothmod_io_in_10_r_1; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] io_out_2_r; // @[src/main/scala/ButterflyADD.scala 290:39]
  reg [26:0] io_out_34_r; // @[src/main/scala/ButterflyADD.scala 291:46]
  reg [26:0] butadderbothmod_io_in_11_r; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] butadderbothmod_io_in_11_r_1; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] io_out_3_r; // @[src/main/scala/ButterflyADD.scala 290:39]
  reg [26:0] io_out_35_r; // @[src/main/scala/ButterflyADD.scala 291:46]
  reg [26:0] butadderbothmod_io_in_12_r; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] butadderbothmod_io_in_12_r_1; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] io_out_4_r; // @[src/main/scala/ButterflyADD.scala 290:39]
  reg [26:0] io_out_36_r; // @[src/main/scala/ButterflyADD.scala 291:46]
  reg [26:0] butadderbothmod_io_in_13_r; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] butadderbothmod_io_in_13_r_1; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] io_out_5_r; // @[src/main/scala/ButterflyADD.scala 290:39]
  reg [26:0] io_out_37_r; // @[src/main/scala/ButterflyADD.scala 291:46]
  reg [26:0] butadderbothmod_io_in_14_r; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] butadderbothmod_io_in_14_r_1; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] io_out_6_r; // @[src/main/scala/ButterflyADD.scala 290:39]
  reg [26:0] io_out_38_r; // @[src/main/scala/ButterflyADD.scala 291:46]
  reg [26:0] butadderbothmod_io_in_15_r; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] butadderbothmod_io_in_15_r_1; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] io_out_7_r; // @[src/main/scala/ButterflyADD.scala 290:39]
  reg [26:0] io_out_39_r; // @[src/main/scala/ButterflyADD.scala 291:46]
  reg [53:0] butadderbothsredc_io_in_24_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_32_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_40_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_25_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_33_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_41_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_26_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_34_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_42_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_27_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_35_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_43_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_28_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_36_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_44_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_29_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_37_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_45_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_30_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_38_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_46_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_31_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_39_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_47_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  NTTradixButterflyUnitRadix4noSREDC radix4 ( // @[src/main/scala/ButterflyADD.scala 245:24]
    .clock(radix4_clock),
    .io_in_0(radix4_io_in_0),
    .io_in_1(radix4_io_in_1),
    .io_in_2(radix4_io_in_2),
    .io_in_3(radix4_io_in_3),
    .io_in_4(radix4_io_in_4),
    .io_in_5(radix4_io_in_5),
    .io_in_6(radix4_io_in_6),
    .io_in_7(radix4_io_in_7),
    .io_in_8(radix4_io_in_8),
    .io_in_9(radix4_io_in_9),
    .io_in_10(radix4_io_in_10),
    .io_in_11(radix4_io_in_11),
    .io_in_12(radix4_io_in_12),
    .io_in_13(radix4_io_in_13),
    .io_in_14(radix4_io_in_14),
    .io_in_15(radix4_io_in_15),
    .io_in_16(radix4_io_in_16),
    .io_in_17(radix4_io_in_17),
    .io_in_18(radix4_io_in_18),
    .io_in_19(radix4_io_in_19),
    .io_in_20(radix4_io_in_20),
    .io_in_21(radix4_io_in_21),
    .io_in_22(radix4_io_in_22),
    .io_in_23(radix4_io_in_23),
    .io_in_24(radix4_io_in_24),
    .io_in_25(radix4_io_in_25),
    .io_in_26(radix4_io_in_26),
    .io_in_27(radix4_io_in_27),
    .io_in_28(radix4_io_in_28),
    .io_in_29(radix4_io_in_29),
    .io_in_30(radix4_io_in_30),
    .io_in_31(radix4_io_in_31),
    .io_outeven_0_0(radix4_io_outeven_0_0),
    .io_outeven_0_1(radix4_io_outeven_0_1),
    .io_outeven_0_2(radix4_io_outeven_0_2),
    .io_outeven_0_3(radix4_io_outeven_0_3),
    .io_outeven_0_4(radix4_io_outeven_0_4),
    .io_outeven_0_5(radix4_io_outeven_0_5),
    .io_outeven_0_6(radix4_io_outeven_0_6),
    .io_outeven_0_7(radix4_io_outeven_0_7),
    .io_outeven_1_0(radix4_io_outeven_1_0),
    .io_outeven_1_1(radix4_io_outeven_1_1),
    .io_outeven_1_2(radix4_io_outeven_1_2),
    .io_outeven_1_3(radix4_io_outeven_1_3),
    .io_outeven_1_4(radix4_io_outeven_1_4),
    .io_outeven_1_5(radix4_io_outeven_1_5),
    .io_outeven_1_6(radix4_io_outeven_1_6),
    .io_outeven_1_7(radix4_io_outeven_1_7),
    .io_outodd_0_0(radix4_io_outodd_0_0),
    .io_outodd_0_1(radix4_io_outodd_0_1),
    .io_outodd_0_2(radix4_io_outodd_0_2),
    .io_outodd_0_3(radix4_io_outodd_0_3),
    .io_outodd_0_4(radix4_io_outodd_0_4),
    .io_outodd_0_5(radix4_io_outodd_0_5),
    .io_outodd_0_6(radix4_io_outodd_0_6),
    .io_outodd_0_7(radix4_io_outodd_0_7),
    .io_outodd_1_0(radix4_io_outodd_1_0),
    .io_outodd_1_1(radix4_io_outodd_1_1),
    .io_outodd_1_2(radix4_io_outodd_1_2),
    .io_outodd_1_3(radix4_io_outodd_1_3),
    .io_outodd_1_4(radix4_io_outodd_1_4),
    .io_outodd_1_5(radix4_io_outodd_1_5),
    .io_outodd_1_6(radix4_io_outodd_1_6),
    .io_outodd_1_7(radix4_io_outodd_1_7)
  );
  ButterflyAddBothMod radix2upper ( // @[src/main/scala/ButterflyADD.scala 246:29]
    .clock(radix2upper_clock),
    .io_in_0(radix2upper_io_in_0),
    .io_in_1(radix2upper_io_in_1),
    .io_in_2(radix2upper_io_in_2),
    .io_in_3(radix2upper_io_in_3),
    .io_in_4(radix2upper_io_in_4),
    .io_in_5(radix2upper_io_in_5),
    .io_in_6(radix2upper_io_in_6),
    .io_in_7(radix2upper_io_in_7),
    .io_in_8(radix2upper_io_in_8),
    .io_in_9(radix2upper_io_in_9),
    .io_in_10(radix2upper_io_in_10),
    .io_in_11(radix2upper_io_in_11),
    .io_in_12(radix2upper_io_in_12),
    .io_in_13(radix2upper_io_in_13),
    .io_in_14(radix2upper_io_in_14),
    .io_in_15(radix2upper_io_in_15),
    .io_out_0(radix2upper_io_out_0),
    .io_out_1(radix2upper_io_out_1),
    .io_out_2(radix2upper_io_out_2),
    .io_out_3(radix2upper_io_out_3),
    .io_out_4(radix2upper_io_out_4),
    .io_out_5(radix2upper_io_out_5),
    .io_out_6(radix2upper_io_out_6),
    .io_out_7(radix2upper_io_out_7),
    .io_out_8(radix2upper_io_out_8),
    .io_out_9(radix2upper_io_out_9),
    .io_out_10(radix2upper_io_out_10),
    .io_out_11(radix2upper_io_out_11),
    .io_out_12(radix2upper_io_out_12),
    .io_out_13(radix2upper_io_out_13),
    .io_out_14(radix2upper_io_out_14),
    .io_out_15(radix2upper_io_out_15)
  );
  ButterflyAddBothMod radix2lower ( // @[src/main/scala/ButterflyADD.scala 247:29]
    .clock(radix2lower_clock),
    .io_in_0(radix2lower_io_in_0),
    .io_in_1(radix2lower_io_in_1),
    .io_in_2(radix2lower_io_in_2),
    .io_in_3(radix2lower_io_in_3),
    .io_in_4(radix2lower_io_in_4),
    .io_in_5(radix2lower_io_in_5),
    .io_in_6(radix2lower_io_in_6),
    .io_in_7(radix2lower_io_in_7),
    .io_in_8(radix2lower_io_in_8),
    .io_in_9(radix2lower_io_in_9),
    .io_in_10(radix2lower_io_in_10),
    .io_in_11(radix2lower_io_in_11),
    .io_in_12(radix2lower_io_in_12),
    .io_in_13(radix2lower_io_in_13),
    .io_in_14(radix2lower_io_in_14),
    .io_in_15(radix2lower_io_in_15),
    .io_out_0(radix2lower_io_out_0),
    .io_out_1(radix2lower_io_out_1),
    .io_out_2(radix2lower_io_out_2),
    .io_out_3(radix2lower_io_out_3),
    .io_out_4(radix2lower_io_out_4),
    .io_out_5(radix2lower_io_out_5),
    .io_out_6(radix2lower_io_out_6),
    .io_out_7(radix2lower_io_out_7),
    .io_out_8(radix2lower_io_out_8),
    .io_out_9(radix2lower_io_out_9),
    .io_out_10(radix2lower_io_out_10),
    .io_out_11(radix2lower_io_out_11),
    .io_out_12(radix2lower_io_out_12),
    .io_out_13(radix2lower_io_out_13),
    .io_out_14(radix2lower_io_out_14),
    .io_out_15(radix2lower_io_out_15)
  );
  ButterflyAddAddMod butadderaddmod ( // @[src/main/scala/ButterflyADD.scala 259:32]
    .clock(butadderaddmod_clock),
    .io_in_0(butadderaddmod_io_in_0),
    .io_in_1(butadderaddmod_io_in_1),
    .io_in_2(butadderaddmod_io_in_2),
    .io_in_3(butadderaddmod_io_in_3),
    .io_in_4(butadderaddmod_io_in_4),
    .io_in_5(butadderaddmod_io_in_5),
    .io_in_6(butadderaddmod_io_in_6),
    .io_in_7(butadderaddmod_io_in_7),
    .io_in_8(butadderaddmod_io_in_8),
    .io_in_9(butadderaddmod_io_in_9),
    .io_in_10(butadderaddmod_io_in_10),
    .io_in_11(butadderaddmod_io_in_11),
    .io_in_12(butadderaddmod_io_in_12),
    .io_in_13(butadderaddmod_io_in_13),
    .io_in_14(butadderaddmod_io_in_14),
    .io_in_15(butadderaddmod_io_in_15),
    .io_outadd_0(butadderaddmod_io_outadd_0),
    .io_outadd_1(butadderaddmod_io_outadd_1),
    .io_outadd_2(butadderaddmod_io_outadd_2),
    .io_outadd_3(butadderaddmod_io_outadd_3),
    .io_outadd_4(butadderaddmod_io_outadd_4),
    .io_outadd_5(butadderaddmod_io_outadd_5),
    .io_outadd_6(butadderaddmod_io_outadd_6),
    .io_outadd_7(butadderaddmod_io_outadd_7),
    .io_outsub_0(butadderaddmod_io_outsub_0),
    .io_outsub_1(butadderaddmod_io_outsub_1),
    .io_outsub_2(butadderaddmod_io_outsub_2),
    .io_outsub_3(butadderaddmod_io_outsub_3),
    .io_outsub_4(butadderaddmod_io_outsub_4),
    .io_outsub_5(butadderaddmod_io_outsub_5),
    .io_outsub_6(butadderaddmod_io_outsub_6),
    .io_outsub_7(butadderaddmod_io_outsub_7)
  );
  INTorusConstTwiddleMul consttwidmultwo ( // @[src/main/scala/ButterflyADD.scala 264:41]
    .clock(consttwidmultwo_clock),
    .io_A(consttwidmultwo_io_A),
    .io_Y(consttwidmultwo_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree ( // @[src/main/scala/ButterflyADD.scala 269:43]
    .clock(consttwidmulthree_clock),
    .io_A(consttwidmulthree_io_A),
    .io_Y(consttwidmulthree_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone ( // @[src/main/scala/ButterflyADD.scala 270:41]
    .clock(consttwidmulone_clock),
    .io_A(consttwidmulone_io_A),
    .io_Y(consttwidmulone_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_1 ( // @[src/main/scala/ButterflyADD.scala 276:41]
    .clock(consttwidmulone_1_clock),
    .io_A(consttwidmulone_1_io_A),
    .io_Y(consttwidmulone_1_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_1 ( // @[src/main/scala/ButterflyADD.scala 277:43]
    .clock(consttwidmulthree_1_clock),
    .io_A(consttwidmulthree_1_io_A),
    .io_Y(consttwidmulthree_1_io_Y)
  );
  INTorusConstTwiddleMul consttwidmultwo_1 ( // @[src/main/scala/ButterflyADD.scala 264:41]
    .clock(consttwidmultwo_1_clock),
    .io_A(consttwidmultwo_1_io_A),
    .io_Y(consttwidmultwo_1_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_2 ( // @[src/main/scala/ButterflyADD.scala 269:43]
    .clock(consttwidmulthree_2_clock),
    .io_A(consttwidmulthree_2_io_A),
    .io_Y(consttwidmulthree_2_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_2 ( // @[src/main/scala/ButterflyADD.scala 270:41]
    .clock(consttwidmulone_2_clock),
    .io_A(consttwidmulone_2_io_A),
    .io_Y(consttwidmulone_2_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_3 ( // @[src/main/scala/ButterflyADD.scala 276:41]
    .clock(consttwidmulone_3_clock),
    .io_A(consttwidmulone_3_io_A),
    .io_Y(consttwidmulone_3_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_3 ( // @[src/main/scala/ButterflyADD.scala 277:43]
    .clock(consttwidmulthree_3_clock),
    .io_A(consttwidmulthree_3_io_A),
    .io_Y(consttwidmulthree_3_io_Y)
  );
  INTorusConstTwiddleMul consttwidmultwo_2 ( // @[src/main/scala/ButterflyADD.scala 264:41]
    .clock(consttwidmultwo_2_clock),
    .io_A(consttwidmultwo_2_io_A),
    .io_Y(consttwidmultwo_2_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_4 ( // @[src/main/scala/ButterflyADD.scala 269:43]
    .clock(consttwidmulthree_4_clock),
    .io_A(consttwidmulthree_4_io_A),
    .io_Y(consttwidmulthree_4_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_4 ( // @[src/main/scala/ButterflyADD.scala 270:41]
    .clock(consttwidmulone_4_clock),
    .io_A(consttwidmulone_4_io_A),
    .io_Y(consttwidmulone_4_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_5 ( // @[src/main/scala/ButterflyADD.scala 276:41]
    .clock(consttwidmulone_5_clock),
    .io_A(consttwidmulone_5_io_A),
    .io_Y(consttwidmulone_5_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_5 ( // @[src/main/scala/ButterflyADD.scala 277:43]
    .clock(consttwidmulthree_5_clock),
    .io_A(consttwidmulthree_5_io_A),
    .io_Y(consttwidmulthree_5_io_Y)
  );
  INTorusConstTwiddleMul consttwidmultwo_3 ( // @[src/main/scala/ButterflyADD.scala 264:41]
    .clock(consttwidmultwo_3_clock),
    .io_A(consttwidmultwo_3_io_A),
    .io_Y(consttwidmultwo_3_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_6 ( // @[src/main/scala/ButterflyADD.scala 269:43]
    .clock(consttwidmulthree_6_clock),
    .io_A(consttwidmulthree_6_io_A),
    .io_Y(consttwidmulthree_6_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_6 ( // @[src/main/scala/ButterflyADD.scala 270:41]
    .clock(consttwidmulone_6_clock),
    .io_A(consttwidmulone_6_io_A),
    .io_Y(consttwidmulone_6_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_7 ( // @[src/main/scala/ButterflyADD.scala 276:41]
    .clock(consttwidmulone_7_clock),
    .io_A(consttwidmulone_7_io_A),
    .io_Y(consttwidmulone_7_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_7 ( // @[src/main/scala/ButterflyADD.scala 277:43]
    .clock(consttwidmulthree_7_clock),
    .io_A(consttwidmulthree_7_io_A),
    .io_Y(consttwidmulthree_7_io_Y)
  );
  INTorusConstTwiddleMul consttwidmultwo_4 ( // @[src/main/scala/ButterflyADD.scala 264:41]
    .clock(consttwidmultwo_4_clock),
    .io_A(consttwidmultwo_4_io_A),
    .io_Y(consttwidmultwo_4_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_8 ( // @[src/main/scala/ButterflyADD.scala 269:43]
    .clock(consttwidmulthree_8_clock),
    .io_A(consttwidmulthree_8_io_A),
    .io_Y(consttwidmulthree_8_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_8 ( // @[src/main/scala/ButterflyADD.scala 270:41]
    .clock(consttwidmulone_8_clock),
    .io_A(consttwidmulone_8_io_A),
    .io_Y(consttwidmulone_8_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_9 ( // @[src/main/scala/ButterflyADD.scala 276:41]
    .clock(consttwidmulone_9_clock),
    .io_A(consttwidmulone_9_io_A),
    .io_Y(consttwidmulone_9_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_9 ( // @[src/main/scala/ButterflyADD.scala 277:43]
    .clock(consttwidmulthree_9_clock),
    .io_A(consttwidmulthree_9_io_A),
    .io_Y(consttwidmulthree_9_io_Y)
  );
  INTorusConstTwiddleMul consttwidmultwo_5 ( // @[src/main/scala/ButterflyADD.scala 264:41]
    .clock(consttwidmultwo_5_clock),
    .io_A(consttwidmultwo_5_io_A),
    .io_Y(consttwidmultwo_5_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_10 ( // @[src/main/scala/ButterflyADD.scala 269:43]
    .clock(consttwidmulthree_10_clock),
    .io_A(consttwidmulthree_10_io_A),
    .io_Y(consttwidmulthree_10_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_10 ( // @[src/main/scala/ButterflyADD.scala 270:41]
    .clock(consttwidmulone_10_clock),
    .io_A(consttwidmulone_10_io_A),
    .io_Y(consttwidmulone_10_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_11 ( // @[src/main/scala/ButterflyADD.scala 276:41]
    .clock(consttwidmulone_11_clock),
    .io_A(consttwidmulone_11_io_A),
    .io_Y(consttwidmulone_11_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_11 ( // @[src/main/scala/ButterflyADD.scala 277:43]
    .clock(consttwidmulthree_11_clock),
    .io_A(consttwidmulthree_11_io_A),
    .io_Y(consttwidmulthree_11_io_Y)
  );
  INTorusConstTwiddleMul consttwidmultwo_6 ( // @[src/main/scala/ButterflyADD.scala 264:41]
    .clock(consttwidmultwo_6_clock),
    .io_A(consttwidmultwo_6_io_A),
    .io_Y(consttwidmultwo_6_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_12 ( // @[src/main/scala/ButterflyADD.scala 269:43]
    .clock(consttwidmulthree_12_clock),
    .io_A(consttwidmulthree_12_io_A),
    .io_Y(consttwidmulthree_12_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_12 ( // @[src/main/scala/ButterflyADD.scala 270:41]
    .clock(consttwidmulone_12_clock),
    .io_A(consttwidmulone_12_io_A),
    .io_Y(consttwidmulone_12_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_13 ( // @[src/main/scala/ButterflyADD.scala 276:41]
    .clock(consttwidmulone_13_clock),
    .io_A(consttwidmulone_13_io_A),
    .io_Y(consttwidmulone_13_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_13 ( // @[src/main/scala/ButterflyADD.scala 277:43]
    .clock(consttwidmulthree_13_clock),
    .io_A(consttwidmulthree_13_io_A),
    .io_Y(consttwidmulthree_13_io_Y)
  );
  INTorusConstTwiddleMul consttwidmultwo_7 ( // @[src/main/scala/ButterflyADD.scala 264:41]
    .clock(consttwidmultwo_7_clock),
    .io_A(consttwidmultwo_7_io_A),
    .io_Y(consttwidmultwo_7_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_14 ( // @[src/main/scala/ButterflyADD.scala 269:43]
    .clock(consttwidmulthree_14_clock),
    .io_A(consttwidmulthree_14_io_A),
    .io_Y(consttwidmulthree_14_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_14 ( // @[src/main/scala/ButterflyADD.scala 270:41]
    .clock(consttwidmulone_14_clock),
    .io_A(consttwidmulone_14_io_A),
    .io_Y(consttwidmulone_14_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_15 ( // @[src/main/scala/ButterflyADD.scala 276:41]
    .clock(consttwidmulone_15_clock),
    .io_A(consttwidmulone_15_io_A),
    .io_Y(consttwidmulone_15_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_15 ( // @[src/main/scala/ButterflyADD.scala 277:43]
    .clock(consttwidmulthree_15_clock),
    .io_A(consttwidmulthree_15_io_A),
    .io_Y(consttwidmulthree_15_io_Y)
  );
  ButterflyAddBothMod butadderbothmod ( // @[src/main/scala/ButterflyADD.scala 286:37]
    .clock(butadderbothmod_clock),
    .io_in_0(butadderbothmod_io_in_0),
    .io_in_1(butadderbothmod_io_in_1),
    .io_in_2(butadderbothmod_io_in_2),
    .io_in_3(butadderbothmod_io_in_3),
    .io_in_4(butadderbothmod_io_in_4),
    .io_in_5(butadderbothmod_io_in_5),
    .io_in_6(butadderbothmod_io_in_6),
    .io_in_7(butadderbothmod_io_in_7),
    .io_in_8(butadderbothmod_io_in_8),
    .io_in_9(butadderbothmod_io_in_9),
    .io_in_10(butadderbothmod_io_in_10),
    .io_in_11(butadderbothmod_io_in_11),
    .io_in_12(butadderbothmod_io_in_12),
    .io_in_13(butadderbothmod_io_in_13),
    .io_in_14(butadderbothmod_io_in_14),
    .io_in_15(butadderbothmod_io_in_15),
    .io_out_0(butadderbothmod_io_out_0),
    .io_out_1(butadderbothmod_io_out_1),
    .io_out_2(butadderbothmod_io_out_2),
    .io_out_3(butadderbothmod_io_out_3),
    .io_out_4(butadderbothmod_io_out_4),
    .io_out_5(butadderbothmod_io_out_5),
    .io_out_6(butadderbothmod_io_out_6),
    .io_out_7(butadderbothmod_io_out_7),
    .io_out_8(butadderbothmod_io_out_8),
    .io_out_9(butadderbothmod_io_out_9),
    .io_out_10(butadderbothmod_io_out_10),
    .io_out_11(butadderbothmod_io_out_11),
    .io_out_12(butadderbothmod_io_out_12),
    .io_out_13(butadderbothmod_io_out_13),
    .io_out_14(butadderbothmod_io_out_14),
    .io_out_15(butadderbothmod_io_out_15)
  );
  ButterflyAddBothSREDC butadderbothsredc ( // @[src/main/scala/ButterflyADD.scala 295:35]
    .clock(butadderbothsredc_clock),
    .io_in_0(butadderbothsredc_io_in_0),
    .io_in_1(butadderbothsredc_io_in_1),
    .io_in_2(butadderbothsredc_io_in_2),
    .io_in_3(butadderbothsredc_io_in_3),
    .io_in_4(butadderbothsredc_io_in_4),
    .io_in_5(butadderbothsredc_io_in_5),
    .io_in_6(butadderbothsredc_io_in_6),
    .io_in_7(butadderbothsredc_io_in_7),
    .io_in_8(butadderbothsredc_io_in_8),
    .io_in_9(butadderbothsredc_io_in_9),
    .io_in_10(butadderbothsredc_io_in_10),
    .io_in_11(butadderbothsredc_io_in_11),
    .io_in_12(butadderbothsredc_io_in_12),
    .io_in_13(butadderbothsredc_io_in_13),
    .io_in_14(butadderbothsredc_io_in_14),
    .io_in_15(butadderbothsredc_io_in_15),
    .io_in_16(butadderbothsredc_io_in_16),
    .io_in_17(butadderbothsredc_io_in_17),
    .io_in_18(butadderbothsredc_io_in_18),
    .io_in_19(butadderbothsredc_io_in_19),
    .io_in_20(butadderbothsredc_io_in_20),
    .io_in_21(butadderbothsredc_io_in_21),
    .io_in_22(butadderbothsredc_io_in_22),
    .io_in_23(butadderbothsredc_io_in_23),
    .io_in_24(butadderbothsredc_io_in_24),
    .io_in_25(butadderbothsredc_io_in_25),
    .io_in_26(butadderbothsredc_io_in_26),
    .io_in_27(butadderbothsredc_io_in_27),
    .io_in_28(butadderbothsredc_io_in_28),
    .io_in_29(butadderbothsredc_io_in_29),
    .io_in_30(butadderbothsredc_io_in_30),
    .io_in_31(butadderbothsredc_io_in_31),
    .io_in_32(butadderbothsredc_io_in_32),
    .io_in_33(butadderbothsredc_io_in_33),
    .io_in_34(butadderbothsredc_io_in_34),
    .io_in_35(butadderbothsredc_io_in_35),
    .io_in_36(butadderbothsredc_io_in_36),
    .io_in_37(butadderbothsredc_io_in_37),
    .io_in_38(butadderbothsredc_io_in_38),
    .io_in_39(butadderbothsredc_io_in_39),
    .io_in_40(butadderbothsredc_io_in_40),
    .io_in_41(butadderbothsredc_io_in_41),
    .io_in_42(butadderbothsredc_io_in_42),
    .io_in_43(butadderbothsredc_io_in_43),
    .io_in_44(butadderbothsredc_io_in_44),
    .io_in_45(butadderbothsredc_io_in_45),
    .io_in_46(butadderbothsredc_io_in_46),
    .io_in_47(butadderbothsredc_io_in_47),
    .io_out_0(butadderbothsredc_io_out_0),
    .io_out_1(butadderbothsredc_io_out_1),
    .io_out_2(butadderbothsredc_io_out_2),
    .io_out_3(butadderbothsredc_io_out_3),
    .io_out_4(butadderbothsredc_io_out_4),
    .io_out_5(butadderbothsredc_io_out_5),
    .io_out_6(butadderbothsredc_io_out_6),
    .io_out_7(butadderbothsredc_io_out_7),
    .io_out_8(butadderbothsredc_io_out_8),
    .io_out_9(butadderbothsredc_io_out_9),
    .io_out_10(butadderbothsredc_io_out_10),
    .io_out_11(butadderbothsredc_io_out_11),
    .io_out_12(butadderbothsredc_io_out_12),
    .io_out_13(butadderbothsredc_io_out_13),
    .io_out_14(butadderbothsredc_io_out_14),
    .io_out_15(butadderbothsredc_io_out_15),
    .io_out_16(butadderbothsredc_io_out_16),
    .io_out_17(butadderbothsredc_io_out_17),
    .io_out_18(butadderbothsredc_io_out_18),
    .io_out_19(butadderbothsredc_io_out_19),
    .io_out_20(butadderbothsredc_io_out_20),
    .io_out_21(butadderbothsredc_io_out_21),
    .io_out_22(butadderbothsredc_io_out_22),
    .io_out_23(butadderbothsredc_io_out_23),
    .io_out_24(butadderbothsredc_io_out_24),
    .io_out_25(butadderbothsredc_io_out_25),
    .io_out_26(butadderbothsredc_io_out_26),
    .io_out_27(butadderbothsredc_io_out_27),
    .io_out_28(butadderbothsredc_io_out_28),
    .io_out_29(butadderbothsredc_io_out_29),
    .io_out_30(butadderbothsredc_io_out_30),
    .io_out_31(butadderbothsredc_io_out_31),
    .io_out_32(butadderbothsredc_io_out_32),
    .io_out_33(butadderbothsredc_io_out_33),
    .io_out_34(butadderbothsredc_io_out_34),
    .io_out_35(butadderbothsredc_io_out_35),
    .io_out_36(butadderbothsredc_io_out_36),
    .io_out_37(butadderbothsredc_io_out_37),
    .io_out_38(butadderbothsredc_io_out_38),
    .io_out_39(butadderbothsredc_io_out_39),
    .io_out_40(butadderbothsredc_io_out_40),
    .io_out_41(butadderbothsredc_io_out_41),
    .io_out_42(butadderbothsredc_io_out_42),
    .io_out_43(butadderbothsredc_io_out_43),
    .io_out_44(butadderbothsredc_io_out_44),
    .io_out_45(butadderbothsredc_io_out_45),
    .io_out_46(butadderbothsredc_io_out_46),
    .io_out_47(butadderbothsredc_io_out_47)
  );
  assign io_out_0 = io_out_0_r; // @[src/main/scala/ButterflyADD.scala 290:23]
  assign io_out_1 = io_out_1_r; // @[src/main/scala/ButterflyADD.scala 290:23]
  assign io_out_2 = io_out_2_r; // @[src/main/scala/ButterflyADD.scala 290:23]
  assign io_out_3 = io_out_3_r; // @[src/main/scala/ButterflyADD.scala 290:23]
  assign io_out_4 = io_out_4_r; // @[src/main/scala/ButterflyADD.scala 290:23]
  assign io_out_5 = io_out_5_r; // @[src/main/scala/ButterflyADD.scala 290:23]
  assign io_out_6 = io_out_6_r; // @[src/main/scala/ButterflyADD.scala 290:23]
  assign io_out_7 = io_out_7_r; // @[src/main/scala/ButterflyADD.scala 290:23]
  assign io_out_8 = butadderbothsredc_io_out_0; // @[src/main/scala/ButterflyADD.scala 298:26]
  assign io_out_9 = butadderbothsredc_io_out_1; // @[src/main/scala/ButterflyADD.scala 298:26]
  assign io_out_10 = butadderbothsredc_io_out_2; // @[src/main/scala/ButterflyADD.scala 298:26]
  assign io_out_11 = butadderbothsredc_io_out_3; // @[src/main/scala/ButterflyADD.scala 298:26]
  assign io_out_12 = butadderbothsredc_io_out_4; // @[src/main/scala/ButterflyADD.scala 298:26]
  assign io_out_13 = butadderbothsredc_io_out_5; // @[src/main/scala/ButterflyADD.scala 298:26]
  assign io_out_14 = butadderbothsredc_io_out_6; // @[src/main/scala/ButterflyADD.scala 298:26]
  assign io_out_15 = butadderbothsredc_io_out_7; // @[src/main/scala/ButterflyADD.scala 298:26]
  assign io_out_16 = butadderbothsredc_io_out_8; // @[src/main/scala/ButterflyADD.scala 300:28]
  assign io_out_17 = butadderbothsredc_io_out_9; // @[src/main/scala/ButterflyADD.scala 300:28]
  assign io_out_18 = butadderbothsredc_io_out_10; // @[src/main/scala/ButterflyADD.scala 300:28]
  assign io_out_19 = butadderbothsredc_io_out_11; // @[src/main/scala/ButterflyADD.scala 300:28]
  assign io_out_20 = butadderbothsredc_io_out_12; // @[src/main/scala/ButterflyADD.scala 300:28]
  assign io_out_21 = butadderbothsredc_io_out_13; // @[src/main/scala/ButterflyADD.scala 300:28]
  assign io_out_22 = butadderbothsredc_io_out_14; // @[src/main/scala/ButterflyADD.scala 300:28]
  assign io_out_23 = butadderbothsredc_io_out_15; // @[src/main/scala/ButterflyADD.scala 300:28]
  assign io_out_24 = butadderbothsredc_io_out_16; // @[src/main/scala/ButterflyADD.scala 302:28]
  assign io_out_25 = butadderbothsredc_io_out_17; // @[src/main/scala/ButterflyADD.scala 302:28]
  assign io_out_26 = butadderbothsredc_io_out_18; // @[src/main/scala/ButterflyADD.scala 302:28]
  assign io_out_27 = butadderbothsredc_io_out_19; // @[src/main/scala/ButterflyADD.scala 302:28]
  assign io_out_28 = butadderbothsredc_io_out_20; // @[src/main/scala/ButterflyADD.scala 302:28]
  assign io_out_29 = butadderbothsredc_io_out_21; // @[src/main/scala/ButterflyADD.scala 302:28]
  assign io_out_30 = butadderbothsredc_io_out_22; // @[src/main/scala/ButterflyADD.scala 302:28]
  assign io_out_31 = butadderbothsredc_io_out_23; // @[src/main/scala/ButterflyADD.scala 302:28]
  assign io_out_32 = io_out_32_r; // @[src/main/scala/ButterflyADD.scala 291:30]
  assign io_out_33 = io_out_33_r; // @[src/main/scala/ButterflyADD.scala 291:30]
  assign io_out_34 = io_out_34_r; // @[src/main/scala/ButterflyADD.scala 291:30]
  assign io_out_35 = io_out_35_r; // @[src/main/scala/ButterflyADD.scala 291:30]
  assign io_out_36 = io_out_36_r; // @[src/main/scala/ButterflyADD.scala 291:30]
  assign io_out_37 = io_out_37_r; // @[src/main/scala/ButterflyADD.scala 291:30]
  assign io_out_38 = io_out_38_r; // @[src/main/scala/ButterflyADD.scala 291:30]
  assign io_out_39 = io_out_39_r; // @[src/main/scala/ButterflyADD.scala 291:30]
  assign io_out_40 = butadderbothsredc_io_out_24; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_41 = butadderbothsredc_io_out_25; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_42 = butadderbothsredc_io_out_26; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_43 = butadderbothsredc_io_out_27; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_44 = butadderbothsredc_io_out_28; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_45 = butadderbothsredc_io_out_29; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_46 = butadderbothsredc_io_out_30; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_47 = butadderbothsredc_io_out_31; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_48 = butadderbothsredc_io_out_32; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_49 = butadderbothsredc_io_out_33; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_50 = butadderbothsredc_io_out_34; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_51 = butadderbothsredc_io_out_35; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_52 = butadderbothsredc_io_out_36; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_53 = butadderbothsredc_io_out_37; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_54 = butadderbothsredc_io_out_38; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_55 = butadderbothsredc_io_out_39; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_56 = butadderbothsredc_io_out_40; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_57 = butadderbothsredc_io_out_41; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_58 = butadderbothsredc_io_out_42; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_59 = butadderbothsredc_io_out_43; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_60 = butadderbothsredc_io_out_44; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_61 = butadderbothsredc_io_out_45; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_62 = butadderbothsredc_io_out_46; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_63 = butadderbothsredc_io_out_47; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign radix4_clock = clock;
  assign radix4_io_in_0 = io_in_0; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_1 = io_in_1; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_2 = io_in_2; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_3 = io_in_3; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_4 = io_in_4; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_5 = io_in_5; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_6 = io_in_6; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_7 = io_in_7; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_8 = io_in_8; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_9 = io_in_9; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_10 = io_in_10; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_11 = io_in_11; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_12 = io_in_12; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_13 = io_in_13; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_14 = io_in_14; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_15 = io_in_15; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_16 = io_in_16; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_17 = io_in_17; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_18 = io_in_18; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_19 = io_in_19; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_20 = io_in_20; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_21 = io_in_21; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_22 = io_in_22; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_23 = io_in_23; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_24 = io_in_24; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_25 = io_in_25; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_26 = io_in_26; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_27 = io_in_27; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_28 = io_in_28; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_29 = io_in_29; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_30 = io_in_30; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_31 = io_in_31; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix2upper_clock = clock;
  assign radix2upper_io_in_0 = io_in_32; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_1 = io_in_33; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_2 = io_in_34; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_3 = io_in_35; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_4 = io_in_36; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_5 = io_in_37; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_6 = io_in_38; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_7 = io_in_39; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_8 = io_in_40; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_9 = io_in_41; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_10 = io_in_42; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_11 = io_in_43; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_12 = io_in_44; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_13 = io_in_45; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_14 = io_in_46; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_15 = io_in_47; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2lower_clock = clock;
  assign radix2lower_io_in_0 = io_in_48; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_1 = io_in_49; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_2 = io_in_50; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_3 = io_in_51; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_4 = io_in_52; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_5 = io_in_53; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_6 = io_in_54; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_7 = io_in_55; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_8 = io_in_56; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_9 = io_in_57; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_10 = io_in_58; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_11 = io_in_59; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_12 = io_in_60; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_13 = io_in_61; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_14 = io_in_62; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_15 = io_in_63; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign butadderaddmod_clock = clock;
  assign butadderaddmod_io_in_0 = radix2upper_io_out_0; // @[src/main/scala/ButterflyADD.scala 262:37]
  assign butadderaddmod_io_in_1 = radix2upper_io_out_1; // @[src/main/scala/ButterflyADD.scala 262:37]
  assign butadderaddmod_io_in_2 = radix2upper_io_out_2; // @[src/main/scala/ButterflyADD.scala 262:37]
  assign butadderaddmod_io_in_3 = radix2upper_io_out_3; // @[src/main/scala/ButterflyADD.scala 262:37]
  assign butadderaddmod_io_in_4 = radix2upper_io_out_4; // @[src/main/scala/ButterflyADD.scala 262:37]
  assign butadderaddmod_io_in_5 = radix2upper_io_out_5; // @[src/main/scala/ButterflyADD.scala 262:37]
  assign butadderaddmod_io_in_6 = radix2upper_io_out_6; // @[src/main/scala/ButterflyADD.scala 262:37]
  assign butadderaddmod_io_in_7 = radix2upper_io_out_7; // @[src/main/scala/ButterflyADD.scala 262:37]
  assign butadderaddmod_io_in_8 = radix2lower_io_out_0; // @[src/main/scala/ButterflyADD.scala 263:44]
  assign butadderaddmod_io_in_9 = radix2lower_io_out_1; // @[src/main/scala/ButterflyADD.scala 263:44]
  assign butadderaddmod_io_in_10 = radix2lower_io_out_2; // @[src/main/scala/ButterflyADD.scala 263:44]
  assign butadderaddmod_io_in_11 = radix2lower_io_out_3; // @[src/main/scala/ButterflyADD.scala 263:44]
  assign butadderaddmod_io_in_12 = radix2lower_io_out_4; // @[src/main/scala/ButterflyADD.scala 263:44]
  assign butadderaddmod_io_in_13 = radix2lower_io_out_5; // @[src/main/scala/ButterflyADD.scala 263:44]
  assign butadderaddmod_io_in_14 = radix2lower_io_out_6; // @[src/main/scala/ButterflyADD.scala 263:44]
  assign butadderaddmod_io_in_15 = radix2lower_io_out_7; // @[src/main/scala/ButterflyADD.scala 263:44]
  assign consttwidmultwo_clock = clock;
  assign consttwidmultwo_io_A = butadderaddmod_io_outsub_0; // @[src/main/scala/ButterflyADD.scala 265:34]
  assign consttwidmulthree_clock = clock;
  assign consttwidmulthree_io_A = {{1{radix2upper_io_out_8[26]}},radix2upper_io_out_8}; // @[src/main/scala/ButterflyADD.scala 271:36]
  assign consttwidmulone_clock = clock;
  assign consttwidmulone_io_A = {{1{radix2lower_io_out_8[26]}},radix2lower_io_out_8}; // @[src/main/scala/ButterflyADD.scala 272:34]
  assign consttwidmulone_1_clock = clock;
  assign consttwidmulone_1_io_A = {{1{radix2upper_io_out_8[26]}},radix2upper_io_out_8}; // @[src/main/scala/ButterflyADD.scala 278:34]
  assign consttwidmulthree_1_clock = clock;
  assign consttwidmulthree_1_io_A = {{1{radix2lower_io_out_8[26]}},radix2lower_io_out_8}; // @[src/main/scala/ButterflyADD.scala 279:36]
  assign consttwidmultwo_1_clock = clock;
  assign consttwidmultwo_1_io_A = butadderaddmod_io_outsub_1; // @[src/main/scala/ButterflyADD.scala 265:34]
  assign consttwidmulthree_2_clock = clock;
  assign consttwidmulthree_2_io_A = {{1{radix2upper_io_out_9[26]}},radix2upper_io_out_9}; // @[src/main/scala/ButterflyADD.scala 271:36]
  assign consttwidmulone_2_clock = clock;
  assign consttwidmulone_2_io_A = {{1{radix2lower_io_out_9[26]}},radix2lower_io_out_9}; // @[src/main/scala/ButterflyADD.scala 272:34]
  assign consttwidmulone_3_clock = clock;
  assign consttwidmulone_3_io_A = {{1{radix2upper_io_out_9[26]}},radix2upper_io_out_9}; // @[src/main/scala/ButterflyADD.scala 278:34]
  assign consttwidmulthree_3_clock = clock;
  assign consttwidmulthree_3_io_A = {{1{radix2lower_io_out_9[26]}},radix2lower_io_out_9}; // @[src/main/scala/ButterflyADD.scala 279:36]
  assign consttwidmultwo_2_clock = clock;
  assign consttwidmultwo_2_io_A = butadderaddmod_io_outsub_2; // @[src/main/scala/ButterflyADD.scala 265:34]
  assign consttwidmulthree_4_clock = clock;
  assign consttwidmulthree_4_io_A = {{1{radix2upper_io_out_10[26]}},radix2upper_io_out_10}; // @[src/main/scala/ButterflyADD.scala 271:36]
  assign consttwidmulone_4_clock = clock;
  assign consttwidmulone_4_io_A = {{1{radix2lower_io_out_10[26]}},radix2lower_io_out_10}; // @[src/main/scala/ButterflyADD.scala 272:34]
  assign consttwidmulone_5_clock = clock;
  assign consttwidmulone_5_io_A = {{1{radix2upper_io_out_10[26]}},radix2upper_io_out_10}; // @[src/main/scala/ButterflyADD.scala 278:34]
  assign consttwidmulthree_5_clock = clock;
  assign consttwidmulthree_5_io_A = {{1{radix2lower_io_out_10[26]}},radix2lower_io_out_10}; // @[src/main/scala/ButterflyADD.scala 279:36]
  assign consttwidmultwo_3_clock = clock;
  assign consttwidmultwo_3_io_A = butadderaddmod_io_outsub_3; // @[src/main/scala/ButterflyADD.scala 265:34]
  assign consttwidmulthree_6_clock = clock;
  assign consttwidmulthree_6_io_A = {{1{radix2upper_io_out_11[26]}},radix2upper_io_out_11}; // @[src/main/scala/ButterflyADD.scala 271:36]
  assign consttwidmulone_6_clock = clock;
  assign consttwidmulone_6_io_A = {{1{radix2lower_io_out_11[26]}},radix2lower_io_out_11}; // @[src/main/scala/ButterflyADD.scala 272:34]
  assign consttwidmulone_7_clock = clock;
  assign consttwidmulone_7_io_A = {{1{radix2upper_io_out_11[26]}},radix2upper_io_out_11}; // @[src/main/scala/ButterflyADD.scala 278:34]
  assign consttwidmulthree_7_clock = clock;
  assign consttwidmulthree_7_io_A = {{1{radix2lower_io_out_11[26]}},radix2lower_io_out_11}; // @[src/main/scala/ButterflyADD.scala 279:36]
  assign consttwidmultwo_4_clock = clock;
  assign consttwidmultwo_4_io_A = butadderaddmod_io_outsub_4; // @[src/main/scala/ButterflyADD.scala 265:34]
  assign consttwidmulthree_8_clock = clock;
  assign consttwidmulthree_8_io_A = {{1{radix2upper_io_out_12[26]}},radix2upper_io_out_12}; // @[src/main/scala/ButterflyADD.scala 271:36]
  assign consttwidmulone_8_clock = clock;
  assign consttwidmulone_8_io_A = {{1{radix2lower_io_out_12[26]}},radix2lower_io_out_12}; // @[src/main/scala/ButterflyADD.scala 272:34]
  assign consttwidmulone_9_clock = clock;
  assign consttwidmulone_9_io_A = {{1{radix2upper_io_out_12[26]}},radix2upper_io_out_12}; // @[src/main/scala/ButterflyADD.scala 278:34]
  assign consttwidmulthree_9_clock = clock;
  assign consttwidmulthree_9_io_A = {{1{radix2lower_io_out_12[26]}},radix2lower_io_out_12}; // @[src/main/scala/ButterflyADD.scala 279:36]
  assign consttwidmultwo_5_clock = clock;
  assign consttwidmultwo_5_io_A = butadderaddmod_io_outsub_5; // @[src/main/scala/ButterflyADD.scala 265:34]
  assign consttwidmulthree_10_clock = clock;
  assign consttwidmulthree_10_io_A = {{1{radix2upper_io_out_13[26]}},radix2upper_io_out_13}; // @[src/main/scala/ButterflyADD.scala 271:36]
  assign consttwidmulone_10_clock = clock;
  assign consttwidmulone_10_io_A = {{1{radix2lower_io_out_13[26]}},radix2lower_io_out_13}; // @[src/main/scala/ButterflyADD.scala 272:34]
  assign consttwidmulone_11_clock = clock;
  assign consttwidmulone_11_io_A = {{1{radix2upper_io_out_13[26]}},radix2upper_io_out_13}; // @[src/main/scala/ButterflyADD.scala 278:34]
  assign consttwidmulthree_11_clock = clock;
  assign consttwidmulthree_11_io_A = {{1{radix2lower_io_out_13[26]}},radix2lower_io_out_13}; // @[src/main/scala/ButterflyADD.scala 279:36]
  assign consttwidmultwo_6_clock = clock;
  assign consttwidmultwo_6_io_A = butadderaddmod_io_outsub_6; // @[src/main/scala/ButterflyADD.scala 265:34]
  assign consttwidmulthree_12_clock = clock;
  assign consttwidmulthree_12_io_A = {{1{radix2upper_io_out_14[26]}},radix2upper_io_out_14}; // @[src/main/scala/ButterflyADD.scala 271:36]
  assign consttwidmulone_12_clock = clock;
  assign consttwidmulone_12_io_A = {{1{radix2lower_io_out_14[26]}},radix2lower_io_out_14}; // @[src/main/scala/ButterflyADD.scala 272:34]
  assign consttwidmulone_13_clock = clock;
  assign consttwidmulone_13_io_A = {{1{radix2upper_io_out_14[26]}},radix2upper_io_out_14}; // @[src/main/scala/ButterflyADD.scala 278:34]
  assign consttwidmulthree_13_clock = clock;
  assign consttwidmulthree_13_io_A = {{1{radix2lower_io_out_14[26]}},radix2lower_io_out_14}; // @[src/main/scala/ButterflyADD.scala 279:36]
  assign consttwidmultwo_7_clock = clock;
  assign consttwidmultwo_7_io_A = butadderaddmod_io_outsub_7; // @[src/main/scala/ButterflyADD.scala 265:34]
  assign consttwidmulthree_14_clock = clock;
  assign consttwidmulthree_14_io_A = {{1{radix2upper_io_out_15[26]}},radix2upper_io_out_15}; // @[src/main/scala/ButterflyADD.scala 271:36]
  assign consttwidmulone_14_clock = clock;
  assign consttwidmulone_14_io_A = {{1{radix2lower_io_out_15[26]}},radix2lower_io_out_15}; // @[src/main/scala/ButterflyADD.scala 272:34]
  assign consttwidmulone_15_clock = clock;
  assign consttwidmulone_15_io_A = {{1{radix2upper_io_out_15[26]}},radix2upper_io_out_15}; // @[src/main/scala/ButterflyADD.scala 278:34]
  assign consttwidmulthree_15_clock = clock;
  assign consttwidmulthree_15_io_A = {{1{radix2lower_io_out_15[26]}},radix2lower_io_out_15}; // @[src/main/scala/ButterflyADD.scala 279:36]
  assign butadderbothmod_clock = clock;
  assign butadderbothmod_io_in_0 = radix4_io_outeven_0_0; // @[src/main/scala/ButterflyADD.scala 288:38]
  assign butadderbothmod_io_in_1 = radix4_io_outeven_0_1; // @[src/main/scala/ButterflyADD.scala 288:38]
  assign butadderbothmod_io_in_2 = radix4_io_outeven_0_2; // @[src/main/scala/ButterflyADD.scala 288:38]
  assign butadderbothmod_io_in_3 = radix4_io_outeven_0_3; // @[src/main/scala/ButterflyADD.scala 288:38]
  assign butadderbothmod_io_in_4 = radix4_io_outeven_0_4; // @[src/main/scala/ButterflyADD.scala 288:38]
  assign butadderbothmod_io_in_5 = radix4_io_outeven_0_5; // @[src/main/scala/ButterflyADD.scala 288:38]
  assign butadderbothmod_io_in_6 = radix4_io_outeven_0_6; // @[src/main/scala/ButterflyADD.scala 288:38]
  assign butadderbothmod_io_in_7 = radix4_io_outeven_0_7; // @[src/main/scala/ButterflyADD.scala 288:38]
  assign butadderbothmod_io_in_8 = butadderbothmod_io_in_8_r_1; // @[src/main/scala/ButterflyADD.scala 289:45]
  assign butadderbothmod_io_in_9 = butadderbothmod_io_in_9_r_1; // @[src/main/scala/ButterflyADD.scala 289:45]
  assign butadderbothmod_io_in_10 = butadderbothmod_io_in_10_r_1; // @[src/main/scala/ButterflyADD.scala 289:45]
  assign butadderbothmod_io_in_11 = butadderbothmod_io_in_11_r_1; // @[src/main/scala/ButterflyADD.scala 289:45]
  assign butadderbothmod_io_in_12 = butadderbothmod_io_in_12_r_1; // @[src/main/scala/ButterflyADD.scala 289:45]
  assign butadderbothmod_io_in_13 = butadderbothmod_io_in_13_r_1; // @[src/main/scala/ButterflyADD.scala 289:45]
  assign butadderbothmod_io_in_14 = butadderbothmod_io_in_14_r_1; // @[src/main/scala/ButterflyADD.scala 289:45]
  assign butadderbothmod_io_in_15 = butadderbothmod_io_in_15_r_1; // @[src/main/scala/ButterflyADD.scala 289:45]
  assign butadderbothsredc_clock = clock;
  assign butadderbothsredc_io_in_0 = radix4_io_outodd_0_0; // @[src/main/scala/ButterflyADD.scala 297:36]
  assign butadderbothsredc_io_in_1 = radix4_io_outodd_0_1; // @[src/main/scala/ButterflyADD.scala 297:36]
  assign butadderbothsredc_io_in_2 = radix4_io_outodd_0_2; // @[src/main/scala/ButterflyADD.scala 297:36]
  assign butadderbothsredc_io_in_3 = radix4_io_outodd_0_3; // @[src/main/scala/ButterflyADD.scala 297:36]
  assign butadderbothsredc_io_in_4 = radix4_io_outodd_0_4; // @[src/main/scala/ButterflyADD.scala 297:36]
  assign butadderbothsredc_io_in_5 = radix4_io_outodd_0_5; // @[src/main/scala/ButterflyADD.scala 297:36]
  assign butadderbothsredc_io_in_6 = radix4_io_outodd_0_6; // @[src/main/scala/ButterflyADD.scala 297:36]
  assign butadderbothsredc_io_in_7 = radix4_io_outodd_0_7; // @[src/main/scala/ButterflyADD.scala 297:36]
  assign butadderbothsredc_io_in_8 = {{27{radix4_io_outeven_1_0[26]}},radix4_io_outeven_1_0}; // @[src/main/scala/ButterflyADD.scala 299:43]
  assign butadderbothsredc_io_in_9 = {{27{radix4_io_outeven_1_1[26]}},radix4_io_outeven_1_1}; // @[src/main/scala/ButterflyADD.scala 299:43]
  assign butadderbothsredc_io_in_10 = {{27{radix4_io_outeven_1_2[26]}},radix4_io_outeven_1_2}; // @[src/main/scala/ButterflyADD.scala 299:43]
  assign butadderbothsredc_io_in_11 = {{27{radix4_io_outeven_1_3[26]}},radix4_io_outeven_1_3}; // @[src/main/scala/ButterflyADD.scala 299:43]
  assign butadderbothsredc_io_in_12 = {{27{radix4_io_outeven_1_4[26]}},radix4_io_outeven_1_4}; // @[src/main/scala/ButterflyADD.scala 299:43]
  assign butadderbothsredc_io_in_13 = {{27{radix4_io_outeven_1_5[26]}},radix4_io_outeven_1_5}; // @[src/main/scala/ButterflyADD.scala 299:43]
  assign butadderbothsredc_io_in_14 = {{27{radix4_io_outeven_1_6[26]}},radix4_io_outeven_1_6}; // @[src/main/scala/ButterflyADD.scala 299:43]
  assign butadderbothsredc_io_in_15 = {{27{radix4_io_outeven_1_7[26]}},radix4_io_outeven_1_7}; // @[src/main/scala/ButterflyADD.scala 299:43]
  assign butadderbothsredc_io_in_16 = radix4_io_outodd_1_0; // @[src/main/scala/ButterflyADD.scala 301:45]
  assign butadderbothsredc_io_in_17 = radix4_io_outodd_1_1; // @[src/main/scala/ButterflyADD.scala 301:45]
  assign butadderbothsredc_io_in_18 = radix4_io_outodd_1_2; // @[src/main/scala/ButterflyADD.scala 301:45]
  assign butadderbothsredc_io_in_19 = radix4_io_outodd_1_3; // @[src/main/scala/ButterflyADD.scala 301:45]
  assign butadderbothsredc_io_in_20 = radix4_io_outodd_1_4; // @[src/main/scala/ButterflyADD.scala 301:45]
  assign butadderbothsredc_io_in_21 = radix4_io_outodd_1_5; // @[src/main/scala/ButterflyADD.scala 301:45]
  assign butadderbothsredc_io_in_22 = radix4_io_outodd_1_6; // @[src/main/scala/ButterflyADD.scala 301:45]
  assign butadderbothsredc_io_in_23 = radix4_io_outodd_1_7; // @[src/main/scala/ButterflyADD.scala 301:45]
  assign butadderbothsredc_io_in_24 = butadderbothsredc_io_in_24_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_25 = butadderbothsredc_io_in_25_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_26 = butadderbothsredc_io_in_26_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_27 = butadderbothsredc_io_in_27_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_28 = butadderbothsredc_io_in_28_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_29 = butadderbothsredc_io_in_29_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_30 = butadderbothsredc_io_in_30_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_31 = butadderbothsredc_io_in_31_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_32 = butadderbothsredc_io_in_32_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_33 = butadderbothsredc_io_in_33_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_34 = butadderbothsredc_io_in_34_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_35 = butadderbothsredc_io_in_35_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_36 = butadderbothsredc_io_in_36_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_37 = butadderbothsredc_io_in_37_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_38 = butadderbothsredc_io_in_38_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_39 = butadderbothsredc_io_in_39_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_40 = butadderbothsredc_io_in_40_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_41 = butadderbothsredc_io_in_41_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_42 = butadderbothsredc_io_in_42_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_43 = butadderbothsredc_io_in_43_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_44 = butadderbothsredc_io_in_44_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_45 = butadderbothsredc_io_in_45_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_46 = butadderbothsredc_io_in_46_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_47 = butadderbothsredc_io_in_47_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  always @(posedge clock) begin
    lowerwire_0_0_r <= $signed(_lowerwire_0_0_T_2) - $signed(consttwidmulone_io_Y); // @[src/main/scala/ButterflyADD.scala 273:70]
    lowerwire_2_0_r <= $signed(_lowerwire_2_0_T_2) - $signed(consttwidmulthree_1_io_Y); // @[src/main/scala/ButterflyADD.scala 280:68]
    lowerwire_0_1_r <= $signed(_lowerwire_0_1_T_2) - $signed(consttwidmulone_2_io_Y); // @[src/main/scala/ButterflyADD.scala 273:70]
    lowerwire_2_1_r <= $signed(_lowerwire_2_1_T_2) - $signed(consttwidmulthree_3_io_Y); // @[src/main/scala/ButterflyADD.scala 280:68]
    lowerwire_0_2_r <= $signed(_lowerwire_0_2_T_2) - $signed(consttwidmulone_4_io_Y); // @[src/main/scala/ButterflyADD.scala 273:70]
    lowerwire_2_2_r <= $signed(_lowerwire_2_2_T_2) - $signed(consttwidmulthree_5_io_Y); // @[src/main/scala/ButterflyADD.scala 280:68]
    lowerwire_0_3_r <= $signed(_lowerwire_0_3_T_2) - $signed(consttwidmulone_6_io_Y); // @[src/main/scala/ButterflyADD.scala 273:70]
    lowerwire_2_3_r <= $signed(_lowerwire_2_3_T_2) - $signed(consttwidmulthree_7_io_Y); // @[src/main/scala/ButterflyADD.scala 280:68]
    lowerwire_0_4_r <= $signed(_lowerwire_0_4_T_2) - $signed(consttwidmulone_8_io_Y); // @[src/main/scala/ButterflyADD.scala 273:70]
    lowerwire_2_4_r <= $signed(_lowerwire_2_4_T_2) - $signed(consttwidmulthree_9_io_Y); // @[src/main/scala/ButterflyADD.scala 280:68]
    lowerwire_0_5_r <= $signed(_lowerwire_0_5_T_2) - $signed(consttwidmulone_10_io_Y); // @[src/main/scala/ButterflyADD.scala 273:70]
    lowerwire_2_5_r <= $signed(_lowerwire_2_5_T_2) - $signed(consttwidmulthree_11_io_Y); // @[src/main/scala/ButterflyADD.scala 280:68]
    lowerwire_0_6_r <= $signed(_lowerwire_0_6_T_2) - $signed(consttwidmulone_12_io_Y); // @[src/main/scala/ButterflyADD.scala 273:70]
    lowerwire_2_6_r <= $signed(_lowerwire_2_6_T_2) - $signed(consttwidmulthree_13_io_Y); // @[src/main/scala/ButterflyADD.scala 280:68]
    lowerwire_0_7_r <= $signed(_lowerwire_0_7_T_2) - $signed(consttwidmulone_14_io_Y); // @[src/main/scala/ButterflyADD.scala 273:70]
    lowerwire_2_7_r <= $signed(_lowerwire_2_7_T_2) - $signed(consttwidmulthree_15_io_Y); // @[src/main/scala/ButterflyADD.scala 280:68]
    butadderbothmod_io_in_8_r <= butadderaddmod_io_outadd_0; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    butadderbothmod_io_in_8_r_1 <= butadderbothmod_io_in_8_r; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    io_out_0_r <= butadderbothmod_io_out_0; // @[src/main/scala/ButterflyADD.scala 290:{39,39,39}]
    io_out_32_r <= butadderbothmod_io_out_8; // @[src/main/scala/ButterflyADD.scala 291:{46,46,46}]
    butadderbothmod_io_in_9_r <= butadderaddmod_io_outadd_1; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    butadderbothmod_io_in_9_r_1 <= butadderbothmod_io_in_9_r; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    io_out_1_r <= butadderbothmod_io_out_1; // @[src/main/scala/ButterflyADD.scala 290:{39,39,39}]
    io_out_33_r <= butadderbothmod_io_out_9; // @[src/main/scala/ButterflyADD.scala 291:{46,46,46}]
    butadderbothmod_io_in_10_r <= butadderaddmod_io_outadd_2; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    butadderbothmod_io_in_10_r_1 <= butadderbothmod_io_in_10_r; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    io_out_2_r <= butadderbothmod_io_out_2; // @[src/main/scala/ButterflyADD.scala 290:{39,39,39}]
    io_out_34_r <= butadderbothmod_io_out_10; // @[src/main/scala/ButterflyADD.scala 291:{46,46,46}]
    butadderbothmod_io_in_11_r <= butadderaddmod_io_outadd_3; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    butadderbothmod_io_in_11_r_1 <= butadderbothmod_io_in_11_r; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    io_out_3_r <= butadderbothmod_io_out_3; // @[src/main/scala/ButterflyADD.scala 290:{39,39,39}]
    io_out_35_r <= butadderbothmod_io_out_11; // @[src/main/scala/ButterflyADD.scala 291:{46,46,46}]
    butadderbothmod_io_in_12_r <= butadderaddmod_io_outadd_4; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    butadderbothmod_io_in_12_r_1 <= butadderbothmod_io_in_12_r; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    io_out_4_r <= butadderbothmod_io_out_4; // @[src/main/scala/ButterflyADD.scala 290:{39,39,39}]
    io_out_36_r <= butadderbothmod_io_out_12; // @[src/main/scala/ButterflyADD.scala 291:{46,46,46}]
    butadderbothmod_io_in_13_r <= butadderaddmod_io_outadd_5; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    butadderbothmod_io_in_13_r_1 <= butadderbothmod_io_in_13_r; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    io_out_5_r <= butadderbothmod_io_out_5; // @[src/main/scala/ButterflyADD.scala 290:{39,39,39}]
    io_out_37_r <= butadderbothmod_io_out_13; // @[src/main/scala/ButterflyADD.scala 291:{46,46,46}]
    butadderbothmod_io_in_14_r <= butadderaddmod_io_outadd_6; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    butadderbothmod_io_in_14_r_1 <= butadderbothmod_io_in_14_r; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    io_out_6_r <= butadderbothmod_io_out_6; // @[src/main/scala/ButterflyADD.scala 290:{39,39,39}]
    io_out_38_r <= butadderbothmod_io_out_14; // @[src/main/scala/ButterflyADD.scala 291:{46,46,46}]
    butadderbothmod_io_in_15_r <= butadderaddmod_io_outadd_7; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    butadderbothmod_io_in_15_r_1 <= butadderbothmod_io_in_15_r; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    io_out_7_r <= butadderbothmod_io_out_7; // @[src/main/scala/ButterflyADD.scala 290:{39,39,39}]
    io_out_39_r <= butadderbothmod_io_out_15; // @[src/main/scala/ButterflyADD.scala 291:{46,46,46}]
    butadderbothsredc_io_in_24_REG <= lowerwire_0_0_r; // @[src/main/scala/ButterflyADD.scala 258:25 273:29]
    butadderbothsredc_io_in_32_REG <= 54'sh0 - $signed(consttwidmultwo_io_Y); // @[src/main/scala/ButterflyADD.scala 266:32]
    butadderbothsredc_io_in_40_REG <= lowerwire_2_0_r; // @[src/main/scala/ButterflyADD.scala 258:25 280:29]
    butadderbothsredc_io_in_25_REG <= lowerwire_0_1_r; // @[src/main/scala/ButterflyADD.scala 258:25 273:29]
    butadderbothsredc_io_in_33_REG <= 54'sh0 - $signed(consttwidmultwo_1_io_Y); // @[src/main/scala/ButterflyADD.scala 266:32]
    butadderbothsredc_io_in_41_REG <= lowerwire_2_1_r; // @[src/main/scala/ButterflyADD.scala 258:25 280:29]
    butadderbothsredc_io_in_26_REG <= lowerwire_0_2_r; // @[src/main/scala/ButterflyADD.scala 258:25 273:29]
    butadderbothsredc_io_in_34_REG <= 54'sh0 - $signed(consttwidmultwo_2_io_Y); // @[src/main/scala/ButterflyADD.scala 266:32]
    butadderbothsredc_io_in_42_REG <= lowerwire_2_2_r; // @[src/main/scala/ButterflyADD.scala 258:25 280:29]
    butadderbothsredc_io_in_27_REG <= lowerwire_0_3_r; // @[src/main/scala/ButterflyADD.scala 258:25 273:29]
    butadderbothsredc_io_in_35_REG <= 54'sh0 - $signed(consttwidmultwo_3_io_Y); // @[src/main/scala/ButterflyADD.scala 266:32]
    butadderbothsredc_io_in_43_REG <= lowerwire_2_3_r; // @[src/main/scala/ButterflyADD.scala 258:25 280:29]
    butadderbothsredc_io_in_28_REG <= lowerwire_0_4_r; // @[src/main/scala/ButterflyADD.scala 258:25 273:29]
    butadderbothsredc_io_in_36_REG <= 54'sh0 - $signed(consttwidmultwo_4_io_Y); // @[src/main/scala/ButterflyADD.scala 266:32]
    butadderbothsredc_io_in_44_REG <= lowerwire_2_4_r; // @[src/main/scala/ButterflyADD.scala 258:25 280:29]
    butadderbothsredc_io_in_29_REG <= lowerwire_0_5_r; // @[src/main/scala/ButterflyADD.scala 258:25 273:29]
    butadderbothsredc_io_in_37_REG <= 54'sh0 - $signed(consttwidmultwo_5_io_Y); // @[src/main/scala/ButterflyADD.scala 266:32]
    butadderbothsredc_io_in_45_REG <= lowerwire_2_5_r; // @[src/main/scala/ButterflyADD.scala 258:25 280:29]
    butadderbothsredc_io_in_30_REG <= lowerwire_0_6_r; // @[src/main/scala/ButterflyADD.scala 258:25 273:29]
    butadderbothsredc_io_in_38_REG <= 54'sh0 - $signed(consttwidmultwo_6_io_Y); // @[src/main/scala/ButterflyADD.scala 266:32]
    butadderbothsredc_io_in_46_REG <= lowerwire_2_6_r; // @[src/main/scala/ButterflyADD.scala 258:25 280:29]
    butadderbothsredc_io_in_31_REG <= lowerwire_0_7_r; // @[src/main/scala/ButterflyADD.scala 258:25 273:29]
    butadderbothsredc_io_in_39_REG <= 54'sh0 - $signed(consttwidmultwo_7_io_Y); // @[src/main/scala/ButterflyADD.scala 266:32]
    butadderbothsredc_io_in_47_REG <= lowerwire_2_7_r; // @[src/main/scala/ButterflyADD.scala 258:25 280:29]
  end
endmodule
module ButterflyAddBothMod_5(
  input         clock,
  input  [26:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 40:16]
  input  [26:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_0, // @[src/main/scala/ButterflyADD.scala 40:16]
  output [26:0] io_out_1 // @[src/main/scala/ButterflyADD.scala 40:16]
);
  wire  butterflys_0_clock; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_0_io_A; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_0_io_B; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_0_io_ADDY; // @[src/main/scala/ButterflyADD.scala 45:25]
  wire [26:0] butterflys_0_io_SUBY; // @[src/main/scala/ButterflyADD.scala 45:25]
  ButterflyBothMod butterflys_0 ( // @[src/main/scala/ButterflyADD.scala 45:25]
    .clock(butterflys_0_clock),
    .io_A(butterflys_0_io_A),
    .io_B(butterflys_0_io_B),
    .io_ADDY(butterflys_0_io_ADDY),
    .io_SUBY(butterflys_0_io_SUBY)
  );
  assign io_out_0 = butterflys_0_io_ADDY; // @[src/main/scala/ButterflyADD.scala 51:19]
  assign io_out_1 = butterflys_0_io_SUBY; // @[src/main/scala/ButterflyADD.scala 52:26]
  assign butterflys_0_clock = clock;
  assign butterflys_0_io_A = io_in_0; // @[src/main/scala/ButterflyADD.scala 49:18]
  assign butterflys_0_io_B = io_in_1; // @[src/main/scala/ButterflyADD.scala 50:18]
endmodule
module NTTradixButterflyUnitRadix4noSREDC_1(
  input         clock,
  input  [26:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_2, // @[src/main/scala/ButterflyADD.scala 210:16]
  input  [26:0] io_in_3, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_0_0, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [26:0] io_outeven_1_0, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_0_0, // @[src/main/scala/ButterflyADD.scala 210:16]
  output [53:0] io_outodd_1_0 // @[src/main/scala/ButterflyADD.scala 210:16]
);
  wire  butadderbothmodupper_clock; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_0; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_in_1; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_0; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire [26:0] butadderbothmodupper_io_out_1; // @[src/main/scala/ButterflyADD.scala 216:38]
  wire  butadderbothmodlower_clock; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_0; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_in_1; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_0; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire [26:0] butadderbothmodlower_io_out_1; // @[src/main/scala/ButterflyADD.scala 217:38]
  wire  add_clock; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_io_A; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_io_B; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire [26:0] add_io_Y; // @[src/main/scala/ButterflyADD.scala 223:25]
  wire  sub_clock; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_io_A; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_io_B; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire [26:0] sub_io_Y; // @[src/main/scala/ButterflyADD.scala 224:25]
  wire  consttwidmul_clock; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [27:0] consttwidmul_io_A; // @[src/main/scala/ButterflyADD.scala 232:34]
  wire [53:0] consttwidmul_io_Y; // @[src/main/scala/ButterflyADD.scala 232:34]
  reg [26:0] butadderbothmodupper_io_in_0_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_0_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] butadderbothmodupper_io_in_1_REG; // @[src/main/scala/ButterflyADD.scala 219:48]
  reg [26:0] butadderbothmodlower_io_in_1_REG; // @[src/main/scala/ButterflyADD.scala 220:48]
  reg [26:0] io_outeven_0_0_r; // @[src/main/scala/ButterflyADD.scala 227:42]
  reg [26:0] io_outeven_1_0_r; // @[src/main/scala/ButterflyADD.scala 230:42]
  reg [26:0] io_outodd_0_0_r; // @[src/main/scala/ButterflyADD.scala 234:55]
  wire [53:0] _GEN_6 = {{27{io_outodd_0_0_r[26]}},io_outodd_0_0_r}; // @[src/main/scala/ButterflyADD.scala 234:115]
  reg [53:0] io_outodd_0_0_r_1; // @[src/main/scala/ButterflyADD.scala 234:41]
  reg [26:0] io_outodd_1_0_r; // @[src/main/scala/ButterflyADD.scala 235:55]
  wire [53:0] _GEN_7 = {{27{io_outodd_1_0_r[26]}},io_outodd_1_0_r}; // @[src/main/scala/ButterflyADD.scala 235:115]
  reg [53:0] io_outodd_1_0_r_1; // @[src/main/scala/ButterflyADD.scala 235:41]
  ButterflyAddBothMod_5 butadderbothmodupper ( // @[src/main/scala/ButterflyADD.scala 216:38]
    .clock(butadderbothmodupper_clock),
    .io_in_0(butadderbothmodupper_io_in_0),
    .io_in_1(butadderbothmodupper_io_in_1),
    .io_out_0(butadderbothmodupper_io_out_0),
    .io_out_1(butadderbothmodupper_io_out_1)
  );
  ButterflyAddBothMod_5 butadderbothmodlower ( // @[src/main/scala/ButterflyADD.scala 217:38]
    .clock(butadderbothmodlower_clock),
    .io_in_0(butadderbothmodlower_io_in_0),
    .io_in_1(butadderbothmodlower_io_in_1),
    .io_out_0(butadderbothmodlower_io_out_0),
    .io_out_1(butadderbothmodlower_io_out_1)
  );
  INTorusADD add ( // @[src/main/scala/ButterflyADD.scala 223:25]
    .clock(add_clock),
    .io_A(add_io_A),
    .io_B(add_io_B),
    .io_Y(add_io_Y)
  );
  INTorusSUB sub ( // @[src/main/scala/ButterflyADD.scala 224:25]
    .clock(sub_clock),
    .io_A(sub_io_A),
    .io_B(sub_io_B),
    .io_Y(sub_io_Y)
  );
  INTorusConstTwiddleMul consttwidmul ( // @[src/main/scala/ButterflyADD.scala 232:34]
    .clock(consttwidmul_clock),
    .io_A(consttwidmul_io_A),
    .io_Y(consttwidmul_io_Y)
  );
  assign io_outeven_0_0 = io_outeven_0_0_r; // @[src/main/scala/ButterflyADD.scala 227:26]
  assign io_outeven_1_0 = io_outeven_1_0_r; // @[src/main/scala/ButterflyADD.scala 230:26]
  assign io_outodd_0_0 = io_outodd_0_0_r_1; // @[src/main/scala/ButterflyADD.scala 234:25]
  assign io_outodd_1_0 = io_outodd_1_0_r_1; // @[src/main/scala/ButterflyADD.scala 235:25]
  assign butadderbothmodupper_clock = clock;
  assign butadderbothmodupper_io_in_0 = butadderbothmodupper_io_in_0_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodupper_io_in_1 = butadderbothmodupper_io_in_1_REG; // @[src/main/scala/ButterflyADD.scala 219:39]
  assign butadderbothmodlower_clock = clock;
  assign butadderbothmodlower_io_in_0 = butadderbothmodlower_io_in_0_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign butadderbothmodlower_io_in_1 = butadderbothmodlower_io_in_1_REG; // @[src/main/scala/ButterflyADD.scala 220:39]
  assign add_clock = clock;
  assign add_io_A = butadderbothmodupper_io_out_0; // @[src/main/scala/ButterflyADD.scala 225:18]
  assign add_io_B = butadderbothmodlower_io_out_0; // @[src/main/scala/ButterflyADD.scala 226:18]
  assign sub_clock = clock;
  assign sub_io_A = butadderbothmodupper_io_out_0; // @[src/main/scala/ButterflyADD.scala 228:18]
  assign sub_io_B = butadderbothmodlower_io_out_0; // @[src/main/scala/ButterflyADD.scala 229:18]
  assign consttwidmul_clock = clock;
  assign consttwidmul_io_A = {{1{butadderbothmodlower_io_out_1[26]}},butadderbothmodlower_io_out_1}; // @[src/main/scala/ButterflyADD.scala 233:27]
  always @(posedge clock) begin
    butadderbothmodupper_io_in_0_REG <= io_in_0; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_0_REG <= io_in_2; // @[src/main/scala/ButterflyADD.scala 220:48]
    butadderbothmodupper_io_in_1_REG <= io_in_1; // @[src/main/scala/ButterflyADD.scala 219:48]
    butadderbothmodlower_io_in_1_REG <= io_in_3; // @[src/main/scala/ButterflyADD.scala 220:48]
    io_outeven_0_0_r <= add_io_Y; // @[src/main/scala/ButterflyADD.scala 227:{42,42,42}]
    io_outeven_1_0_r <= sub_io_Y; // @[src/main/scala/ButterflyADD.scala 230:{42,42,42}]
    io_outodd_0_0_r <= butadderbothmodupper_io_out_1; // @[src/main/scala/ButterflyADD.scala 234:{55,55,55}]
    io_outodd_0_0_r_1 <= $signed(_GEN_6) - $signed(consttwidmul_io_Y); // @[src/main/scala/ButterflyADD.scala 234:115]
    io_outodd_1_0_r <= butadderbothmodupper_io_out_1; // @[src/main/scala/ButterflyADD.scala 235:{55,55,55}]
    io_outodd_1_0_r_1 <= $signed(_GEN_7) + $signed(consttwidmul_io_Y); // @[src/main/scala/ButterflyADD.scala 235:115]
  end
endmodule
module ButterflyAddAddMod_1(
  input         clock,
  input  [26:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 72:16]
  input  [26:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [26:0] io_outadd_0, // @[src/main/scala/ButterflyADD.scala 72:16]
  output [27:0] io_outsub_0 // @[src/main/scala/ButterflyADD.scala 72:16]
);
  wire  butterflys_0_clock; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_0_io_A; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_0_io_B; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [26:0] butterflys_0_io_ADDY; // @[src/main/scala/ButterflyADD.scala 78:25]
  wire [27:0] butterflys_0_io_SUBY; // @[src/main/scala/ButterflyADD.scala 78:25]
  ButterflyAddMod butterflys_0 ( // @[src/main/scala/ButterflyADD.scala 78:25]
    .clock(butterflys_0_clock),
    .io_A(butterflys_0_io_A),
    .io_B(butterflys_0_io_B),
    .io_ADDY(butterflys_0_io_ADDY),
    .io_SUBY(butterflys_0_io_SUBY)
  );
  assign io_outadd_0 = butterflys_0_io_ADDY; // @[src/main/scala/ButterflyADD.scala 84:22]
  assign io_outsub_0 = butterflys_0_io_SUBY; // @[src/main/scala/ButterflyADD.scala 85:22]
  assign butterflys_0_clock = clock;
  assign butterflys_0_io_A = io_in_0; // @[src/main/scala/ButterflyADD.scala 82:18]
  assign butterflys_0_io_B = io_in_1; // @[src/main/scala/ButterflyADD.scala 83:18]
endmodule
module ButterflyAddBothSREDC_1(
  input         clock,
  input  [53:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_2, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_3, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_4, // @[src/main/scala/ButterflyADD.scala 57:16]
  input  [53:0] io_in_5, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_0, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_1, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_2, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_3, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_4, // @[src/main/scala/ButterflyADD.scala 57:16]
  output [26:0] io_out_5 // @[src/main/scala/ButterflyADD.scala 57:16]
);
  wire  addSREDC_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_1_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_1_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_1_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_1_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_1_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_1_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire  addSREDC_2_clock; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [53:0] addSREDC_2_io_A; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire [26:0] addSREDC_2_io_Y; // @[src/main/scala/ButterflyADD.scala 62:30]
  wire  subSREDC_2_clock; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [53:0] subSREDC_2_io_A; // @[src/main/scala/ButterflyADD.scala 63:30]
  wire [26:0] subSREDC_2_io_Y; // @[src/main/scala/ButterflyADD.scala 63:30]
  reg [53:0] addSREDC_io_A_r; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_1; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_1; // @[src/main/scala/ButterflyADD.scala 65:39]
  reg [53:0] addSREDC_io_A_r_2; // @[src/main/scala/ButterflyADD.scala 64:39]
  reg [53:0] subSREDC_io_A_r_2; // @[src/main/scala/ButterflyADD.scala 65:39]
  INTorusSREDC addSREDC ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_clock),
    .io_A(addSREDC_io_A),
    .io_Y(addSREDC_io_Y)
  );
  INTorusSREDC subSREDC ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_clock),
    .io_A(subSREDC_io_A),
    .io_Y(subSREDC_io_Y)
  );
  INTorusSREDC addSREDC_1 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_1_clock),
    .io_A(addSREDC_1_io_A),
    .io_Y(addSREDC_1_io_Y)
  );
  INTorusSREDC subSREDC_1 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_1_clock),
    .io_A(subSREDC_1_io_A),
    .io_Y(subSREDC_1_io_Y)
  );
  INTorusSREDC addSREDC_2 ( // @[src/main/scala/ButterflyADD.scala 62:30]
    .clock(addSREDC_2_clock),
    .io_A(addSREDC_2_io_A),
    .io_Y(addSREDC_2_io_Y)
  );
  INTorusSREDC subSREDC_2 ( // @[src/main/scala/ButterflyADD.scala 63:30]
    .clock(subSREDC_2_clock),
    .io_A(subSREDC_2_io_A),
    .io_Y(subSREDC_2_io_Y)
  );
  assign io_out_0 = addSREDC_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_1 = addSREDC_1_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_2 = addSREDC_2_io_Y; // @[src/main/scala/ButterflyADD.scala 66:19]
  assign io_out_3 = subSREDC_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_4 = subSREDC_1_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign io_out_5 = subSREDC_2_io_Y; // @[src/main/scala/ButterflyADD.scala 67:26]
  assign addSREDC_clock = clock;
  assign addSREDC_io_A = addSREDC_io_A_r; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_clock = clock;
  assign subSREDC_io_A = subSREDC_io_A_r; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_1_clock = clock;
  assign addSREDC_1_io_A = addSREDC_io_A_r_1; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_1_clock = clock;
  assign subSREDC_1_io_A = subSREDC_io_A_r_1; // @[src/main/scala/ButterflyADD.scala 65:23]
  assign addSREDC_2_clock = clock;
  assign addSREDC_2_io_A = addSREDC_io_A_r_2; // @[src/main/scala/ButterflyADD.scala 64:23]
  assign subSREDC_2_clock = clock;
  assign subSREDC_2_io_A = subSREDC_io_A_r_2; // @[src/main/scala/ButterflyADD.scala 65:23]
  always @(posedge clock) begin
    addSREDC_io_A_r <= $signed(io_in_0) + $signed(io_in_3); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r <= $signed(io_in_0) - $signed(io_in_3); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_1 <= $signed(io_in_1) + $signed(io_in_4); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_1 <= $signed(io_in_1) - $signed(io_in_4); // @[src/main/scala/ButterflyADD.scala 65:49]
    addSREDC_io_A_r_2 <= $signed(io_in_2) + $signed(io_in_5); // @[src/main/scala/ButterflyADD.scala 64:49]
    subSREDC_io_A_r_2 <= $signed(io_in_2) - $signed(io_in_5); // @[src/main/scala/ButterflyADD.scala 65:49]
  end
endmodule
module NTTradixButterflyUnitRadix8_1(
  input         clock,
  input  [26:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_2, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_3, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_4, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_5, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_6, // @[src/main/scala/ButterflyADD.scala 241:16]
  input  [26:0] io_in_7, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_0, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_1, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_2, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_3, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_4, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_5, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_6, // @[src/main/scala/ButterflyADD.scala 241:16]
  output [26:0] io_out_7 // @[src/main/scala/ButterflyADD.scala 241:16]
);
  wire  radix4_clock; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_1; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_2; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_in_3; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_0_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [26:0] radix4_io_outeven_1_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_0_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire [53:0] radix4_io_outodd_1_0; // @[src/main/scala/ButterflyADD.scala 245:24]
  wire  radix2upper_clock; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_0; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_in_1; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_0; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire [26:0] radix2upper_io_out_1; // @[src/main/scala/ButterflyADD.scala 246:29]
  wire  radix2lower_clock; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_0; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_in_1; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_0; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire [26:0] radix2lower_io_out_1; // @[src/main/scala/ButterflyADD.scala 247:29]
  wire  butadderaddmod_clock; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_0; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_in_1; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [26:0] butadderaddmod_io_outadd_0; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire [27:0] butadderaddmod_io_outsub_0; // @[src/main/scala/ButterflyADD.scala 259:32]
  wire  consttwidmultwo_clock; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [27:0] consttwidmultwo_io_A; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire [53:0] consttwidmultwo_io_Y; // @[src/main/scala/ButterflyADD.scala 264:41]
  wire  consttwidmulthree_clock; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [27:0] consttwidmulthree_io_A; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire [53:0] consttwidmulthree_io_Y; // @[src/main/scala/ButterflyADD.scala 269:43]
  wire  consttwidmulone_clock; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [27:0] consttwidmulone_io_A; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire [53:0] consttwidmulone_io_Y; // @[src/main/scala/ButterflyADD.scala 270:41]
  wire  consttwidmulone_1_clock; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [27:0] consttwidmulone_1_io_A; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire [53:0] consttwidmulone_1_io_Y; // @[src/main/scala/ButterflyADD.scala 276:41]
  wire  consttwidmulthree_1_clock; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [27:0] consttwidmulthree_1_io_A; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire [53:0] consttwidmulthree_1_io_Y; // @[src/main/scala/ButterflyADD.scala 277:43]
  wire  butadderbothmod_clock; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_0; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_in_1; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_0; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire [26:0] butadderbothmod_io_out_1; // @[src/main/scala/ButterflyADD.scala 286:37]
  wire  butadderbothsredc_clock; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_0; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_1; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_2; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_3; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_4; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] butadderbothsredc_io_in_5; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_0; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_1; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_2; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_3; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_4; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [26:0] butadderbothsredc_io_out_5; // @[src/main/scala/ButterflyADD.scala 295:35]
  wire [53:0] _lowerwire_0_0_T_2 = 54'sh0 - $signed(consttwidmulthree_io_Y); // @[src/main/scala/ButterflyADD.scala 273:46]
  reg [53:0] lowerwire_0_0_r; // @[src/main/scala/ButterflyADD.scala 273:45]
  wire [53:0] _lowerwire_2_0_T_2 = 54'sh0 - $signed(consttwidmulone_1_io_Y); // @[src/main/scala/ButterflyADD.scala 280:46]
  reg [53:0] lowerwire_2_0_r; // @[src/main/scala/ButterflyADD.scala 280:45]
  reg [26:0] butadderbothmod_io_in_1_r; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] butadderbothmod_io_in_1_r_1; // @[src/main/scala/ButterflyADD.scala 289:61]
  reg [26:0] io_out_0_r; // @[src/main/scala/ButterflyADD.scala 290:39]
  reg [26:0] io_out_4_r; // @[src/main/scala/ButterflyADD.scala 291:46]
  reg [53:0] butadderbothsredc_io_in_3_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_4_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  reg [53:0] butadderbothsredc_io_in_5_REG; // @[src/main/scala/ButterflyADD.scala 304:63]
  NTTradixButterflyUnitRadix4noSREDC_1 radix4 ( // @[src/main/scala/ButterflyADD.scala 245:24]
    .clock(radix4_clock),
    .io_in_0(radix4_io_in_0),
    .io_in_1(radix4_io_in_1),
    .io_in_2(radix4_io_in_2),
    .io_in_3(radix4_io_in_3),
    .io_outeven_0_0(radix4_io_outeven_0_0),
    .io_outeven_1_0(radix4_io_outeven_1_0),
    .io_outodd_0_0(radix4_io_outodd_0_0),
    .io_outodd_1_0(radix4_io_outodd_1_0)
  );
  ButterflyAddBothMod_5 radix2upper ( // @[src/main/scala/ButterflyADD.scala 246:29]
    .clock(radix2upper_clock),
    .io_in_0(radix2upper_io_in_0),
    .io_in_1(radix2upper_io_in_1),
    .io_out_0(radix2upper_io_out_0),
    .io_out_1(radix2upper_io_out_1)
  );
  ButterflyAddBothMod_5 radix2lower ( // @[src/main/scala/ButterflyADD.scala 247:29]
    .clock(radix2lower_clock),
    .io_in_0(radix2lower_io_in_0),
    .io_in_1(radix2lower_io_in_1),
    .io_out_0(radix2lower_io_out_0),
    .io_out_1(radix2lower_io_out_1)
  );
  ButterflyAddAddMod_1 butadderaddmod ( // @[src/main/scala/ButterflyADD.scala 259:32]
    .clock(butadderaddmod_clock),
    .io_in_0(butadderaddmod_io_in_0),
    .io_in_1(butadderaddmod_io_in_1),
    .io_outadd_0(butadderaddmod_io_outadd_0),
    .io_outsub_0(butadderaddmod_io_outsub_0)
  );
  INTorusConstTwiddleMul consttwidmultwo ( // @[src/main/scala/ButterflyADD.scala 264:41]
    .clock(consttwidmultwo_clock),
    .io_A(consttwidmultwo_io_A),
    .io_Y(consttwidmultwo_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree ( // @[src/main/scala/ButterflyADD.scala 269:43]
    .clock(consttwidmulthree_clock),
    .io_A(consttwidmulthree_io_A),
    .io_Y(consttwidmulthree_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone ( // @[src/main/scala/ButterflyADD.scala 270:41]
    .clock(consttwidmulone_clock),
    .io_A(consttwidmulone_io_A),
    .io_Y(consttwidmulone_io_Y)
  );
  INTorusConstTwiddleMul_10 consttwidmulone_1 ( // @[src/main/scala/ButterflyADD.scala 276:41]
    .clock(consttwidmulone_1_clock),
    .io_A(consttwidmulone_1_io_A),
    .io_Y(consttwidmulone_1_io_Y)
  );
  INTorusConstTwiddleMul_9 consttwidmulthree_1 ( // @[src/main/scala/ButterflyADD.scala 277:43]
    .clock(consttwidmulthree_1_clock),
    .io_A(consttwidmulthree_1_io_A),
    .io_Y(consttwidmulthree_1_io_Y)
  );
  ButterflyAddBothMod_5 butadderbothmod ( // @[src/main/scala/ButterflyADD.scala 286:37]
    .clock(butadderbothmod_clock),
    .io_in_0(butadderbothmod_io_in_0),
    .io_in_1(butadderbothmod_io_in_1),
    .io_out_0(butadderbothmod_io_out_0),
    .io_out_1(butadderbothmod_io_out_1)
  );
  ButterflyAddBothSREDC_1 butadderbothsredc ( // @[src/main/scala/ButterflyADD.scala 295:35]
    .clock(butadderbothsredc_clock),
    .io_in_0(butadderbothsredc_io_in_0),
    .io_in_1(butadderbothsredc_io_in_1),
    .io_in_2(butadderbothsredc_io_in_2),
    .io_in_3(butadderbothsredc_io_in_3),
    .io_in_4(butadderbothsredc_io_in_4),
    .io_in_5(butadderbothsredc_io_in_5),
    .io_out_0(butadderbothsredc_io_out_0),
    .io_out_1(butadderbothsredc_io_out_1),
    .io_out_2(butadderbothsredc_io_out_2),
    .io_out_3(butadderbothsredc_io_out_3),
    .io_out_4(butadderbothsredc_io_out_4),
    .io_out_5(butadderbothsredc_io_out_5)
  );
  assign io_out_0 = io_out_0_r; // @[src/main/scala/ButterflyADD.scala 290:23]
  assign io_out_1 = butadderbothsredc_io_out_0; // @[src/main/scala/ButterflyADD.scala 298:26]
  assign io_out_2 = butadderbothsredc_io_out_1; // @[src/main/scala/ButterflyADD.scala 300:28]
  assign io_out_3 = butadderbothsredc_io_out_2; // @[src/main/scala/ButterflyADD.scala 302:28]
  assign io_out_4 = io_out_4_r; // @[src/main/scala/ButterflyADD.scala 291:30]
  assign io_out_5 = butadderbothsredc_io_out_3; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_6 = butadderbothsredc_io_out_4; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign io_out_7 = butadderbothsredc_io_out_5; // @[src/main/scala/ButterflyADD.scala 305:36]
  assign radix4_clock = clock;
  assign radix4_io_in_0 = io_in_0; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_1 = io_in_1; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_2 = io_in_2; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix4_io_in_3 = io_in_3; // @[src/main/scala/ButterflyADD.scala 251:25]
  assign radix2upper_clock = clock;
  assign radix2upper_io_in_0 = io_in_4; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2upper_io_in_1 = io_in_5; // @[src/main/scala/ButterflyADD.scala 254:30]
  assign radix2lower_clock = clock;
  assign radix2lower_io_in_0 = io_in_6; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign radix2lower_io_in_1 = io_in_7; // @[src/main/scala/ButterflyADD.scala 255:30]
  assign butadderaddmod_clock = clock;
  assign butadderaddmod_io_in_0 = radix2upper_io_out_0; // @[src/main/scala/ButterflyADD.scala 262:37]
  assign butadderaddmod_io_in_1 = radix2lower_io_out_0; // @[src/main/scala/ButterflyADD.scala 263:44]
  assign consttwidmultwo_clock = clock;
  assign consttwidmultwo_io_A = butadderaddmod_io_outsub_0; // @[src/main/scala/ButterflyADD.scala 265:34]
  assign consttwidmulthree_clock = clock;
  assign consttwidmulthree_io_A = {{1{radix2upper_io_out_1[26]}},radix2upper_io_out_1}; // @[src/main/scala/ButterflyADD.scala 271:36]
  assign consttwidmulone_clock = clock;
  assign consttwidmulone_io_A = {{1{radix2lower_io_out_1[26]}},radix2lower_io_out_1}; // @[src/main/scala/ButterflyADD.scala 272:34]
  assign consttwidmulone_1_clock = clock;
  assign consttwidmulone_1_io_A = {{1{radix2upper_io_out_1[26]}},radix2upper_io_out_1}; // @[src/main/scala/ButterflyADD.scala 278:34]
  assign consttwidmulthree_1_clock = clock;
  assign consttwidmulthree_1_io_A = {{1{radix2lower_io_out_1[26]}},radix2lower_io_out_1}; // @[src/main/scala/ButterflyADD.scala 279:36]
  assign butadderbothmod_clock = clock;
  assign butadderbothmod_io_in_0 = radix4_io_outeven_0_0; // @[src/main/scala/ButterflyADD.scala 288:38]
  assign butadderbothmod_io_in_1 = butadderbothmod_io_in_1_r_1; // @[src/main/scala/ButterflyADD.scala 289:45]
  assign butadderbothsredc_clock = clock;
  assign butadderbothsredc_io_in_0 = radix4_io_outodd_0_0; // @[src/main/scala/ButterflyADD.scala 297:36]
  assign butadderbothsredc_io_in_1 = {{27{radix4_io_outeven_1_0[26]}},radix4_io_outeven_1_0}; // @[src/main/scala/ButterflyADD.scala 299:43]
  assign butadderbothsredc_io_in_2 = radix4_io_outodd_1_0; // @[src/main/scala/ButterflyADD.scala 301:45]
  assign butadderbothsredc_io_in_3 = butadderbothsredc_io_in_3_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_4 = butadderbothsredc_io_in_4_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  assign butadderbothsredc_io_in_5 = butadderbothsredc_io_in_5_REG; // @[src/main/scala/ButterflyADD.scala 304:53]
  always @(posedge clock) begin
    lowerwire_0_0_r <= $signed(_lowerwire_0_0_T_2) - $signed(consttwidmulone_io_Y); // @[src/main/scala/ButterflyADD.scala 273:70]
    lowerwire_2_0_r <= $signed(_lowerwire_2_0_T_2) - $signed(consttwidmulthree_1_io_Y); // @[src/main/scala/ButterflyADD.scala 280:68]
    butadderbothmod_io_in_1_r <= butadderaddmod_io_outadd_0; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    butadderbothmod_io_in_1_r_1 <= butadderbothmod_io_in_1_r; // @[src/main/scala/ButterflyADD.scala 289:{61,61,61}]
    io_out_0_r <= butadderbothmod_io_out_0; // @[src/main/scala/ButterflyADD.scala 290:{39,39,39}]
    io_out_4_r <= butadderbothmod_io_out_1; // @[src/main/scala/ButterflyADD.scala 291:{46,46,46}]
    butadderbothsredc_io_in_3_REG <= lowerwire_0_0_r; // @[src/main/scala/ButterflyADD.scala 258:25 273:29]
    butadderbothsredc_io_in_4_REG <= 54'sh0 - $signed(consttwidmultwo_io_Y); // @[src/main/scala/ButterflyADD.scala 266:32]
    butadderbothsredc_io_in_5_REG <= lowerwire_2_0_r; // @[src/main/scala/ButterflyADD.scala 258:25 280:29]
  end
endmodule
module INTorusMULSREDC(
  input         clock,
  input  [26:0] io_A, // @[src/main/scala/INTorus.scala 38:16]
  input  [26:0] io_B, // @[src/main/scala/INTorus.scala 38:16]
  output [26:0] io_Y // @[src/main/scala/INTorus.scala 38:16]
);
  wire  sredc_clock; // @[src/main/scala/INTorus.scala 39:23]
  wire [53:0] sredc_io_A; // @[src/main/scala/INTorus.scala 39:23]
  wire [26:0] sredc_io_Y; // @[src/main/scala/INTorus.scala 39:23]
  reg [53:0] sredc_io_A_r; // @[src/main/scala/INTorus.scala 40:32]
  reg [53:0] sredc_io_A_r_1; // @[src/main/scala/INTorus.scala 40:32]
  INTorusSREDC sredc ( // @[src/main/scala/INTorus.scala 39:23]
    .clock(sredc_clock),
    .io_A(sredc_io_A),
    .io_Y(sredc_io_Y)
  );
  assign io_Y = sredc_io_Y; // @[src/main/scala/INTorus.scala 41:10]
  assign sredc_clock = clock;
  assign sredc_io_A = sredc_io_A_r_1; // @[src/main/scala/INTorus.scala 40:16]
  always @(posedge clock) begin
    sredc_io_A_r <= $signed(io_A) * $signed(io_B); // @[src/main/scala/INTorus.scala 40:38]
    sredc_io_A_r_1 <= sredc_io_A_r; // @[src/main/scala/INTorus.scala 40:{32,32,32}]
  end
endmodule
module NTTradixButterflyUnit64(
  input         clock,
  input  [26:0] io_in_0, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_1, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_2, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_3, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_4, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_5, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_6, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_7, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_8, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_9, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_10, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_11, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_12, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_13, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_14, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_15, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_16, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_17, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_18, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_19, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_20, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_21, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_22, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_23, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_24, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_25, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_26, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_27, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_28, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_29, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_30, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_31, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_32, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_33, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_34, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_35, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_36, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_37, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_38, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_39, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_40, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_41, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_42, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_43, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_44, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_45, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_46, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_47, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_48, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_49, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_50, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_51, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_52, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_53, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_54, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_55, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_56, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_57, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_58, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_59, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_60, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_61, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_62, // @[src/main/scala/ButterflyADD.scala 314:16]
  input  [26:0] io_in_63, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_0, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_1, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_2, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_3, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_4, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_5, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_6, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_7, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_8, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_9, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_10, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_11, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_12, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_13, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_14, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_15, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_16, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_17, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_18, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_19, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_20, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_21, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_22, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_23, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_24, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_25, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_26, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_27, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_28, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_29, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_30, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_31, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_32, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_33, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_34, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_35, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_36, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_37, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_38, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_39, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_40, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_41, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_42, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_43, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_44, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_45, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_46, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_47, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_48, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_49, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_50, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_51, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_52, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_53, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_54, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_55, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_56, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_57, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_58, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_59, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_60, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_61, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_62, // @[src/main/scala/ButterflyADD.scala 314:16]
  output [26:0] io_out_63 // @[src/main/scala/ButterflyADD.scala 314:16]
);
  wire  laterbut_clock; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_0; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_1; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_2; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_3; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_4; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_5; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_6; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_7; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_8; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_9; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_10; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_11; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_12; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_13; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_14; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_15; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_16; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_17; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_18; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_19; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_20; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_21; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_22; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_23; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_24; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_25; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_26; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_27; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_28; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_29; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_30; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_31; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_32; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_33; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_34; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_35; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_36; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_37; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_38; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_39; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_40; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_41; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_42; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_43; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_44; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_45; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_46; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_47; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_48; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_49; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_50; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_51; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_52; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_53; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_54; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_55; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_56; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_57; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_58; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_59; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_60; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_61; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_62; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_in_63; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_0; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_1; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_2; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_3; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_4; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_5; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_6; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_7; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_8; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_9; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_10; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_11; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_12; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_13; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_14; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_15; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_16; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_17; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_18; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_19; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_20; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_21; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_22; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_23; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_24; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_25; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_26; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_27; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_28; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_29; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_30; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_31; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_32; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_33; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_34; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_35; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_36; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_37; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_38; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_39; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_40; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_41; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_42; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_43; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_44; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_45; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_46; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_47; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_48; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_49; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_50; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_51; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_52; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_53; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_54; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_55; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_56; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_57; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_58; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_59; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_60; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_61; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_62; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire [26:0] laterbut_io_out_63; // @[src/main/scala/ButterflyADD.scala 319:26]
  wire  formerbut_clock; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_in_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_in_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_in_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_in_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_in_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_in_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_in_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_in_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_out_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_out_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_out_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_out_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_out_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_out_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_out_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_io_out_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire  mul_clock; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_io_A; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_io_B; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_io_Y; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire  mul_1_clock; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_1_io_A; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_1_io_B; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_1_io_Y; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire  mul_2_clock; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_2_io_A; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_2_io_B; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_2_io_Y; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire  mul_3_clock; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_3_io_A; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_3_io_B; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_3_io_Y; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire  mul_4_clock; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_4_io_A; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_4_io_B; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_4_io_Y; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire  mul_5_clock; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_5_io_A; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_5_io_B; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire [26:0] mul_5_io_Y; // @[src/main/scala/ButterflyADD.scala 331:37]
  wire  formerbut_1_clock; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_in_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_in_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_in_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_in_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_in_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_in_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_in_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_in_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_out_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_out_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_out_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_out_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_out_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_out_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_out_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_1_io_out_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire  mul_6_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_6_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_6_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_6_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_7_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_7_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_7_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_7_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_8_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_8_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_8_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_8_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_9_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_9_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_9_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_9_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_10_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_10_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_10_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_10_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_11_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_11_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_11_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_11_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_12_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_12_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_12_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_12_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_13_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_13_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_13_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_13_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  formerbut_2_clock; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_in_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_in_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_in_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_in_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_in_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_in_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_in_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_in_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_out_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_out_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_out_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_out_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_out_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_out_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_out_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_2_io_out_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire  mul_14_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_14_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_14_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_14_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_15_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_15_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_15_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_15_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_16_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_16_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_16_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_16_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_17_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_17_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_17_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_17_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_18_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_18_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_18_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_18_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_19_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_19_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_19_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_19_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_20_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_20_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_20_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_20_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_21_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_21_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_21_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_21_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  formerbut_3_clock; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_in_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_in_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_in_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_in_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_in_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_in_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_in_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_in_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_out_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_out_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_out_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_out_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_out_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_out_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_out_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_3_io_out_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire  mul_22_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_22_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_22_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_22_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_23_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_23_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_23_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_23_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_24_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_24_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_24_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_24_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_25_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_25_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_25_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_25_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_26_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_26_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_26_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_26_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_27_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_27_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_27_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_27_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_28_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_28_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_28_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_28_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_29_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_29_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_29_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_29_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  formerbut_4_clock; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_in_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_in_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_in_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_in_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_in_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_in_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_in_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_in_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_out_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_out_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_out_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_out_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_out_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_out_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_out_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_4_io_out_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire  mul_30_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_30_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_30_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_30_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_31_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_31_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_31_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_31_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_32_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_32_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_32_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_32_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_33_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_33_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_33_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_33_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_34_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_34_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_34_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_34_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_35_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_35_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_35_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_35_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_36_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_36_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_36_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_36_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_37_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_37_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_37_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_37_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  formerbut_5_clock; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_in_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_in_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_in_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_in_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_in_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_in_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_in_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_in_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_out_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_out_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_out_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_out_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_out_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_out_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_out_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_5_io_out_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire  mul_38_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_38_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_38_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_38_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_39_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_39_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_39_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_39_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_40_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_40_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_40_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_40_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_41_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_41_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_41_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_41_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_42_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_42_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_42_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_42_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_43_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_43_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_43_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_43_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_44_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_44_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_44_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_44_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_45_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_45_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_45_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_45_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  formerbut_6_clock; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_in_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_in_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_in_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_in_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_in_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_in_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_in_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_in_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_out_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_out_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_out_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_out_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_out_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_out_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_out_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_6_io_out_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire  mul_46_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_46_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_46_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_46_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_47_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_47_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_47_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_47_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_48_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_48_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_48_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_48_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_49_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_49_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_49_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_49_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_50_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_50_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_50_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_50_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_51_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_51_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_51_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_51_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_52_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_52_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_52_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_52_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_53_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_53_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_53_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_53_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  formerbut_7_clock; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_in_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_in_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_in_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_in_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_in_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_in_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_in_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_in_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_out_0; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_out_1; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_out_2; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_out_3; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_out_4; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_out_5; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_out_6; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire [26:0] formerbut_7_io_out_7; // @[src/main/scala/ButterflyADD.scala 324:31]
  wire  mul_54_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_54_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_54_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_54_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_55_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_55_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_55_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_55_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_56_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_56_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_56_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_56_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_57_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_57_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_57_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_57_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_58_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_58_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_58_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_58_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_59_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_59_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_59_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_59_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_60_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_60_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_60_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_60_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire  mul_61_clock; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_61_io_A; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_61_io_B; // @[src/main/scala/ButterflyADD.scala 341:33]
  wire [26:0] mul_61_io_Y; // @[src/main/scala/ButterflyADD.scala 341:33]
  reg [26:0] laterbut_io_in_0_r; // @[src/main/scala/ButterflyADD.scala 336:63]
  reg [26:0] laterbut_io_in_0_r_1; // @[src/main/scala/ButterflyADD.scala 336:63]
  reg [26:0] laterbut_io_in_0_r_2; // @[src/main/scala/ButterflyADD.scala 336:63]
  reg [26:0] laterbut_io_in_4_r; // @[src/main/scala/ButterflyADD.scala 336:63]
  reg [26:0] laterbut_io_in_4_r_1; // @[src/main/scala/ButterflyADD.scala 336:63]
  reg [26:0] laterbut_io_in_4_r_2; // @[src/main/scala/ButterflyADD.scala 336:63]
  NTTradixButterflyUnitRadix8 laterbut ( // @[src/main/scala/ButterflyADD.scala 319:26]
    .clock(laterbut_clock),
    .io_in_0(laterbut_io_in_0),
    .io_in_1(laterbut_io_in_1),
    .io_in_2(laterbut_io_in_2),
    .io_in_3(laterbut_io_in_3),
    .io_in_4(laterbut_io_in_4),
    .io_in_5(laterbut_io_in_5),
    .io_in_6(laterbut_io_in_6),
    .io_in_7(laterbut_io_in_7),
    .io_in_8(laterbut_io_in_8),
    .io_in_9(laterbut_io_in_9),
    .io_in_10(laterbut_io_in_10),
    .io_in_11(laterbut_io_in_11),
    .io_in_12(laterbut_io_in_12),
    .io_in_13(laterbut_io_in_13),
    .io_in_14(laterbut_io_in_14),
    .io_in_15(laterbut_io_in_15),
    .io_in_16(laterbut_io_in_16),
    .io_in_17(laterbut_io_in_17),
    .io_in_18(laterbut_io_in_18),
    .io_in_19(laterbut_io_in_19),
    .io_in_20(laterbut_io_in_20),
    .io_in_21(laterbut_io_in_21),
    .io_in_22(laterbut_io_in_22),
    .io_in_23(laterbut_io_in_23),
    .io_in_24(laterbut_io_in_24),
    .io_in_25(laterbut_io_in_25),
    .io_in_26(laterbut_io_in_26),
    .io_in_27(laterbut_io_in_27),
    .io_in_28(laterbut_io_in_28),
    .io_in_29(laterbut_io_in_29),
    .io_in_30(laterbut_io_in_30),
    .io_in_31(laterbut_io_in_31),
    .io_in_32(laterbut_io_in_32),
    .io_in_33(laterbut_io_in_33),
    .io_in_34(laterbut_io_in_34),
    .io_in_35(laterbut_io_in_35),
    .io_in_36(laterbut_io_in_36),
    .io_in_37(laterbut_io_in_37),
    .io_in_38(laterbut_io_in_38),
    .io_in_39(laterbut_io_in_39),
    .io_in_40(laterbut_io_in_40),
    .io_in_41(laterbut_io_in_41),
    .io_in_42(laterbut_io_in_42),
    .io_in_43(laterbut_io_in_43),
    .io_in_44(laterbut_io_in_44),
    .io_in_45(laterbut_io_in_45),
    .io_in_46(laterbut_io_in_46),
    .io_in_47(laterbut_io_in_47),
    .io_in_48(laterbut_io_in_48),
    .io_in_49(laterbut_io_in_49),
    .io_in_50(laterbut_io_in_50),
    .io_in_51(laterbut_io_in_51),
    .io_in_52(laterbut_io_in_52),
    .io_in_53(laterbut_io_in_53),
    .io_in_54(laterbut_io_in_54),
    .io_in_55(laterbut_io_in_55),
    .io_in_56(laterbut_io_in_56),
    .io_in_57(laterbut_io_in_57),
    .io_in_58(laterbut_io_in_58),
    .io_in_59(laterbut_io_in_59),
    .io_in_60(laterbut_io_in_60),
    .io_in_61(laterbut_io_in_61),
    .io_in_62(laterbut_io_in_62),
    .io_in_63(laterbut_io_in_63),
    .io_out_0(laterbut_io_out_0),
    .io_out_1(laterbut_io_out_1),
    .io_out_2(laterbut_io_out_2),
    .io_out_3(laterbut_io_out_3),
    .io_out_4(laterbut_io_out_4),
    .io_out_5(laterbut_io_out_5),
    .io_out_6(laterbut_io_out_6),
    .io_out_7(laterbut_io_out_7),
    .io_out_8(laterbut_io_out_8),
    .io_out_9(laterbut_io_out_9),
    .io_out_10(laterbut_io_out_10),
    .io_out_11(laterbut_io_out_11),
    .io_out_12(laterbut_io_out_12),
    .io_out_13(laterbut_io_out_13),
    .io_out_14(laterbut_io_out_14),
    .io_out_15(laterbut_io_out_15),
    .io_out_16(laterbut_io_out_16),
    .io_out_17(laterbut_io_out_17),
    .io_out_18(laterbut_io_out_18),
    .io_out_19(laterbut_io_out_19),
    .io_out_20(laterbut_io_out_20),
    .io_out_21(laterbut_io_out_21),
    .io_out_22(laterbut_io_out_22),
    .io_out_23(laterbut_io_out_23),
    .io_out_24(laterbut_io_out_24),
    .io_out_25(laterbut_io_out_25),
    .io_out_26(laterbut_io_out_26),
    .io_out_27(laterbut_io_out_27),
    .io_out_28(laterbut_io_out_28),
    .io_out_29(laterbut_io_out_29),
    .io_out_30(laterbut_io_out_30),
    .io_out_31(laterbut_io_out_31),
    .io_out_32(laterbut_io_out_32),
    .io_out_33(laterbut_io_out_33),
    .io_out_34(laterbut_io_out_34),
    .io_out_35(laterbut_io_out_35),
    .io_out_36(laterbut_io_out_36),
    .io_out_37(laterbut_io_out_37),
    .io_out_38(laterbut_io_out_38),
    .io_out_39(laterbut_io_out_39),
    .io_out_40(laterbut_io_out_40),
    .io_out_41(laterbut_io_out_41),
    .io_out_42(laterbut_io_out_42),
    .io_out_43(laterbut_io_out_43),
    .io_out_44(laterbut_io_out_44),
    .io_out_45(laterbut_io_out_45),
    .io_out_46(laterbut_io_out_46),
    .io_out_47(laterbut_io_out_47),
    .io_out_48(laterbut_io_out_48),
    .io_out_49(laterbut_io_out_49),
    .io_out_50(laterbut_io_out_50),
    .io_out_51(laterbut_io_out_51),
    .io_out_52(laterbut_io_out_52),
    .io_out_53(laterbut_io_out_53),
    .io_out_54(laterbut_io_out_54),
    .io_out_55(laterbut_io_out_55),
    .io_out_56(laterbut_io_out_56),
    .io_out_57(laterbut_io_out_57),
    .io_out_58(laterbut_io_out_58),
    .io_out_59(laterbut_io_out_59),
    .io_out_60(laterbut_io_out_60),
    .io_out_61(laterbut_io_out_61),
    .io_out_62(laterbut_io_out_62),
    .io_out_63(laterbut_io_out_63)
  );
  NTTradixButterflyUnitRadix8_1 formerbut ( // @[src/main/scala/ButterflyADD.scala 324:31]
    .clock(formerbut_clock),
    .io_in_0(formerbut_io_in_0),
    .io_in_1(formerbut_io_in_1),
    .io_in_2(formerbut_io_in_2),
    .io_in_3(formerbut_io_in_3),
    .io_in_4(formerbut_io_in_4),
    .io_in_5(formerbut_io_in_5),
    .io_in_6(formerbut_io_in_6),
    .io_in_7(formerbut_io_in_7),
    .io_out_0(formerbut_io_out_0),
    .io_out_1(formerbut_io_out_1),
    .io_out_2(formerbut_io_out_2),
    .io_out_3(formerbut_io_out_3),
    .io_out_4(formerbut_io_out_4),
    .io_out_5(formerbut_io_out_5),
    .io_out_6(formerbut_io_out_6),
    .io_out_7(formerbut_io_out_7)
  );
  INTorusMULSREDC mul ( // @[src/main/scala/ButterflyADD.scala 331:37]
    .clock(mul_clock),
    .io_A(mul_io_A),
    .io_B(mul_io_B),
    .io_Y(mul_io_Y)
  );
  INTorusMULSREDC mul_1 ( // @[src/main/scala/ButterflyADD.scala 331:37]
    .clock(mul_1_clock),
    .io_A(mul_1_io_A),
    .io_B(mul_1_io_B),
    .io_Y(mul_1_io_Y)
  );
  INTorusMULSREDC mul_2 ( // @[src/main/scala/ButterflyADD.scala 331:37]
    .clock(mul_2_clock),
    .io_A(mul_2_io_A),
    .io_B(mul_2_io_B),
    .io_Y(mul_2_io_Y)
  );
  INTorusMULSREDC mul_3 ( // @[src/main/scala/ButterflyADD.scala 331:37]
    .clock(mul_3_clock),
    .io_A(mul_3_io_A),
    .io_B(mul_3_io_B),
    .io_Y(mul_3_io_Y)
  );
  INTorusMULSREDC mul_4 ( // @[src/main/scala/ButterflyADD.scala 331:37]
    .clock(mul_4_clock),
    .io_A(mul_4_io_A),
    .io_B(mul_4_io_B),
    .io_Y(mul_4_io_Y)
  );
  INTorusMULSREDC mul_5 ( // @[src/main/scala/ButterflyADD.scala 331:37]
    .clock(mul_5_clock),
    .io_A(mul_5_io_A),
    .io_B(mul_5_io_B),
    .io_Y(mul_5_io_Y)
  );
  NTTradixButterflyUnitRadix8_1 formerbut_1 ( // @[src/main/scala/ButterflyADD.scala 324:31]
    .clock(formerbut_1_clock),
    .io_in_0(formerbut_1_io_in_0),
    .io_in_1(formerbut_1_io_in_1),
    .io_in_2(formerbut_1_io_in_2),
    .io_in_3(formerbut_1_io_in_3),
    .io_in_4(formerbut_1_io_in_4),
    .io_in_5(formerbut_1_io_in_5),
    .io_in_6(formerbut_1_io_in_6),
    .io_in_7(formerbut_1_io_in_7),
    .io_out_0(formerbut_1_io_out_0),
    .io_out_1(formerbut_1_io_out_1),
    .io_out_2(formerbut_1_io_out_2),
    .io_out_3(formerbut_1_io_out_3),
    .io_out_4(formerbut_1_io_out_4),
    .io_out_5(formerbut_1_io_out_5),
    .io_out_6(formerbut_1_io_out_6),
    .io_out_7(formerbut_1_io_out_7)
  );
  INTorusMULSREDC mul_6 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_6_clock),
    .io_A(mul_6_io_A),
    .io_B(mul_6_io_B),
    .io_Y(mul_6_io_Y)
  );
  INTorusMULSREDC mul_7 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_7_clock),
    .io_A(mul_7_io_A),
    .io_B(mul_7_io_B),
    .io_Y(mul_7_io_Y)
  );
  INTorusMULSREDC mul_8 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_8_clock),
    .io_A(mul_8_io_A),
    .io_B(mul_8_io_B),
    .io_Y(mul_8_io_Y)
  );
  INTorusMULSREDC mul_9 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_9_clock),
    .io_A(mul_9_io_A),
    .io_B(mul_9_io_B),
    .io_Y(mul_9_io_Y)
  );
  INTorusMULSREDC mul_10 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_10_clock),
    .io_A(mul_10_io_A),
    .io_B(mul_10_io_B),
    .io_Y(mul_10_io_Y)
  );
  INTorusMULSREDC mul_11 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_11_clock),
    .io_A(mul_11_io_A),
    .io_B(mul_11_io_B),
    .io_Y(mul_11_io_Y)
  );
  INTorusMULSREDC mul_12 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_12_clock),
    .io_A(mul_12_io_A),
    .io_B(mul_12_io_B),
    .io_Y(mul_12_io_Y)
  );
  INTorusMULSREDC mul_13 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_13_clock),
    .io_A(mul_13_io_A),
    .io_B(mul_13_io_B),
    .io_Y(mul_13_io_Y)
  );
  NTTradixButterflyUnitRadix8_1 formerbut_2 ( // @[src/main/scala/ButterflyADD.scala 324:31]
    .clock(formerbut_2_clock),
    .io_in_0(formerbut_2_io_in_0),
    .io_in_1(formerbut_2_io_in_1),
    .io_in_2(formerbut_2_io_in_2),
    .io_in_3(formerbut_2_io_in_3),
    .io_in_4(formerbut_2_io_in_4),
    .io_in_5(formerbut_2_io_in_5),
    .io_in_6(formerbut_2_io_in_6),
    .io_in_7(formerbut_2_io_in_7),
    .io_out_0(formerbut_2_io_out_0),
    .io_out_1(formerbut_2_io_out_1),
    .io_out_2(formerbut_2_io_out_2),
    .io_out_3(formerbut_2_io_out_3),
    .io_out_4(formerbut_2_io_out_4),
    .io_out_5(formerbut_2_io_out_5),
    .io_out_6(formerbut_2_io_out_6),
    .io_out_7(formerbut_2_io_out_7)
  );
  INTorusMULSREDC mul_14 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_14_clock),
    .io_A(mul_14_io_A),
    .io_B(mul_14_io_B),
    .io_Y(mul_14_io_Y)
  );
  INTorusMULSREDC mul_15 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_15_clock),
    .io_A(mul_15_io_A),
    .io_B(mul_15_io_B),
    .io_Y(mul_15_io_Y)
  );
  INTorusMULSREDC mul_16 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_16_clock),
    .io_A(mul_16_io_A),
    .io_B(mul_16_io_B),
    .io_Y(mul_16_io_Y)
  );
  INTorusMULSREDC mul_17 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_17_clock),
    .io_A(mul_17_io_A),
    .io_B(mul_17_io_B),
    .io_Y(mul_17_io_Y)
  );
  INTorusMULSREDC mul_18 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_18_clock),
    .io_A(mul_18_io_A),
    .io_B(mul_18_io_B),
    .io_Y(mul_18_io_Y)
  );
  INTorusMULSREDC mul_19 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_19_clock),
    .io_A(mul_19_io_A),
    .io_B(mul_19_io_B),
    .io_Y(mul_19_io_Y)
  );
  INTorusMULSREDC mul_20 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_20_clock),
    .io_A(mul_20_io_A),
    .io_B(mul_20_io_B),
    .io_Y(mul_20_io_Y)
  );
  INTorusMULSREDC mul_21 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_21_clock),
    .io_A(mul_21_io_A),
    .io_B(mul_21_io_B),
    .io_Y(mul_21_io_Y)
  );
  NTTradixButterflyUnitRadix8_1 formerbut_3 ( // @[src/main/scala/ButterflyADD.scala 324:31]
    .clock(formerbut_3_clock),
    .io_in_0(formerbut_3_io_in_0),
    .io_in_1(formerbut_3_io_in_1),
    .io_in_2(formerbut_3_io_in_2),
    .io_in_3(formerbut_3_io_in_3),
    .io_in_4(formerbut_3_io_in_4),
    .io_in_5(formerbut_3_io_in_5),
    .io_in_6(formerbut_3_io_in_6),
    .io_in_7(formerbut_3_io_in_7),
    .io_out_0(formerbut_3_io_out_0),
    .io_out_1(formerbut_3_io_out_1),
    .io_out_2(formerbut_3_io_out_2),
    .io_out_3(formerbut_3_io_out_3),
    .io_out_4(formerbut_3_io_out_4),
    .io_out_5(formerbut_3_io_out_5),
    .io_out_6(formerbut_3_io_out_6),
    .io_out_7(formerbut_3_io_out_7)
  );
  INTorusMULSREDC mul_22 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_22_clock),
    .io_A(mul_22_io_A),
    .io_B(mul_22_io_B),
    .io_Y(mul_22_io_Y)
  );
  INTorusMULSREDC mul_23 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_23_clock),
    .io_A(mul_23_io_A),
    .io_B(mul_23_io_B),
    .io_Y(mul_23_io_Y)
  );
  INTorusMULSREDC mul_24 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_24_clock),
    .io_A(mul_24_io_A),
    .io_B(mul_24_io_B),
    .io_Y(mul_24_io_Y)
  );
  INTorusMULSREDC mul_25 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_25_clock),
    .io_A(mul_25_io_A),
    .io_B(mul_25_io_B),
    .io_Y(mul_25_io_Y)
  );
  INTorusMULSREDC mul_26 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_26_clock),
    .io_A(mul_26_io_A),
    .io_B(mul_26_io_B),
    .io_Y(mul_26_io_Y)
  );
  INTorusMULSREDC mul_27 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_27_clock),
    .io_A(mul_27_io_A),
    .io_B(mul_27_io_B),
    .io_Y(mul_27_io_Y)
  );
  INTorusMULSREDC mul_28 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_28_clock),
    .io_A(mul_28_io_A),
    .io_B(mul_28_io_B),
    .io_Y(mul_28_io_Y)
  );
  INTorusMULSREDC mul_29 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_29_clock),
    .io_A(mul_29_io_A),
    .io_B(mul_29_io_B),
    .io_Y(mul_29_io_Y)
  );
  NTTradixButterflyUnitRadix8_1 formerbut_4 ( // @[src/main/scala/ButterflyADD.scala 324:31]
    .clock(formerbut_4_clock),
    .io_in_0(formerbut_4_io_in_0),
    .io_in_1(formerbut_4_io_in_1),
    .io_in_2(formerbut_4_io_in_2),
    .io_in_3(formerbut_4_io_in_3),
    .io_in_4(formerbut_4_io_in_4),
    .io_in_5(formerbut_4_io_in_5),
    .io_in_6(formerbut_4_io_in_6),
    .io_in_7(formerbut_4_io_in_7),
    .io_out_0(formerbut_4_io_out_0),
    .io_out_1(formerbut_4_io_out_1),
    .io_out_2(formerbut_4_io_out_2),
    .io_out_3(formerbut_4_io_out_3),
    .io_out_4(formerbut_4_io_out_4),
    .io_out_5(formerbut_4_io_out_5),
    .io_out_6(formerbut_4_io_out_6),
    .io_out_7(formerbut_4_io_out_7)
  );
  INTorusMULSREDC mul_30 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_30_clock),
    .io_A(mul_30_io_A),
    .io_B(mul_30_io_B),
    .io_Y(mul_30_io_Y)
  );
  INTorusMULSREDC mul_31 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_31_clock),
    .io_A(mul_31_io_A),
    .io_B(mul_31_io_B),
    .io_Y(mul_31_io_Y)
  );
  INTorusMULSREDC mul_32 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_32_clock),
    .io_A(mul_32_io_A),
    .io_B(mul_32_io_B),
    .io_Y(mul_32_io_Y)
  );
  INTorusMULSREDC mul_33 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_33_clock),
    .io_A(mul_33_io_A),
    .io_B(mul_33_io_B),
    .io_Y(mul_33_io_Y)
  );
  INTorusMULSREDC mul_34 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_34_clock),
    .io_A(mul_34_io_A),
    .io_B(mul_34_io_B),
    .io_Y(mul_34_io_Y)
  );
  INTorusMULSREDC mul_35 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_35_clock),
    .io_A(mul_35_io_A),
    .io_B(mul_35_io_B),
    .io_Y(mul_35_io_Y)
  );
  INTorusMULSREDC mul_36 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_36_clock),
    .io_A(mul_36_io_A),
    .io_B(mul_36_io_B),
    .io_Y(mul_36_io_Y)
  );
  INTorusMULSREDC mul_37 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_37_clock),
    .io_A(mul_37_io_A),
    .io_B(mul_37_io_B),
    .io_Y(mul_37_io_Y)
  );
  NTTradixButterflyUnitRadix8_1 formerbut_5 ( // @[src/main/scala/ButterflyADD.scala 324:31]
    .clock(formerbut_5_clock),
    .io_in_0(formerbut_5_io_in_0),
    .io_in_1(formerbut_5_io_in_1),
    .io_in_2(formerbut_5_io_in_2),
    .io_in_3(formerbut_5_io_in_3),
    .io_in_4(formerbut_5_io_in_4),
    .io_in_5(formerbut_5_io_in_5),
    .io_in_6(formerbut_5_io_in_6),
    .io_in_7(formerbut_5_io_in_7),
    .io_out_0(formerbut_5_io_out_0),
    .io_out_1(formerbut_5_io_out_1),
    .io_out_2(formerbut_5_io_out_2),
    .io_out_3(formerbut_5_io_out_3),
    .io_out_4(formerbut_5_io_out_4),
    .io_out_5(formerbut_5_io_out_5),
    .io_out_6(formerbut_5_io_out_6),
    .io_out_7(formerbut_5_io_out_7)
  );
  INTorusMULSREDC mul_38 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_38_clock),
    .io_A(mul_38_io_A),
    .io_B(mul_38_io_B),
    .io_Y(mul_38_io_Y)
  );
  INTorusMULSREDC mul_39 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_39_clock),
    .io_A(mul_39_io_A),
    .io_B(mul_39_io_B),
    .io_Y(mul_39_io_Y)
  );
  INTorusMULSREDC mul_40 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_40_clock),
    .io_A(mul_40_io_A),
    .io_B(mul_40_io_B),
    .io_Y(mul_40_io_Y)
  );
  INTorusMULSREDC mul_41 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_41_clock),
    .io_A(mul_41_io_A),
    .io_B(mul_41_io_B),
    .io_Y(mul_41_io_Y)
  );
  INTorusMULSREDC mul_42 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_42_clock),
    .io_A(mul_42_io_A),
    .io_B(mul_42_io_B),
    .io_Y(mul_42_io_Y)
  );
  INTorusMULSREDC mul_43 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_43_clock),
    .io_A(mul_43_io_A),
    .io_B(mul_43_io_B),
    .io_Y(mul_43_io_Y)
  );
  INTorusMULSREDC mul_44 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_44_clock),
    .io_A(mul_44_io_A),
    .io_B(mul_44_io_B),
    .io_Y(mul_44_io_Y)
  );
  INTorusMULSREDC mul_45 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_45_clock),
    .io_A(mul_45_io_A),
    .io_B(mul_45_io_B),
    .io_Y(mul_45_io_Y)
  );
  NTTradixButterflyUnitRadix8_1 formerbut_6 ( // @[src/main/scala/ButterflyADD.scala 324:31]
    .clock(formerbut_6_clock),
    .io_in_0(formerbut_6_io_in_0),
    .io_in_1(formerbut_6_io_in_1),
    .io_in_2(formerbut_6_io_in_2),
    .io_in_3(formerbut_6_io_in_3),
    .io_in_4(formerbut_6_io_in_4),
    .io_in_5(formerbut_6_io_in_5),
    .io_in_6(formerbut_6_io_in_6),
    .io_in_7(formerbut_6_io_in_7),
    .io_out_0(formerbut_6_io_out_0),
    .io_out_1(formerbut_6_io_out_1),
    .io_out_2(formerbut_6_io_out_2),
    .io_out_3(formerbut_6_io_out_3),
    .io_out_4(formerbut_6_io_out_4),
    .io_out_5(formerbut_6_io_out_5),
    .io_out_6(formerbut_6_io_out_6),
    .io_out_7(formerbut_6_io_out_7)
  );
  INTorusMULSREDC mul_46 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_46_clock),
    .io_A(mul_46_io_A),
    .io_B(mul_46_io_B),
    .io_Y(mul_46_io_Y)
  );
  INTorusMULSREDC mul_47 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_47_clock),
    .io_A(mul_47_io_A),
    .io_B(mul_47_io_B),
    .io_Y(mul_47_io_Y)
  );
  INTorusMULSREDC mul_48 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_48_clock),
    .io_A(mul_48_io_A),
    .io_B(mul_48_io_B),
    .io_Y(mul_48_io_Y)
  );
  INTorusMULSREDC mul_49 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_49_clock),
    .io_A(mul_49_io_A),
    .io_B(mul_49_io_B),
    .io_Y(mul_49_io_Y)
  );
  INTorusMULSREDC mul_50 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_50_clock),
    .io_A(mul_50_io_A),
    .io_B(mul_50_io_B),
    .io_Y(mul_50_io_Y)
  );
  INTorusMULSREDC mul_51 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_51_clock),
    .io_A(mul_51_io_A),
    .io_B(mul_51_io_B),
    .io_Y(mul_51_io_Y)
  );
  INTorusMULSREDC mul_52 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_52_clock),
    .io_A(mul_52_io_A),
    .io_B(mul_52_io_B),
    .io_Y(mul_52_io_Y)
  );
  INTorusMULSREDC mul_53 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_53_clock),
    .io_A(mul_53_io_A),
    .io_B(mul_53_io_B),
    .io_Y(mul_53_io_Y)
  );
  NTTradixButterflyUnitRadix8_1 formerbut_7 ( // @[src/main/scala/ButterflyADD.scala 324:31]
    .clock(formerbut_7_clock),
    .io_in_0(formerbut_7_io_in_0),
    .io_in_1(formerbut_7_io_in_1),
    .io_in_2(formerbut_7_io_in_2),
    .io_in_3(formerbut_7_io_in_3),
    .io_in_4(formerbut_7_io_in_4),
    .io_in_5(formerbut_7_io_in_5),
    .io_in_6(formerbut_7_io_in_6),
    .io_in_7(formerbut_7_io_in_7),
    .io_out_0(formerbut_7_io_out_0),
    .io_out_1(formerbut_7_io_out_1),
    .io_out_2(formerbut_7_io_out_2),
    .io_out_3(formerbut_7_io_out_3),
    .io_out_4(formerbut_7_io_out_4),
    .io_out_5(formerbut_7_io_out_5),
    .io_out_6(formerbut_7_io_out_6),
    .io_out_7(formerbut_7_io_out_7)
  );
  INTorusMULSREDC mul_54 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_54_clock),
    .io_A(mul_54_io_A),
    .io_B(mul_54_io_B),
    .io_Y(mul_54_io_Y)
  );
  INTorusMULSREDC mul_55 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_55_clock),
    .io_A(mul_55_io_A),
    .io_B(mul_55_io_B),
    .io_Y(mul_55_io_Y)
  );
  INTorusMULSREDC mul_56 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_56_clock),
    .io_A(mul_56_io_A),
    .io_B(mul_56_io_B),
    .io_Y(mul_56_io_Y)
  );
  INTorusMULSREDC mul_57 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_57_clock),
    .io_A(mul_57_io_A),
    .io_B(mul_57_io_B),
    .io_Y(mul_57_io_Y)
  );
  INTorusMULSREDC mul_58 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_58_clock),
    .io_A(mul_58_io_A),
    .io_B(mul_58_io_B),
    .io_Y(mul_58_io_Y)
  );
  INTorusMULSREDC mul_59 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_59_clock),
    .io_A(mul_59_io_A),
    .io_B(mul_59_io_B),
    .io_Y(mul_59_io_Y)
  );
  INTorusMULSREDC mul_60 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_60_clock),
    .io_A(mul_60_io_A),
    .io_B(mul_60_io_B),
    .io_Y(mul_60_io_Y)
  );
  INTorusMULSREDC mul_61 ( // @[src/main/scala/ButterflyADD.scala 341:33]
    .clock(mul_61_clock),
    .io_A(mul_61_io_A),
    .io_B(mul_61_io_B),
    .io_Y(mul_61_io_Y)
  );
  assign io_out_0 = laterbut_io_out_0; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_1 = laterbut_io_out_1; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_2 = laterbut_io_out_2; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_3 = laterbut_io_out_3; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_4 = laterbut_io_out_4; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_5 = laterbut_io_out_5; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_6 = laterbut_io_out_6; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_7 = laterbut_io_out_7; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_8 = laterbut_io_out_8; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_9 = laterbut_io_out_9; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_10 = laterbut_io_out_10; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_11 = laterbut_io_out_11; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_12 = laterbut_io_out_12; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_13 = laterbut_io_out_13; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_14 = laterbut_io_out_14; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_15 = laterbut_io_out_15; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_16 = laterbut_io_out_16; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_17 = laterbut_io_out_17; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_18 = laterbut_io_out_18; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_19 = laterbut_io_out_19; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_20 = laterbut_io_out_20; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_21 = laterbut_io_out_21; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_22 = laterbut_io_out_22; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_23 = laterbut_io_out_23; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_24 = laterbut_io_out_24; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_25 = laterbut_io_out_25; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_26 = laterbut_io_out_26; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_27 = laterbut_io_out_27; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_28 = laterbut_io_out_28; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_29 = laterbut_io_out_29; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_30 = laterbut_io_out_30; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_31 = laterbut_io_out_31; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_32 = laterbut_io_out_32; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_33 = laterbut_io_out_33; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_34 = laterbut_io_out_34; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_35 = laterbut_io_out_35; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_36 = laterbut_io_out_36; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_37 = laterbut_io_out_37; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_38 = laterbut_io_out_38; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_39 = laterbut_io_out_39; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_40 = laterbut_io_out_40; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_41 = laterbut_io_out_41; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_42 = laterbut_io_out_42; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_43 = laterbut_io_out_43; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_44 = laterbut_io_out_44; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_45 = laterbut_io_out_45; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_46 = laterbut_io_out_46; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_47 = laterbut_io_out_47; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_48 = laterbut_io_out_48; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_49 = laterbut_io_out_49; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_50 = laterbut_io_out_50; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_51 = laterbut_io_out_51; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_52 = laterbut_io_out_52; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_53 = laterbut_io_out_53; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_54 = laterbut_io_out_54; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_55 = laterbut_io_out_55; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_56 = laterbut_io_out_56; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_57 = laterbut_io_out_57; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_58 = laterbut_io_out_58; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_59 = laterbut_io_out_59; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_60 = laterbut_io_out_60; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_61 = laterbut_io_out_61; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_62 = laterbut_io_out_62; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign io_out_63 = laterbut_io_out_63; // @[src/main/scala/ButterflyADD.scala 322:12]
  assign laterbut_clock = clock;
  assign laterbut_io_in_0 = laterbut_io_in_0_r_2; // @[src/main/scala/ButterflyADD.scala 336:47]
  assign laterbut_io_in_1 = mul_io_Y; // @[src/main/scala/ButterflyADD.scala 334:47]
  assign laterbut_io_in_2 = mul_1_io_Y; // @[src/main/scala/ButterflyADD.scala 334:47]
  assign laterbut_io_in_3 = mul_2_io_Y; // @[src/main/scala/ButterflyADD.scala 334:47]
  assign laterbut_io_in_4 = laterbut_io_in_4_r_2; // @[src/main/scala/ButterflyADD.scala 336:47]
  assign laterbut_io_in_5 = mul_3_io_Y; // @[src/main/scala/ButterflyADD.scala 334:47]
  assign laterbut_io_in_6 = mul_4_io_Y; // @[src/main/scala/ButterflyADD.scala 334:47]
  assign laterbut_io_in_7 = mul_5_io_Y; // @[src/main/scala/ButterflyADD.scala 334:47]
  assign laterbut_io_in_8 = mul_6_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_9 = mul_7_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_10 = mul_8_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_11 = mul_9_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_12 = mul_10_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_13 = mul_11_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_14 = mul_12_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_15 = mul_13_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_16 = mul_14_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_17 = mul_15_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_18 = mul_16_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_19 = mul_17_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_20 = mul_18_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_21 = mul_19_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_22 = mul_20_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_23 = mul_21_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_24 = mul_22_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_25 = mul_23_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_26 = mul_24_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_27 = mul_25_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_28 = mul_26_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_29 = mul_27_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_30 = mul_28_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_31 = mul_29_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_32 = mul_30_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_33 = mul_31_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_34 = mul_32_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_35 = mul_33_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_36 = mul_34_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_37 = mul_35_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_38 = mul_36_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_39 = mul_37_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_40 = mul_38_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_41 = mul_39_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_42 = mul_40_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_43 = mul_41_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_44 = mul_42_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_45 = mul_43_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_46 = mul_44_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_47 = mul_45_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_48 = mul_46_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_49 = mul_47_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_50 = mul_48_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_51 = mul_49_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_52 = mul_50_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_53 = mul_51_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_54 = mul_52_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_55 = mul_53_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_56 = mul_54_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_57 = mul_55_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_58 = mul_56_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_59 = mul_57_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_60 = mul_58_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_61 = mul_59_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_62 = mul_60_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign laterbut_io_in_63 = mul_61_io_Y; // @[src/main/scala/ButterflyADD.scala 344:43]
  assign formerbut_clock = clock;
  assign formerbut_io_in_0 = io_in_0; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_io_in_1 = io_in_1; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_io_in_2 = io_in_2; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_io_in_3 = io_in_3; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_io_in_4 = io_in_4; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_io_in_5 = io_in_5; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_io_in_6 = io_in_6; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_io_in_7 = io_in_7; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign mul_clock = clock;
  assign mul_io_A = formerbut_io_out_1; // @[src/main/scala/ButterflyADD.scala 332:30]
  assign mul_io_B = 27'she91d20; // @[src/main/scala/ButterflyADD.scala 333:30]
  assign mul_1_clock = clock;
  assign mul_1_io_A = formerbut_io_out_2; // @[src/main/scala/ButterflyADD.scala 332:30]
  assign mul_1_io_B = 27'she91d20; // @[src/main/scala/ButterflyADD.scala 333:30]
  assign mul_2_clock = clock;
  assign mul_2_io_A = formerbut_io_out_3; // @[src/main/scala/ButterflyADD.scala 332:30]
  assign mul_2_io_B = 27'she91d20; // @[src/main/scala/ButterflyADD.scala 333:30]
  assign mul_3_clock = clock;
  assign mul_3_io_A = formerbut_io_out_5; // @[src/main/scala/ButterflyADD.scala 332:30]
  assign mul_3_io_B = 27'she91d20; // @[src/main/scala/ButterflyADD.scala 333:30]
  assign mul_4_clock = clock;
  assign mul_4_io_A = formerbut_io_out_6; // @[src/main/scala/ButterflyADD.scala 332:30]
  assign mul_4_io_B = 27'she91d20; // @[src/main/scala/ButterflyADD.scala 333:30]
  assign mul_5_clock = clock;
  assign mul_5_io_A = formerbut_io_out_7; // @[src/main/scala/ButterflyADD.scala 332:30]
  assign mul_5_io_B = 27'she91d20; // @[src/main/scala/ButterflyADD.scala 333:30]
  assign formerbut_1_clock = clock;
  assign formerbut_1_io_in_0 = io_in_8; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_1_io_in_1 = io_in_9; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_1_io_in_2 = io_in_10; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_1_io_in_3 = io_in_11; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_1_io_in_4 = io_in_12; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_1_io_in_5 = io_in_13; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_1_io_in_6 = io_in_14; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_1_io_in_7 = io_in_15; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign mul_6_clock = clock;
  assign mul_6_io_A = formerbut_1_io_out_0; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_6_io_B = 27'shacfffd; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_7_clock = clock;
  assign mul_7_io_A = formerbut_1_io_out_1; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_7_io_B = 27'sh125015f; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_8_clock = clock;
  assign mul_8_io_A = formerbut_1_io_out_2; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_8_io_B = 27'sh7fe9f7; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_9_clock = clock;
  assign mul_9_io_A = formerbut_1_io_out_3; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_9_io_B = 27'shb799e; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_10_clock = clock;
  assign mul_10_io_A = formerbut_1_io_out_4; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_10_io_B = 27'sh12c51ec; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_11_clock = clock;
  assign mul_11_io_A = formerbut_1_io_out_5; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_11_io_B = 27'sh186c4b9; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_12_clock = clock;
  assign mul_12_io_A = formerbut_1_io_out_6; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_12_io_B = 27'sh64e61e; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_13_clock = clock;
  assign mul_13_io_A = formerbut_1_io_out_7; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_13_io_B = 27'sh1359276; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign formerbut_2_clock = clock;
  assign formerbut_2_io_in_0 = io_in_16; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_2_io_in_1 = io_in_17; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_2_io_in_2 = io_in_18; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_2_io_in_3 = io_in_19; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_2_io_in_4 = io_in_20; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_2_io_in_5 = io_in_21; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_2_io_in_6 = io_in_22; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_2_io_in_7 = io_in_23; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign mul_14_clock = clock;
  assign mul_14_io_A = formerbut_2_io_out_0; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_14_io_B = 27'shacfffd; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_15_clock = clock;
  assign mul_15_io_A = formerbut_2_io_out_1; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_15_io_B = 27'sh1eeea43; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_16_clock = clock;
  assign mul_16_io_A = formerbut_2_io_out_2; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_16_io_B = 27'sh125015f; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_17_clock = clock;
  assign mul_17_io_A = formerbut_2_io_out_3; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_17_io_B = 27'sh585859; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_18_clock = clock;
  assign mul_18_io_A = formerbut_2_io_out_4; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_18_io_B = 27'sh113999a; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_19_clock = clock;
  assign mul_19_io_A = formerbut_2_io_out_5; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_19_io_B = 27'sh165bfbb; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_20_clock = clock;
  assign mul_20_io_A = formerbut_2_io_out_6; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_20_io_B = 27'shb799e; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_21_clock = clock;
  assign mul_21_io_A = formerbut_2_io_out_7; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_21_io_B = 27'sh1aecab5; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign formerbut_3_clock = clock;
  assign formerbut_3_io_in_0 = io_in_24; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_3_io_in_1 = io_in_25; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_3_io_in_2 = io_in_26; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_3_io_in_3 = io_in_27; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_3_io_in_4 = io_in_28; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_3_io_in_5 = io_in_29; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_3_io_in_6 = io_in_30; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_3_io_in_7 = io_in_31; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign mul_22_clock = clock;
  assign mul_22_io_A = formerbut_3_io_out_0; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_22_io_B = 27'shacfffd; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_23_clock = clock;
  assign mul_23_io_A = formerbut_3_io_out_1; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_23_io_B = 27'sh585859; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_24_clock = clock;
  assign mul_24_io_A = formerbut_3_io_out_2; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_24_io_B = 27'shb799e; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_25_clock = clock;
  assign mul_25_io_A = formerbut_3_io_out_3; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_25_io_B = 27'sh2b88cc; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_26_clock = clock;
  assign mul_26_io_A = formerbut_3_io_out_4; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_26_io_B = 27'sh2170107; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_27_clock = clock;
  assign mul_27_io_A = formerbut_3_io_out_5; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_27_io_B = 27'sh1b0643c; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_28_clock = clock;
  assign mul_28_io_A = formerbut_3_io_out_6; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_28_io_B = 27'sh14bfea2; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_29_clock = clock;
  assign mul_29_io_A = formerbut_3_io_out_7; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_29_io_B = 27'sh10b4046; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign formerbut_4_clock = clock;
  assign formerbut_4_io_in_0 = io_in_32; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_4_io_in_1 = io_in_33; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_4_io_in_2 = io_in_34; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_4_io_in_3 = io_in_35; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_4_io_in_4 = io_in_36; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_4_io_in_5 = io_in_37; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_4_io_in_6 = io_in_38; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_4_io_in_7 = io_in_39; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign mul_30_clock = clock;
  assign mul_30_io_A = formerbut_4_io_out_0; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_30_io_B = 27'shacfffd; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_31_clock = clock;
  assign mul_31_io_A = formerbut_4_io_out_1; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_31_io_B = 27'sh9584cd; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_32_clock = clock;
  assign mul_32_io_A = formerbut_4_io_out_2; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_32_io_B = 27'sh1eeea43; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_33_clock = clock;
  assign mul_33_io_A = formerbut_4_io_out_3; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_33_io_B = 27'sh1c7df57; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_34_clock = clock;
  assign mul_34_io_A = formerbut_4_io_out_4; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_34_io_B = 27'sh26084d6; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_35_clock = clock;
  assign mul_35_io_A = formerbut_4_io_out_5; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_35_io_B = 27'sh386a2a; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_36_clock = clock;
  assign mul_36_io_A = formerbut_4_io_out_6; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_36_io_B = 27'sh585859; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_37_clock = clock;
  assign mul_37_io_A = formerbut_4_io_out_7; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_37_io_B = 27'she805f1; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign formerbut_5_clock = clock;
  assign formerbut_5_io_in_0 = io_in_40; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_5_io_in_1 = io_in_41; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_5_io_in_2 = io_in_42; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_5_io_in_3 = io_in_43; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_5_io_in_4 = io_in_44; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_5_io_in_5 = io_in_45; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_5_io_in_6 = io_in_46; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_5_io_in_7 = io_in_47; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign mul_38_clock = clock;
  assign mul_38_io_A = formerbut_5_io_out_0; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_38_io_B = 27'shacfffd; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_39_clock = clock;
  assign mul_39_io_A = formerbut_5_io_out_1; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_39_io_B = 27'sh386a2a; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_40_clock = clock;
  assign mul_40_io_A = formerbut_5_io_out_2; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_40_io_B = 27'sh165bfbb; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_41_clock = clock;
  assign mul_41_io_A = formerbut_5_io_out_3; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_41_io_B = 27'sh172167a; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_42_clock = clock;
  assign mul_42_io_A = formerbut_5_io_out_4; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_42_io_B = 27'sh1df3258; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_43_clock = clock;
  assign mul_43_io_A = formerbut_5_io_out_5; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_43_io_B = 27'sh21a8004; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_44_clock = clock;
  assign mul_44_io_A = formerbut_5_io_out_6; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_44_io_B = 27'sh1b0643c; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_45_clock = clock;
  assign mul_45_io_A = formerbut_5_io_out_7; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_45_io_B = 27'sha920aa; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign formerbut_6_clock = clock;
  assign formerbut_6_io_in_0 = io_in_48; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_6_io_in_1 = io_in_49; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_6_io_in_2 = io_in_50; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_6_io_in_3 = io_in_51; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_6_io_in_4 = io_in_52; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_6_io_in_5 = io_in_53; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_6_io_in_6 = io_in_54; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_6_io_in_7 = io_in_55; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign mul_46_clock = clock;
  assign mul_46_io_A = formerbut_6_io_out_0; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_46_io_B = 27'shacfffd; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_47_clock = clock;
  assign mul_47_io_A = formerbut_6_io_out_1; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_47_io_B = 27'sh1c7df57; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_48_clock = clock;
  assign mul_48_io_A = formerbut_6_io_out_2; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_48_io_B = 27'sh585859; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_49_clock = clock;
  assign mul_49_io_A = formerbut_6_io_out_3; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_49_io_B = 27'sh964e76; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_50_clock = clock;
  assign mul_50_io_A = formerbut_6_io_out_4; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_50_io_B = 27'shd2bb43; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_51_clock = clock;
  assign mul_51_io_A = formerbut_6_io_out_5; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_51_io_B = 27'sh172167a; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_52_clock = clock;
  assign mul_52_io_A = formerbut_6_io_out_6; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_52_io_B = 27'sh2b88cc; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_53_clock = clock;
  assign mul_53_io_A = formerbut_6_io_out_7; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_53_io_B = 27'shc3e842; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign formerbut_7_clock = clock;
  assign formerbut_7_io_in_0 = io_in_56; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_7_io_in_1 = io_in_57; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_7_io_in_2 = io_in_58; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_7_io_in_3 = io_in_59; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_7_io_in_4 = io_in_60; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_7_io_in_5 = io_in_61; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_7_io_in_6 = io_in_62; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign formerbut_7_io_in_7 = io_in_63; // @[src/main/scala/ButterflyADD.scala 326:32]
  assign mul_54_clock = clock;
  assign mul_54_io_A = formerbut_7_io_out_0; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_54_io_B = 27'shacfffd; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_55_clock = clock;
  assign mul_55_io_A = formerbut_7_io_out_1; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_55_io_B = 27'she805f1; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_56_clock = clock;
  assign mul_56_io_A = formerbut_7_io_out_2; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_56_io_B = 27'sh1aecab5; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_57_clock = clock;
  assign mul_57_io_A = formerbut_7_io_out_3; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_57_io_B = 27'shc3e842; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_58_clock = clock;
  assign mul_58_io_A = formerbut_7_io_out_4; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_58_io_B = 27'sh447d6e; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_59_clock = clock;
  assign mul_59_io_A = formerbut_7_io_out_5; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_59_io_B = 27'sha920aa; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_60_clock = clock;
  assign mul_60_io_A = formerbut_7_io_out_6; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_60_io_B = 27'sh10b4046; // @[src/main/scala/ButterflyADD.scala 343:26]
  assign mul_61_clock = clock;
  assign mul_61_io_A = formerbut_7_io_out_7; // @[src/main/scala/ButterflyADD.scala 342:26]
  assign mul_61_io_B = 27'sh2cff05; // @[src/main/scala/ButterflyADD.scala 343:26]
  always @(posedge clock) begin
    laterbut_io_in_0_r <= formerbut_io_out_0; // @[src/main/scala/ButterflyADD.scala 336:{63,63,63}]
    laterbut_io_in_0_r_1 <= laterbut_io_in_0_r; // @[src/main/scala/ButterflyADD.scala 336:{63,63,63}]
    laterbut_io_in_0_r_2 <= laterbut_io_in_0_r_1; // @[src/main/scala/ButterflyADD.scala 336:{63,63,63}]
    laterbut_io_in_4_r <= formerbut_io_out_4; // @[src/main/scala/ButterflyADD.scala 336:{63,63,63}]
    laterbut_io_in_4_r_1 <= laterbut_io_in_4_r; // @[src/main/scala/ButterflyADD.scala 336:{63,63,63}]
    laterbut_io_in_4_r_2 <= laterbut_io_in_4_r_1; // @[src/main/scala/ButterflyADD.scala 336:{63,63,63}]
  end
endmodule
module DoubleLbuffer(
  input         clock,
  input         reset,
  input  [26:0] io_in_0, // @[src/main/scala/NTT.scala 5:16]
  input  [26:0] io_in_1, // @[src/main/scala/NTT.scala 5:16]
  input  [26:0] io_in_2, // @[src/main/scala/NTT.scala 5:16]
  input  [26:0] io_in_3, // @[src/main/scala/NTT.scala 5:16]
  input  [26:0] io_in_4, // @[src/main/scala/NTT.scala 5:16]
  input  [26:0] io_in_5, // @[src/main/scala/NTT.scala 5:16]
  input  [26:0] io_in_6, // @[src/main/scala/NTT.scala 5:16]
  input  [26:0] io_in_7, // @[src/main/scala/NTT.scala 5:16]
  output [26:0] io_out_0, // @[src/main/scala/NTT.scala 5:16]
  output [26:0] io_out_1, // @[src/main/scala/NTT.scala 5:16]
  output [26:0] io_out_2, // @[src/main/scala/NTT.scala 5:16]
  output [26:0] io_out_3, // @[src/main/scala/NTT.scala 5:16]
  output [26:0] io_out_4, // @[src/main/scala/NTT.scala 5:16]
  output [26:0] io_out_5, // @[src/main/scala/NTT.scala 5:16]
  output [26:0] io_out_6, // @[src/main/scala/NTT.scala 5:16]
  output [26:0] io_out_7, // @[src/main/scala/NTT.scala 5:16]
  input         io_validin, // @[src/main/scala/NTT.scala 5:16]
  output        io_validout // @[src/main/scala/NTT.scala 5:16]
);
  reg  validregarray_0; // @[src/main/scala/NTT.scala 11:28]
  reg  validregarray_1; // @[src/main/scala/NTT.scala 11:28]
  reg  validregarray_2; // @[src/main/scala/NTT.scala 11:28]
  reg  validregarray_3; // @[src/main/scala/NTT.scala 11:28]
  reg  validregarray_4; // @[src/main/scala/NTT.scala 11:28]
  reg  validregarray_5; // @[src/main/scala/NTT.scala 11:28]
  reg  validregarray_6; // @[src/main/scala/NTT.scala 11:28]
  reg  validregarray_7; // @[src/main/scala/NTT.scala 11:28]
  reg [26:0] columnregarray_0_0; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_0_1; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_0_2; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_0_3; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_0_4; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_0_5; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_0_6; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_0_7; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_1_0; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_1_1; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_1_2; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_1_3; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_1_4; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_1_5; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_1_6; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_1_7; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_2_0; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_2_1; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_2_2; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_2_3; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_2_4; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_2_5; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_2_6; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_2_7; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_3_0; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_3_1; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_3_2; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_3_3; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_3_4; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_3_5; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_3_6; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_3_7; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_4_0; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_4_1; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_4_2; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_4_3; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_4_4; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_4_5; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_4_6; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_4_7; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_5_0; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_5_1; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_5_2; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_5_3; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_5_4; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_5_5; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_5_6; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_5_7; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_6_0; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_6_1; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_6_2; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_6_3; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_6_4; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_6_5; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_6_6; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] columnregarray_6_7; // @[src/main/scala/NTT.scala 12:29]
  reg [26:0] rowregarray_0_0; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_0_1; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_0_2; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_0_3; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_0_4; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_0_5; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_0_6; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_0_7; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_1_0; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_1_1; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_1_2; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_1_3; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_1_4; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_1_5; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_1_6; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_1_7; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_2_0; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_2_1; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_2_2; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_2_3; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_2_4; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_2_5; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_2_6; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_2_7; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_3_0; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_3_1; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_3_2; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_3_3; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_3_4; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_3_5; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_3_6; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_3_7; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_4_0; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_4_1; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_4_2; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_4_3; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_4_4; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_4_5; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_4_6; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_4_7; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_5_0; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_5_1; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_5_2; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_5_3; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_5_4; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_5_5; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_5_6; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_5_7; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_6_0; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_6_1; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_6_2; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_6_3; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_6_4; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_6_5; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_6_6; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_6_7; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_7_0; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_7_1; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_7_2; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_7_3; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_7_4; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_7_5; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_7_6; // @[src/main/scala/NTT.scala 13:26]
  reg [26:0] rowregarray_7_7; // @[src/main/scala/NTT.scala 13:26]
  reg [2:0] cntreg; // @[src/main/scala/NTT.scala 31:25]
  wire [2:0] _cntreg_T_1 = cntreg + 3'h1; // @[src/main/scala/NTT.scala 33:26]
  reg  r; // @[src/main/scala/NTT.scala 40:23]
  reg  r_1; // @[src/main/scala/NTT.scala 40:23]
  reg  r_2; // @[src/main/scala/NTT.scala 40:23]
  reg  r_3; // @[src/main/scala/NTT.scala 40:23]
  reg  r_4; // @[src/main/scala/NTT.scala 40:23]
  reg  r_5; // @[src/main/scala/NTT.scala 40:23]
  reg  r_6; // @[src/main/scala/NTT.scala 40:23]
  reg  r_7; // @[src/main/scala/NTT.scala 40:23]
  reg  r_8; // @[src/main/scala/NTT.scala 40:23]
  reg  r_9; // @[src/main/scala/NTT.scala 40:23]
  reg  r_10; // @[src/main/scala/NTT.scala 40:23]
  reg  r_11; // @[src/main/scala/NTT.scala 40:23]
  reg  r_12; // @[src/main/scala/NTT.scala 40:23]
  reg  r_13; // @[src/main/scala/NTT.scala 40:23]
  reg  r_14; // @[src/main/scala/NTT.scala 40:23]
  reg  r_15; // @[src/main/scala/NTT.scala 40:23]
  reg  r_16; // @[src/main/scala/NTT.scala 40:23]
  reg  r_17; // @[src/main/scala/NTT.scala 40:23]
  reg  r_18; // @[src/main/scala/NTT.scala 40:23]
  reg  r_19; // @[src/main/scala/NTT.scala 40:23]
  reg  r_20; // @[src/main/scala/NTT.scala 40:23]
  reg  r_21; // @[src/main/scala/NTT.scala 40:23]
  reg  r_22; // @[src/main/scala/NTT.scala 40:23]
  reg  r_23; // @[src/main/scala/NTT.scala 40:23]
  assign io_out_0 = rowregarray_0_0; // @[src/main/scala/NTT.scala 16:12]
  assign io_out_1 = rowregarray_0_1; // @[src/main/scala/NTT.scala 16:12]
  assign io_out_2 = rowregarray_0_2; // @[src/main/scala/NTT.scala 16:12]
  assign io_out_3 = rowregarray_0_3; // @[src/main/scala/NTT.scala 16:12]
  assign io_out_4 = rowregarray_0_4; // @[src/main/scala/NTT.scala 16:12]
  assign io_out_5 = rowregarray_0_5; // @[src/main/scala/NTT.scala 16:12]
  assign io_out_6 = rowregarray_0_6; // @[src/main/scala/NTT.scala 16:12]
  assign io_out_7 = rowregarray_0_7; // @[src/main/scala/NTT.scala 16:12]
  assign io_validout = validregarray_0; // @[src/main/scala/NTT.scala 15:17]
  always @(posedge clock) begin
    validregarray_0 <= r_23 | validregarray_1; // @[src/main/scala/NTT.scala 24:26 40:66 46:30]
    validregarray_1 <= r_23 | validregarray_2; // @[src/main/scala/NTT.scala 24:26 40:66 46:30]
    validregarray_2 <= r_23 | validregarray_3; // @[src/main/scala/NTT.scala 24:26 40:66 46:30]
    validregarray_3 <= r_23 | validregarray_4; // @[src/main/scala/NTT.scala 24:26 40:66 46:30]
    validregarray_4 <= r_23 | validregarray_5; // @[src/main/scala/NTT.scala 24:26 40:66 46:30]
    validregarray_5 <= r_23 | validregarray_6; // @[src/main/scala/NTT.scala 24:26 40:66 46:30]
    validregarray_6 <= r_23 | validregarray_7; // @[src/main/scala/NTT.scala 24:26 40:66 46:30]
    validregarray_7 <= r_23; // @[src/main/scala/NTT.scala 18:27 40:66 46:30]
    columnregarray_0_0 <= columnregarray_1_0; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_0_1 <= columnregarray_1_1; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_0_2 <= columnregarray_1_2; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_0_3 <= columnregarray_1_3; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_0_4 <= columnregarray_1_4; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_0_5 <= columnregarray_1_5; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_0_6 <= columnregarray_1_6; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_0_7 <= columnregarray_1_7; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_1_0 <= columnregarray_2_0; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_1_1 <= columnregarray_2_1; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_1_2 <= columnregarray_2_2; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_1_3 <= columnregarray_2_3; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_1_4 <= columnregarray_2_4; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_1_5 <= columnregarray_2_5; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_1_6 <= columnregarray_2_6; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_1_7 <= columnregarray_2_7; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_2_0 <= columnregarray_3_0; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_2_1 <= columnregarray_3_1; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_2_2 <= columnregarray_3_2; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_2_3 <= columnregarray_3_3; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_2_4 <= columnregarray_3_4; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_2_5 <= columnregarray_3_5; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_2_6 <= columnregarray_3_6; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_2_7 <= columnregarray_3_7; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_3_0 <= columnregarray_4_0; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_3_1 <= columnregarray_4_1; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_3_2 <= columnregarray_4_2; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_3_3 <= columnregarray_4_3; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_3_4 <= columnregarray_4_4; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_3_5 <= columnregarray_4_5; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_3_6 <= columnregarray_4_6; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_3_7 <= columnregarray_4_7; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_4_0 <= columnregarray_5_0; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_4_1 <= columnregarray_5_1; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_4_2 <= columnregarray_5_2; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_4_3 <= columnregarray_5_3; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_4_4 <= columnregarray_5_4; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_4_5 <= columnregarray_5_5; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_4_6 <= columnregarray_5_6; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_4_7 <= columnregarray_5_7; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_5_0 <= columnregarray_6_0; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_5_1 <= columnregarray_6_1; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_5_2 <= columnregarray_6_2; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_5_3 <= columnregarray_6_3; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_5_4 <= columnregarray_6_4; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_5_5 <= columnregarray_6_5; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_5_6 <= columnregarray_6_6; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_5_7 <= columnregarray_6_7; // @[src/main/scala/NTT.scala 28:27]
    columnregarray_6_0 <= io_in_0; // @[src/main/scala/NTT.scala 19:28]
    columnregarray_6_1 <= io_in_1; // @[src/main/scala/NTT.scala 19:28]
    columnregarray_6_2 <= io_in_2; // @[src/main/scala/NTT.scala 19:28]
    columnregarray_6_3 <= io_in_3; // @[src/main/scala/NTT.scala 19:28]
    columnregarray_6_4 <= io_in_4; // @[src/main/scala/NTT.scala 19:28]
    columnregarray_6_5 <= io_in_5; // @[src/main/scala/NTT.scala 19:28]
    columnregarray_6_6 <= io_in_6; // @[src/main/scala/NTT.scala 19:28]
    columnregarray_6_7 <= io_in_7; // @[src/main/scala/NTT.scala 19:28]
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_0_0 <= columnregarray_0_0; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_0_0 <= rowregarray_1_0; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_0_1 <= columnregarray_1_0; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_0_1 <= rowregarray_1_1; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_0_2 <= columnregarray_2_0; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_0_2 <= rowregarray_1_2; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_0_3 <= columnregarray_3_0; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_0_3 <= rowregarray_1_3; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_0_4 <= columnregarray_4_0; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_0_4 <= rowregarray_1_4; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_0_5 <= columnregarray_5_0; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_0_5 <= rowregarray_1_5; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_0_6 <= columnregarray_6_0; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_0_6 <= rowregarray_1_6; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_0_7 <= io_in_0; // @[src/main/scala/NTT.scala 45:40]
    end else begin
      rowregarray_0_7 <= rowregarray_1_7; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_1_0 <= columnregarray_0_1; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_1_0 <= rowregarray_2_0; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_1_1 <= columnregarray_1_1; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_1_1 <= rowregarray_2_1; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_1_2 <= columnregarray_2_1; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_1_2 <= rowregarray_2_2; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_1_3 <= columnregarray_3_1; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_1_3 <= rowregarray_2_3; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_1_4 <= columnregarray_4_1; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_1_4 <= rowregarray_2_4; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_1_5 <= columnregarray_5_1; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_1_5 <= rowregarray_2_5; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_1_6 <= columnregarray_6_1; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_1_6 <= rowregarray_2_6; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_1_7 <= io_in_1; // @[src/main/scala/NTT.scala 45:40]
    end else begin
      rowregarray_1_7 <= rowregarray_2_7; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_2_0 <= columnregarray_0_2; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_2_0 <= rowregarray_3_0; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_2_1 <= columnregarray_1_2; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_2_1 <= rowregarray_3_1; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_2_2 <= columnregarray_2_2; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_2_2 <= rowregarray_3_2; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_2_3 <= columnregarray_3_2; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_2_3 <= rowregarray_3_3; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_2_4 <= columnregarray_4_2; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_2_4 <= rowregarray_3_4; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_2_5 <= columnregarray_5_2; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_2_5 <= rowregarray_3_5; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_2_6 <= columnregarray_6_2; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_2_6 <= rowregarray_3_6; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_2_7 <= io_in_2; // @[src/main/scala/NTT.scala 45:40]
    end else begin
      rowregarray_2_7 <= rowregarray_3_7; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_3_0 <= columnregarray_0_3; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_3_0 <= rowregarray_4_0; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_3_1 <= columnregarray_1_3; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_3_1 <= rowregarray_4_1; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_3_2 <= columnregarray_2_3; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_3_2 <= rowregarray_4_2; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_3_3 <= columnregarray_3_3; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_3_3 <= rowregarray_4_3; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_3_4 <= columnregarray_4_3; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_3_4 <= rowregarray_4_4; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_3_5 <= columnregarray_5_3; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_3_5 <= rowregarray_4_5; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_3_6 <= columnregarray_6_3; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_3_6 <= rowregarray_4_6; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_3_7 <= io_in_3; // @[src/main/scala/NTT.scala 45:40]
    end else begin
      rowregarray_3_7 <= rowregarray_4_7; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_4_0 <= columnregarray_0_4; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_4_0 <= rowregarray_5_0; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_4_1 <= columnregarray_1_4; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_4_1 <= rowregarray_5_1; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_4_2 <= columnregarray_2_4; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_4_2 <= rowregarray_5_2; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_4_3 <= columnregarray_3_4; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_4_3 <= rowregarray_5_3; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_4_4 <= columnregarray_4_4; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_4_4 <= rowregarray_5_4; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_4_5 <= columnregarray_5_4; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_4_5 <= rowregarray_5_5; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_4_6 <= columnregarray_6_4; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_4_6 <= rowregarray_5_6; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_4_7 <= io_in_4; // @[src/main/scala/NTT.scala 45:40]
    end else begin
      rowregarray_4_7 <= rowregarray_5_7; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_5_0 <= columnregarray_0_5; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_5_0 <= rowregarray_6_0; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_5_1 <= columnregarray_1_5; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_5_1 <= rowregarray_6_1; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_5_2 <= columnregarray_2_5; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_5_2 <= rowregarray_6_2; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_5_3 <= columnregarray_3_5; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_5_3 <= rowregarray_6_3; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_5_4 <= columnregarray_4_5; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_5_4 <= rowregarray_6_4; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_5_5 <= columnregarray_5_5; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_5_5 <= rowregarray_6_5; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_5_6 <= columnregarray_6_5; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_5_6 <= rowregarray_6_6; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_5_7 <= io_in_5; // @[src/main/scala/NTT.scala 45:40]
    end else begin
      rowregarray_5_7 <= rowregarray_6_7; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_6_0 <= columnregarray_0_6; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_6_0 <= rowregarray_7_0; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_6_1 <= columnregarray_1_6; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_6_1 <= rowregarray_7_1; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_6_2 <= columnregarray_2_6; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_6_2 <= rowregarray_7_2; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_6_3 <= columnregarray_3_6; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_6_3 <= rowregarray_7_3; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_6_4 <= columnregarray_4_6; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_6_4 <= rowregarray_7_4; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_6_5 <= columnregarray_5_6; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_6_5 <= rowregarray_7_5; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_6_6 <= columnregarray_6_6; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_6_6 <= rowregarray_7_6; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_6_7 <= io_in_6; // @[src/main/scala/NTT.scala 45:40]
    end else begin
      rowregarray_6_7 <= rowregarray_7_7; // @[src/main/scala/NTT.scala 25:24]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_7_0 <= columnregarray_0_7; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_7_0 <= 27'sh0; // @[src/main/scala/NTT.scala 21:32]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_7_1 <= columnregarray_1_7; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_7_1 <= 27'sh0; // @[src/main/scala/NTT.scala 21:32]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_7_2 <= columnregarray_2_7; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_7_2 <= 27'sh0; // @[src/main/scala/NTT.scala 21:32]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_7_3 <= columnregarray_3_7; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_7_3 <= 27'sh0; // @[src/main/scala/NTT.scala 21:32]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_7_4 <= columnregarray_4_7; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_7_4 <= 27'sh0; // @[src/main/scala/NTT.scala 21:32]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_7_5 <= columnregarray_5_7; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_7_5 <= 27'sh0; // @[src/main/scala/NTT.scala 21:32]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_7_6 <= columnregarray_6_7; // @[src/main/scala/NTT.scala 43:39]
    end else begin
      rowregarray_7_6 <= 27'sh0; // @[src/main/scala/NTT.scala 21:32]
    end
    if (r_23) begin // @[src/main/scala/NTT.scala 40:66]
      rowregarray_7_7 <= io_in_7; // @[src/main/scala/NTT.scala 45:40]
    end else begin
      rowregarray_7_7 <= 27'sh0; // @[src/main/scala/NTT.scala 21:32]
    end
    if (reset) begin // @[src/main/scala/NTT.scala 31:25]
      cntreg <= 3'h0; // @[src/main/scala/NTT.scala 31:25]
    end else if (io_validin) begin // @[src/main/scala/NTT.scala 32:21]
      if (cntreg == 3'h7) begin // @[src/main/scala/NTT.scala 34:36]
        cntreg <= 3'h0; // @[src/main/scala/NTT.scala 35:20]
      end else begin
        cntreg <= _cntreg_T_1; // @[src/main/scala/NTT.scala 33:16]
      end
    end else begin
      cntreg <= 3'h0; // @[src/main/scala/NTT.scala 38:16]
    end
    r <= io_validin & cntreg == 3'h0; // @[src/main/scala/NTT.scala 40:35]
    r_1 <= r; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_2 <= r_1; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_3 <= r_2; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_4 <= r_3; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_5 <= r_4; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_6 <= r_5; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_7 <= r_6; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_8 <= r_7; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_9 <= r_8; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_10 <= r_9; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_11 <= r_10; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_12 <= r_11; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_13 <= r_12; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_14 <= r_13; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_15 <= r_14; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_16 <= r_15; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_17 <= r_16; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_18 <= r_17; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_19 <= r_18; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_20 <= r_19; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_21 <= r_20; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_22 <= r_21; // @[src/main/scala/NTT.scala 40:{23,23,23}]
    r_23 <= r_22; // @[src/main/scala/NTT.scala 40:{23,23,23}]
  end
endmodule
module NTT(
  input         clock,
  input         reset,
  input  [26:0] io_in_0, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_1, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_2, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_3, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_4, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_5, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_6, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_7, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_8, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_9, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_10, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_11, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_12, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_13, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_14, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_15, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_16, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_17, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_18, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_19, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_20, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_21, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_22, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_23, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_24, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_25, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_26, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_27, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_28, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_29, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_30, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_31, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_32, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_33, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_34, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_35, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_36, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_37, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_38, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_39, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_40, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_41, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_42, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_43, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_44, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_45, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_46, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_47, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_48, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_49, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_50, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_51, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_52, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_53, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_54, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_55, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_56, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_57, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_58, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_59, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_60, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_61, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_62, // @[src/main/scala/NTT.scala 125:16]
  input  [26:0] io_in_63, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_0, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_1, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_2, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_3, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_4, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_5, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_6, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_7, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_8, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_9, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_10, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_11, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_12, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_13, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_14, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_15, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_16, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_17, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_18, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_19, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_20, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_21, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_22, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_23, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_24, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_25, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_26, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_27, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_28, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_29, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_30, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_31, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_32, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_33, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_34, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_35, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_36, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_37, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_38, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_39, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_40, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_41, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_42, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_43, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_44, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_45, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_46, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_47, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_48, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_49, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_50, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_51, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_52, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_53, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_54, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_55, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_56, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_57, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_58, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_59, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_60, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_61, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_62, // @[src/main/scala/NTT.scala 125:16]
  output [31:0] io_out_63, // @[src/main/scala/NTT.scala 125:16]
  input         io_validin, // @[src/main/scala/NTT.scala 125:16]
  output        io_validout // @[src/main/scala/NTT.scala 125:16]
);
  wire  formernttbut_clock; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_0; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_1; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_2; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_3; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_4; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_5; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_6; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_7; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_8; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_9; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_10; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_11; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_12; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_13; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_14; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_15; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_16; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_17; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_18; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_19; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_20; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_21; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_22; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_23; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_24; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_25; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_26; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_27; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_28; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_29; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_30; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_31; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_32; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_33; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_34; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_35; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_36; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_37; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_38; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_39; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_40; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_41; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_42; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_43; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_44; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_45; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_46; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_47; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_48; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_49; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_50; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_51; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_52; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_53; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_54; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_55; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_56; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_57; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_58; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_59; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_60; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_61; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_62; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_in_63; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_0; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_1; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_2; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_3; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_4; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_5; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_6; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_7; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_8; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_9; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_10; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_11; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_12; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_13; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_14; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_15; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_16; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_17; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_18; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_19; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_20; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_21; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_22; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_23; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_24; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_25; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_26; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_27; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_28; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_29; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_30; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_31; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_32; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_33; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_34; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_35; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_36; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_37; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_38; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_39; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_40; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_41; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_42; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_43; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_44; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_45; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_46; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_47; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_48; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_49; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_50; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_51; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_52; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_53; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_54; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_55; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_56; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_57; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_58; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_59; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_60; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_61; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_62; // @[src/main/scala/NTT.scala 132:31]
  wire [26:0] formernttbut_io_out_63; // @[src/main/scala/NTT.scala 132:31]
  wire  laternttbut_clock; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_0; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_1; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_2; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_3; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_4; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_5; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_6; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_7; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_8; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_9; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_10; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_11; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_12; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_13; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_14; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_15; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_16; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_17; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_18; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_19; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_20; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_21; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_22; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_23; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_24; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_25; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_26; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_27; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_28; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_29; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_30; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_31; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_32; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_33; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_34; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_35; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_36; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_37; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_38; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_39; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_40; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_41; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_42; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_43; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_44; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_45; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_46; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_47; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_48; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_49; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_50; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_51; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_52; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_53; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_54; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_55; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_56; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_57; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_58; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_59; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_60; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_61; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_62; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_in_63; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_0; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_1; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_2; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_3; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_4; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_5; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_6; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_7; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_8; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_9; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_10; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_11; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_12; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_13; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_14; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_15; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_16; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_17; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_18; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_19; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_20; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_21; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_22; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_23; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_24; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_25; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_26; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_27; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_28; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_29; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_30; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_31; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_32; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_33; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_34; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_35; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_36; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_37; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_38; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_39; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_40; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_41; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_42; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_43; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_44; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_45; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_46; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_47; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_48; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_49; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_50; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_51; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_52; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_53; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_54; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_55; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_56; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_57; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_58; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_59; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_60; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_61; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_62; // @[src/main/scala/NTT.scala 133:29]
  wire [26:0] laternttbut_io_out_63; // @[src/main/scala/NTT.scala 133:29]
  wire  lbuf_clock; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_reset; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_in_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_in_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_in_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_in_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_in_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_in_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_in_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_in_7; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_out_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_out_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_out_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_out_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_out_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_out_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_out_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_io_out_7; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_io_validin; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_io_validout; // @[src/main/scala/NTT.scala 159:26]
  wire  twistmul_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_1_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_1_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_1_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_1_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_1_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_1_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_1_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_1_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_2_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_2_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_2_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_2_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_2_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_2_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_2_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_2_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_3_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_3_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_3_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_3_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_3_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_3_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_3_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_3_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_4_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_4_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_4_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_4_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_4_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_4_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_4_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_4_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_5_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_5_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_5_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_5_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_5_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_5_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_5_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_5_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_6_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_6_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_6_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_6_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_6_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_6_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_6_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_6_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_7_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_7_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_7_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_7_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  lbuf_1_clock; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_1_reset; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_in_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_in_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_in_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_in_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_in_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_in_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_in_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_in_7; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_out_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_out_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_out_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_out_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_out_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_out_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_out_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_1_io_out_7; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_1_io_validin; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_1_io_validout; // @[src/main/scala/NTT.scala 159:26]
  wire  twidlemul_7_clock; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_7_io_A; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_7_io_B; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_7_io_Y; // @[src/main/scala/NTT.scala 168:43]
  wire  twistmul_8_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_8_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_8_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_8_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_8_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_8_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_8_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_8_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_9_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_9_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_9_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_9_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_9_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_9_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_9_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_9_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_10_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_10_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_10_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_10_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_10_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_10_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_10_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_10_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_11_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_11_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_11_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_11_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_11_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_11_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_11_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_11_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_12_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_12_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_12_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_12_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_12_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_12_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_12_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_12_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_13_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_13_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_13_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_13_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_13_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_13_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_13_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_13_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_14_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_14_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_14_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_14_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_14_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_14_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_14_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_14_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_15_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_15_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_15_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_15_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  lbuf_2_clock; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_2_reset; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_in_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_in_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_in_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_in_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_in_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_in_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_in_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_in_7; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_out_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_out_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_out_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_out_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_out_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_out_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_out_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_2_io_out_7; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_2_io_validin; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_2_io_validout; // @[src/main/scala/NTT.scala 159:26]
  wire  twidlemul_15_clock; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_15_io_A; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_15_io_B; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_15_io_Y; // @[src/main/scala/NTT.scala 168:43]
  wire  twistmul_16_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_16_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_16_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_16_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_16_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_16_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_16_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_16_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_17_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_17_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_17_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_17_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_17_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_17_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_17_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_17_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_18_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_18_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_18_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_18_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_18_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_18_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_18_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_18_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_19_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_19_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_19_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_19_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_19_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_19_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_19_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_19_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_20_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_20_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_20_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_20_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_20_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_20_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_20_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_20_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_21_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_21_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_21_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_21_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_21_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_21_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_21_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_21_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_22_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_22_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_22_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_22_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_22_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_22_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_22_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_22_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_23_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_23_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_23_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_23_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  lbuf_3_clock; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_3_reset; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_in_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_in_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_in_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_in_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_in_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_in_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_in_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_in_7; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_out_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_out_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_out_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_out_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_out_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_out_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_out_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_3_io_out_7; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_3_io_validin; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_3_io_validout; // @[src/main/scala/NTT.scala 159:26]
  wire  twidlemul_23_clock; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_23_io_A; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_23_io_B; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_23_io_Y; // @[src/main/scala/NTT.scala 168:43]
  wire  twistmul_24_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_24_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_24_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_24_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_24_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_24_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_24_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_24_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_25_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_25_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_25_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_25_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_25_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_25_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_25_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_25_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_26_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_26_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_26_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_26_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_26_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_26_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_26_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_26_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_27_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_27_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_27_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_27_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_27_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_27_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_27_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_27_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_28_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_28_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_28_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_28_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_28_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_28_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_28_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_28_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_29_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_29_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_29_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_29_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_29_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_29_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_29_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_29_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_30_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_30_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_30_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_30_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_30_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_30_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_30_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_30_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_31_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_31_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_31_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_31_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  lbuf_4_clock; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_4_reset; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_in_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_in_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_in_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_in_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_in_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_in_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_in_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_in_7; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_out_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_out_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_out_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_out_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_out_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_out_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_out_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_4_io_out_7; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_4_io_validin; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_4_io_validout; // @[src/main/scala/NTT.scala 159:26]
  wire  twistmul_32_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_32_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_32_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_32_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_31_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_31_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_31_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_31_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_33_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_33_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_33_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_33_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_32_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_32_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_32_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_32_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_34_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_34_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_34_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_34_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_33_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_33_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_33_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_33_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_35_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_35_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_35_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_35_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_34_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_34_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_34_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_34_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_36_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_36_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_36_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_36_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_35_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_35_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_35_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_35_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_37_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_37_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_37_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_37_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_36_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_36_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_36_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_36_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_38_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_38_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_38_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_38_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_37_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_37_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_37_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_37_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_39_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_39_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_39_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_39_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  lbuf_5_clock; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_5_reset; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_in_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_in_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_in_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_in_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_in_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_in_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_in_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_in_7; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_out_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_out_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_out_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_out_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_out_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_out_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_out_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_5_io_out_7; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_5_io_validin; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_5_io_validout; // @[src/main/scala/NTT.scala 159:26]
  wire  twidlemul_38_clock; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_38_io_A; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_38_io_B; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_38_io_Y; // @[src/main/scala/NTT.scala 168:43]
  wire  twistmul_40_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_40_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_40_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_40_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_39_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_39_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_39_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_39_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_41_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_41_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_41_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_41_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_40_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_40_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_40_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_40_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_42_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_42_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_42_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_42_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_41_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_41_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_41_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_41_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_43_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_43_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_43_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_43_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_42_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_42_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_42_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_42_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_44_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_44_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_44_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_44_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_43_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_43_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_43_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_43_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_45_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_45_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_45_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_45_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_44_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_44_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_44_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_44_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_46_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_46_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_46_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_46_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_45_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_45_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_45_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_45_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_47_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_47_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_47_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_47_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  lbuf_6_clock; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_6_reset; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_in_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_in_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_in_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_in_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_in_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_in_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_in_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_in_7; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_out_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_out_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_out_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_out_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_out_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_out_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_out_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_6_io_out_7; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_6_io_validin; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_6_io_validout; // @[src/main/scala/NTT.scala 159:26]
  wire  twidlemul_46_clock; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_46_io_A; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_46_io_B; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_46_io_Y; // @[src/main/scala/NTT.scala 168:43]
  wire  twistmul_48_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_48_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_48_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_48_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_47_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_47_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_47_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_47_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_49_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_49_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_49_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_49_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_48_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_48_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_48_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_48_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_50_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_50_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_50_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_50_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_49_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_49_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_49_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_49_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_51_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_51_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_51_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_51_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_50_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_50_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_50_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_50_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_52_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_52_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_52_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_52_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_51_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_51_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_51_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_51_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_53_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_53_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_53_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_53_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_52_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_52_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_52_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_52_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_54_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_54_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_54_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_54_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_53_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_53_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_53_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_53_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_55_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_55_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_55_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_55_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  lbuf_7_clock; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_7_reset; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_in_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_in_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_in_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_in_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_in_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_in_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_in_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_in_7; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_out_0; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_out_1; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_out_2; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_out_3; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_out_4; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_out_5; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_out_6; // @[src/main/scala/NTT.scala 159:26]
  wire [26:0] lbuf_7_io_out_7; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_7_io_validin; // @[src/main/scala/NTT.scala 159:26]
  wire  lbuf_7_io_validout; // @[src/main/scala/NTT.scala 159:26]
  wire  twidlemul_54_clock; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_54_io_A; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_54_io_B; // @[src/main/scala/NTT.scala 168:43]
  wire [26:0] twidlemul_54_io_Y; // @[src/main/scala/NTT.scala 168:43]
  wire  twistmul_56_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_56_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_56_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_56_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_55_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_55_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_55_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_55_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_57_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_57_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_57_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_57_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_56_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_56_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_56_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_56_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_58_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_58_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_58_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_58_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_57_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_57_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_57_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_57_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_59_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_59_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_59_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_59_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_58_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_58_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_58_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_58_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_60_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_60_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_60_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_60_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_59_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_59_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_59_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_59_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_61_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_61_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_61_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_61_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_60_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_60_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_60_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_60_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_62_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_62_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_62_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_62_io_Y; // @[src/main/scala/NTT.scala 179:34]
  wire  twidlemul_61_clock; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_61_io_A; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_61_io_B; // @[src/main/scala/NTT.scala 174:39]
  wire [26:0] twidlemul_61_io_Y; // @[src/main/scala/NTT.scala 174:39]
  wire  twistmul_63_clock; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_63_io_A; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_63_io_B; // @[src/main/scala/NTT.scala 179:34]
  wire [26:0] twistmul_63_io_Y; // @[src/main/scala/NTT.scala 179:34]
  reg [2:0] cntreg; // @[src/main/scala/NTT.scala 157:25]
  reg [26:0] formernttbut_io_in_0_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_0_REG; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] laternttbut_io_in_0_r; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] laternttbut_io_in_0_r_1; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] laternttbut_io_in_0_r_2; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] laternttbut_io_in_0_r_3; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] laternttbut_io_in_0_r_4; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] twistmul_io_A_REG; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_1; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_2; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_3; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_4; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_5; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_6; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_7; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_8; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_9; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_10; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_17 = 3'h1 == twistmul_io_B_r_10 ? $signed(27'sh1d3cb22) : $signed(27'sh40000); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_18 = 3'h2 == twistmul_io_B_r_10 ? $signed(27'sh1f262e7) : $signed(_GEN_17); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_19 = 3'h3 == twistmul_io_B_r_10 ? $signed(27'sh2449631) : $signed(_GEN_18); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_3 = $signed(twistmul_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_0_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_0_T_2 = io_out_0_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_0_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_1_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_1_REG; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_25 = 3'h1 == cntreg ? $signed(27'sh218ba0c) : $signed(27'shacfffd); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_26 = 3'h2 == cntreg ? $signed(27'sh269847a) : $signed(_GEN_25); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_27 = 3'h3 == cntreg ? $signed(27'sh1b9ba14) : $signed(_GEN_26); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_8_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_1; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_11; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_12; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_13; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_14; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_15; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_16; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_17; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_18; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_19; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_20; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_21; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_1; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_44 = 3'h1 == twistmul_io_B_r_21 ? $signed(27'sh1ebe136) : $signed(27'shc51b01); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_45 = 3'h2 == twistmul_io_B_r_21 ? $signed(27'sh428aa4) : $signed(_GEN_44); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_46 = 3'h3 == twistmul_io_B_r_21 ? $signed(27'sh20a8a1f) : $signed(_GEN_45); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_9 = $signed(twistmul_1_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_1; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_8_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_8_T_2 = io_out_8_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_8_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_2_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_2_REG; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_1; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_1; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_52 = 3'h1 == cntreg ? $signed(27'sh208c1a1) : $signed(27'shacfffd); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_53 = 3'h2 == cntreg ? $signed(27'sh218ba0c) : $signed(_GEN_52); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_54 = 3'h3 == cntreg ? $signed(27'sh1f0915a) : $signed(_GEN_53); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_16_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_2; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_22; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_23; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_24; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_25; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_26; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_27; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_28; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_29; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_30; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_31; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_32; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_2; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_71 = 3'h1 == twistmul_io_B_r_32 ? $signed(27'sh5e3d3b) : $signed(27'shb3c75); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_72 = 3'h2 == twistmul_io_B_r_32 ? $signed(27'shfcc93e) : $signed(_GEN_71); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_73 = 3'h3 == twistmul_io_B_r_32 ? $signed(27'sh309e82) : $signed(_GEN_72); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_15 = $signed(twistmul_2_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_2; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_16_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_16_T_2 = io_out_16_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_16_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_3_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_3_REG; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_2; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_2; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_79 = 3'h1 == cntreg ? $signed(27'sh1f0915a) : $signed(27'shacfffd); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_80 = 3'h2 == cntreg ? $signed(27'sh1b9ba14) : $signed(_GEN_79); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_81 = 3'h3 == cntreg ? $signed(27'sh246f31f) : $signed(_GEN_80); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_24_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_3; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_33; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_34; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_35; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_36; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_37; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_38; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_39; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_40; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_41; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_42; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_43; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_3; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_98 = 3'h1 == twistmul_io_B_r_43 ? $signed(27'sh544604) : $signed(27'sh77a6bd); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_99 = 3'h2 == twistmul_io_B_r_43 ? $signed(27'sh5e94ef) : $signed(_GEN_98); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_100 = 3'h3 == twistmul_io_B_r_43 ? $signed(27'sh1855821) : $signed(_GEN_99); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_21 = $signed(twistmul_3_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_3; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_24_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_24_T_2 = io_out_24_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_24_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_4_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_4_REG; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_3; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_3; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_106 = 3'h1 == cntreg ? $signed(27'shadcc68) : $signed(27'shacfffd); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_107 = 3'h2 == cntreg ? $signed(27'sh208c1a1) : $signed(_GEN_106); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_108 = 3'h3 == cntreg ? $signed(27'sh12a1c91) : $signed(_GEN_107); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_32_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_4; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_44; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_45; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_46; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_47; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_48; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_49; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_50; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_51; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_52; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_53; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_54; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_4; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_125 = 3'h1 == twistmul_io_B_r_54 ? $signed(27'sh1f0c0b7) : $signed(27'sh190029); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_126 = 3'h2 == twistmul_io_B_r_54 ? $signed(27'sh14784f0) : $signed(_GEN_125); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_127 = 3'h3 == twistmul_io_B_r_54 ? $signed(27'sh1ef4e3a) : $signed(_GEN_126); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_27 = $signed(twistmul_4_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_4; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_32_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_32_T_2 = io_out_32_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_32_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_5_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_5_REG; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_4; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_4; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_133 = 3'h1 == cntreg ? $signed(27'sh22691e9) : $signed(27'shacfffd); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_134 = 3'h2 == cntreg ? $signed(27'sh5313f7) : $signed(_GEN_133); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_135 = 3'h3 == cntreg ? $signed(27'sh18c26eb) : $signed(_GEN_134); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_40_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_5; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_55; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_56; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_57; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_58; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_59; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_60; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_61; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_62; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_63; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_64; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_65; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_5; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_152 = 3'h1 == twistmul_io_B_r_65 ? $signed(27'sh5ecdad) : $signed(27'sh18feee3); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_153 = 3'h2 == twistmul_io_B_r_65 ? $signed(27'sh17ffeaa) : $signed(_GEN_152); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_154 = 3'h3 == twistmul_io_B_r_65 ? $signed(27'sh7a0de7) : $signed(_GEN_153); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_33 = $signed(twistmul_5_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_5; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_40_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_40_T_2 = io_out_40_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_40_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_6_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_6_REG; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_5; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_5; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_160 = 3'h1 == cntreg ? $signed(27'sh12a1c91) : $signed(27'shacfffd); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_161 = 3'h2 == cntreg ? $signed(27'sh1f0915a) : $signed(_GEN_160); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_162 = 3'h3 == cntreg ? $signed(27'shb7ec68) : $signed(_GEN_161); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_48_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_6; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_66; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_67; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_68; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_69; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_70; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_71; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_72; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_73; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_74; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_75; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_76; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_6; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_179 = 3'h1 == twistmul_io_B_r_76 ? $signed(27'sh26b40c6) : $signed(27'sh24c9374); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_180 = 3'h2 == twistmul_io_B_r_76 ? $signed(27'sh125fc1d) : $signed(_GEN_179); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_181 = 3'h3 == twistmul_io_B_r_76 ? $signed(27'sh574ff2) : $signed(_GEN_180); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_39 = $signed(twistmul_6_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_6; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_48_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_48_T_2 = io_out_48_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_48_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_7_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_7_REG; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_6; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_6; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_187 = 3'h1 == cntreg ? $signed(27'sh1710ddb) : $signed(27'shacfffd); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_188 = 3'h2 == cntreg ? $signed(27'sh521386) : $signed(_GEN_187); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_189 = 3'h3 == cntreg ? $signed(27'sh23db7c4) : $signed(_GEN_188); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_56_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_7; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_77; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_78; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_79; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_80; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_81; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_82; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_83; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_84; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_85; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_86; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_87; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_7; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_206 = 3'h1 == twistmul_io_B_r_87 ? $signed(27'sh189f5f) : $signed(27'sh1e18fca); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_207 = 3'h2 == twistmul_io_B_r_87 ? $signed(27'sh12dacc9) : $signed(_GEN_206); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_208 = 3'h3 == twistmul_io_B_r_87 ? $signed(27'sh47d693) : $signed(_GEN_207); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_45 = $signed(twistmul_7_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_7; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_56_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_56_T_2 = io_out_56_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_56_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_8_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_0_REG_1; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_7; // @[src/main/scala/NTT.scala 169:46]
  reg [26:0] laternttbut_io_in_1_REG; // @[src/main/scala/NTT.scala 171:66]
  reg [26:0] twistmul_io_A_REG_8; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_88; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_89; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_90; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_91; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_92; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_93; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_94; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_95; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_96; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_97; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_98; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_8; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_225 = 3'h1 == twistmul_io_B_r_98 ? $signed(27'sh21fab96) : $signed(27'sh263665e); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_226 = 3'h2 == twistmul_io_B_r_98 ? $signed(27'sh1d26c9) : $signed(_GEN_225); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_227 = 3'h3 == twistmul_io_B_r_98 ? $signed(27'sh2beda9) : $signed(_GEN_226); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_51 = $signed(twistmul_8_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_8; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_1_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_1_T_2 = io_out_1_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_1_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_9_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_1_REG_1; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_8; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_7; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_233 = 3'h1 == cntreg ? $signed(27'shc72340) : $signed(27'sh125015f); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_234 = 3'h2 == cntreg ? $signed(27'sh386a2a) : $signed(_GEN_233); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_235 = 3'h3 == cntreg ? $signed(27'she5c898) : $signed(_GEN_234); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_9_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_9; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_99; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_100; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_101; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_102; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_103; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_104; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_105; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_106; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_107; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_108; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_109; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_9; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_252 = 3'h1 == twistmul_io_B_r_109 ? $signed(27'sh1cf71f2) : $signed(27'sheac392); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_253 = 3'h2 == twistmul_io_B_r_109 ? $signed(27'sh83ae08) : $signed(_GEN_252); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_254 = 3'h3 == twistmul_io_B_r_109 ? $signed(27'shac0a29) : $signed(_GEN_253); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_57 = $signed(twistmul_9_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_9; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_9_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_9_T_2 = io_out_9_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_9_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_10_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_2_REG_1; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_9; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_8; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_260 = 3'h1 == cntreg ? $signed(27'sh7ca5e) : $signed(27'sh1eeea43); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_261 = 3'h2 == cntreg ? $signed(27'sh438d47) : $signed(_GEN_260); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_262 = 3'h3 == cntreg ? $signed(27'sh25b4de4) : $signed(_GEN_261); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_17_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_10; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_110; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_111; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_112; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_113; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_114; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_115; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_116; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_117; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_118; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_119; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_120; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_10; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_279 = 3'h1 == twistmul_io_B_r_120 ? $signed(27'shbb219b) : $signed(27'sh1f02836); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_280 = 3'h2 == twistmul_io_B_r_120 ? $signed(27'sh6b9b20) : $signed(_GEN_279); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_281 = 3'h3 == twistmul_io_B_r_120 ? $signed(27'sh22c99c8) : $signed(_GEN_280); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_63 = $signed(twistmul_10_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_10; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_17_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_17_T_2 = io_out_17_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_17_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_11_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_3_REG_1; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_10; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_9; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_287 = 3'h1 == cntreg ? $signed(27'sh2423916) : $signed(27'sh585859); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_288 = 3'h2 == cntreg ? $signed(27'sh1147351) : $signed(_GEN_287); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_289 = 3'h3 == cntreg ? $signed(27'shb111e0) : $signed(_GEN_288); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_25_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_11; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_121; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_122; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_123; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_124; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_125; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_126; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_127; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_128; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_129; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_130; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_131; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_11; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_306 = 3'h1 == twistmul_io_B_r_131 ? $signed(27'sh1ea2b07) : $signed(27'shed4f3f); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_307 = 3'h2 == twistmul_io_B_r_131 ? $signed(27'sh2342561) : $signed(_GEN_306); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_308 = 3'h3 == twistmul_io_B_r_131 ? $signed(27'sh38d687) : $signed(_GEN_307); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_69 = $signed(twistmul_11_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_11; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_25_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_25_T_2 = io_out_25_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_25_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_12_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_4_REG_1; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_11; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_10; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_314 = 3'h1 == cntreg ? $signed(27'sh1c851d3) : $signed(27'sh9584cd); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_315 = 3'h2 == cntreg ? $signed(27'sh162c523) : $signed(_GEN_314); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_316 = 3'h3 == cntreg ? $signed(27'sh198d634) : $signed(_GEN_315); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_33_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_12; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_132; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_133; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_134; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_135; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_136; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_137; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_138; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_139; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_140; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_141; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_142; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_12; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_333 = 3'h1 == twistmul_io_B_r_142 ? $signed(27'sh1fe6fc0) : $signed(27'sha5ea75); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_334 = 3'h2 == twistmul_io_B_r_142 ? $signed(27'sh131602b) : $signed(_GEN_333); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_335 = 3'h3 == twistmul_io_B_r_142 ? $signed(27'sh6c80c2) : $signed(_GEN_334); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_75 = $signed(twistmul_12_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_12; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_33_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_33_T_2 = io_out_33_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_33_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_13_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_5_REG_1; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_12; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_11; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_341 = 3'h1 == cntreg ? $signed(27'sha2be9d) : $signed(27'sh386a2a); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_342 = 3'h2 == cntreg ? $signed(27'sh61a418) : $signed(_GEN_341); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_343 = 3'h3 == cntreg ? $signed(27'sh1ec9319) : $signed(_GEN_342); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_41_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_13; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_143; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_144; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_145; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_146; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_147; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_148; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_149; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_150; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_151; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_152; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_153; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_13; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_360 = 3'h1 == twistmul_io_B_r_153 ? $signed(27'shc9708a) : $signed(27'shac764); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_361 = 3'h2 == twistmul_io_B_r_153 ? $signed(27'sh1763d45) : $signed(_GEN_360); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_362 = 3'h3 == twistmul_io_B_r_153 ? $signed(27'shc405e2) : $signed(_GEN_361); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_81 = $signed(twistmul_13_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_13; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_41_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_41_T_2 = io_out_41_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_41_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_14_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_6_REG_1; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_13; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_12; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_368 = 3'h1 == cntreg ? $signed(27'sh15cc0d) : $signed(27'sh1c7df57); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_369 = 3'h2 == cntreg ? $signed(27'sh14f8291) : $signed(_GEN_368); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_370 = 3'h3 == cntreg ? $signed(27'sh13f47ca) : $signed(_GEN_369); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_49_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_14; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_154; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_155; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_156; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_157; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_158; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_159; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_160; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_161; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_162; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_163; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_164; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_14; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_387 = 3'h1 == twistmul_io_B_r_164 ? $signed(27'sh1e4e47d) : $signed(27'shdbcdd9); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_388 = 3'h2 == twistmul_io_B_r_164 ? $signed(27'sh47e44e) : $signed(_GEN_387); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_389 = 3'h3 == twistmul_io_B_r_164 ? $signed(27'shff8e44) : $signed(_GEN_388); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_87 = $signed(twistmul_14_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_14; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_49_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_49_T_2 = io_out_49_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_49_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_15_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_7_REG_1; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_14; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_13; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_395 = 3'h1 == cntreg ? $signed(27'sh1539091) : $signed(27'she805f1); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_396 = 3'h2 == cntreg ? $signed(27'shdb42b6) : $signed(_GEN_395); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_397 = 3'h3 == cntreg ? $signed(27'sh127756f) : $signed(_GEN_396); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_57_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_15; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_165; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_166; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_167; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_168; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_169; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_170; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_171; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_172; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_173; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_174; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_175; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_15; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_414 = 3'h1 == twistmul_io_B_r_175 ? $signed(27'sh1a8649c) : $signed(27'sh251e27f); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_415 = 3'h2 == twistmul_io_B_r_175 ? $signed(27'sh5a9d91) : $signed(_GEN_414); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_416 = 3'h3 == twistmul_io_B_r_175 ? $signed(27'sh263d347) : $signed(_GEN_415); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_93 = $signed(twistmul_15_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_15; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_57_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_57_T_2 = io_out_57_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_57_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_16_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_0_REG_2; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_15; // @[src/main/scala/NTT.scala 169:46]
  reg [26:0] laternttbut_io_in_2_REG; // @[src/main/scala/NTT.scala 171:66]
  reg [26:0] twistmul_io_A_REG_16; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_176; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_177; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_178; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_179; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_180; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_181; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_182; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_183; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_184; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_185; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_186; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_16; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_433 = 3'h1 == twistmul_io_B_r_186 ? $signed(27'sh1dfb147) : $signed(27'sh1dd47c3); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_434 = 3'h2 == twistmul_io_B_r_186 ? $signed(27'sh1f267f7) : $signed(_GEN_433); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_435 = 3'h3 == twistmul_io_B_r_186 ? $signed(27'sh20eabb6) : $signed(_GEN_434); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_99 = $signed(twistmul_16_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_16; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_2_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_2_T_2 = io_out_2_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_2_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_17_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_1_REG_2; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_16; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_14; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_441 = 3'h1 == cntreg ? $signed(27'sh11a6a6a) : $signed(27'sh7fe9f7); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_442 = 3'h2 == cntreg ? $signed(27'sh964e76) : $signed(_GEN_441); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_443 = 3'h3 == cntreg ? $signed(27'shbd1b5c) : $signed(_GEN_442); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_10_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_17; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_187; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_188; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_189; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_190; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_191; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_192; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_193; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_194; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_195; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_196; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_197; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_17; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_460 = 3'h1 == twistmul_io_B_r_197 ? $signed(27'shabc252) : $signed(27'sh23dd736); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_461 = 3'h2 == twistmul_io_B_r_197 ? $signed(27'sh2460117) : $signed(_GEN_460); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_462 = 3'h3 == twistmul_io_B_r_197 ? $signed(27'sh1f899d0) : $signed(_GEN_461); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_105 = $signed(twistmul_17_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_17; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_10_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_10_T_2 = io_out_10_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_10_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_18_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_2_REG_2; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_17; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_15; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_468 = 3'h1 == cntreg ? $signed(27'sh221da6a) : $signed(27'sh125015f); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_469 = 3'h2 == cntreg ? $signed(27'shc72340) : $signed(_GEN_468); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_470 = 3'h3 == cntreg ? $signed(27'sh229700d) : $signed(_GEN_469); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_18_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_18; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_198; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_199; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_200; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_201; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_202; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_203; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_204; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_205; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_206; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_207; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_208; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_18; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_487 = 3'h1 == twistmul_io_B_r_208 ? $signed(27'sh1328d43) : $signed(27'sh1e14028); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_488 = 3'h2 == twistmul_io_B_r_208 ? $signed(27'sh22b62a3) : $signed(_GEN_487); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_489 = 3'h3 == twistmul_io_B_r_208 ? $signed(27'sh16cd3dc) : $signed(_GEN_488); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_111 = $signed(twistmul_18_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_18; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_18_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_18_T_2 = io_out_18_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_18_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_19_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_3_REG_2; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_18; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_16; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_495 = 3'h1 == cntreg ? $signed(27'sh2125b01) : $signed(27'shb799e); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_496 = 3'h2 == cntreg ? $signed(27'shbe5f4f) : $signed(_GEN_495); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_497 = 3'h3 == cntreg ? $signed(27'sh139b874) : $signed(_GEN_496); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_26_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_19; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_209; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_210; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_211; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_212; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_213; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_214; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_215; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_216; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_217; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_218; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_219; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_19; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_514 = 3'h1 == twistmul_io_B_r_219 ? $signed(27'sh26385a2) : $signed(27'sh1cc4c4b); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_515 = 3'h2 == twistmul_io_B_r_219 ? $signed(27'sh4d966a) : $signed(_GEN_514); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_516 = 3'h3 == twistmul_io_B_r_219 ? $signed(27'sh64eb9) : $signed(_GEN_515); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_117 = $signed(twistmul_19_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_19; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_26_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_26_T_2 = io_out_26_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_26_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_20_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_4_REG_2; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_19; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_17; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_522 = 3'h1 == cntreg ? $signed(27'sh19990db) : $signed(27'sh1eeea43); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_523 = 3'h2 == cntreg ? $signed(27'sh7ca5e) : $signed(_GEN_522); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_524 = 3'h3 == cntreg ? $signed(27'sh615da9) : $signed(_GEN_523); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_34_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_20; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_220; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_221; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_222; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_223; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_224; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_225; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_226; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_227; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_228; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_229; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_230; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_20; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_541 = 3'h1 == twistmul_io_B_r_230 ? $signed(27'sh2512431) : $signed(27'sh1960818); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_542 = 3'h2 == twistmul_io_B_r_230 ? $signed(27'shc8f4f0) : $signed(_GEN_541); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_543 = 3'h3 == twistmul_io_B_r_230 ? $signed(27'sh22d4f12) : $signed(_GEN_542); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_123 = $signed(twistmul_20_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_20; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_34_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_34_T_2 = io_out_34_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_34_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_21_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_5_REG_2; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_20; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_18; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_549 = 3'h1 == cntreg ? $signed(27'sh211b356) : $signed(27'sh165bfbb); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_550 = 3'h2 == cntreg ? $signed(27'sh14f601) : $signed(_GEN_549); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_551 = 3'h3 == cntreg ? $signed(27'sh23ea518) : $signed(_GEN_550); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_42_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_21; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_231; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_232; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_233; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_234; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_235; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_236; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_237; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_238; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_239; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_240; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_241; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_21; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_568 = 3'h1 == twistmul_io_B_r_241 ? $signed(27'sh7504df) : $signed(27'sh220d0f5); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_569 = 3'h2 == twistmul_io_B_r_241 ? $signed(27'shacd848) : $signed(_GEN_568); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_570 = 3'h3 == twistmul_io_B_r_241 ? $signed(27'sh22ac430) : $signed(_GEN_569); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_129 = $signed(twistmul_21_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_21; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_42_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_42_T_2 = io_out_42_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_42_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_22_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_6_REG_2; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_21; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_19; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_576 = 3'h1 == cntreg ? $signed(27'shfaa90a) : $signed(27'sh585859); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_577 = 3'h2 == cntreg ? $signed(27'sh2423916) : $signed(_GEN_576); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_578 = 3'h3 == cntreg ? $signed(27'sh177144e) : $signed(_GEN_577); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_50_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_22; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_242; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_243; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_244; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_245; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_246; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_247; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_248; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_249; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_250; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_251; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_252; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_22; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_595 = 3'h1 == twistmul_io_B_r_252 ? $signed(27'sh2388144) : $signed(27'sh26d2b41); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_596 = 3'h2 == twistmul_io_B_r_252 ? $signed(27'sh2162b38) : $signed(_GEN_595); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_597 = 3'h3 == twistmul_io_B_r_252 ? $signed(27'sh679298) : $signed(_GEN_596); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_135 = $signed(twistmul_22_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_22; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_50_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_50_T_2 = io_out_50_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_50_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_23_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_7_REG_2; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_22; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_20; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_603 = 3'h1 == cntreg ? $signed(27'sh230d83e) : $signed(27'sh1aecab5); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_604 = 3'h2 == cntreg ? $signed(27'sh2cdf10) : $signed(_GEN_603); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_605 = 3'h3 == cntreg ? $signed(27'sh139ad99) : $signed(_GEN_604); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_58_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_23; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_253; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_254; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_255; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_256; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_257; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_258; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_259; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_260; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_261; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_262; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_263; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_23; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_622 = 3'h1 == twistmul_io_B_r_263 ? $signed(27'sh94676) : $signed(27'sh156bf6a); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_623 = 3'h2 == twistmul_io_B_r_263 ? $signed(27'sh13aa91b) : $signed(_GEN_622); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_624 = 3'h3 == twistmul_io_B_r_263 ? $signed(27'sh100ef41) : $signed(_GEN_623); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_141 = $signed(twistmul_23_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_23; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_58_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_58_T_2 = io_out_58_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_58_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_24_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_0_REG_3; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_23; // @[src/main/scala/NTT.scala 169:46]
  reg [26:0] laternttbut_io_in_3_REG; // @[src/main/scala/NTT.scala 171:66]
  reg [26:0] twistmul_io_A_REG_24; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_264; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_265; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_266; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_267; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_268; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_269; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_270; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_271; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_272; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_273; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_274; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_24; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_641 = 3'h1 == twistmul_io_B_r_274 ? $signed(27'sh881f5d) : $signed(27'sh25972de); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_642 = 3'h2 == twistmul_io_B_r_274 ? $signed(27'sh134211f) : $signed(_GEN_641); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_643 = 3'h3 == twistmul_io_B_r_274 ? $signed(27'sh2397567) : $signed(_GEN_642); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_147 = $signed(twistmul_24_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_24; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_3_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_3_T_2 = io_out_3_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_3_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_25_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_1_REG_3; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_24; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_21; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_649 = 3'h1 == cntreg ? $signed(27'shfc7d3e) : $signed(27'shb799e); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_650 = 3'h2 == cntreg ? $signed(27'sh2f9487) : $signed(_GEN_649); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_651 = 3'h3 == cntreg ? $signed(27'shbe5f4f) : $signed(_GEN_650); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_11_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_25; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_275; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_276; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_277; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_278; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_279; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_280; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_281; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_282; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_283; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_284; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_285; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_25; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_668 = 3'h1 == twistmul_io_B_r_285 ? $signed(27'sh270a34d) : $signed(27'sh1b7e6e5); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_669 = 3'h2 == twistmul_io_B_r_285 ? $signed(27'sh1b1aae0) : $signed(_GEN_668); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_670 = 3'h3 == twistmul_io_B_r_285 ? $signed(27'sh29ceed) : $signed(_GEN_669); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_153 = $signed(twistmul_25_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_25; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_11_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_11_T_2 = io_out_11_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_11_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_26_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_2_REG_3; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_25; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_22; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_676 = 3'h1 == cntreg ? $signed(27'sh61a418) : $signed(27'sh585859); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_677 = 3'h2 == cntreg ? $signed(27'shedc03b) : $signed(_GEN_676); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_678 = 3'h3 == cntreg ? $signed(27'sh2423916) : $signed(_GEN_677); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_19_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_26; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_286; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_287; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_288; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_289; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_290; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_291; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_292; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_293; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_294; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_295; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_296; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_26; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_695 = 3'h1 == twistmul_io_B_r_296 ? $signed(27'sh316ca7) : $signed(27'shc8908e); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_696 = 3'h2 == twistmul_io_B_r_296 ? $signed(27'shb1943b) : $signed(_GEN_695); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_697 = 3'h3 == twistmul_io_B_r_296 ? $signed(27'she11332) : $signed(_GEN_696); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_159 = $signed(twistmul_26_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_26; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_19_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_19_T_2 = io_out_19_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_19_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_27_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_3_REG_3; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_26; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_23; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_703 = 3'h1 == cntreg ? $signed(27'sh66d422) : $signed(27'sh2b88cc); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_704 = 3'h2 == cntreg ? $signed(27'sh17a6042) : $signed(_GEN_703); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_705 = 3'h3 == cntreg ? $signed(27'sh121bbd6) : $signed(_GEN_704); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_27_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_27; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_297; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_298; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_299; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_300; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_301; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_302; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_303; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_304; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_305; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_306; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_307; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_27; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_722 = 3'h1 == twistmul_io_B_r_307 ? $signed(27'sh1963ed8) : $signed(27'shd86fb0); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_723 = 3'h2 == twistmul_io_B_r_307 ? $signed(27'sh17c6bbd) : $signed(_GEN_722); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_724 = 3'h3 == twistmul_io_B_r_307 ? $signed(27'sh18ef5ca) : $signed(_GEN_723); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_165 = $signed(twistmul_27_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_27; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_27_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_27_T_2 = io_out_27_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_27_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_28_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_4_REG_3; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_27; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_24; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_730 = 3'h1 == cntreg ? $signed(27'sh6b552f) : $signed(27'sh1c7df57); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_731 = 3'h2 == cntreg ? $signed(27'sh1aae04e) : $signed(_GEN_730); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_732 = 3'h3 == cntreg ? $signed(27'sh15cc0d) : $signed(_GEN_731); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_35_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_28; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_308; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_309; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_310; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_311; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_312; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_313; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_314; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_315; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_316; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_317; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_318; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_28; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_749 = 3'h1 == twistmul_io_B_r_318 ? $signed(27'sh41f072) : $signed(27'sh676a0f); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_750 = 3'h2 == twistmul_io_B_r_318 ? $signed(27'sh1d80554) : $signed(_GEN_749); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_751 = 3'h3 == twistmul_io_B_r_318 ? $signed(27'sh1d107c8) : $signed(_GEN_750); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_171 = $signed(twistmul_28_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_28; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_35_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_35_T_2 = io_out_35_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_35_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_29_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_5_REG_3; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_28; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_25; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_757 = 3'h1 == cntreg ? $signed(27'sh2239fe1) : $signed(27'sh172167a); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_758 = 3'h2 == cntreg ? $signed(27'shfc36a0) : $signed(_GEN_757); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_759 = 3'h3 == cntreg ? $signed(27'shafbb26) : $signed(_GEN_758); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_43_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_29; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_319; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_320; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_321; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_322; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_323; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_324; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_325; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_326; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_327; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_328; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_329; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_29; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_776 = 3'h1 == twistmul_io_B_r_329 ? $signed(27'sh1ba93fd) : $signed(27'shfcb499); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_777 = 3'h2 == twistmul_io_B_r_329 ? $signed(27'sh993159) : $signed(_GEN_776); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_778 = 3'h3 == twistmul_io_B_r_329 ? $signed(27'sh227dcad) : $signed(_GEN_777); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_177 = $signed(twistmul_29_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_29; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_43_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_43_T_2 = io_out_43_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_43_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_30_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_6_REG_3; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_29; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_26; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_784 = 3'h1 == cntreg ? $signed(27'sh256dc48) : $signed(27'sh964e76); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_785 = 3'h2 == cntreg ? $signed(27'sh1eba35f) : $signed(_GEN_784); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_786 = 3'h3 == cntreg ? $signed(27'sh1a32e9d) : $signed(_GEN_785); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_51_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_30; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_330; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_331; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_332; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_333; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_334; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_335; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_336; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_337; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_338; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_339; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_340; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_30; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_803 = 3'h1 == twistmul_io_B_r_340 ? $signed(27'sh22eb2fb) : $signed(27'sh882a06); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_804 = 3'h2 == twistmul_io_B_r_340 ? $signed(27'sh171441b) : $signed(_GEN_803); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_805 = 3'h3 == twistmul_io_B_r_340 ? $signed(27'sh912701) : $signed(_GEN_804); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_183 = $signed(twistmul_30_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_30; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_51_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_51_T_2 = io_out_51_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_51_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_31_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_7_REG_3; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_30; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_27; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_811 = 3'h1 == cntreg ? $signed(27'sh4f8a7b) : $signed(27'shc3e842); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_812 = 3'h2 == cntreg ? $signed(27'sh26ef122) : $signed(_GEN_811); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_813 = 3'h3 == cntreg ? $signed(27'sh2700867) : $signed(_GEN_812); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_59_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_31; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_341; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_342; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_343; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_344; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_345; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_346; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_347; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_348; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_349; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_350; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_351; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_31; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_830 = 3'h1 == twistmul_io_B_r_351 ? $signed(27'sh1cf840) : $signed(27'sh1b0d8a9); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_831 = 3'h2 == twistmul_io_B_r_351 ? $signed(27'sh1329a38) : $signed(_GEN_830); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_832 = 3'h3 == twistmul_io_B_r_351 ? $signed(27'sh19555f6) : $signed(_GEN_831); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_189 = $signed(twistmul_31_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_31; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_59_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_59_T_2 = io_out_59_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_59_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_32_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_0_REG_4; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] laternttbut_io_in_4_r; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] laternttbut_io_in_4_r_1; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] laternttbut_io_in_4_r_2; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] laternttbut_io_in_4_r_3; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] laternttbut_io_in_4_r_4; // @[src/main/scala/NTT.scala 166:72]
  reg [26:0] twistmul_io_A_REG_32; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_352; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_353; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_354; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_355; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_356; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_357; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_358; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_359; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_360; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_361; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_362; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_32; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_854 = 3'h1 == twistmul_io_B_r_362 ? $signed(27'shf85e8a) : $signed(27'sh10e54ba); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_855 = 3'h2 == twistmul_io_B_r_362 ? $signed(27'sh2631ffa) : $signed(_GEN_854); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_856 = 3'h3 == twistmul_io_B_r_362 ? $signed(27'sh12be4b6) : $signed(_GEN_855); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_195 = $signed(twistmul_32_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_32; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_4_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_4_T_2 = io_out_4_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_4_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_33_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_1_REG_4; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_31; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_28; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_862 = 3'h1 == cntreg ? $signed(27'sh23de979) : $signed(27'sh12c51ec); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_863 = 3'h2 == cntreg ? $signed(27'sh1842eb4) : $signed(_GEN_862); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_864 = 3'h3 == cntreg ? $signed(27'sh1c01dac) : $signed(_GEN_863); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_12_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_33; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_363; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_364; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_365; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_366; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_367; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_368; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_369; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_370; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_371; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_372; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_373; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_33; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_881 = 3'h1 == twistmul_io_B_r_373 ? $signed(27'shdb5d7b) : $signed(27'sh20487ad); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_882 = 3'h2 == twistmul_io_B_r_373 ? $signed(27'sh15da083) : $signed(_GEN_881); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_883 = 3'h3 == twistmul_io_B_r_373 ? $signed(27'sh2210bea) : $signed(_GEN_882); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_201 = $signed(twistmul_33_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_33; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_12_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_12_T_2 = io_out_12_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_12_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_34_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_2_REG_4; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_32; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_29; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_889 = 3'h1 == cntreg ? $signed(27'shf8b26c) : $signed(27'sh113999a); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_890 = 3'h2 == cntreg ? $signed(27'sh11ff587) : $signed(_GEN_889); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_891 = 3'h3 == cntreg ? $signed(27'sh1ac1505) : $signed(_GEN_890); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_20_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_34; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_374; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_375; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_376; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_377; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_378; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_379; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_380; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_381; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_382; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_383; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_384; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_34; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_908 = 3'h1 == twistmul_io_B_r_384 ? $signed(27'sh8ed3a9) : $signed(27'sh54ed60); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_909 = 3'h2 == twistmul_io_B_r_384 ? $signed(27'sh1b22b18) : $signed(_GEN_908); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_910 = 3'h3 == twistmul_io_B_r_384 ? $signed(27'sh1f51dcb) : $signed(_GEN_909); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_207 = $signed(twistmul_34_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_34; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_20_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_20_T_2 = io_out_20_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_20_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_35_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_3_REG_4; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_33; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_30; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_916 = 3'h1 == cntreg ? $signed(27'sh1129420) : $signed(27'sh2170107); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_917 = 3'h2 == cntreg ? $signed(27'sh11ed9f9) : $signed(_GEN_916); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_918 = 3'h3 == cntreg ? $signed(27'shef069b) : $signed(_GEN_917); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_28_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_35; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_385; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_386; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_387; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_388; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_389; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_390; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_391; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_392; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_393; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_394; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_395; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_35; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_935 = 3'h1 == twistmul_io_B_r_395 ? $signed(27'sh29cdf8) : $signed(27'sh194e4e6); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_936 = 3'h2 == twistmul_io_B_r_395 ? $signed(27'sh163eecf) : $signed(_GEN_935); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_937 = 3'h3 == twistmul_io_B_r_395 ? $signed(27'sh229b027) : $signed(_GEN_936); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_213 = $signed(twistmul_35_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_35; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_28_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_28_T_2 = io_out_28_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_28_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_36_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_4_REG_4; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_34; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_31; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_943 = 3'h1 == cntreg ? $signed(27'she3e178) : $signed(27'sh26084d6); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_944 = 3'h2 == cntreg ? $signed(27'shcf9079) : $signed(_GEN_943); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_945 = 3'h3 == cntreg ? $signed(27'sh81e266) : $signed(_GEN_944); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_36_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_36; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_396; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_397; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_398; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_399; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_400; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_401; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_402; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_403; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_404; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_405; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_406; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_36; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_962 = 3'h1 == twistmul_io_B_r_406 ? $signed(27'sh1b48ff0) : $signed(27'sh1fae0d1); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_963 = 3'h2 == twistmul_io_B_r_406 ? $signed(27'sh32ae72) : $signed(_GEN_962); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_964 = 3'h3 == twistmul_io_B_r_406 ? $signed(27'sh3945ff) : $signed(_GEN_963); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_219 = $signed(twistmul_36_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_36; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_36_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_36_T_2 = io_out_36_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_36_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_37_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_5_REG_4; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_35; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_32; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_970 = 3'h1 == cntreg ? $signed(27'sh1af5b01) : $signed(27'sh1df3258); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_971 = 3'h2 == cntreg ? $signed(27'sh225cd61) : $signed(_GEN_970); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_972 = 3'h3 == cntreg ? $signed(27'sh1d35d3e) : $signed(_GEN_971); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_44_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_37; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_407; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_408; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_409; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_410; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_411; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_412; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_413; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_414; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_415; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_416; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_417; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_37; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_989 = 3'h1 == twistmul_io_B_r_417 ? $signed(27'sh1b605c7) : $signed(27'sh1ca2faa); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_990 = 3'h2 == twistmul_io_B_r_417 ? $signed(27'sh20042fd) : $signed(_GEN_989); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_991 = 3'h3 == twistmul_io_B_r_417 ? $signed(27'sh1c43bce) : $signed(_GEN_990); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_225 = $signed(twistmul_37_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_37; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_44_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_44_T_2 = io_out_44_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_44_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_38_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_6_REG_4; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_36; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_33; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_997 = 3'h1 == cntreg ? $signed(27'sh1c6bfa2) : $signed(27'shd2bb43); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_998 = 3'h2 == cntreg ? $signed(27'sh107421b) : $signed(_GEN_997); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_999 = 3'h3 == cntreg ? $signed(27'sh4071e1) : $signed(_GEN_998); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_52_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_38; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_418; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_419; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_420; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_421; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_422; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_423; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_424; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_425; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_426; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_427; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_428; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_38; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1016 = 3'h1 == twistmul_io_B_r_428 ? $signed(27'sh11b84b7) : $signed(27'shd7a366); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1017 = 3'h2 == twistmul_io_B_r_428 ? $signed(27'sh48b95e) : $signed(_GEN_1016); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1018 = 3'h3 == twistmul_io_B_r_428 ? $signed(27'sh163410c) : $signed(_GEN_1017); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_231 = $signed(twistmul_38_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_38; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_52_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_52_T_2 = io_out_52_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_52_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_39_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_7_REG_4; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_37; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_34; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1024 = 3'h1 == cntreg ? $signed(27'sha59322) : $signed(27'sh447d6e); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1025 = 3'h2 == cntreg ? $signed(27'sh1361cb8) : $signed(_GEN_1024); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1026 = 3'h3 == cntreg ? $signed(27'sh8126eb) : $signed(_GEN_1025); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_60_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_39; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_429; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_430; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_431; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_432; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_433; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_434; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_435; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_436; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_437; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_438; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_439; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_39; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1043 = 3'h1 == twistmul_io_B_r_439 ? $signed(27'sh23fc9ad) : $signed(27'sh2289a33); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1044 = 3'h2 == twistmul_io_B_r_439 ? $signed(27'sh9ad73d) : $signed(_GEN_1043); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1045 = 3'h3 == twistmul_io_B_r_439 ? $signed(27'sh924726) : $signed(_GEN_1044); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_237 = $signed(twistmul_39_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_39; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_60_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_60_T_2 = io_out_60_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_60_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_40_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_0_REG_5; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_38; // @[src/main/scala/NTT.scala 169:46]
  reg [26:0] laternttbut_io_in_5_REG; // @[src/main/scala/NTT.scala 171:66]
  reg [26:0] twistmul_io_A_REG_40; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_440; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_441; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_442; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_443; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_444; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_445; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_446; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_447; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_448; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_449; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_450; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_40; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1062 = 3'h1 == twistmul_io_B_r_450 ? $signed(27'sh1fe6f58) : $signed(27'shbff798); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1063 = 3'h2 == twistmul_io_B_r_450 ? $signed(27'sh4a5cdc) : $signed(_GEN_1062); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1064 = 3'h3 == twistmul_io_B_r_450 ? $signed(27'sh88493a) : $signed(_GEN_1063); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_243 = $signed(twistmul_40_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_40; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_5_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_5_T_2 = io_out_5_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_5_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_41_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_1_REG_5; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_39; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_35; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1070 = 3'h1 == cntreg ? $signed(27'sh206c7f8) : $signed(27'sh186c4b9); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1071 = 3'h2 == cntreg ? $signed(27'shc3e842) : $signed(_GEN_1070); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1072 = 3'h3 == cntreg ? $signed(27'sha3131) : $signed(_GEN_1071); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_13_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_41; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_451; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_452; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_453; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_454; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_455; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_456; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_457; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_458; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_459; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_460; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_461; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_41; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1089 = 3'h1 == twistmul_io_B_r_461 ? $signed(27'sh2879ff) : $signed(27'sh2297161); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1090 = 3'h2 == twistmul_io_B_r_461 ? $signed(27'sh126a90c) : $signed(_GEN_1089); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1091 = 3'h3 == twistmul_io_B_r_461 ? $signed(27'shf66d48) : $signed(_GEN_1090); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_249 = $signed(twistmul_41_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_41; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_13_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_13_T_2 = io_out_13_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_13_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_42_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_2_REG_5; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_40; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_36; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1097 = 3'h1 == cntreg ? $signed(27'shfb8ee) : $signed(27'sh165bfbb); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1098 = 3'h2 == cntreg ? $signed(27'sh141282b) : $signed(_GEN_1097); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1099 = 3'h3 == cntreg ? $signed(27'sh654a93) : $signed(_GEN_1098); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_21_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_42; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_462; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_463; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_464; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_465; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_466; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_467; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_468; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_469; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_470; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_471; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_472; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_42; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1116 = 3'h1 == twistmul_io_B_r_472 ? $signed(27'sh23c7e1b) : $signed(27'sh23d2315); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1117 = 3'h2 == twistmul_io_B_r_472 ? $signed(27'shd08dda) : $signed(_GEN_1116); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1118 = 3'h3 == twistmul_io_B_r_472 ? $signed(27'sh2119e24) : $signed(_GEN_1117); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_255 = $signed(twistmul_42_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_42; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_21_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_21_T_2 = io_out_21_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_21_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_43_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_3_REG_5; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_41; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_37; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1124 = 3'h1 == cntreg ? $signed(27'sh269296b) : $signed(27'sh1b0643c); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1125 = 3'h2 == cntreg ? $signed(27'sh17ff6d4) : $signed(_GEN_1124); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1126 = 3'h3 == cntreg ? $signed(27'shd16a17) : $signed(_GEN_1125); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_29_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_43; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_473; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_474; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_475; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_476; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_477; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_478; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_479; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_480; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_481; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_482; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_483; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_43; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1143 = 3'h1 == twistmul_io_B_r_483 ? $signed(27'sh17f5187) : $signed(27'sh1761b05); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1144 = 3'h2 == twistmul_io_B_r_483 ? $signed(27'sh9feeea) : $signed(_GEN_1143); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1145 = 3'h3 == twistmul_io_B_r_483 ? $signed(27'sh419491) : $signed(_GEN_1144); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_261 = $signed(twistmul_43_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_43; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_29_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_29_T_2 = io_out_29_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_29_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_44_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_4_REG_5; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_42; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_38; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1151 = 3'h1 == cntreg ? $signed(27'sh1e62c24) : $signed(27'sh386a2a); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1152 = 3'h2 == cntreg ? $signed(27'shb2958) : $signed(_GEN_1151); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1153 = 3'h3 == cntreg ? $signed(27'sh1c6284a) : $signed(_GEN_1152); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_37_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_44; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_484; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_485; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_486; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_487; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_488; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_489; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_490; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_491; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_492; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_493; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_494; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_44; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1170 = 3'h1 == twistmul_io_B_r_494 ? $signed(27'sh5b7c6b) : $signed(27'sha02fae); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1171 = 3'h2 == twistmul_io_B_r_494 ? $signed(27'sh14886fa) : $signed(_GEN_1170); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1172 = 3'h3 == twistmul_io_B_r_494 ? $signed(27'sh10d5b74) : $signed(_GEN_1171); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_267 = $signed(twistmul_44_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_44; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_37_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_37_T_2 = io_out_37_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_37_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_45_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_5_REG_5; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_43; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_39; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1178 = 3'h1 == cntreg ? $signed(27'sh13a34d2) : $signed(27'sh21a8004); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1179 = 3'h2 == cntreg ? $signed(27'sh1c2a1) : $signed(_GEN_1178); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1180 = 3'h3 == cntreg ? $signed(27'sh1723e8b) : $signed(_GEN_1179); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_45_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_45; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_495; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_496; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_497; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_498; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_499; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_500; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_501; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_502; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_503; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_504; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_505; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_45; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1197 = 3'h1 == twistmul_io_B_r_505 ? $signed(27'sh1451a9f) : $signed(27'sh1d19d24); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1198 = 3'h2 == twistmul_io_B_r_505 ? $signed(27'sh1a7dfca) : $signed(_GEN_1197); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1199 = 3'h3 == twistmul_io_B_r_505 ? $signed(27'sh17001dc) : $signed(_GEN_1198); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_273 = $signed(twistmul_45_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_45; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_45_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_45_T_2 = io_out_45_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_45_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_46_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_6_REG_5; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_44; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_40; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1205 = 3'h1 == cntreg ? $signed(27'sh18c415b) : $signed(27'sh172167a); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1206 = 3'h2 == cntreg ? $signed(27'sh2cdf10) : $signed(_GEN_1205); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1207 = 3'h3 == cntreg ? $signed(27'sh16fd4be) : $signed(_GEN_1206); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_53_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_46; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_506; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_507; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_508; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_509; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_510; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_511; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_512; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_513; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_514; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_515; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_516; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_46; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1224 = 3'h1 == twistmul_io_B_r_516 ? $signed(27'sh1a673e7) : $signed(27'sh3009ed); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1225 = 3'h2 == twistmul_io_B_r_516 ? $signed(27'shfdbe58) : $signed(_GEN_1224); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1226 = 3'h3 == twistmul_io_B_r_516 ? $signed(27'sh1be9130) : $signed(_GEN_1225); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_279 = $signed(twistmul_46_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_46; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_53_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_53_T_2 = io_out_53_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_53_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_47_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_7_REG_5; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_45; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_41; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1232 = 3'h1 == cntreg ? $signed(27'sh11668ca) : $signed(27'sha920aa); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1233 = 3'h2 == cntreg ? $signed(27'sh478ff4) : $signed(_GEN_1232); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1234 = 3'h3 == cntreg ? $signed(27'sh1ce4164) : $signed(_GEN_1233); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_61_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_47; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_517; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_518; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_519; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_520; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_521; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_522; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_523; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_524; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_525; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_526; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_527; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_47; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1251 = 3'h1 == twistmul_io_B_r_527 ? $signed(27'sh1ffe056) : $signed(27'sh6391f7); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1252 = 3'h2 == twistmul_io_B_r_527 ? $signed(27'shb12c66) : $signed(_GEN_1251); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1253 = 3'h3 == twistmul_io_B_r_527 ? $signed(27'sh11dd9a0) : $signed(_GEN_1252); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_285 = $signed(twistmul_47_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_47; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_61_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_61_T_2 = io_out_61_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_61_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_48_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_0_REG_6; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_46; // @[src/main/scala/NTT.scala 169:46]
  reg [26:0] laternttbut_io_in_6_REG; // @[src/main/scala/NTT.scala 171:66]
  reg [26:0] twistmul_io_A_REG_48; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_528; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_529; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_530; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_531; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_532; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_533; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_534; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_535; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_536; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_537; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_538; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_48; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1270 = 3'h1 == twistmul_io_B_r_538 ? $signed(27'shd7d0e4) : $signed(27'sh311358); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1271 = 3'h2 == twistmul_io_B_r_538 ? $signed(27'sh1d36d35) : $signed(_GEN_1270); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1272 = 3'h3 == twistmul_io_B_r_538 ? $signed(27'sh2073ee6) : $signed(_GEN_1271); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_291 = $signed(twistmul_48_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_48; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_6_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_6_T_2 = io_out_6_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_6_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_49_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_1_REG_6; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_47; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_42; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1278 = 3'h1 == cntreg ? $signed(27'sh27b14c) : $signed(27'sh64e61e); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1279 = 3'h2 == cntreg ? $signed(27'sh21a8004) : $signed(_GEN_1278); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1280 = 3'h3 == cntreg ? $signed(27'sh1550b91) : $signed(_GEN_1279); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_14_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_49; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_539; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_540; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_541; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_542; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_543; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_544; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_545; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_546; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_547; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_548; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_549; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_49; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1297 = 3'h1 == twistmul_io_B_r_549 ? $signed(27'sh1f0e9b) : $signed(27'sh12c383); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1298 = 3'h2 == twistmul_io_B_r_549 ? $signed(27'sh212848b) : $signed(_GEN_1297); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1299 = 3'h3 == twistmul_io_B_r_549 ? $signed(27'sh15f9ea0) : $signed(_GEN_1298); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_297 = $signed(twistmul_49_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_49; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_14_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_14_T_2 = io_out_14_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_14_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_50_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_2_REG_6; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_48; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_43; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1305 = 3'h1 == cntreg ? $signed(27'sh35b2bb) : $signed(27'shb799e); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1306 = 3'h2 == cntreg ? $signed(27'shfc7d3e) : $signed(_GEN_1305); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1307 = 3'h3 == cntreg ? $signed(27'sh2125b01) : $signed(_GEN_1306); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_22_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_50; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_550; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_551; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_552; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_553; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_554; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_555; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_556; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_557; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_558; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_559; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_560; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_50; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1324 = 3'h1 == twistmul_io_B_r_560 ? $signed(27'sh26cc29c) : $signed(27'sh1799702); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1325 = 3'h2 == twistmul_io_B_r_560 ? $signed(27'sha74114) : $signed(_GEN_1324); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1326 = 3'h3 == twistmul_io_B_r_560 ? $signed(27'sh23f54eb) : $signed(_GEN_1325); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_303 = $signed(twistmul_50_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_50; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_22_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_22_T_2 = io_out_22_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_22_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_51_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_3_REG_6; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_49; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_44; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1332 = 3'h1 == cntreg ? $signed(27'sh478ff4) : $signed(27'sh14bfea2); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1333 = 3'h2 == cntreg ? $signed(27'sh18b3769) : $signed(_GEN_1332); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1334 = 3'h3 == cntreg ? $signed(27'sh20f5be9) : $signed(_GEN_1333); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_30_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_51; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_561; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_562; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_563; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_564; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_565; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_566; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_567; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_568; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_569; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_570; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_571; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_51; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1351 = 3'h1 == twistmul_io_B_r_571 ? $signed(27'sh277362) : $signed(27'sh1dccc0c); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1352 = 3'h2 == twistmul_io_B_r_571 ? $signed(27'sh221b1a9) : $signed(_GEN_1351); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1353 = 3'h3 == twistmul_io_B_r_571 ? $signed(27'sh81652f) : $signed(_GEN_1352); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_309 = $signed(twistmul_51_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_51; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_30_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_30_T_2 = io_out_30_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_30_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_52_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_4_REG_6; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_50; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_45; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1359 = 3'h1 == cntreg ? $signed(27'sh10304e2) : $signed(27'sh585859); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1360 = 3'h2 == cntreg ? $signed(27'sh61a418) : $signed(_GEN_1359); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1361 = 3'h3 == cntreg ? $signed(27'shfaa90a) : $signed(_GEN_1360); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_38_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_52; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_572; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_573; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_574; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_575; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_576; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_577; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_578; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_579; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_580; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_581; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_582; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_52; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1378 = 3'h1 == twistmul_io_B_r_582 ? $signed(27'sh1bc4a2) : $signed(27'sh12369f7); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1379 = 3'h2 == twistmul_io_B_r_582 ? $signed(27'sh158e5b3) : $signed(_GEN_1378); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1380 = 3'h3 == twistmul_io_B_r_582 ? $signed(27'sh2419ec6) : $signed(_GEN_1379); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_315 = $signed(twistmul_52_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_52; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_38_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_38_T_2 = io_out_38_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_38_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_53_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_5_REG_6; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_51; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_46; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1386 = 3'h1 == cntreg ? $signed(27'sh57cb6f) : $signed(27'sh1b0643c); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1387 = 3'h2 == cntreg ? $signed(27'sh1c3c15f) : $signed(_GEN_1386); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1388 = 3'h3 == cntreg ? $signed(27'sh14ed2dc) : $signed(_GEN_1387); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_46_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_53; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_583; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_584; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_585; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_586; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_587; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_588; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_589; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_590; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_591; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_592; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_593; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_53; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1405 = 3'h1 == twistmul_io_B_r_593 ? $signed(27'sh261de3f) : $signed(27'sh21935c1); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1406 = 3'h2 == twistmul_io_B_r_593 ? $signed(27'sh1378239) : $signed(_GEN_1405); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1407 = 3'h3 == twistmul_io_B_r_593 ? $signed(27'sh1036e11) : $signed(_GEN_1406); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_321 = $signed(twistmul_53_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_53; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_46_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_46_T_2 = io_out_46_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_46_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_54_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_6_REG_6; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_52; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_47; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1413 = 3'h1 == cntreg ? $signed(27'sh26082e6) : $signed(27'sh2b88cc); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1414 = 3'h2 == cntreg ? $signed(27'sh66d422) : $signed(_GEN_1413); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1415 = 3'h3 == cntreg ? $signed(27'sh23a6d4c) : $signed(_GEN_1414); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_54_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_54; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_594; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_595; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_596; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_597; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_598; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_599; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_600; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_601; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_602; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_603; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_604; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_54; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1432 = 3'h1 == twistmul_io_B_r_604 ? $signed(27'sh103dcd5) : $signed(27'sh12bdd1b); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1433 = 3'h2 == twistmul_io_B_r_604 ? $signed(27'shc612b1) : $signed(_GEN_1432); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1434 = 3'h3 == twistmul_io_B_r_604 ? $signed(27'sh1792404) : $signed(_GEN_1433); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_327 = $signed(twistmul_54_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_54; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_54_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_54_T_2 = io_out_54_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_54_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_55_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_7_REG_6; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_53; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_48; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1440 = 3'h1 == cntreg ? $signed(27'sh1b47bd0) : $signed(27'sh10b4046); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1441 = 3'h2 == cntreg ? $signed(27'sh1f79e5f) : $signed(_GEN_1440); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1442 = 3'h3 == cntreg ? $signed(27'sh2143fcf) : $signed(_GEN_1441); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_62_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_55; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_605; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_606; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_607; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_608; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_609; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_610; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_611; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_612; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_613; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_614; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_615; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_55; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1459 = 3'h1 == twistmul_io_B_r_615 ? $signed(27'shf6f94) : $signed(27'sh175e713); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1460 = 3'h2 == twistmul_io_B_r_615 ? $signed(27'sh3a94d4) : $signed(_GEN_1459); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1461 = 3'h3 == twistmul_io_B_r_615 ? $signed(27'sh26c6e2e) : $signed(_GEN_1460); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_333 = $signed(twistmul_55_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_55; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_62_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_62_T_2 = io_out_62_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_62_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_56_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_0_REG_7; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_54; // @[src/main/scala/NTT.scala 169:46]
  reg [26:0] laternttbut_io_in_7_REG; // @[src/main/scala/NTT.scala 171:66]
  reg [26:0] twistmul_io_A_REG_56; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_616; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_617; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_618; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_619; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_620; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_621; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_622; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_623; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_624; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_625; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_626; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_56; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1478 = 3'h1 == twistmul_io_B_r_626 ? $signed(27'shf5efe7) : $signed(27'sh11fdf51); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1479 = 3'h2 == twistmul_io_B_r_626 ? $signed(27'sh1dac972) : $signed(_GEN_1478); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1480 = 3'h3 == twistmul_io_B_r_626 ? $signed(27'shbd29df) : $signed(_GEN_1479); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_339 = $signed(twistmul_56_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_56; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_7_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_7_T_2 = io_out_7_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_7_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_57_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_1_REG_7; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_55; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_49; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1486 = 3'h1 == cntreg ? $signed(27'sh13efc1a) : $signed(27'sh1359276); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1487 = 3'h2 == cntreg ? $signed(27'sh1e6d2e8) : $signed(_GEN_1486); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1488 = 3'h3 == cntreg ? $signed(27'sh16f509e) : $signed(_GEN_1487); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_15_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_57; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_627; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_628; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_629; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_630; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_631; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_632; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_633; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_634; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_635; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_636; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_637; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_57; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1505 = 3'h1 == twistmul_io_B_r_637 ? $signed(27'sh1613371) : $signed(27'shd629ba); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1506 = 3'h2 == twistmul_io_B_r_637 ? $signed(27'sh264e8fc) : $signed(_GEN_1505); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1507 = 3'h3 == twistmul_io_B_r_637 ? $signed(27'sh26ccf87) : $signed(_GEN_1506); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_345 = $signed(twistmul_57_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_57; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_15_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_15_T_2 = io_out_15_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_15_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_58_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_2_REG_7; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_56; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_50; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1513 = 3'h1 == cntreg ? $signed(27'sh139b874) : $signed(27'sh1aecab5); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1514 = 3'h2 == cntreg ? $signed(27'sh12408ce) : $signed(_GEN_1513); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1515 = 3'h3 == cntreg ? $signed(27'sh1cc5a51) : $signed(_GEN_1514); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_23_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_58; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_638; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_639; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_640; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_641; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_642; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_643; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_644; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_645; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_646; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_647; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_648; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_58; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1532 = 3'h1 == twistmul_io_B_r_648 ? $signed(27'shffed2a) : $signed(27'sh1e8cf0b); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1533 = 3'h2 == twistmul_io_B_r_648 ? $signed(27'sh249f3e7) : $signed(_GEN_1532); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1534 = 3'h3 == twistmul_io_B_r_648 ? $signed(27'sh9c0d47) : $signed(_GEN_1533); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_351 = $signed(twistmul_58_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_58; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_23_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_23_T_2 = io_out_23_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_23_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_59_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_3_REG_7; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_57; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_51; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1540 = 3'h1 == cntreg ? $signed(27'sh20bb56e) : $signed(27'sh10b4046); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1541 = 3'h2 == cntreg ? $signed(27'sh162eb91) : $signed(_GEN_1540); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1542 = 3'h3 == cntreg ? $signed(27'sh23b4d46) : $signed(_GEN_1541); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_31_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_59; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_649; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_650; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_651; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_652; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_653; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_654; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_655; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_656; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_657; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_658; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_659; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_59; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1559 = 3'h1 == twistmul_io_B_r_659 ? $signed(27'sh1f09a3f) : $signed(27'sh1a88d53); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1560 = 3'h2 == twistmul_io_B_r_659 ? $signed(27'sh26e950) : $signed(_GEN_1559); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1561 = 3'h3 == twistmul_io_B_r_659 ? $signed(27'sh2421299) : $signed(_GEN_1560); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_357 = $signed(twistmul_59_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_59; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_31_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_31_T_2 = io_out_31_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_31_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_60_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_4_REG_7; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_58; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_52; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1567 = 3'h1 == cntreg ? $signed(27'sh177144e) : $signed(27'she805f1); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1568 = 3'h2 == cntreg ? $signed(27'sh2638a63) : $signed(_GEN_1567); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1569 = 3'h3 == cntreg ? $signed(27'sh1c26c3e) : $signed(_GEN_1568); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_39_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_60; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_660; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_661; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_662; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_663; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_664; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_665; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_666; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_667; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_668; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_669; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_670; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_60; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1586 = 3'h1 == twistmul_io_B_r_670 ? $signed(27'sh1797ad7) : $signed(27'sh752284); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1587 = 3'h2 == twistmul_io_B_r_670 ? $signed(27'sh71f0fe) : $signed(_GEN_1586); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1588 = 3'h3 == twistmul_io_B_r_670 ? $signed(27'sh25b4092) : $signed(_GEN_1587); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_363 = $signed(twistmul_60_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_60; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_39_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_39_T_2 = io_out_39_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_39_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_61_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_5_REG_7; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_59; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_53; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1594 = 3'h1 == cntreg ? $signed(27'sh13601) : $signed(27'sha920aa); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1595 = 3'h2 == cntreg ? $signed(27'sh4f2597) : $signed(_GEN_1594); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1596 = 3'h3 == cntreg ? $signed(27'sh1afd16d) : $signed(_GEN_1595); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_47_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_61; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_671; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_672; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_673; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_674; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_675; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_676; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_677; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_678; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_679; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_680; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_681; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_61; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1613 = 3'h1 == twistmul_io_B_r_681 ? $signed(27'sh8b0521) : $signed(27'sh25ede92); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1614 = 3'h2 == twistmul_io_B_r_681 ? $signed(27'sh1f47c85) : $signed(_GEN_1613); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1615 = 3'h3 == twistmul_io_B_r_681 ? $signed(27'sh231e9d6) : $signed(_GEN_1614); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_369 = $signed(twistmul_61_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_61; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_47_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_47_T_2 = io_out_47_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_47_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_62_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_6_REG_7; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_60; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_54; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1621 = 3'h1 == cntreg ? $signed(27'sh10bd82b) : $signed(27'shc3e842); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1622 = 3'h2 == cntreg ? $signed(27'sh19af439) : $signed(_GEN_1621); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1623 = 3'h3 == cntreg ? $signed(27'sh192f85d) : $signed(_GEN_1622); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_55_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_62; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_682; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_683; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_684; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_685; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_686; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_687; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_688; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_689; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_690; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_691; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_692; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_62; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1640 = 3'h1 == twistmul_io_B_r_692 ? $signed(27'shc3f03d) : $signed(27'sh176008e); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1641 = 3'h2 == twistmul_io_B_r_692 ? $signed(27'sh20f8871) : $signed(_GEN_1640); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1642 = 3'h3 == twistmul_io_B_r_692 ? $signed(27'sh12173e) : $signed(_GEN_1641); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_375 = $signed(twistmul_62_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_62; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_55_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_55_T_2 = io_out_55_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_55_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg [26:0] formernttbut_io_in_63_REG; // @[src/main/scala/NTT.scala 162:58]
  reg [26:0] lbuf_io_in_7_REG_7; // @[src/main/scala/NTT.scala 163:37]
  reg [26:0] twidlemul_io_A_REG_61; // @[src/main/scala/NTT.scala 175:42]
  reg [26:0] twidlemul_io_B_REG_55; // @[src/main/scala/NTT.scala 176:42]
  wire [26:0] _GEN_1648 = 3'h1 == cntreg ? $signed(27'sh8c1f72) : $signed(27'sh2cff05); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1649 = 3'h2 == cntreg ? $signed(27'sh20a2bdf) : $signed(_GEN_1648); // @[src/main/scala/NTT.scala 176:{42,42}]
  wire [26:0] _GEN_1650 = 3'h3 == cntreg ? $signed(27'sh176e70d) : $signed(_GEN_1649); // @[src/main/scala/NTT.scala 176:{42,42}]
  reg [26:0] laternttbut_io_in_63_REG; // @[src/main/scala/NTT.scala 177:62]
  reg [26:0] twistmul_io_A_REG_63; // @[src/main/scala/NTT.scala 180:37]
  reg [2:0] twistmul_io_B_r_693; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_694; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_695; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_696; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_697; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_698; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_699; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_700; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_701; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_702; // @[src/main/scala/NTT.scala 181:77]
  reg [2:0] twistmul_io_B_r_703; // @[src/main/scala/NTT.scala 181:77]
  reg [26:0] twistmul_io_B_REG_63; // @[src/main/scala/NTT.scala 181:37]
  wire [26:0] _GEN_1667 = 3'h1 == twistmul_io_B_r_703 ? $signed(27'sh1edecde) : $signed(27'sh16ef5fc); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1668 = 3'h2 == twistmul_io_B_r_703 ? $signed(27'sh156318f) : $signed(_GEN_1667); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _GEN_1669 = 3'h3 == twistmul_io_B_r_703 ? $signed(27'sh14f2620) : $signed(_GEN_1668); // @[src/main/scala/NTT.scala 181:{37,37}]
  wire [26:0] _posres_T_381 = $signed(twistmul_63_io_Y) + 27'sh2710001; // @[src/main/scala/NTT.scala 182:69]
  reg [26:0] posres_63; // @[src/main/scala/NTT.scala 182:33]
  reg [59:0] io_out_63_REG; // @[src/main/scala/NTT.scala 183:56]
  wire [59:0] _io_out_63_T_2 = io_out_63_REG + 60'h2000000; // @[src/main/scala/NTT.scala 183:105]
  reg [33:0] io_out_63_REG_1; // @[src/main/scala/NTT.scala 183:47]
  reg  io_validout_r; // @[src/main/scala/NTT.scala 187:33]
  wire  lbufvalid = lbuf_io_validout; // @[src/main/scala/NTT.scala 156:25 184:32]
  reg  io_validout_r_1; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_2; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_3; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_4; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_5; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_6; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_7; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_8; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_9; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_10; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_11; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_12; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_13; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_14; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_15; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_16; // @[src/main/scala/NTT.scala 187:33]
  reg  io_validout_r_17; // @[src/main/scala/NTT.scala 187:33]
  wire [2:0] _cntreg_T_1 = cntreg + 3'h1; // @[src/main/scala/NTT.scala 190:26]
  NTTradixButterflyUnit64 formernttbut ( // @[src/main/scala/NTT.scala 132:31]
    .clock(formernttbut_clock),
    .io_in_0(formernttbut_io_in_0),
    .io_in_1(formernttbut_io_in_1),
    .io_in_2(formernttbut_io_in_2),
    .io_in_3(formernttbut_io_in_3),
    .io_in_4(formernttbut_io_in_4),
    .io_in_5(formernttbut_io_in_5),
    .io_in_6(formernttbut_io_in_6),
    .io_in_7(formernttbut_io_in_7),
    .io_in_8(formernttbut_io_in_8),
    .io_in_9(formernttbut_io_in_9),
    .io_in_10(formernttbut_io_in_10),
    .io_in_11(formernttbut_io_in_11),
    .io_in_12(formernttbut_io_in_12),
    .io_in_13(formernttbut_io_in_13),
    .io_in_14(formernttbut_io_in_14),
    .io_in_15(formernttbut_io_in_15),
    .io_in_16(formernttbut_io_in_16),
    .io_in_17(formernttbut_io_in_17),
    .io_in_18(formernttbut_io_in_18),
    .io_in_19(formernttbut_io_in_19),
    .io_in_20(formernttbut_io_in_20),
    .io_in_21(formernttbut_io_in_21),
    .io_in_22(formernttbut_io_in_22),
    .io_in_23(formernttbut_io_in_23),
    .io_in_24(formernttbut_io_in_24),
    .io_in_25(formernttbut_io_in_25),
    .io_in_26(formernttbut_io_in_26),
    .io_in_27(formernttbut_io_in_27),
    .io_in_28(formernttbut_io_in_28),
    .io_in_29(formernttbut_io_in_29),
    .io_in_30(formernttbut_io_in_30),
    .io_in_31(formernttbut_io_in_31),
    .io_in_32(formernttbut_io_in_32),
    .io_in_33(formernttbut_io_in_33),
    .io_in_34(formernttbut_io_in_34),
    .io_in_35(formernttbut_io_in_35),
    .io_in_36(formernttbut_io_in_36),
    .io_in_37(formernttbut_io_in_37),
    .io_in_38(formernttbut_io_in_38),
    .io_in_39(formernttbut_io_in_39),
    .io_in_40(formernttbut_io_in_40),
    .io_in_41(formernttbut_io_in_41),
    .io_in_42(formernttbut_io_in_42),
    .io_in_43(formernttbut_io_in_43),
    .io_in_44(formernttbut_io_in_44),
    .io_in_45(formernttbut_io_in_45),
    .io_in_46(formernttbut_io_in_46),
    .io_in_47(formernttbut_io_in_47),
    .io_in_48(formernttbut_io_in_48),
    .io_in_49(formernttbut_io_in_49),
    .io_in_50(formernttbut_io_in_50),
    .io_in_51(formernttbut_io_in_51),
    .io_in_52(formernttbut_io_in_52),
    .io_in_53(formernttbut_io_in_53),
    .io_in_54(formernttbut_io_in_54),
    .io_in_55(formernttbut_io_in_55),
    .io_in_56(formernttbut_io_in_56),
    .io_in_57(formernttbut_io_in_57),
    .io_in_58(formernttbut_io_in_58),
    .io_in_59(formernttbut_io_in_59),
    .io_in_60(formernttbut_io_in_60),
    .io_in_61(formernttbut_io_in_61),
    .io_in_62(formernttbut_io_in_62),
    .io_in_63(formernttbut_io_in_63),
    .io_out_0(formernttbut_io_out_0),
    .io_out_1(formernttbut_io_out_1),
    .io_out_2(formernttbut_io_out_2),
    .io_out_3(formernttbut_io_out_3),
    .io_out_4(formernttbut_io_out_4),
    .io_out_5(formernttbut_io_out_5),
    .io_out_6(formernttbut_io_out_6),
    .io_out_7(formernttbut_io_out_7),
    .io_out_8(formernttbut_io_out_8),
    .io_out_9(formernttbut_io_out_9),
    .io_out_10(formernttbut_io_out_10),
    .io_out_11(formernttbut_io_out_11),
    .io_out_12(formernttbut_io_out_12),
    .io_out_13(formernttbut_io_out_13),
    .io_out_14(formernttbut_io_out_14),
    .io_out_15(formernttbut_io_out_15),
    .io_out_16(formernttbut_io_out_16),
    .io_out_17(formernttbut_io_out_17),
    .io_out_18(formernttbut_io_out_18),
    .io_out_19(formernttbut_io_out_19),
    .io_out_20(formernttbut_io_out_20),
    .io_out_21(formernttbut_io_out_21),
    .io_out_22(formernttbut_io_out_22),
    .io_out_23(formernttbut_io_out_23),
    .io_out_24(formernttbut_io_out_24),
    .io_out_25(formernttbut_io_out_25),
    .io_out_26(formernttbut_io_out_26),
    .io_out_27(formernttbut_io_out_27),
    .io_out_28(formernttbut_io_out_28),
    .io_out_29(formernttbut_io_out_29),
    .io_out_30(formernttbut_io_out_30),
    .io_out_31(formernttbut_io_out_31),
    .io_out_32(formernttbut_io_out_32),
    .io_out_33(formernttbut_io_out_33),
    .io_out_34(formernttbut_io_out_34),
    .io_out_35(formernttbut_io_out_35),
    .io_out_36(formernttbut_io_out_36),
    .io_out_37(formernttbut_io_out_37),
    .io_out_38(formernttbut_io_out_38),
    .io_out_39(formernttbut_io_out_39),
    .io_out_40(formernttbut_io_out_40),
    .io_out_41(formernttbut_io_out_41),
    .io_out_42(formernttbut_io_out_42),
    .io_out_43(formernttbut_io_out_43),
    .io_out_44(formernttbut_io_out_44),
    .io_out_45(formernttbut_io_out_45),
    .io_out_46(formernttbut_io_out_46),
    .io_out_47(formernttbut_io_out_47),
    .io_out_48(formernttbut_io_out_48),
    .io_out_49(formernttbut_io_out_49),
    .io_out_50(formernttbut_io_out_50),
    .io_out_51(formernttbut_io_out_51),
    .io_out_52(formernttbut_io_out_52),
    .io_out_53(formernttbut_io_out_53),
    .io_out_54(formernttbut_io_out_54),
    .io_out_55(formernttbut_io_out_55),
    .io_out_56(formernttbut_io_out_56),
    .io_out_57(formernttbut_io_out_57),
    .io_out_58(formernttbut_io_out_58),
    .io_out_59(formernttbut_io_out_59),
    .io_out_60(formernttbut_io_out_60),
    .io_out_61(formernttbut_io_out_61),
    .io_out_62(formernttbut_io_out_62),
    .io_out_63(formernttbut_io_out_63)
  );
  NTTradixButterflyUnitRadix8 laternttbut ( // @[src/main/scala/NTT.scala 133:29]
    .clock(laternttbut_clock),
    .io_in_0(laternttbut_io_in_0),
    .io_in_1(laternttbut_io_in_1),
    .io_in_2(laternttbut_io_in_2),
    .io_in_3(laternttbut_io_in_3),
    .io_in_4(laternttbut_io_in_4),
    .io_in_5(laternttbut_io_in_5),
    .io_in_6(laternttbut_io_in_6),
    .io_in_7(laternttbut_io_in_7),
    .io_in_8(laternttbut_io_in_8),
    .io_in_9(laternttbut_io_in_9),
    .io_in_10(laternttbut_io_in_10),
    .io_in_11(laternttbut_io_in_11),
    .io_in_12(laternttbut_io_in_12),
    .io_in_13(laternttbut_io_in_13),
    .io_in_14(laternttbut_io_in_14),
    .io_in_15(laternttbut_io_in_15),
    .io_in_16(laternttbut_io_in_16),
    .io_in_17(laternttbut_io_in_17),
    .io_in_18(laternttbut_io_in_18),
    .io_in_19(laternttbut_io_in_19),
    .io_in_20(laternttbut_io_in_20),
    .io_in_21(laternttbut_io_in_21),
    .io_in_22(laternttbut_io_in_22),
    .io_in_23(laternttbut_io_in_23),
    .io_in_24(laternttbut_io_in_24),
    .io_in_25(laternttbut_io_in_25),
    .io_in_26(laternttbut_io_in_26),
    .io_in_27(laternttbut_io_in_27),
    .io_in_28(laternttbut_io_in_28),
    .io_in_29(laternttbut_io_in_29),
    .io_in_30(laternttbut_io_in_30),
    .io_in_31(laternttbut_io_in_31),
    .io_in_32(laternttbut_io_in_32),
    .io_in_33(laternttbut_io_in_33),
    .io_in_34(laternttbut_io_in_34),
    .io_in_35(laternttbut_io_in_35),
    .io_in_36(laternttbut_io_in_36),
    .io_in_37(laternttbut_io_in_37),
    .io_in_38(laternttbut_io_in_38),
    .io_in_39(laternttbut_io_in_39),
    .io_in_40(laternttbut_io_in_40),
    .io_in_41(laternttbut_io_in_41),
    .io_in_42(laternttbut_io_in_42),
    .io_in_43(laternttbut_io_in_43),
    .io_in_44(laternttbut_io_in_44),
    .io_in_45(laternttbut_io_in_45),
    .io_in_46(laternttbut_io_in_46),
    .io_in_47(laternttbut_io_in_47),
    .io_in_48(laternttbut_io_in_48),
    .io_in_49(laternttbut_io_in_49),
    .io_in_50(laternttbut_io_in_50),
    .io_in_51(laternttbut_io_in_51),
    .io_in_52(laternttbut_io_in_52),
    .io_in_53(laternttbut_io_in_53),
    .io_in_54(laternttbut_io_in_54),
    .io_in_55(laternttbut_io_in_55),
    .io_in_56(laternttbut_io_in_56),
    .io_in_57(laternttbut_io_in_57),
    .io_in_58(laternttbut_io_in_58),
    .io_in_59(laternttbut_io_in_59),
    .io_in_60(laternttbut_io_in_60),
    .io_in_61(laternttbut_io_in_61),
    .io_in_62(laternttbut_io_in_62),
    .io_in_63(laternttbut_io_in_63),
    .io_out_0(laternttbut_io_out_0),
    .io_out_1(laternttbut_io_out_1),
    .io_out_2(laternttbut_io_out_2),
    .io_out_3(laternttbut_io_out_3),
    .io_out_4(laternttbut_io_out_4),
    .io_out_5(laternttbut_io_out_5),
    .io_out_6(laternttbut_io_out_6),
    .io_out_7(laternttbut_io_out_7),
    .io_out_8(laternttbut_io_out_8),
    .io_out_9(laternttbut_io_out_9),
    .io_out_10(laternttbut_io_out_10),
    .io_out_11(laternttbut_io_out_11),
    .io_out_12(laternttbut_io_out_12),
    .io_out_13(laternttbut_io_out_13),
    .io_out_14(laternttbut_io_out_14),
    .io_out_15(laternttbut_io_out_15),
    .io_out_16(laternttbut_io_out_16),
    .io_out_17(laternttbut_io_out_17),
    .io_out_18(laternttbut_io_out_18),
    .io_out_19(laternttbut_io_out_19),
    .io_out_20(laternttbut_io_out_20),
    .io_out_21(laternttbut_io_out_21),
    .io_out_22(laternttbut_io_out_22),
    .io_out_23(laternttbut_io_out_23),
    .io_out_24(laternttbut_io_out_24),
    .io_out_25(laternttbut_io_out_25),
    .io_out_26(laternttbut_io_out_26),
    .io_out_27(laternttbut_io_out_27),
    .io_out_28(laternttbut_io_out_28),
    .io_out_29(laternttbut_io_out_29),
    .io_out_30(laternttbut_io_out_30),
    .io_out_31(laternttbut_io_out_31),
    .io_out_32(laternttbut_io_out_32),
    .io_out_33(laternttbut_io_out_33),
    .io_out_34(laternttbut_io_out_34),
    .io_out_35(laternttbut_io_out_35),
    .io_out_36(laternttbut_io_out_36),
    .io_out_37(laternttbut_io_out_37),
    .io_out_38(laternttbut_io_out_38),
    .io_out_39(laternttbut_io_out_39),
    .io_out_40(laternttbut_io_out_40),
    .io_out_41(laternttbut_io_out_41),
    .io_out_42(laternttbut_io_out_42),
    .io_out_43(laternttbut_io_out_43),
    .io_out_44(laternttbut_io_out_44),
    .io_out_45(laternttbut_io_out_45),
    .io_out_46(laternttbut_io_out_46),
    .io_out_47(laternttbut_io_out_47),
    .io_out_48(laternttbut_io_out_48),
    .io_out_49(laternttbut_io_out_49),
    .io_out_50(laternttbut_io_out_50),
    .io_out_51(laternttbut_io_out_51),
    .io_out_52(laternttbut_io_out_52),
    .io_out_53(laternttbut_io_out_53),
    .io_out_54(laternttbut_io_out_54),
    .io_out_55(laternttbut_io_out_55),
    .io_out_56(laternttbut_io_out_56),
    .io_out_57(laternttbut_io_out_57),
    .io_out_58(laternttbut_io_out_58),
    .io_out_59(laternttbut_io_out_59),
    .io_out_60(laternttbut_io_out_60),
    .io_out_61(laternttbut_io_out_61),
    .io_out_62(laternttbut_io_out_62),
    .io_out_63(laternttbut_io_out_63)
  );
  DoubleLbuffer lbuf ( // @[src/main/scala/NTT.scala 159:26]
    .clock(lbuf_clock),
    .reset(lbuf_reset),
    .io_in_0(lbuf_io_in_0),
    .io_in_1(lbuf_io_in_1),
    .io_in_2(lbuf_io_in_2),
    .io_in_3(lbuf_io_in_3),
    .io_in_4(lbuf_io_in_4),
    .io_in_5(lbuf_io_in_5),
    .io_in_6(lbuf_io_in_6),
    .io_in_7(lbuf_io_in_7),
    .io_out_0(lbuf_io_out_0),
    .io_out_1(lbuf_io_out_1),
    .io_out_2(lbuf_io_out_2),
    .io_out_3(lbuf_io_out_3),
    .io_out_4(lbuf_io_out_4),
    .io_out_5(lbuf_io_out_5),
    .io_out_6(lbuf_io_out_6),
    .io_out_7(lbuf_io_out_7),
    .io_validin(lbuf_io_validin),
    .io_validout(lbuf_io_validout)
  );
  INTorusMULSREDC twistmul ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_clock),
    .io_A(twistmul_io_A),
    .io_B(twistmul_io_B),
    .io_Y(twistmul_io_Y)
  );
  INTorusMULSREDC twidlemul ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_clock),
    .io_A(twidlemul_io_A),
    .io_B(twidlemul_io_B),
    .io_Y(twidlemul_io_Y)
  );
  INTorusMULSREDC twistmul_1 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_1_clock),
    .io_A(twistmul_1_io_A),
    .io_B(twistmul_1_io_B),
    .io_Y(twistmul_1_io_Y)
  );
  INTorusMULSREDC twidlemul_1 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_1_clock),
    .io_A(twidlemul_1_io_A),
    .io_B(twidlemul_1_io_B),
    .io_Y(twidlemul_1_io_Y)
  );
  INTorusMULSREDC twistmul_2 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_2_clock),
    .io_A(twistmul_2_io_A),
    .io_B(twistmul_2_io_B),
    .io_Y(twistmul_2_io_Y)
  );
  INTorusMULSREDC twidlemul_2 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_2_clock),
    .io_A(twidlemul_2_io_A),
    .io_B(twidlemul_2_io_B),
    .io_Y(twidlemul_2_io_Y)
  );
  INTorusMULSREDC twistmul_3 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_3_clock),
    .io_A(twistmul_3_io_A),
    .io_B(twistmul_3_io_B),
    .io_Y(twistmul_3_io_Y)
  );
  INTorusMULSREDC twidlemul_3 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_3_clock),
    .io_A(twidlemul_3_io_A),
    .io_B(twidlemul_3_io_B),
    .io_Y(twidlemul_3_io_Y)
  );
  INTorusMULSREDC twistmul_4 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_4_clock),
    .io_A(twistmul_4_io_A),
    .io_B(twistmul_4_io_B),
    .io_Y(twistmul_4_io_Y)
  );
  INTorusMULSREDC twidlemul_4 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_4_clock),
    .io_A(twidlemul_4_io_A),
    .io_B(twidlemul_4_io_B),
    .io_Y(twidlemul_4_io_Y)
  );
  INTorusMULSREDC twistmul_5 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_5_clock),
    .io_A(twistmul_5_io_A),
    .io_B(twistmul_5_io_B),
    .io_Y(twistmul_5_io_Y)
  );
  INTorusMULSREDC twidlemul_5 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_5_clock),
    .io_A(twidlemul_5_io_A),
    .io_B(twidlemul_5_io_B),
    .io_Y(twidlemul_5_io_Y)
  );
  INTorusMULSREDC twistmul_6 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_6_clock),
    .io_A(twistmul_6_io_A),
    .io_B(twistmul_6_io_B),
    .io_Y(twistmul_6_io_Y)
  );
  INTorusMULSREDC twidlemul_6 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_6_clock),
    .io_A(twidlemul_6_io_A),
    .io_B(twidlemul_6_io_B),
    .io_Y(twidlemul_6_io_Y)
  );
  INTorusMULSREDC twistmul_7 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_7_clock),
    .io_A(twistmul_7_io_A),
    .io_B(twistmul_7_io_B),
    .io_Y(twistmul_7_io_Y)
  );
  DoubleLbuffer lbuf_1 ( // @[src/main/scala/NTT.scala 159:26]
    .clock(lbuf_1_clock),
    .reset(lbuf_1_reset),
    .io_in_0(lbuf_1_io_in_0),
    .io_in_1(lbuf_1_io_in_1),
    .io_in_2(lbuf_1_io_in_2),
    .io_in_3(lbuf_1_io_in_3),
    .io_in_4(lbuf_1_io_in_4),
    .io_in_5(lbuf_1_io_in_5),
    .io_in_6(lbuf_1_io_in_6),
    .io_in_7(lbuf_1_io_in_7),
    .io_out_0(lbuf_1_io_out_0),
    .io_out_1(lbuf_1_io_out_1),
    .io_out_2(lbuf_1_io_out_2),
    .io_out_3(lbuf_1_io_out_3),
    .io_out_4(lbuf_1_io_out_4),
    .io_out_5(lbuf_1_io_out_5),
    .io_out_6(lbuf_1_io_out_6),
    .io_out_7(lbuf_1_io_out_7),
    .io_validin(lbuf_1_io_validin),
    .io_validout(lbuf_1_io_validout)
  );
  INTorusMULSREDC twidlemul_7 ( // @[src/main/scala/NTT.scala 168:43]
    .clock(twidlemul_7_clock),
    .io_A(twidlemul_7_io_A),
    .io_B(twidlemul_7_io_B),
    .io_Y(twidlemul_7_io_Y)
  );
  INTorusMULSREDC twistmul_8 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_8_clock),
    .io_A(twistmul_8_io_A),
    .io_B(twistmul_8_io_B),
    .io_Y(twistmul_8_io_Y)
  );
  INTorusMULSREDC twidlemul_8 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_8_clock),
    .io_A(twidlemul_8_io_A),
    .io_B(twidlemul_8_io_B),
    .io_Y(twidlemul_8_io_Y)
  );
  INTorusMULSREDC twistmul_9 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_9_clock),
    .io_A(twistmul_9_io_A),
    .io_B(twistmul_9_io_B),
    .io_Y(twistmul_9_io_Y)
  );
  INTorusMULSREDC twidlemul_9 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_9_clock),
    .io_A(twidlemul_9_io_A),
    .io_B(twidlemul_9_io_B),
    .io_Y(twidlemul_9_io_Y)
  );
  INTorusMULSREDC twistmul_10 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_10_clock),
    .io_A(twistmul_10_io_A),
    .io_B(twistmul_10_io_B),
    .io_Y(twistmul_10_io_Y)
  );
  INTorusMULSREDC twidlemul_10 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_10_clock),
    .io_A(twidlemul_10_io_A),
    .io_B(twidlemul_10_io_B),
    .io_Y(twidlemul_10_io_Y)
  );
  INTorusMULSREDC twistmul_11 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_11_clock),
    .io_A(twistmul_11_io_A),
    .io_B(twistmul_11_io_B),
    .io_Y(twistmul_11_io_Y)
  );
  INTorusMULSREDC twidlemul_11 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_11_clock),
    .io_A(twidlemul_11_io_A),
    .io_B(twidlemul_11_io_B),
    .io_Y(twidlemul_11_io_Y)
  );
  INTorusMULSREDC twistmul_12 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_12_clock),
    .io_A(twistmul_12_io_A),
    .io_B(twistmul_12_io_B),
    .io_Y(twistmul_12_io_Y)
  );
  INTorusMULSREDC twidlemul_12 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_12_clock),
    .io_A(twidlemul_12_io_A),
    .io_B(twidlemul_12_io_B),
    .io_Y(twidlemul_12_io_Y)
  );
  INTorusMULSREDC twistmul_13 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_13_clock),
    .io_A(twistmul_13_io_A),
    .io_B(twistmul_13_io_B),
    .io_Y(twistmul_13_io_Y)
  );
  INTorusMULSREDC twidlemul_13 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_13_clock),
    .io_A(twidlemul_13_io_A),
    .io_B(twidlemul_13_io_B),
    .io_Y(twidlemul_13_io_Y)
  );
  INTorusMULSREDC twistmul_14 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_14_clock),
    .io_A(twistmul_14_io_A),
    .io_B(twistmul_14_io_B),
    .io_Y(twistmul_14_io_Y)
  );
  INTorusMULSREDC twidlemul_14 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_14_clock),
    .io_A(twidlemul_14_io_A),
    .io_B(twidlemul_14_io_B),
    .io_Y(twidlemul_14_io_Y)
  );
  INTorusMULSREDC twistmul_15 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_15_clock),
    .io_A(twistmul_15_io_A),
    .io_B(twistmul_15_io_B),
    .io_Y(twistmul_15_io_Y)
  );
  DoubleLbuffer lbuf_2 ( // @[src/main/scala/NTT.scala 159:26]
    .clock(lbuf_2_clock),
    .reset(lbuf_2_reset),
    .io_in_0(lbuf_2_io_in_0),
    .io_in_1(lbuf_2_io_in_1),
    .io_in_2(lbuf_2_io_in_2),
    .io_in_3(lbuf_2_io_in_3),
    .io_in_4(lbuf_2_io_in_4),
    .io_in_5(lbuf_2_io_in_5),
    .io_in_6(lbuf_2_io_in_6),
    .io_in_7(lbuf_2_io_in_7),
    .io_out_0(lbuf_2_io_out_0),
    .io_out_1(lbuf_2_io_out_1),
    .io_out_2(lbuf_2_io_out_2),
    .io_out_3(lbuf_2_io_out_3),
    .io_out_4(lbuf_2_io_out_4),
    .io_out_5(lbuf_2_io_out_5),
    .io_out_6(lbuf_2_io_out_6),
    .io_out_7(lbuf_2_io_out_7),
    .io_validin(lbuf_2_io_validin),
    .io_validout(lbuf_2_io_validout)
  );
  INTorusMULSREDC twidlemul_15 ( // @[src/main/scala/NTT.scala 168:43]
    .clock(twidlemul_15_clock),
    .io_A(twidlemul_15_io_A),
    .io_B(twidlemul_15_io_B),
    .io_Y(twidlemul_15_io_Y)
  );
  INTorusMULSREDC twistmul_16 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_16_clock),
    .io_A(twistmul_16_io_A),
    .io_B(twistmul_16_io_B),
    .io_Y(twistmul_16_io_Y)
  );
  INTorusMULSREDC twidlemul_16 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_16_clock),
    .io_A(twidlemul_16_io_A),
    .io_B(twidlemul_16_io_B),
    .io_Y(twidlemul_16_io_Y)
  );
  INTorusMULSREDC twistmul_17 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_17_clock),
    .io_A(twistmul_17_io_A),
    .io_B(twistmul_17_io_B),
    .io_Y(twistmul_17_io_Y)
  );
  INTorusMULSREDC twidlemul_17 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_17_clock),
    .io_A(twidlemul_17_io_A),
    .io_B(twidlemul_17_io_B),
    .io_Y(twidlemul_17_io_Y)
  );
  INTorusMULSREDC twistmul_18 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_18_clock),
    .io_A(twistmul_18_io_A),
    .io_B(twistmul_18_io_B),
    .io_Y(twistmul_18_io_Y)
  );
  INTorusMULSREDC twidlemul_18 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_18_clock),
    .io_A(twidlemul_18_io_A),
    .io_B(twidlemul_18_io_B),
    .io_Y(twidlemul_18_io_Y)
  );
  INTorusMULSREDC twistmul_19 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_19_clock),
    .io_A(twistmul_19_io_A),
    .io_B(twistmul_19_io_B),
    .io_Y(twistmul_19_io_Y)
  );
  INTorusMULSREDC twidlemul_19 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_19_clock),
    .io_A(twidlemul_19_io_A),
    .io_B(twidlemul_19_io_B),
    .io_Y(twidlemul_19_io_Y)
  );
  INTorusMULSREDC twistmul_20 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_20_clock),
    .io_A(twistmul_20_io_A),
    .io_B(twistmul_20_io_B),
    .io_Y(twistmul_20_io_Y)
  );
  INTorusMULSREDC twidlemul_20 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_20_clock),
    .io_A(twidlemul_20_io_A),
    .io_B(twidlemul_20_io_B),
    .io_Y(twidlemul_20_io_Y)
  );
  INTorusMULSREDC twistmul_21 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_21_clock),
    .io_A(twistmul_21_io_A),
    .io_B(twistmul_21_io_B),
    .io_Y(twistmul_21_io_Y)
  );
  INTorusMULSREDC twidlemul_21 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_21_clock),
    .io_A(twidlemul_21_io_A),
    .io_B(twidlemul_21_io_B),
    .io_Y(twidlemul_21_io_Y)
  );
  INTorusMULSREDC twistmul_22 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_22_clock),
    .io_A(twistmul_22_io_A),
    .io_B(twistmul_22_io_B),
    .io_Y(twistmul_22_io_Y)
  );
  INTorusMULSREDC twidlemul_22 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_22_clock),
    .io_A(twidlemul_22_io_A),
    .io_B(twidlemul_22_io_B),
    .io_Y(twidlemul_22_io_Y)
  );
  INTorusMULSREDC twistmul_23 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_23_clock),
    .io_A(twistmul_23_io_A),
    .io_B(twistmul_23_io_B),
    .io_Y(twistmul_23_io_Y)
  );
  DoubleLbuffer lbuf_3 ( // @[src/main/scala/NTT.scala 159:26]
    .clock(lbuf_3_clock),
    .reset(lbuf_3_reset),
    .io_in_0(lbuf_3_io_in_0),
    .io_in_1(lbuf_3_io_in_1),
    .io_in_2(lbuf_3_io_in_2),
    .io_in_3(lbuf_3_io_in_3),
    .io_in_4(lbuf_3_io_in_4),
    .io_in_5(lbuf_3_io_in_5),
    .io_in_6(lbuf_3_io_in_6),
    .io_in_7(lbuf_3_io_in_7),
    .io_out_0(lbuf_3_io_out_0),
    .io_out_1(lbuf_3_io_out_1),
    .io_out_2(lbuf_3_io_out_2),
    .io_out_3(lbuf_3_io_out_3),
    .io_out_4(lbuf_3_io_out_4),
    .io_out_5(lbuf_3_io_out_5),
    .io_out_6(lbuf_3_io_out_6),
    .io_out_7(lbuf_3_io_out_7),
    .io_validin(lbuf_3_io_validin),
    .io_validout(lbuf_3_io_validout)
  );
  INTorusMULSREDC twidlemul_23 ( // @[src/main/scala/NTT.scala 168:43]
    .clock(twidlemul_23_clock),
    .io_A(twidlemul_23_io_A),
    .io_B(twidlemul_23_io_B),
    .io_Y(twidlemul_23_io_Y)
  );
  INTorusMULSREDC twistmul_24 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_24_clock),
    .io_A(twistmul_24_io_A),
    .io_B(twistmul_24_io_B),
    .io_Y(twistmul_24_io_Y)
  );
  INTorusMULSREDC twidlemul_24 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_24_clock),
    .io_A(twidlemul_24_io_A),
    .io_B(twidlemul_24_io_B),
    .io_Y(twidlemul_24_io_Y)
  );
  INTorusMULSREDC twistmul_25 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_25_clock),
    .io_A(twistmul_25_io_A),
    .io_B(twistmul_25_io_B),
    .io_Y(twistmul_25_io_Y)
  );
  INTorusMULSREDC twidlemul_25 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_25_clock),
    .io_A(twidlemul_25_io_A),
    .io_B(twidlemul_25_io_B),
    .io_Y(twidlemul_25_io_Y)
  );
  INTorusMULSREDC twistmul_26 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_26_clock),
    .io_A(twistmul_26_io_A),
    .io_B(twistmul_26_io_B),
    .io_Y(twistmul_26_io_Y)
  );
  INTorusMULSREDC twidlemul_26 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_26_clock),
    .io_A(twidlemul_26_io_A),
    .io_B(twidlemul_26_io_B),
    .io_Y(twidlemul_26_io_Y)
  );
  INTorusMULSREDC twistmul_27 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_27_clock),
    .io_A(twistmul_27_io_A),
    .io_B(twistmul_27_io_B),
    .io_Y(twistmul_27_io_Y)
  );
  INTorusMULSREDC twidlemul_27 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_27_clock),
    .io_A(twidlemul_27_io_A),
    .io_B(twidlemul_27_io_B),
    .io_Y(twidlemul_27_io_Y)
  );
  INTorusMULSREDC twistmul_28 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_28_clock),
    .io_A(twistmul_28_io_A),
    .io_B(twistmul_28_io_B),
    .io_Y(twistmul_28_io_Y)
  );
  INTorusMULSREDC twidlemul_28 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_28_clock),
    .io_A(twidlemul_28_io_A),
    .io_B(twidlemul_28_io_B),
    .io_Y(twidlemul_28_io_Y)
  );
  INTorusMULSREDC twistmul_29 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_29_clock),
    .io_A(twistmul_29_io_A),
    .io_B(twistmul_29_io_B),
    .io_Y(twistmul_29_io_Y)
  );
  INTorusMULSREDC twidlemul_29 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_29_clock),
    .io_A(twidlemul_29_io_A),
    .io_B(twidlemul_29_io_B),
    .io_Y(twidlemul_29_io_Y)
  );
  INTorusMULSREDC twistmul_30 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_30_clock),
    .io_A(twistmul_30_io_A),
    .io_B(twistmul_30_io_B),
    .io_Y(twistmul_30_io_Y)
  );
  INTorusMULSREDC twidlemul_30 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_30_clock),
    .io_A(twidlemul_30_io_A),
    .io_B(twidlemul_30_io_B),
    .io_Y(twidlemul_30_io_Y)
  );
  INTorusMULSREDC twistmul_31 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_31_clock),
    .io_A(twistmul_31_io_A),
    .io_B(twistmul_31_io_B),
    .io_Y(twistmul_31_io_Y)
  );
  DoubleLbuffer lbuf_4 ( // @[src/main/scala/NTT.scala 159:26]
    .clock(lbuf_4_clock),
    .reset(lbuf_4_reset),
    .io_in_0(lbuf_4_io_in_0),
    .io_in_1(lbuf_4_io_in_1),
    .io_in_2(lbuf_4_io_in_2),
    .io_in_3(lbuf_4_io_in_3),
    .io_in_4(lbuf_4_io_in_4),
    .io_in_5(lbuf_4_io_in_5),
    .io_in_6(lbuf_4_io_in_6),
    .io_in_7(lbuf_4_io_in_7),
    .io_out_0(lbuf_4_io_out_0),
    .io_out_1(lbuf_4_io_out_1),
    .io_out_2(lbuf_4_io_out_2),
    .io_out_3(lbuf_4_io_out_3),
    .io_out_4(lbuf_4_io_out_4),
    .io_out_5(lbuf_4_io_out_5),
    .io_out_6(lbuf_4_io_out_6),
    .io_out_7(lbuf_4_io_out_7),
    .io_validin(lbuf_4_io_validin),
    .io_validout(lbuf_4_io_validout)
  );
  INTorusMULSREDC twistmul_32 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_32_clock),
    .io_A(twistmul_32_io_A),
    .io_B(twistmul_32_io_B),
    .io_Y(twistmul_32_io_Y)
  );
  INTorusMULSREDC twidlemul_31 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_31_clock),
    .io_A(twidlemul_31_io_A),
    .io_B(twidlemul_31_io_B),
    .io_Y(twidlemul_31_io_Y)
  );
  INTorusMULSREDC twistmul_33 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_33_clock),
    .io_A(twistmul_33_io_A),
    .io_B(twistmul_33_io_B),
    .io_Y(twistmul_33_io_Y)
  );
  INTorusMULSREDC twidlemul_32 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_32_clock),
    .io_A(twidlemul_32_io_A),
    .io_B(twidlemul_32_io_B),
    .io_Y(twidlemul_32_io_Y)
  );
  INTorusMULSREDC twistmul_34 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_34_clock),
    .io_A(twistmul_34_io_A),
    .io_B(twistmul_34_io_B),
    .io_Y(twistmul_34_io_Y)
  );
  INTorusMULSREDC twidlemul_33 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_33_clock),
    .io_A(twidlemul_33_io_A),
    .io_B(twidlemul_33_io_B),
    .io_Y(twidlemul_33_io_Y)
  );
  INTorusMULSREDC twistmul_35 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_35_clock),
    .io_A(twistmul_35_io_A),
    .io_B(twistmul_35_io_B),
    .io_Y(twistmul_35_io_Y)
  );
  INTorusMULSREDC twidlemul_34 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_34_clock),
    .io_A(twidlemul_34_io_A),
    .io_B(twidlemul_34_io_B),
    .io_Y(twidlemul_34_io_Y)
  );
  INTorusMULSREDC twistmul_36 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_36_clock),
    .io_A(twistmul_36_io_A),
    .io_B(twistmul_36_io_B),
    .io_Y(twistmul_36_io_Y)
  );
  INTorusMULSREDC twidlemul_35 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_35_clock),
    .io_A(twidlemul_35_io_A),
    .io_B(twidlemul_35_io_B),
    .io_Y(twidlemul_35_io_Y)
  );
  INTorusMULSREDC twistmul_37 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_37_clock),
    .io_A(twistmul_37_io_A),
    .io_B(twistmul_37_io_B),
    .io_Y(twistmul_37_io_Y)
  );
  INTorusMULSREDC twidlemul_36 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_36_clock),
    .io_A(twidlemul_36_io_A),
    .io_B(twidlemul_36_io_B),
    .io_Y(twidlemul_36_io_Y)
  );
  INTorusMULSREDC twistmul_38 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_38_clock),
    .io_A(twistmul_38_io_A),
    .io_B(twistmul_38_io_B),
    .io_Y(twistmul_38_io_Y)
  );
  INTorusMULSREDC twidlemul_37 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_37_clock),
    .io_A(twidlemul_37_io_A),
    .io_B(twidlemul_37_io_B),
    .io_Y(twidlemul_37_io_Y)
  );
  INTorusMULSREDC twistmul_39 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_39_clock),
    .io_A(twistmul_39_io_A),
    .io_B(twistmul_39_io_B),
    .io_Y(twistmul_39_io_Y)
  );
  DoubleLbuffer lbuf_5 ( // @[src/main/scala/NTT.scala 159:26]
    .clock(lbuf_5_clock),
    .reset(lbuf_5_reset),
    .io_in_0(lbuf_5_io_in_0),
    .io_in_1(lbuf_5_io_in_1),
    .io_in_2(lbuf_5_io_in_2),
    .io_in_3(lbuf_5_io_in_3),
    .io_in_4(lbuf_5_io_in_4),
    .io_in_5(lbuf_5_io_in_5),
    .io_in_6(lbuf_5_io_in_6),
    .io_in_7(lbuf_5_io_in_7),
    .io_out_0(lbuf_5_io_out_0),
    .io_out_1(lbuf_5_io_out_1),
    .io_out_2(lbuf_5_io_out_2),
    .io_out_3(lbuf_5_io_out_3),
    .io_out_4(lbuf_5_io_out_4),
    .io_out_5(lbuf_5_io_out_5),
    .io_out_6(lbuf_5_io_out_6),
    .io_out_7(lbuf_5_io_out_7),
    .io_validin(lbuf_5_io_validin),
    .io_validout(lbuf_5_io_validout)
  );
  INTorusMULSREDC twidlemul_38 ( // @[src/main/scala/NTT.scala 168:43]
    .clock(twidlemul_38_clock),
    .io_A(twidlemul_38_io_A),
    .io_B(twidlemul_38_io_B),
    .io_Y(twidlemul_38_io_Y)
  );
  INTorusMULSREDC twistmul_40 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_40_clock),
    .io_A(twistmul_40_io_A),
    .io_B(twistmul_40_io_B),
    .io_Y(twistmul_40_io_Y)
  );
  INTorusMULSREDC twidlemul_39 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_39_clock),
    .io_A(twidlemul_39_io_A),
    .io_B(twidlemul_39_io_B),
    .io_Y(twidlemul_39_io_Y)
  );
  INTorusMULSREDC twistmul_41 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_41_clock),
    .io_A(twistmul_41_io_A),
    .io_B(twistmul_41_io_B),
    .io_Y(twistmul_41_io_Y)
  );
  INTorusMULSREDC twidlemul_40 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_40_clock),
    .io_A(twidlemul_40_io_A),
    .io_B(twidlemul_40_io_B),
    .io_Y(twidlemul_40_io_Y)
  );
  INTorusMULSREDC twistmul_42 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_42_clock),
    .io_A(twistmul_42_io_A),
    .io_B(twistmul_42_io_B),
    .io_Y(twistmul_42_io_Y)
  );
  INTorusMULSREDC twidlemul_41 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_41_clock),
    .io_A(twidlemul_41_io_A),
    .io_B(twidlemul_41_io_B),
    .io_Y(twidlemul_41_io_Y)
  );
  INTorusMULSREDC twistmul_43 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_43_clock),
    .io_A(twistmul_43_io_A),
    .io_B(twistmul_43_io_B),
    .io_Y(twistmul_43_io_Y)
  );
  INTorusMULSREDC twidlemul_42 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_42_clock),
    .io_A(twidlemul_42_io_A),
    .io_B(twidlemul_42_io_B),
    .io_Y(twidlemul_42_io_Y)
  );
  INTorusMULSREDC twistmul_44 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_44_clock),
    .io_A(twistmul_44_io_A),
    .io_B(twistmul_44_io_B),
    .io_Y(twistmul_44_io_Y)
  );
  INTorusMULSREDC twidlemul_43 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_43_clock),
    .io_A(twidlemul_43_io_A),
    .io_B(twidlemul_43_io_B),
    .io_Y(twidlemul_43_io_Y)
  );
  INTorusMULSREDC twistmul_45 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_45_clock),
    .io_A(twistmul_45_io_A),
    .io_B(twistmul_45_io_B),
    .io_Y(twistmul_45_io_Y)
  );
  INTorusMULSREDC twidlemul_44 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_44_clock),
    .io_A(twidlemul_44_io_A),
    .io_B(twidlemul_44_io_B),
    .io_Y(twidlemul_44_io_Y)
  );
  INTorusMULSREDC twistmul_46 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_46_clock),
    .io_A(twistmul_46_io_A),
    .io_B(twistmul_46_io_B),
    .io_Y(twistmul_46_io_Y)
  );
  INTorusMULSREDC twidlemul_45 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_45_clock),
    .io_A(twidlemul_45_io_A),
    .io_B(twidlemul_45_io_B),
    .io_Y(twidlemul_45_io_Y)
  );
  INTorusMULSREDC twistmul_47 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_47_clock),
    .io_A(twistmul_47_io_A),
    .io_B(twistmul_47_io_B),
    .io_Y(twistmul_47_io_Y)
  );
  DoubleLbuffer lbuf_6 ( // @[src/main/scala/NTT.scala 159:26]
    .clock(lbuf_6_clock),
    .reset(lbuf_6_reset),
    .io_in_0(lbuf_6_io_in_0),
    .io_in_1(lbuf_6_io_in_1),
    .io_in_2(lbuf_6_io_in_2),
    .io_in_3(lbuf_6_io_in_3),
    .io_in_4(lbuf_6_io_in_4),
    .io_in_5(lbuf_6_io_in_5),
    .io_in_6(lbuf_6_io_in_6),
    .io_in_7(lbuf_6_io_in_7),
    .io_out_0(lbuf_6_io_out_0),
    .io_out_1(lbuf_6_io_out_1),
    .io_out_2(lbuf_6_io_out_2),
    .io_out_3(lbuf_6_io_out_3),
    .io_out_4(lbuf_6_io_out_4),
    .io_out_5(lbuf_6_io_out_5),
    .io_out_6(lbuf_6_io_out_6),
    .io_out_7(lbuf_6_io_out_7),
    .io_validin(lbuf_6_io_validin),
    .io_validout(lbuf_6_io_validout)
  );
  INTorusMULSREDC twidlemul_46 ( // @[src/main/scala/NTT.scala 168:43]
    .clock(twidlemul_46_clock),
    .io_A(twidlemul_46_io_A),
    .io_B(twidlemul_46_io_B),
    .io_Y(twidlemul_46_io_Y)
  );
  INTorusMULSREDC twistmul_48 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_48_clock),
    .io_A(twistmul_48_io_A),
    .io_B(twistmul_48_io_B),
    .io_Y(twistmul_48_io_Y)
  );
  INTorusMULSREDC twidlemul_47 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_47_clock),
    .io_A(twidlemul_47_io_A),
    .io_B(twidlemul_47_io_B),
    .io_Y(twidlemul_47_io_Y)
  );
  INTorusMULSREDC twistmul_49 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_49_clock),
    .io_A(twistmul_49_io_A),
    .io_B(twistmul_49_io_B),
    .io_Y(twistmul_49_io_Y)
  );
  INTorusMULSREDC twidlemul_48 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_48_clock),
    .io_A(twidlemul_48_io_A),
    .io_B(twidlemul_48_io_B),
    .io_Y(twidlemul_48_io_Y)
  );
  INTorusMULSREDC twistmul_50 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_50_clock),
    .io_A(twistmul_50_io_A),
    .io_B(twistmul_50_io_B),
    .io_Y(twistmul_50_io_Y)
  );
  INTorusMULSREDC twidlemul_49 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_49_clock),
    .io_A(twidlemul_49_io_A),
    .io_B(twidlemul_49_io_B),
    .io_Y(twidlemul_49_io_Y)
  );
  INTorusMULSREDC twistmul_51 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_51_clock),
    .io_A(twistmul_51_io_A),
    .io_B(twistmul_51_io_B),
    .io_Y(twistmul_51_io_Y)
  );
  INTorusMULSREDC twidlemul_50 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_50_clock),
    .io_A(twidlemul_50_io_A),
    .io_B(twidlemul_50_io_B),
    .io_Y(twidlemul_50_io_Y)
  );
  INTorusMULSREDC twistmul_52 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_52_clock),
    .io_A(twistmul_52_io_A),
    .io_B(twistmul_52_io_B),
    .io_Y(twistmul_52_io_Y)
  );
  INTorusMULSREDC twidlemul_51 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_51_clock),
    .io_A(twidlemul_51_io_A),
    .io_B(twidlemul_51_io_B),
    .io_Y(twidlemul_51_io_Y)
  );
  INTorusMULSREDC twistmul_53 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_53_clock),
    .io_A(twistmul_53_io_A),
    .io_B(twistmul_53_io_B),
    .io_Y(twistmul_53_io_Y)
  );
  INTorusMULSREDC twidlemul_52 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_52_clock),
    .io_A(twidlemul_52_io_A),
    .io_B(twidlemul_52_io_B),
    .io_Y(twidlemul_52_io_Y)
  );
  INTorusMULSREDC twistmul_54 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_54_clock),
    .io_A(twistmul_54_io_A),
    .io_B(twistmul_54_io_B),
    .io_Y(twistmul_54_io_Y)
  );
  INTorusMULSREDC twidlemul_53 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_53_clock),
    .io_A(twidlemul_53_io_A),
    .io_B(twidlemul_53_io_B),
    .io_Y(twidlemul_53_io_Y)
  );
  INTorusMULSREDC twistmul_55 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_55_clock),
    .io_A(twistmul_55_io_A),
    .io_B(twistmul_55_io_B),
    .io_Y(twistmul_55_io_Y)
  );
  DoubleLbuffer lbuf_7 ( // @[src/main/scala/NTT.scala 159:26]
    .clock(lbuf_7_clock),
    .reset(lbuf_7_reset),
    .io_in_0(lbuf_7_io_in_0),
    .io_in_1(lbuf_7_io_in_1),
    .io_in_2(lbuf_7_io_in_2),
    .io_in_3(lbuf_7_io_in_3),
    .io_in_4(lbuf_7_io_in_4),
    .io_in_5(lbuf_7_io_in_5),
    .io_in_6(lbuf_7_io_in_6),
    .io_in_7(lbuf_7_io_in_7),
    .io_out_0(lbuf_7_io_out_0),
    .io_out_1(lbuf_7_io_out_1),
    .io_out_2(lbuf_7_io_out_2),
    .io_out_3(lbuf_7_io_out_3),
    .io_out_4(lbuf_7_io_out_4),
    .io_out_5(lbuf_7_io_out_5),
    .io_out_6(lbuf_7_io_out_6),
    .io_out_7(lbuf_7_io_out_7),
    .io_validin(lbuf_7_io_validin),
    .io_validout(lbuf_7_io_validout)
  );
  INTorusMULSREDC twidlemul_54 ( // @[src/main/scala/NTT.scala 168:43]
    .clock(twidlemul_54_clock),
    .io_A(twidlemul_54_io_A),
    .io_B(twidlemul_54_io_B),
    .io_Y(twidlemul_54_io_Y)
  );
  INTorusMULSREDC twistmul_56 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_56_clock),
    .io_A(twistmul_56_io_A),
    .io_B(twistmul_56_io_B),
    .io_Y(twistmul_56_io_Y)
  );
  INTorusMULSREDC twidlemul_55 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_55_clock),
    .io_A(twidlemul_55_io_A),
    .io_B(twidlemul_55_io_B),
    .io_Y(twidlemul_55_io_Y)
  );
  INTorusMULSREDC twistmul_57 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_57_clock),
    .io_A(twistmul_57_io_A),
    .io_B(twistmul_57_io_B),
    .io_Y(twistmul_57_io_Y)
  );
  INTorusMULSREDC twidlemul_56 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_56_clock),
    .io_A(twidlemul_56_io_A),
    .io_B(twidlemul_56_io_B),
    .io_Y(twidlemul_56_io_Y)
  );
  INTorusMULSREDC twistmul_58 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_58_clock),
    .io_A(twistmul_58_io_A),
    .io_B(twistmul_58_io_B),
    .io_Y(twistmul_58_io_Y)
  );
  INTorusMULSREDC twidlemul_57 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_57_clock),
    .io_A(twidlemul_57_io_A),
    .io_B(twidlemul_57_io_B),
    .io_Y(twidlemul_57_io_Y)
  );
  INTorusMULSREDC twistmul_59 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_59_clock),
    .io_A(twistmul_59_io_A),
    .io_B(twistmul_59_io_B),
    .io_Y(twistmul_59_io_Y)
  );
  INTorusMULSREDC twidlemul_58 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_58_clock),
    .io_A(twidlemul_58_io_A),
    .io_B(twidlemul_58_io_B),
    .io_Y(twidlemul_58_io_Y)
  );
  INTorusMULSREDC twistmul_60 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_60_clock),
    .io_A(twistmul_60_io_A),
    .io_B(twistmul_60_io_B),
    .io_Y(twistmul_60_io_Y)
  );
  INTorusMULSREDC twidlemul_59 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_59_clock),
    .io_A(twidlemul_59_io_A),
    .io_B(twidlemul_59_io_B),
    .io_Y(twidlemul_59_io_Y)
  );
  INTorusMULSREDC twistmul_61 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_61_clock),
    .io_A(twistmul_61_io_A),
    .io_B(twistmul_61_io_B),
    .io_Y(twistmul_61_io_Y)
  );
  INTorusMULSREDC twidlemul_60 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_60_clock),
    .io_A(twidlemul_60_io_A),
    .io_B(twidlemul_60_io_B),
    .io_Y(twidlemul_60_io_Y)
  );
  INTorusMULSREDC twistmul_62 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_62_clock),
    .io_A(twistmul_62_io_A),
    .io_B(twistmul_62_io_B),
    .io_Y(twistmul_62_io_Y)
  );
  INTorusMULSREDC twidlemul_61 ( // @[src/main/scala/NTT.scala 174:39]
    .clock(twidlemul_61_clock),
    .io_A(twidlemul_61_io_A),
    .io_B(twidlemul_61_io_B),
    .io_Y(twidlemul_61_io_Y)
  );
  INTorusMULSREDC twistmul_63 ( // @[src/main/scala/NTT.scala 179:34]
    .clock(twistmul_63_clock),
    .io_A(twistmul_63_io_A),
    .io_B(twistmul_63_io_B),
    .io_Y(twistmul_63_io_Y)
  );
  assign io_out_0 = io_out_0_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_1 = io_out_1_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_2 = io_out_2_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_3 = io_out_3_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_4 = io_out_4_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_5 = io_out_5_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_6 = io_out_6_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_7 = io_out_7_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_8 = io_out_8_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_9 = io_out_9_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_10 = io_out_10_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_11 = io_out_11_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_12 = io_out_12_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_13 = io_out_13_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_14 = io_out_14_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_15 = io_out_15_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_16 = io_out_16_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_17 = io_out_17_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_18 = io_out_18_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_19 = io_out_19_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_20 = io_out_20_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_21 = io_out_21_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_22 = io_out_22_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_23 = io_out_23_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_24 = io_out_24_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_25 = io_out_25_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_26 = io_out_26_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_27 = io_out_27_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_28 = io_out_28_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_29 = io_out_29_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_30 = io_out_30_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_31 = io_out_31_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_32 = io_out_32_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_33 = io_out_33_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_34 = io_out_34_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_35 = io_out_35_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_36 = io_out_36_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_37 = io_out_37_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_38 = io_out_38_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_39 = io_out_39_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_40 = io_out_40_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_41 = io_out_41_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_42 = io_out_42_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_43 = io_out_43_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_44 = io_out_44_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_45 = io_out_45_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_46 = io_out_46_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_47 = io_out_47_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_48 = io_out_48_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_49 = io_out_49_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_50 = io_out_50_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_51 = io_out_51_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_52 = io_out_52_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_53 = io_out_53_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_54 = io_out_54_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_55 = io_out_55_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_56 = io_out_56_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_57 = io_out_57_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_58 = io_out_58_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_59 = io_out_59_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_60 = io_out_60_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_61 = io_out_61_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_62 = io_out_62_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_out_63 = io_out_63_REG_1[31:0]; // @[src/main/scala/NTT.scala 183:37]
  assign io_validout = io_validout_r_17; // @[src/main/scala/NTT.scala 187:17]
  assign formernttbut_clock = clock;
  assign formernttbut_io_in_0 = formernttbut_io_in_0_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_1 = formernttbut_io_in_1_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_2 = formernttbut_io_in_2_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_3 = formernttbut_io_in_3_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_4 = formernttbut_io_in_4_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_5 = formernttbut_io_in_5_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_6 = formernttbut_io_in_6_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_7 = formernttbut_io_in_7_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_8 = formernttbut_io_in_8_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_9 = formernttbut_io_in_9_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_10 = formernttbut_io_in_10_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_11 = formernttbut_io_in_11_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_12 = formernttbut_io_in_12_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_13 = formernttbut_io_in_13_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_14 = formernttbut_io_in_14_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_15 = formernttbut_io_in_15_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_16 = formernttbut_io_in_16_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_17 = formernttbut_io_in_17_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_18 = formernttbut_io_in_18_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_19 = formernttbut_io_in_19_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_20 = formernttbut_io_in_20_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_21 = formernttbut_io_in_21_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_22 = formernttbut_io_in_22_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_23 = formernttbut_io_in_23_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_24 = formernttbut_io_in_24_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_25 = formernttbut_io_in_25_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_26 = formernttbut_io_in_26_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_27 = formernttbut_io_in_27_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_28 = formernttbut_io_in_28_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_29 = formernttbut_io_in_29_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_30 = formernttbut_io_in_30_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_31 = formernttbut_io_in_31_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_32 = formernttbut_io_in_32_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_33 = formernttbut_io_in_33_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_34 = formernttbut_io_in_34_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_35 = formernttbut_io_in_35_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_36 = formernttbut_io_in_36_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_37 = formernttbut_io_in_37_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_38 = formernttbut_io_in_38_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_39 = formernttbut_io_in_39_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_40 = formernttbut_io_in_40_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_41 = formernttbut_io_in_41_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_42 = formernttbut_io_in_42_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_43 = formernttbut_io_in_43_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_44 = formernttbut_io_in_44_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_45 = formernttbut_io_in_45_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_46 = formernttbut_io_in_46_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_47 = formernttbut_io_in_47_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_48 = formernttbut_io_in_48_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_49 = formernttbut_io_in_49_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_50 = formernttbut_io_in_50_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_51 = formernttbut_io_in_51_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_52 = formernttbut_io_in_52_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_53 = formernttbut_io_in_53_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_54 = formernttbut_io_in_54_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_55 = formernttbut_io_in_55_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_56 = formernttbut_io_in_56_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_57 = formernttbut_io_in_57_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_58 = formernttbut_io_in_58_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_59 = formernttbut_io_in_59_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_60 = formernttbut_io_in_60_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_61 = formernttbut_io_in_61_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_62 = formernttbut_io_in_62_REG; // @[src/main/scala/NTT.scala 162:48]
  assign formernttbut_io_in_63 = formernttbut_io_in_63_REG; // @[src/main/scala/NTT.scala 162:48]
  assign laternttbut_clock = clock;
  assign laternttbut_io_in_0 = laternttbut_io_in_0_r_4; // @[src/main/scala/NTT.scala 166:56]
  assign laternttbut_io_in_1 = laternttbut_io_in_1_REG; // @[src/main/scala/NTT.scala 171:56]
  assign laternttbut_io_in_2 = laternttbut_io_in_2_REG; // @[src/main/scala/NTT.scala 171:56]
  assign laternttbut_io_in_3 = laternttbut_io_in_3_REG; // @[src/main/scala/NTT.scala 171:56]
  assign laternttbut_io_in_4 = laternttbut_io_in_4_r_4; // @[src/main/scala/NTT.scala 166:56]
  assign laternttbut_io_in_5 = laternttbut_io_in_5_REG; // @[src/main/scala/NTT.scala 171:56]
  assign laternttbut_io_in_6 = laternttbut_io_in_6_REG; // @[src/main/scala/NTT.scala 171:56]
  assign laternttbut_io_in_7 = laternttbut_io_in_7_REG; // @[src/main/scala/NTT.scala 171:56]
  assign laternttbut_io_in_8 = laternttbut_io_in_8_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_9 = laternttbut_io_in_9_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_10 = laternttbut_io_in_10_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_11 = laternttbut_io_in_11_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_12 = laternttbut_io_in_12_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_13 = laternttbut_io_in_13_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_14 = laternttbut_io_in_14_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_15 = laternttbut_io_in_15_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_16 = laternttbut_io_in_16_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_17 = laternttbut_io_in_17_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_18 = laternttbut_io_in_18_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_19 = laternttbut_io_in_19_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_20 = laternttbut_io_in_20_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_21 = laternttbut_io_in_21_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_22 = laternttbut_io_in_22_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_23 = laternttbut_io_in_23_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_24 = laternttbut_io_in_24_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_25 = laternttbut_io_in_25_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_26 = laternttbut_io_in_26_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_27 = laternttbut_io_in_27_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_28 = laternttbut_io_in_28_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_29 = laternttbut_io_in_29_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_30 = laternttbut_io_in_30_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_31 = laternttbut_io_in_31_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_32 = laternttbut_io_in_32_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_33 = laternttbut_io_in_33_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_34 = laternttbut_io_in_34_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_35 = laternttbut_io_in_35_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_36 = laternttbut_io_in_36_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_37 = laternttbut_io_in_37_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_38 = laternttbut_io_in_38_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_39 = laternttbut_io_in_39_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_40 = laternttbut_io_in_40_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_41 = laternttbut_io_in_41_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_42 = laternttbut_io_in_42_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_43 = laternttbut_io_in_43_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_44 = laternttbut_io_in_44_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_45 = laternttbut_io_in_45_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_46 = laternttbut_io_in_46_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_47 = laternttbut_io_in_47_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_48 = laternttbut_io_in_48_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_49 = laternttbut_io_in_49_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_50 = laternttbut_io_in_50_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_51 = laternttbut_io_in_51_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_52 = laternttbut_io_in_52_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_53 = laternttbut_io_in_53_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_54 = laternttbut_io_in_54_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_55 = laternttbut_io_in_55_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_56 = laternttbut_io_in_56_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_57 = laternttbut_io_in_57_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_58 = laternttbut_io_in_58_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_59 = laternttbut_io_in_59_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_60 = laternttbut_io_in_60_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_61 = laternttbut_io_in_61_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_62 = laternttbut_io_in_62_REG; // @[src/main/scala/NTT.scala 177:52]
  assign laternttbut_io_in_63 = laternttbut_io_in_63_REG; // @[src/main/scala/NTT.scala 177:52]
  assign lbuf_clock = clock;
  assign lbuf_reset = reset;
  assign lbuf_io_in_0 = lbuf_io_in_0_REG; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_io_in_1 = lbuf_io_in_1_REG; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_io_in_2 = lbuf_io_in_2_REG; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_io_in_3 = lbuf_io_in_3_REG; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_io_in_4 = lbuf_io_in_4_REG; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_io_in_5 = lbuf_io_in_5_REG; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_io_in_6 = lbuf_io_in_6_REG; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_io_in_7 = lbuf_io_in_7_REG; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_io_validin = io_validin; // @[src/main/scala/NTT.scala 160:25]
  assign twistmul_clock = clock;
  assign twistmul_io_A = twistmul_io_A_REG; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_io_B = twistmul_io_B_REG; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_clock = clock;
  assign twidlemul_io_A = twidlemul_io_A_REG; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_io_B = twidlemul_io_B_REG; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_1_clock = clock;
  assign twistmul_1_io_A = twistmul_io_A_REG_1; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_1_io_B = twistmul_io_B_REG_1; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_1_clock = clock;
  assign twidlemul_1_io_A = twidlemul_io_A_REG_1; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_1_io_B = twidlemul_io_B_REG_1; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_2_clock = clock;
  assign twistmul_2_io_A = twistmul_io_A_REG_2; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_2_io_B = twistmul_io_B_REG_2; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_2_clock = clock;
  assign twidlemul_2_io_A = twidlemul_io_A_REG_2; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_2_io_B = twidlemul_io_B_REG_2; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_3_clock = clock;
  assign twistmul_3_io_A = twistmul_io_A_REG_3; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_3_io_B = twistmul_io_B_REG_3; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_3_clock = clock;
  assign twidlemul_3_io_A = twidlemul_io_A_REG_3; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_3_io_B = twidlemul_io_B_REG_3; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_4_clock = clock;
  assign twistmul_4_io_A = twistmul_io_A_REG_4; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_4_io_B = twistmul_io_B_REG_4; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_4_clock = clock;
  assign twidlemul_4_io_A = twidlemul_io_A_REG_4; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_4_io_B = twidlemul_io_B_REG_4; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_5_clock = clock;
  assign twistmul_5_io_A = twistmul_io_A_REG_5; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_5_io_B = twistmul_io_B_REG_5; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_5_clock = clock;
  assign twidlemul_5_io_A = twidlemul_io_A_REG_5; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_5_io_B = twidlemul_io_B_REG_5; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_6_clock = clock;
  assign twistmul_6_io_A = twistmul_io_A_REG_6; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_6_io_B = twistmul_io_B_REG_6; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_6_clock = clock;
  assign twidlemul_6_io_A = twidlemul_io_A_REG_6; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_6_io_B = twidlemul_io_B_REG_6; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_7_clock = clock;
  assign twistmul_7_io_A = twistmul_io_A_REG_7; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_7_io_B = twistmul_io_B_REG_7; // @[src/main/scala/NTT.scala 181:27]
  assign lbuf_1_clock = clock;
  assign lbuf_1_reset = reset;
  assign lbuf_1_io_in_0 = lbuf_io_in_0_REG_1; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_1_io_in_1 = lbuf_io_in_1_REG_1; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_1_io_in_2 = lbuf_io_in_2_REG_1; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_1_io_in_3 = lbuf_io_in_3_REG_1; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_1_io_in_4 = lbuf_io_in_4_REG_1; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_1_io_in_5 = lbuf_io_in_5_REG_1; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_1_io_in_6 = lbuf_io_in_6_REG_1; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_1_io_in_7 = lbuf_io_in_7_REG_1; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_1_io_validin = io_validin; // @[src/main/scala/NTT.scala 160:25]
  assign twidlemul_7_clock = clock;
  assign twidlemul_7_io_A = twidlemul_io_A_REG_7; // @[src/main/scala/NTT.scala 169:36]
  assign twidlemul_7_io_B = 27'she91d20; // @[src/main/scala/NTT.scala 170:36]
  assign twistmul_8_clock = clock;
  assign twistmul_8_io_A = twistmul_io_A_REG_8; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_8_io_B = twistmul_io_B_REG_8; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_8_clock = clock;
  assign twidlemul_8_io_A = twidlemul_io_A_REG_8; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_8_io_B = twidlemul_io_B_REG_7; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_9_clock = clock;
  assign twistmul_9_io_A = twistmul_io_A_REG_9; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_9_io_B = twistmul_io_B_REG_9; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_9_clock = clock;
  assign twidlemul_9_io_A = twidlemul_io_A_REG_9; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_9_io_B = twidlemul_io_B_REG_8; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_10_clock = clock;
  assign twistmul_10_io_A = twistmul_io_A_REG_10; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_10_io_B = twistmul_io_B_REG_10; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_10_clock = clock;
  assign twidlemul_10_io_A = twidlemul_io_A_REG_10; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_10_io_B = twidlemul_io_B_REG_9; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_11_clock = clock;
  assign twistmul_11_io_A = twistmul_io_A_REG_11; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_11_io_B = twistmul_io_B_REG_11; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_11_clock = clock;
  assign twidlemul_11_io_A = twidlemul_io_A_REG_11; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_11_io_B = twidlemul_io_B_REG_10; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_12_clock = clock;
  assign twistmul_12_io_A = twistmul_io_A_REG_12; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_12_io_B = twistmul_io_B_REG_12; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_12_clock = clock;
  assign twidlemul_12_io_A = twidlemul_io_A_REG_12; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_12_io_B = twidlemul_io_B_REG_11; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_13_clock = clock;
  assign twistmul_13_io_A = twistmul_io_A_REG_13; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_13_io_B = twistmul_io_B_REG_13; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_13_clock = clock;
  assign twidlemul_13_io_A = twidlemul_io_A_REG_13; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_13_io_B = twidlemul_io_B_REG_12; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_14_clock = clock;
  assign twistmul_14_io_A = twistmul_io_A_REG_14; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_14_io_B = twistmul_io_B_REG_14; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_14_clock = clock;
  assign twidlemul_14_io_A = twidlemul_io_A_REG_14; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_14_io_B = twidlemul_io_B_REG_13; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_15_clock = clock;
  assign twistmul_15_io_A = twistmul_io_A_REG_15; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_15_io_B = twistmul_io_B_REG_15; // @[src/main/scala/NTT.scala 181:27]
  assign lbuf_2_clock = clock;
  assign lbuf_2_reset = reset;
  assign lbuf_2_io_in_0 = lbuf_io_in_0_REG_2; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_2_io_in_1 = lbuf_io_in_1_REG_2; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_2_io_in_2 = lbuf_io_in_2_REG_2; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_2_io_in_3 = lbuf_io_in_3_REG_2; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_2_io_in_4 = lbuf_io_in_4_REG_2; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_2_io_in_5 = lbuf_io_in_5_REG_2; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_2_io_in_6 = lbuf_io_in_6_REG_2; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_2_io_in_7 = lbuf_io_in_7_REG_2; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_2_io_validin = io_validin; // @[src/main/scala/NTT.scala 160:25]
  assign twidlemul_15_clock = clock;
  assign twidlemul_15_io_A = twidlemul_io_A_REG_15; // @[src/main/scala/NTT.scala 169:36]
  assign twidlemul_15_io_B = 27'she91d20; // @[src/main/scala/NTT.scala 170:36]
  assign twistmul_16_clock = clock;
  assign twistmul_16_io_A = twistmul_io_A_REG_16; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_16_io_B = twistmul_io_B_REG_16; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_16_clock = clock;
  assign twidlemul_16_io_A = twidlemul_io_A_REG_16; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_16_io_B = twidlemul_io_B_REG_14; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_17_clock = clock;
  assign twistmul_17_io_A = twistmul_io_A_REG_17; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_17_io_B = twistmul_io_B_REG_17; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_17_clock = clock;
  assign twidlemul_17_io_A = twidlemul_io_A_REG_17; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_17_io_B = twidlemul_io_B_REG_15; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_18_clock = clock;
  assign twistmul_18_io_A = twistmul_io_A_REG_18; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_18_io_B = twistmul_io_B_REG_18; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_18_clock = clock;
  assign twidlemul_18_io_A = twidlemul_io_A_REG_18; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_18_io_B = twidlemul_io_B_REG_16; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_19_clock = clock;
  assign twistmul_19_io_A = twistmul_io_A_REG_19; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_19_io_B = twistmul_io_B_REG_19; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_19_clock = clock;
  assign twidlemul_19_io_A = twidlemul_io_A_REG_19; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_19_io_B = twidlemul_io_B_REG_17; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_20_clock = clock;
  assign twistmul_20_io_A = twistmul_io_A_REG_20; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_20_io_B = twistmul_io_B_REG_20; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_20_clock = clock;
  assign twidlemul_20_io_A = twidlemul_io_A_REG_20; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_20_io_B = twidlemul_io_B_REG_18; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_21_clock = clock;
  assign twistmul_21_io_A = twistmul_io_A_REG_21; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_21_io_B = twistmul_io_B_REG_21; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_21_clock = clock;
  assign twidlemul_21_io_A = twidlemul_io_A_REG_21; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_21_io_B = twidlemul_io_B_REG_19; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_22_clock = clock;
  assign twistmul_22_io_A = twistmul_io_A_REG_22; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_22_io_B = twistmul_io_B_REG_22; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_22_clock = clock;
  assign twidlemul_22_io_A = twidlemul_io_A_REG_22; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_22_io_B = twidlemul_io_B_REG_20; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_23_clock = clock;
  assign twistmul_23_io_A = twistmul_io_A_REG_23; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_23_io_B = twistmul_io_B_REG_23; // @[src/main/scala/NTT.scala 181:27]
  assign lbuf_3_clock = clock;
  assign lbuf_3_reset = reset;
  assign lbuf_3_io_in_0 = lbuf_io_in_0_REG_3; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_3_io_in_1 = lbuf_io_in_1_REG_3; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_3_io_in_2 = lbuf_io_in_2_REG_3; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_3_io_in_3 = lbuf_io_in_3_REG_3; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_3_io_in_4 = lbuf_io_in_4_REG_3; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_3_io_in_5 = lbuf_io_in_5_REG_3; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_3_io_in_6 = lbuf_io_in_6_REG_3; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_3_io_in_7 = lbuf_io_in_7_REG_3; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_3_io_validin = io_validin; // @[src/main/scala/NTT.scala 160:25]
  assign twidlemul_23_clock = clock;
  assign twidlemul_23_io_A = twidlemul_io_A_REG_23; // @[src/main/scala/NTT.scala 169:36]
  assign twidlemul_23_io_B = 27'she91d20; // @[src/main/scala/NTT.scala 170:36]
  assign twistmul_24_clock = clock;
  assign twistmul_24_io_A = twistmul_io_A_REG_24; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_24_io_B = twistmul_io_B_REG_24; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_24_clock = clock;
  assign twidlemul_24_io_A = twidlemul_io_A_REG_24; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_24_io_B = twidlemul_io_B_REG_21; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_25_clock = clock;
  assign twistmul_25_io_A = twistmul_io_A_REG_25; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_25_io_B = twistmul_io_B_REG_25; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_25_clock = clock;
  assign twidlemul_25_io_A = twidlemul_io_A_REG_25; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_25_io_B = twidlemul_io_B_REG_22; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_26_clock = clock;
  assign twistmul_26_io_A = twistmul_io_A_REG_26; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_26_io_B = twistmul_io_B_REG_26; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_26_clock = clock;
  assign twidlemul_26_io_A = twidlemul_io_A_REG_26; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_26_io_B = twidlemul_io_B_REG_23; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_27_clock = clock;
  assign twistmul_27_io_A = twistmul_io_A_REG_27; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_27_io_B = twistmul_io_B_REG_27; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_27_clock = clock;
  assign twidlemul_27_io_A = twidlemul_io_A_REG_27; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_27_io_B = twidlemul_io_B_REG_24; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_28_clock = clock;
  assign twistmul_28_io_A = twistmul_io_A_REG_28; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_28_io_B = twistmul_io_B_REG_28; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_28_clock = clock;
  assign twidlemul_28_io_A = twidlemul_io_A_REG_28; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_28_io_B = twidlemul_io_B_REG_25; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_29_clock = clock;
  assign twistmul_29_io_A = twistmul_io_A_REG_29; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_29_io_B = twistmul_io_B_REG_29; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_29_clock = clock;
  assign twidlemul_29_io_A = twidlemul_io_A_REG_29; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_29_io_B = twidlemul_io_B_REG_26; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_30_clock = clock;
  assign twistmul_30_io_A = twistmul_io_A_REG_30; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_30_io_B = twistmul_io_B_REG_30; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_30_clock = clock;
  assign twidlemul_30_io_A = twidlemul_io_A_REG_30; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_30_io_B = twidlemul_io_B_REG_27; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_31_clock = clock;
  assign twistmul_31_io_A = twistmul_io_A_REG_31; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_31_io_B = twistmul_io_B_REG_31; // @[src/main/scala/NTT.scala 181:27]
  assign lbuf_4_clock = clock;
  assign lbuf_4_reset = reset;
  assign lbuf_4_io_in_0 = lbuf_io_in_0_REG_4; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_4_io_in_1 = lbuf_io_in_1_REG_4; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_4_io_in_2 = lbuf_io_in_2_REG_4; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_4_io_in_3 = lbuf_io_in_3_REG_4; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_4_io_in_4 = lbuf_io_in_4_REG_4; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_4_io_in_5 = lbuf_io_in_5_REG_4; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_4_io_in_6 = lbuf_io_in_6_REG_4; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_4_io_in_7 = lbuf_io_in_7_REG_4; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_4_io_validin = io_validin; // @[src/main/scala/NTT.scala 160:25]
  assign twistmul_32_clock = clock;
  assign twistmul_32_io_A = twistmul_io_A_REG_32; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_32_io_B = twistmul_io_B_REG_32; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_31_clock = clock;
  assign twidlemul_31_io_A = twidlemul_io_A_REG_31; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_31_io_B = twidlemul_io_B_REG_28; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_33_clock = clock;
  assign twistmul_33_io_A = twistmul_io_A_REG_33; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_33_io_B = twistmul_io_B_REG_33; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_32_clock = clock;
  assign twidlemul_32_io_A = twidlemul_io_A_REG_32; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_32_io_B = twidlemul_io_B_REG_29; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_34_clock = clock;
  assign twistmul_34_io_A = twistmul_io_A_REG_34; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_34_io_B = twistmul_io_B_REG_34; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_33_clock = clock;
  assign twidlemul_33_io_A = twidlemul_io_A_REG_33; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_33_io_B = twidlemul_io_B_REG_30; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_35_clock = clock;
  assign twistmul_35_io_A = twistmul_io_A_REG_35; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_35_io_B = twistmul_io_B_REG_35; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_34_clock = clock;
  assign twidlemul_34_io_A = twidlemul_io_A_REG_34; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_34_io_B = twidlemul_io_B_REG_31; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_36_clock = clock;
  assign twistmul_36_io_A = twistmul_io_A_REG_36; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_36_io_B = twistmul_io_B_REG_36; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_35_clock = clock;
  assign twidlemul_35_io_A = twidlemul_io_A_REG_35; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_35_io_B = twidlemul_io_B_REG_32; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_37_clock = clock;
  assign twistmul_37_io_A = twistmul_io_A_REG_37; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_37_io_B = twistmul_io_B_REG_37; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_36_clock = clock;
  assign twidlemul_36_io_A = twidlemul_io_A_REG_36; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_36_io_B = twidlemul_io_B_REG_33; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_38_clock = clock;
  assign twistmul_38_io_A = twistmul_io_A_REG_38; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_38_io_B = twistmul_io_B_REG_38; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_37_clock = clock;
  assign twidlemul_37_io_A = twidlemul_io_A_REG_37; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_37_io_B = twidlemul_io_B_REG_34; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_39_clock = clock;
  assign twistmul_39_io_A = twistmul_io_A_REG_39; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_39_io_B = twistmul_io_B_REG_39; // @[src/main/scala/NTT.scala 181:27]
  assign lbuf_5_clock = clock;
  assign lbuf_5_reset = reset;
  assign lbuf_5_io_in_0 = lbuf_io_in_0_REG_5; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_5_io_in_1 = lbuf_io_in_1_REG_5; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_5_io_in_2 = lbuf_io_in_2_REG_5; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_5_io_in_3 = lbuf_io_in_3_REG_5; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_5_io_in_4 = lbuf_io_in_4_REG_5; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_5_io_in_5 = lbuf_io_in_5_REG_5; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_5_io_in_6 = lbuf_io_in_6_REG_5; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_5_io_in_7 = lbuf_io_in_7_REG_5; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_5_io_validin = io_validin; // @[src/main/scala/NTT.scala 160:25]
  assign twidlemul_38_clock = clock;
  assign twidlemul_38_io_A = twidlemul_io_A_REG_38; // @[src/main/scala/NTT.scala 169:36]
  assign twidlemul_38_io_B = 27'she91d20; // @[src/main/scala/NTT.scala 170:36]
  assign twistmul_40_clock = clock;
  assign twistmul_40_io_A = twistmul_io_A_REG_40; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_40_io_B = twistmul_io_B_REG_40; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_39_clock = clock;
  assign twidlemul_39_io_A = twidlemul_io_A_REG_39; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_39_io_B = twidlemul_io_B_REG_35; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_41_clock = clock;
  assign twistmul_41_io_A = twistmul_io_A_REG_41; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_41_io_B = twistmul_io_B_REG_41; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_40_clock = clock;
  assign twidlemul_40_io_A = twidlemul_io_A_REG_40; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_40_io_B = twidlemul_io_B_REG_36; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_42_clock = clock;
  assign twistmul_42_io_A = twistmul_io_A_REG_42; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_42_io_B = twistmul_io_B_REG_42; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_41_clock = clock;
  assign twidlemul_41_io_A = twidlemul_io_A_REG_41; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_41_io_B = twidlemul_io_B_REG_37; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_43_clock = clock;
  assign twistmul_43_io_A = twistmul_io_A_REG_43; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_43_io_B = twistmul_io_B_REG_43; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_42_clock = clock;
  assign twidlemul_42_io_A = twidlemul_io_A_REG_42; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_42_io_B = twidlemul_io_B_REG_38; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_44_clock = clock;
  assign twistmul_44_io_A = twistmul_io_A_REG_44; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_44_io_B = twistmul_io_B_REG_44; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_43_clock = clock;
  assign twidlemul_43_io_A = twidlemul_io_A_REG_43; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_43_io_B = twidlemul_io_B_REG_39; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_45_clock = clock;
  assign twistmul_45_io_A = twistmul_io_A_REG_45; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_45_io_B = twistmul_io_B_REG_45; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_44_clock = clock;
  assign twidlemul_44_io_A = twidlemul_io_A_REG_44; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_44_io_B = twidlemul_io_B_REG_40; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_46_clock = clock;
  assign twistmul_46_io_A = twistmul_io_A_REG_46; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_46_io_B = twistmul_io_B_REG_46; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_45_clock = clock;
  assign twidlemul_45_io_A = twidlemul_io_A_REG_45; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_45_io_B = twidlemul_io_B_REG_41; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_47_clock = clock;
  assign twistmul_47_io_A = twistmul_io_A_REG_47; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_47_io_B = twistmul_io_B_REG_47; // @[src/main/scala/NTT.scala 181:27]
  assign lbuf_6_clock = clock;
  assign lbuf_6_reset = reset;
  assign lbuf_6_io_in_0 = lbuf_io_in_0_REG_6; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_6_io_in_1 = lbuf_io_in_1_REG_6; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_6_io_in_2 = lbuf_io_in_2_REG_6; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_6_io_in_3 = lbuf_io_in_3_REG_6; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_6_io_in_4 = lbuf_io_in_4_REG_6; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_6_io_in_5 = lbuf_io_in_5_REG_6; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_6_io_in_6 = lbuf_io_in_6_REG_6; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_6_io_in_7 = lbuf_io_in_7_REG_6; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_6_io_validin = io_validin; // @[src/main/scala/NTT.scala 160:25]
  assign twidlemul_46_clock = clock;
  assign twidlemul_46_io_A = twidlemul_io_A_REG_46; // @[src/main/scala/NTT.scala 169:36]
  assign twidlemul_46_io_B = 27'she91d20; // @[src/main/scala/NTT.scala 170:36]
  assign twistmul_48_clock = clock;
  assign twistmul_48_io_A = twistmul_io_A_REG_48; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_48_io_B = twistmul_io_B_REG_48; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_47_clock = clock;
  assign twidlemul_47_io_A = twidlemul_io_A_REG_47; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_47_io_B = twidlemul_io_B_REG_42; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_49_clock = clock;
  assign twistmul_49_io_A = twistmul_io_A_REG_49; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_49_io_B = twistmul_io_B_REG_49; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_48_clock = clock;
  assign twidlemul_48_io_A = twidlemul_io_A_REG_48; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_48_io_B = twidlemul_io_B_REG_43; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_50_clock = clock;
  assign twistmul_50_io_A = twistmul_io_A_REG_50; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_50_io_B = twistmul_io_B_REG_50; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_49_clock = clock;
  assign twidlemul_49_io_A = twidlemul_io_A_REG_49; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_49_io_B = twidlemul_io_B_REG_44; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_51_clock = clock;
  assign twistmul_51_io_A = twistmul_io_A_REG_51; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_51_io_B = twistmul_io_B_REG_51; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_50_clock = clock;
  assign twidlemul_50_io_A = twidlemul_io_A_REG_50; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_50_io_B = twidlemul_io_B_REG_45; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_52_clock = clock;
  assign twistmul_52_io_A = twistmul_io_A_REG_52; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_52_io_B = twistmul_io_B_REG_52; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_51_clock = clock;
  assign twidlemul_51_io_A = twidlemul_io_A_REG_51; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_51_io_B = twidlemul_io_B_REG_46; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_53_clock = clock;
  assign twistmul_53_io_A = twistmul_io_A_REG_53; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_53_io_B = twistmul_io_B_REG_53; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_52_clock = clock;
  assign twidlemul_52_io_A = twidlemul_io_A_REG_52; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_52_io_B = twidlemul_io_B_REG_47; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_54_clock = clock;
  assign twistmul_54_io_A = twistmul_io_A_REG_54; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_54_io_B = twistmul_io_B_REG_54; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_53_clock = clock;
  assign twidlemul_53_io_A = twidlemul_io_A_REG_53; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_53_io_B = twidlemul_io_B_REG_48; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_55_clock = clock;
  assign twistmul_55_io_A = twistmul_io_A_REG_55; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_55_io_B = twistmul_io_B_REG_55; // @[src/main/scala/NTT.scala 181:27]
  assign lbuf_7_clock = clock;
  assign lbuf_7_reset = reset;
  assign lbuf_7_io_in_0 = lbuf_io_in_0_REG_7; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_7_io_in_1 = lbuf_io_in_1_REG_7; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_7_io_in_2 = lbuf_io_in_2_REG_7; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_7_io_in_3 = lbuf_io_in_3_REG_7; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_7_io_in_4 = lbuf_io_in_4_REG_7; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_7_io_in_5 = lbuf_io_in_5_REG_7; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_7_io_in_6 = lbuf_io_in_6_REG_7; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_7_io_in_7 = lbuf_io_in_7_REG_7; // @[src/main/scala/NTT.scala 163:27]
  assign lbuf_7_io_validin = io_validin; // @[src/main/scala/NTT.scala 160:25]
  assign twidlemul_54_clock = clock;
  assign twidlemul_54_io_A = twidlemul_io_A_REG_54; // @[src/main/scala/NTT.scala 169:36]
  assign twidlemul_54_io_B = 27'she91d20; // @[src/main/scala/NTT.scala 170:36]
  assign twistmul_56_clock = clock;
  assign twistmul_56_io_A = twistmul_io_A_REG_56; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_56_io_B = twistmul_io_B_REG_56; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_55_clock = clock;
  assign twidlemul_55_io_A = twidlemul_io_A_REG_55; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_55_io_B = twidlemul_io_B_REG_49; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_57_clock = clock;
  assign twistmul_57_io_A = twistmul_io_A_REG_57; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_57_io_B = twistmul_io_B_REG_57; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_56_clock = clock;
  assign twidlemul_56_io_A = twidlemul_io_A_REG_56; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_56_io_B = twidlemul_io_B_REG_50; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_58_clock = clock;
  assign twistmul_58_io_A = twistmul_io_A_REG_58; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_58_io_B = twistmul_io_B_REG_58; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_57_clock = clock;
  assign twidlemul_57_io_A = twidlemul_io_A_REG_57; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_57_io_B = twidlemul_io_B_REG_51; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_59_clock = clock;
  assign twistmul_59_io_A = twistmul_io_A_REG_59; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_59_io_B = twistmul_io_B_REG_59; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_58_clock = clock;
  assign twidlemul_58_io_A = twidlemul_io_A_REG_58; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_58_io_B = twidlemul_io_B_REG_52; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_60_clock = clock;
  assign twistmul_60_io_A = twistmul_io_A_REG_60; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_60_io_B = twistmul_io_B_REG_60; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_59_clock = clock;
  assign twidlemul_59_io_A = twidlemul_io_A_REG_59; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_59_io_B = twidlemul_io_B_REG_53; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_61_clock = clock;
  assign twistmul_61_io_A = twistmul_io_A_REG_61; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_61_io_B = twistmul_io_B_REG_61; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_60_clock = clock;
  assign twidlemul_60_io_A = twidlemul_io_A_REG_60; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_60_io_B = twidlemul_io_B_REG_54; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_62_clock = clock;
  assign twistmul_62_io_A = twistmul_io_A_REG_62; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_62_io_B = twistmul_io_B_REG_62; // @[src/main/scala/NTT.scala 181:27]
  assign twidlemul_61_clock = clock;
  assign twidlemul_61_io_A = twidlemul_io_A_REG_61; // @[src/main/scala/NTT.scala 175:32]
  assign twidlemul_61_io_B = twidlemul_io_B_REG_55; // @[src/main/scala/NTT.scala 176:32]
  assign twistmul_63_clock = clock;
  assign twistmul_63_io_A = twistmul_io_A_REG_63; // @[src/main/scala/NTT.scala 180:27]
  assign twistmul_63_io_B = twistmul_io_B_REG_63; // @[src/main/scala/NTT.scala 181:27]
  always @(posedge clock) begin
    if (reset) begin // @[src/main/scala/NTT.scala 157:25]
      cntreg <= 3'h0; // @[src/main/scala/NTT.scala 157:25]
    end else if (lbufvalid) begin // @[src/main/scala/NTT.scala 189:20]
      if (cntreg == 3'h7) begin // @[src/main/scala/NTT.scala 191:45]
        cntreg <= 3'h0; // @[src/main/scala/NTT.scala 192:20]
      end else begin
        cntreg <= _cntreg_T_1; // @[src/main/scala/NTT.scala 190:16]
      end
    end else begin
      cntreg <= 3'h0; // @[src/main/scala/NTT.scala 195:16]
    end
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_0_REG <= io_in_0;
    end else begin
      formernttbut_io_in_0_REG <= 27'sh0;
    end
    lbuf_io_in_0_REG <= formernttbut_io_out_0; // @[src/main/scala/NTT.scala 163:37]
    laternttbut_io_in_0_r <= lbuf_io_out_0; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    laternttbut_io_in_0_r_1 <= laternttbut_io_in_0_r; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    laternttbut_io_in_0_r_2 <= laternttbut_io_in_0_r_1; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    laternttbut_io_in_0_r_3 <= laternttbut_io_in_0_r_2; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    laternttbut_io_in_0_r_4 <= laternttbut_io_in_0_r_3; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    twistmul_io_A_REG <= laternttbut_io_out_0; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_1 <= twistmul_io_B_r; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_2 <= twistmul_io_B_r_1; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_3 <= twistmul_io_B_r_2; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_4 <= twistmul_io_B_r_3; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_5 <= twistmul_io_B_r_4; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_6 <= twistmul_io_B_r_5; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_7 <= twistmul_io_B_r_6; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_8 <= twistmul_io_B_r_7; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_9 <= twistmul_io_B_r_8; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_10 <= twistmul_io_B_r_9; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_10) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG <= 27'sh2363575; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_10) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG <= 27'sh1c0948f; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_10) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG <= 27'sh107ca28; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_10) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG <= 27'sh74fbe1; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG <= _GEN_19;
    end
    posres <= $signed(twistmul_io_Y) < 27'sh0 ? $signed(_posres_T_3) : $signed(twistmul_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_0_REG <= posres * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_0_REG_1 <= _io_out_0_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_1_REG <= io_in_1;
    end else begin
      formernttbut_io_in_1_REG <= 27'sh0;
    end
    lbuf_io_in_1_REG <= formernttbut_io_out_1; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG <= lbuf_io_out_1; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG <= 27'sh203a115; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG <= 27'sh7eafd8; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG <= 27'sha22f63; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG <= 27'sh11c7323; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG <= _GEN_27;
    end
    laternttbut_io_in_8_REG <= twidlemul_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_1 <= laternttbut_io_out_8; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_11 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_12 <= twistmul_io_B_r_11; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_13 <= twistmul_io_B_r_12; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_14 <= twistmul_io_B_r_13; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_15 <= twistmul_io_B_r_14; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_16 <= twistmul_io_B_r_15; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_17 <= twistmul_io_B_r_16; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_18 <= twistmul_io_B_r_17; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_19 <= twistmul_io_B_r_18; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_20 <= twistmul_io_B_r_19; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_21 <= twistmul_io_B_r_20; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_21) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_1 <= 27'sh9ebca3; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_21) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_1 <= 27'sh11a2b33; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_21) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_1 <= 27'shb8c80a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_21) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_1 <= 27'sh1f0abee; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_1 <= _GEN_46;
    end
    posres_1 <= $signed(twistmul_1_io_Y) < 27'sh0 ? $signed(_posres_T_9) : $signed(twistmul_1_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_8_REG <= posres_1 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_8_REG_1 <= _io_out_8_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_2_REG <= io_in_2;
    end else begin
      formernttbut_io_in_2_REG <= 27'sh0;
    end
    lbuf_io_in_2_REG <= formernttbut_io_out_2; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_1 <= lbuf_io_out_2; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_1 <= 27'sh521386; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_1 <= 27'sh1b9ba14; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_1 <= 27'sh5313f7; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_1 <= 27'sh269847a; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_1 <= _GEN_54;
    end
    laternttbut_io_in_16_REG <= twidlemul_1_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_2 <= laternttbut_io_out_16; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_22 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_23 <= twistmul_io_B_r_22; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_24 <= twistmul_io_B_r_23; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_25 <= twistmul_io_B_r_24; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_26 <= twistmul_io_B_r_25; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_27 <= twistmul_io_B_r_26; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_28 <= twistmul_io_B_r_27; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_29 <= twistmul_io_B_r_28; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_30 <= twistmul_io_B_r_29; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_31 <= twistmul_io_B_r_30; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_32 <= twistmul_io_B_r_31; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_32) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_2 <= 27'sh16b6879; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_32) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_2 <= 27'sh6606b2; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_32) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_2 <= 27'sh26d31f8; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_32) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_2 <= 27'sh276889; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_2 <= _GEN_73;
    end
    posres_2 <= $signed(twistmul_2_io_Y) < 27'sh0 ? $signed(_posres_T_15) : $signed(twistmul_2_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_16_REG <= posres_2 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_16_REG_1 <= _io_out_16_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_3_REG <= io_in_3;
    end else begin
      formernttbut_io_in_3_REG <= 27'sh0;
    end
    lbuf_io_in_3_REG <= formernttbut_io_out_3; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_2 <= lbuf_io_out_3; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_2 <= 27'sh2616303; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_2 <= 27'sh1f9a25f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_2 <= 27'shd26a68; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_2 <= 27'sh7eafd8; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_2 <= _GEN_81;
    end
    laternttbut_io_in_24_REG <= twidlemul_2_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_3 <= laternttbut_io_out_24; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_33 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_34 <= twistmul_io_B_r_33; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_35 <= twistmul_io_B_r_34; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_36 <= twistmul_io_B_r_35; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_37 <= twistmul_io_B_r_36; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_38 <= twistmul_io_B_r_37; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_39 <= twistmul_io_B_r_38; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_40 <= twistmul_io_B_r_39; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_41 <= twistmul_io_B_r_40; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_42 <= twistmul_io_B_r_41; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_43 <= twistmul_io_B_r_42; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_43) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_3 <= 27'sh1de8bf6; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_43) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_3 <= 27'she616f1; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_43) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_3 <= 27'sh312f4d; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_43) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_3 <= 27'sh18cd55a; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_3 <= _GEN_100;
    end
    posres_3 <= $signed(twistmul_3_io_Y) < 27'sh0 ? $signed(_posres_T_21) : $signed(twistmul_3_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_24_REG <= posres_3 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_24_REG_1 <= _io_out_24_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_4_REG <= io_in_4;
    end else begin
      formernttbut_io_in_4_REG <= 27'sh0;
    end
    lbuf_io_in_4_REG <= formernttbut_io_out_4; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_3 <= lbuf_io_out_4; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_3 <= 27'sh1710ddb; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_3 <= 27'sh1f0915a; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_3 <= 27'sh22691e9; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_3 <= 27'sh218ba0c; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_3 <= _GEN_108;
    end
    laternttbut_io_in_32_REG <= twidlemul_3_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_4 <= laternttbut_io_out_32; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_44 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_45 <= twistmul_io_B_r_44; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_46 <= twistmul_io_B_r_45; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_47 <= twistmul_io_B_r_46; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_48 <= twistmul_io_B_r_47; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_49 <= twistmul_io_B_r_48; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_50 <= twistmul_io_B_r_49; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_51 <= twistmul_io_B_r_50; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_52 <= twistmul_io_B_r_51; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_53 <= twistmul_io_B_r_52; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_54 <= twistmul_io_B_r_53; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_54) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_4 <= 27'shda9a6; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_54) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_4 <= 27'sh1501af2; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_54) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_4 <= 27'sh1f0228e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_54) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_4 <= 27'sh350bae; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_4 <= _GEN_127;
    end
    posres_4 <= $signed(twistmul_4_io_Y) < 27'sh0 ? $signed(_posres_T_27) : $signed(twistmul_4_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_32_REG <= posres_4 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_32_REG_1 <= _io_out_32_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_5_REG <= io_in_5;
    end else begin
      formernttbut_io_in_5_REG <= 27'sh0;
    end
    lbuf_io_in_5_REG <= formernttbut_io_out_5; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_4 <= lbuf_io_out_5; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_4 <= 27'sh81e266; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_4 <= 27'shd26a68; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_4 <= 27'sh23c6882; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_4 <= 27'sha22f63; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_4 <= _GEN_135;
    end
    laternttbut_io_in_40_REG <= twidlemul_4_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_5 <= laternttbut_io_out_40; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_55 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_56 <= twistmul_io_B_r_55; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_57 <= twistmul_io_B_r_56; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_58 <= twistmul_io_B_r_57; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_59 <= twistmul_io_B_r_58; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_60 <= twistmul_io_B_r_59; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_61 <= twistmul_io_B_r_60; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_62 <= twistmul_io_B_r_61; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_63 <= twistmul_io_B_r_62; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_64 <= twistmul_io_B_r_63; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_65 <= twistmul_io_B_r_64; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_65) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_5 <= 27'sh14e1b5a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_65) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_5 <= 27'sh172104a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_65) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_5 <= 27'sh20c0d65; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_65) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_5 <= 27'sh33d5de; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_5 <= _GEN_154;
    end
    posres_5 <= $signed(twistmul_5_io_Y) < 27'sh0 ? $signed(_posres_T_33) : $signed(twistmul_5_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_40_REG <= posres_5 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_40_REG_1 <= _io_out_40_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_6_REG <= io_in_6;
    end else begin
      formernttbut_io_in_6_REG <= 27'sh0;
    end
    lbuf_io_in_6_REG <= formernttbut_io_out_6; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_5 <= lbuf_io_out_6; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_5 <= 27'sh23db7c4; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_5 <= 27'sh246f31f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_5 <= 27'sh18c26eb; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_5 <= 27'sh1b9ba14; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_5 <= _GEN_162;
    end
    laternttbut_io_in_48_REG <= twidlemul_5_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_6 <= laternttbut_io_out_48; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_66 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_67 <= twistmul_io_B_r_66; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_68 <= twistmul_io_B_r_67; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_69 <= twistmul_io_B_r_68; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_70 <= twistmul_io_B_r_69; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_71 <= twistmul_io_B_r_70; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_72 <= twistmul_io_B_r_71; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_73 <= twistmul_io_B_r_72; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_74 <= twistmul_io_B_r_73; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_75 <= twistmul_io_B_r_74; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_76 <= twistmul_io_B_r_75; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_76) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_6 <= 27'sh1b63d8a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_76) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_6 <= 27'sh9da215; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_76) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_6 <= 27'sh258e0da; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_76) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_6 <= 27'sh11ea094; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_6 <= _GEN_181;
    end
    posres_6 <= $signed(twistmul_6_io_Y) < 27'sh0 ? $signed(_posres_T_39) : $signed(twistmul_6_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_48_REG <= posres_6 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_48_REG_1 <= _io_out_48_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_7_REG <= io_in_7;
    end else begin
      formernttbut_io_in_7_REG <= 27'sh0;
    end
    lbuf_io_in_7_REG <= formernttbut_io_out_7; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_6 <= lbuf_io_out_7; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_6 <= 27'shd68863; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_6 <= 27'sh2616303; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_6 <= 27'sh81e266; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_6 <= 27'sh203a115; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_6 <= _GEN_189;
    end
    laternttbut_io_in_56_REG <= twidlemul_6_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_7 <= laternttbut_io_out_56; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_77 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_78 <= twistmul_io_B_r_77; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_79 <= twistmul_io_B_r_78; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_80 <= twistmul_io_B_r_79; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_81 <= twistmul_io_B_r_80; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_82 <= twistmul_io_B_r_81; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_83 <= twistmul_io_B_r_82; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_84 <= twistmul_io_B_r_83; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_85 <= twistmul_io_B_r_84; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_86 <= twistmul_io_B_r_85; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_87 <= twistmul_io_B_r_86; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_87) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_7 <= 27'sh1aa0d25; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_87) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_7 <= 27'sh2278035; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_87) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_7 <= 27'shd97cf8; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_87) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_7 <= 27'sh10a45e0; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_7 <= _GEN_208;
    end
    posres_7 <= $signed(twistmul_7_io_Y) < 27'sh0 ? $signed(_posres_T_45) : $signed(twistmul_7_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_56_REG <= posres_7 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_56_REG_1 <= _io_out_56_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_8_REG <= io_in_8;
    end else begin
      formernttbut_io_in_8_REG <= 27'sh0;
    end
    lbuf_io_in_0_REG_1 <= formernttbut_io_out_8; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_7 <= lbuf_1_io_out_0; // @[src/main/scala/NTT.scala 169:46]
    laternttbut_io_in_1_REG <= twidlemul_7_io_Y; // @[src/main/scala/NTT.scala 171:66]
    twistmul_io_A_REG_8 <= laternttbut_io_out_1; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_88 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_89 <= twistmul_io_B_r_88; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_90 <= twistmul_io_B_r_89; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_91 <= twistmul_io_B_r_90; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_92 <= twistmul_io_B_r_91; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_93 <= twistmul_io_B_r_92; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_94 <= twistmul_io_B_r_93; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_95 <= twistmul_io_B_r_94; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_96 <= twistmul_io_B_r_95; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_97 <= twistmul_io_B_r_96; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_98 <= twistmul_io_B_r_97; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_98) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_8 <= 27'sh6451ad; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_98) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_8 <= 27'sh2de307; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_98) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_8 <= 27'sh126300c; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_98) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_8 <= 27'shcb9b49; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_8 <= _GEN_227;
    end
    posres_8 <= $signed(twistmul_8_io_Y) < 27'sh0 ? $signed(_posres_T_51) : $signed(twistmul_8_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_1_REG <= posres_8 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_1_REG_1 <= _io_out_1_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_9_REG <= io_in_9;
    end else begin
      formernttbut_io_in_9_REG <= 27'sh0;
    end
    lbuf_io_in_1_REG_1 <= formernttbut_io_out_9; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_8 <= lbuf_1_io_out_1; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_7 <= 27'sh1147351; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_7 <= 27'she805f1; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_7 <= 27'shedc03b; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_7 <= 27'sh585859; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_7 <= _GEN_235;
    end
    laternttbut_io_in_9_REG <= twidlemul_8_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_9 <= laternttbut_io_out_9; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_99 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_100 <= twistmul_io_B_r_99; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_101 <= twistmul_io_B_r_100; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_102 <= twistmul_io_B_r_101; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_103 <= twistmul_io_B_r_102; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_104 <= twistmul_io_B_r_103; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_105 <= twistmul_io_B_r_104; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_106 <= twistmul_io_B_r_105; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_107 <= twistmul_io_B_r_106; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_108 <= twistmul_io_B_r_107; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_109 <= twistmul_io_B_r_108; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_109) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_9 <= 27'sh143ce2a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_109) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_9 <= 27'sh1bcb698; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_109) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_9 <= 27'shceebf3; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_109) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_9 <= 27'sh2623639; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_9 <= _GEN_254;
    end
    posres_9 <= $signed(twistmul_9_io_Y) < 27'sh0 ? $signed(_posres_T_57) : $signed(twistmul_9_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_9_REG <= posres_9 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_9_REG_1 <= _io_out_9_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_10_REG <= io_in_10;
    end else begin
      formernttbut_io_in_10_REG <= 27'sh0;
    end
    lbuf_io_in_2_REG_1 <= formernttbut_io_out_10; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_9 <= lbuf_1_io_out_2; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_8 <= 27'sh14f8291; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_8 <= 27'sh16462de; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_8 <= 27'sh1aae04e; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_8 <= 27'sh1c7df57; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_8 <= _GEN_262;
    end
    laternttbut_io_in_17_REG <= twidlemul_9_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_10 <= laternttbut_io_out_17; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_110 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_111 <= twistmul_io_B_r_110; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_112 <= twistmul_io_B_r_111; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_113 <= twistmul_io_B_r_112; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_114 <= twistmul_io_B_r_113; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_115 <= twistmul_io_B_r_114; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_116 <= twistmul_io_B_r_115; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_117 <= twistmul_io_B_r_116; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_118 <= twistmul_io_B_r_117; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_119 <= twistmul_io_B_r_118; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_120 <= twistmul_io_B_r_119; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_120) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_10 <= 27'sh12d4a7b; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_120) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_10 <= 27'sh42853e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_120) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_10 <= 27'sh189599f; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_120) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_10 <= 27'sh19342a2; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_10 <= _GEN_281;
    end
    posres_10 <= $signed(twistmul_10_io_Y) < 27'sh0 ? $signed(_posres_T_63) : $signed(twistmul_10_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_17_REG <= posres_10 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_17_REG_1 <= _io_out_17_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_11_REG <= io_in_11;
    end else begin
      formernttbut_io_in_11_REG <= 27'sh0;
    end
    lbuf_io_in_3_REG_1 <= formernttbut_io_out_11; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_10 <= lbuf_1_io_out_3; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_9 <= 27'sh14f601; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_9 <= 27'sh141282b; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_9 <= 27'sh1eba35f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_9 <= 27'sh964e76; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_9 <= _GEN_289;
    end
    laternttbut_io_in_25_REG <= twidlemul_10_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_11 <= laternttbut_io_out_25; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_121 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_122 <= twistmul_io_B_r_121; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_123 <= twistmul_io_B_r_122; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_124 <= twistmul_io_B_r_123; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_125 <= twistmul_io_B_r_124; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_126 <= twistmul_io_B_r_125; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_127 <= twistmul_io_B_r_126; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_128 <= twistmul_io_B_r_127; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_129 <= twistmul_io_B_r_128; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_130 <= twistmul_io_B_r_129; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_131 <= twistmul_io_B_r_130; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_131) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_11 <= 27'sh1a9ec2e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_131) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_11 <= 27'sh2380f16; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_131) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_11 <= 27'sh1df2627; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_131) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_11 <= 27'sh13850ae; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_11 <= _GEN_308;
    end
    posres_11 <= $signed(twistmul_11_io_Y) < 27'sh0 ? $signed(_posres_T_69) : $signed(twistmul_11_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_25_REG <= posres_11 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_25_REG_1 <= _io_out_25_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_12_REG <= io_in_12;
    end else begin
      formernttbut_io_in_12_REG <= 27'sh0;
    end
    lbuf_io_in_4_REG_1 <= formernttbut_io_out_12; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_11 <= lbuf_1_io_out_4; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_10 <= 27'sh58e39b; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_10 <= 27'sh2450d72; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_10 <= 27'sh1ffb28b; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_10 <= 27'sh808ca8; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_10 <= _GEN_316;
    end
    laternttbut_io_in_33_REG <= twidlemul_11_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_12 <= laternttbut_io_out_33; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_132 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_133 <= twistmul_io_B_r_132; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_134 <= twistmul_io_B_r_133; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_135 <= twistmul_io_B_r_134; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_136 <= twistmul_io_B_r_135; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_137 <= twistmul_io_B_r_136; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_138 <= twistmul_io_B_r_137; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_139 <= twistmul_io_B_r_138; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_140 <= twistmul_io_B_r_139; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_141 <= twistmul_io_B_r_140; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_142 <= twistmul_io_B_r_141; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_142) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_12 <= 27'sh1ca1f04; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_142) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_12 <= 27'sh4a52d6; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_142) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_12 <= 27'sh143dfc5; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_142) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_12 <= 27'sh2ae725; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_12 <= _GEN_335;
    end
    posres_12 <= $signed(twistmul_12_io_Y) < 27'sh0 ? $signed(_posres_T_75) : $signed(twistmul_12_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_33_REG <= posres_12 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_33_REG_1 <= _io_out_33_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_13_REG <= io_in_13;
    end else begin
      formernttbut_io_in_13_REG <= 27'sh0;
    end
    lbuf_io_in_5_REG_1 <= formernttbut_io_out_13; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_12 <= lbuf_1_io_out_5; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_11 <= 27'sh256dc48; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_11 <= 27'shdb42b6; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_11 <= 27'sh337b31; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_11 <= 27'sh1147351; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_11 <= _GEN_343;
    end
    laternttbut_io_in_41_REG <= twidlemul_12_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_13 <= laternttbut_io_out_41; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_143 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_144 <= twistmul_io_B_r_143; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_145 <= twistmul_io_B_r_144; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_146 <= twistmul_io_B_r_145; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_147 <= twistmul_io_B_r_146; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_148 <= twistmul_io_B_r_147; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_149 <= twistmul_io_B_r_148; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_150 <= twistmul_io_B_r_149; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_151 <= twistmul_io_B_r_150; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_152 <= twistmul_io_B_r_151; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_153 <= twistmul_io_B_r_152; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_153) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_13 <= 27'sh91f2f4; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_153) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_13 <= 27'sh5539ca; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_153) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_13 <= 27'sh4c4d47; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_153) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_13 <= 27'sh10d8769; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_13 <= _GEN_362;
    end
    posres_13 <= $signed(twistmul_13_io_Y) < 27'sh0 ? $signed(_posres_T_81) : $signed(twistmul_13_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_41_REG <= posres_13 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_41_REG_1 <= _io_out_41_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_14_REG <= io_in_14;
    end else begin
      formernttbut_io_in_14_REG <= 27'sh0;
    end
    lbuf_io_in_6_REG_1 <= formernttbut_io_out_14; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_13 <= lbuf_1_io_out_6; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_12 <= 27'sha2be9d; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_12 <= 27'shb2958; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_12 <= 27'shc12e94; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_12 <= 27'shc72340; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_12 <= _GEN_370;
    end
    laternttbut_io_in_49_REG <= twidlemul_13_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_14 <= laternttbut_io_out_49; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_154 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_155 <= twistmul_io_B_r_154; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_156 <= twistmul_io_B_r_155; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_157 <= twistmul_io_B_r_156; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_158 <= twistmul_io_B_r_157; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_159 <= twistmul_io_B_r_158; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_160 <= twistmul_io_B_r_159; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_161 <= twistmul_io_B_r_160; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_162 <= twistmul_io_B_r_161; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_163 <= twistmul_io_B_r_162; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_164 <= twistmul_io_B_r_163; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_164) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_14 <= 27'sh1e8090e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_164) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_14 <= 27'sh206f4aa; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_164) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_14 <= 27'sh3b88bc; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_164) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_14 <= 27'sh1803e22; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_14 <= _GEN_389;
    end
    posres_14 <= $signed(twistmul_14_io_Y) < 27'sh0 ? $signed(_posres_T_87) : $signed(twistmul_14_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_49_REG <= posres_14 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_49_REG_1 <= _io_out_49_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_15_REG <= io_in_15;
    end else begin
      formernttbut_io_in_15_REG <= 27'sh0;
    end
    lbuf_io_in_7_REG_1 <= formernttbut_io_out_15; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_14 <= lbuf_1_io_out_7; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_13 <= 27'sh15dd3c1; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_13 <= 27'sh35b2bb; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_13 <= 27'sh20bb5c1; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_13 <= 27'sh141282b; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_13 <= _GEN_397;
    end
    laternttbut_io_in_57_REG <= twidlemul_14_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_15 <= laternttbut_io_out_57; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_165 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_166 <= twistmul_io_B_r_165; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_167 <= twistmul_io_B_r_166; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_168 <= twistmul_io_B_r_167; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_169 <= twistmul_io_B_r_168; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_170 <= twistmul_io_B_r_169; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_171 <= twistmul_io_B_r_170; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_172 <= twistmul_io_B_r_171; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_173 <= twistmul_io_B_r_172; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_174 <= twistmul_io_B_r_173; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_175 <= twistmul_io_B_r_174; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_175) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_15 <= 27'sh159930a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_175) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_15 <= 27'sh2ff0b9; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_175) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_15 <= 27'sh141442b; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_175) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_15 <= 27'sh22e0e7f; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_15 <= _GEN_416;
    end
    posres_15 <= $signed(twistmul_15_io_Y) < 27'sh0 ? $signed(_posres_T_93) : $signed(twistmul_15_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_57_REG <= posres_15 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_57_REG_1 <= _io_out_57_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_16_REG <= io_in_16;
    end else begin
      formernttbut_io_in_16_REG <= 27'sh0;
    end
    lbuf_io_in_0_REG_2 <= formernttbut_io_out_16; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_15 <= lbuf_2_io_out_0; // @[src/main/scala/NTT.scala 169:46]
    laternttbut_io_in_2_REG <= twidlemul_15_io_Y; // @[src/main/scala/NTT.scala 171:66]
    twistmul_io_A_REG_16 <= laternttbut_io_out_2; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_176 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_177 <= twistmul_io_B_r_176; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_178 <= twistmul_io_B_r_177; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_179 <= twistmul_io_B_r_178; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_180 <= twistmul_io_B_r_179; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_181 <= twistmul_io_B_r_180; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_182 <= twistmul_io_B_r_181; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_183 <= twistmul_io_B_r_182; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_184 <= twistmul_io_B_r_183; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_185 <= twistmul_io_B_r_184; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_186 <= twistmul_io_B_r_185; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_186) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_16 <= 27'sh21c2b0; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_186) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_16 <= 27'sh248021a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_186) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_16 <= 27'shd4e932; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_186) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_16 <= 27'shb260a; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_16 <= _GEN_435;
    end
    posres_16 <= $signed(twistmul_16_io_Y) < 27'sh0 ? $signed(_posres_T_99) : $signed(twistmul_16_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_2_REG <= posres_16 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_2_REG_1 <= _io_out_2_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_17_REG <= io_in_17;
    end else begin
      formernttbut_io_in_17_REG <= 27'sh0;
    end
    lbuf_io_in_1_REG_2 <= formernttbut_io_out_17; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_16 <= lbuf_2_io_out_1; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_14 <= 27'sh10e1470; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_14 <= 27'shc902cb; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_14 <= 27'sh141282b; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_14 <= 27'sh165bfbb; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_14 <= _GEN_443;
    end
    laternttbut_io_in_10_REG <= twidlemul_16_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_17 <= laternttbut_io_out_10; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_187 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_188 <= twistmul_io_B_r_187; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_189 <= twistmul_io_B_r_188; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_190 <= twistmul_io_B_r_189; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_191 <= twistmul_io_B_r_190; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_192 <= twistmul_io_B_r_191; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_193 <= twistmul_io_B_r_192; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_194 <= twistmul_io_B_r_193; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_195 <= twistmul_io_B_r_194; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_196 <= twistmul_io_B_r_195; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_197 <= twistmul_io_B_r_196; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_197) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_17 <= 27'sh32a058; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_197) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_17 <= 27'sh2178e15; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_197) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_17 <= 27'sh1326be5; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_197) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_17 <= 27'shcd1995; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_17 <= _GEN_462;
    end
    posres_17 <= $signed(twistmul_17_io_Y) < 27'sh0 ? $signed(_posres_T_105) : $signed(twistmul_17_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_10_REG <= posres_17 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_10_REG_1 <= _io_out_10_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_18_REG <= io_in_18;
    end else begin
      formernttbut_io_in_18_REG <= 27'sh0;
    end
    lbuf_io_in_2_REG_2 <= formernttbut_io_out_18; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_17 <= lbuf_2_io_out_2; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_15 <= 27'sh698090; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_15 <= 27'she5c898; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_15 <= 27'shb2958; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_15 <= 27'sh386a2a; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_15 <= _GEN_470;
    end
    laternttbut_io_in_18_REG <= twidlemul_17_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_18 <= laternttbut_io_out_18; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_198 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_199 <= twistmul_io_B_r_198; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_200 <= twistmul_io_B_r_199; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_201 <= twistmul_io_B_r_200; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_202 <= twistmul_io_B_r_201; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_203 <= twistmul_io_B_r_202; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_204 <= twistmul_io_B_r_203; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_205 <= twistmul_io_B_r_204; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_206 <= twistmul_io_B_r_205; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_207 <= twistmul_io_B_r_206; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_208 <= twistmul_io_B_r_207; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_208) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_18 <= 27'shd76acc; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_208) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_18 <= 27'sh21a476f; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_208) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_18 <= 27'shef4778; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_208) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_18 <= 27'she5f180; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_18 <= _GEN_489;
    end
    posres_18 <= $signed(twistmul_18_io_Y) < 27'sh0 ? $signed(_posres_T_111) : $signed(twistmul_18_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_18_REG <= posres_18 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_18_REG_1 <= _io_out_18_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_19_REG <= io_in_19;
    end else begin
      formernttbut_io_in_19_REG <= 27'sh0;
    end
    lbuf_io_in_3_REG_2 <= formernttbut_io_out_19; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_18 <= lbuf_2_io_out_3; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_16 <= 27'sh60a331; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_16 <= 27'sh3267bb; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_16 <= 27'sh2cdf10; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_16 <= 27'sh172167a; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_16 <= _GEN_497;
    end
    laternttbut_io_in_26_REG <= twidlemul_18_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_19 <= laternttbut_io_out_26; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_209 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_210 <= twistmul_io_B_r_209; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_211 <= twistmul_io_B_r_210; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_212 <= twistmul_io_B_r_211; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_213 <= twistmul_io_B_r_212; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_214 <= twistmul_io_B_r_213; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_215 <= twistmul_io_B_r_214; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_216 <= twistmul_io_B_r_215; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_217 <= twistmul_io_B_r_216; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_218 <= twistmul_io_B_r_217; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_219 <= twistmul_io_B_r_218; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_219) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_19 <= 27'sh2332202; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_219) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_19 <= 27'shd9a1c7; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_219) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_19 <= 27'sh153c48d; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_219) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_19 <= 27'sh588052; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_19 <= _GEN_516;
    end
    posres_19 <= $signed(twistmul_19_io_Y) < 27'sh0 ? $signed(_posres_T_117) : $signed(twistmul_19_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_26_REG <= posres_19 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_26_REG_1 <= _io_out_26_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_20_REG <= io_in_20;
    end else begin
      formernttbut_io_in_20_REG <= 27'sh0;
    end
    lbuf_io_in_4_REG_2 <= formernttbut_io_out_20; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_19 <= lbuf_2_io_out_4; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_17 <= 27'sh514f38; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_17 <= 27'sh25b4de4; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_17 <= 27'sh1f50a9d; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_17 <= 27'sh438d47; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_17 <= _GEN_524;
    end
    laternttbut_io_in_34_REG <= twidlemul_19_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_20 <= laternttbut_io_out_34; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_220 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_221 <= twistmul_io_B_r_220; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_222 <= twistmul_io_B_r_221; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_223 <= twistmul_io_B_r_222; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_224 <= twistmul_io_B_r_223; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_225 <= twistmul_io_B_r_224; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_226 <= twistmul_io_B_r_225; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_227 <= twistmul_io_B_r_226; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_228 <= twistmul_io_B_r_227; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_229 <= twistmul_io_B_r_228; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_230 <= twistmul_io_B_r_229; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_230) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_20 <= 27'shb6d15a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_230) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_20 <= 27'sh1d88d5d; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_230) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_20 <= 27'sh1ef2685; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_230) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_20 <= 27'sh20c0673; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_20 <= _GEN_543;
    end
    posres_20 <= $signed(twistmul_20_io_Y) < 27'sh0 ? $signed(_posres_T_123) : $signed(twistmul_20_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_34_REG <= posres_20 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_34_REG_1 <= _io_out_34_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_21_REG <= io_in_21;
    end else begin
      formernttbut_io_in_21_REG <= 27'sh0;
    end
    lbuf_io_in_5_REG_2 <= formernttbut_io_out_21; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_20 <= lbuf_2_io_out_5; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_18 <= 27'sh32021d; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_18 <= 27'sh178519c; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_18 <= 27'sh15dd3c1; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_18 <= 27'shfc7d3e; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_18 <= _GEN_551;
    end
    laternttbut_io_in_42_REG <= twidlemul_20_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_21 <= laternttbut_io_out_42; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_231 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_232 <= twistmul_io_B_r_231; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_233 <= twistmul_io_B_r_232; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_234 <= twistmul_io_B_r_233; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_235 <= twistmul_io_B_r_234; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_236 <= twistmul_io_B_r_235; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_237 <= twistmul_io_B_r_236; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_238 <= twistmul_io_B_r_237; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_239 <= twistmul_io_B_r_238; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_240 <= twistmul_io_B_r_239; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_241 <= twistmul_io_B_r_240; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_241) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_21 <= 27'sh16e6a07; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_241) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_21 <= 27'sh23d086d; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_241) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_21 <= 27'sh98af42; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_241) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_21 <= 27'sh1e57b35; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_21 <= _GEN_570;
    end
    posres_21 <= $signed(twistmul_21_io_Y) < 27'sh0 ? $signed(_posres_T_129) : $signed(twistmul_21_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_42_REG <= posres_21 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_42_REG_1 <= _io_out_42_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_22_REG <= io_in_22;
    end else begin
      formernttbut_io_in_22_REG <= 27'sh0;
    end
    lbuf_io_in_6_REG_2 <= formernttbut_io_out_22; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_21 <= lbuf_2_io_out_6; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_19 <= 27'sh5e3fa8; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_19 <= 27'shb111e0; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_19 <= 27'sh1539091; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_19 <= 27'sh1147351; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_19 <= _GEN_578;
    end
    laternttbut_io_in_50_REG <= twidlemul_21_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_22 <= laternttbut_io_out_50; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_242 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_243 <= twistmul_io_B_r_242; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_244 <= twistmul_io_B_r_243; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_245 <= twistmul_io_B_r_244; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_246 <= twistmul_io_B_r_245; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_247 <= twistmul_io_B_r_246; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_248 <= twistmul_io_B_r_247; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_249 <= twistmul_io_B_r_248; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_250 <= twistmul_io_B_r_249; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_251 <= twistmul_io_B_r_250; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_252 <= twistmul_io_B_r_251; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_252) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_22 <= 27'sh501c9e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_252) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_22 <= 27'she3e88; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_252) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_22 <= 27'sh1e85193; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_252) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_22 <= 27'shed8933; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_22 <= _GEN_597;
    end
    posres_22 <= $signed(twistmul_22_io_Y) < 27'sh0 ? $signed(_posres_T_135) : $signed(twistmul_22_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_50_REG <= posres_22 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_50_REG_1 <= _io_out_50_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_23_REG <= io_in_23;
    end else begin
      formernttbut_io_in_23_REG <= 27'sh0;
    end
    lbuf_io_in_7_REG_2 <= formernttbut_io_out_23; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_22 <= lbuf_2_io_out_7; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_20 <= 27'sh16352c6; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_20 <= 27'sh1ec7314; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_20 <= 27'sh26082e6; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_20 <= 27'sh1989d25; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_20 <= _GEN_605;
    end
    laternttbut_io_in_58_REG <= twidlemul_22_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_23 <= laternttbut_io_out_58; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_253 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_254 <= twistmul_io_B_r_253; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_255 <= twistmul_io_B_r_254; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_256 <= twistmul_io_B_r_255; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_257 <= twistmul_io_B_r_256; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_258 <= twistmul_io_B_r_257; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_259 <= twistmul_io_B_r_258; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_260 <= twistmul_io_B_r_259; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_261 <= twistmul_io_B_r_260; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_262 <= twistmul_io_B_r_261; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_263 <= twistmul_io_B_r_262; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_263) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_23 <= 27'sh144e487; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_263) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_23 <= 27'sh11899b5; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_263) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_23 <= 27'sh1e64898; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_263) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_23 <= 27'sh1d3018b; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_23 <= _GEN_624;
    end
    posres_23 <= $signed(twistmul_23_io_Y) < 27'sh0 ? $signed(_posres_T_141) : $signed(twistmul_23_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_58_REG <= posres_23 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_58_REG_1 <= _io_out_58_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_24_REG <= io_in_24;
    end else begin
      formernttbut_io_in_24_REG <= 27'sh0;
    end
    lbuf_io_in_0_REG_3 <= formernttbut_io_out_24; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_23 <= lbuf_3_io_out_0; // @[src/main/scala/NTT.scala 169:46]
    laternttbut_io_in_3_REG <= twidlemul_23_io_Y; // @[src/main/scala/NTT.scala 171:66]
    twistmul_io_A_REG_24 <= laternttbut_io_out_3; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_264 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_265 <= twistmul_io_B_r_264; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_266 <= twistmul_io_B_r_265; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_267 <= twistmul_io_B_r_266; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_268 <= twistmul_io_B_r_267; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_269 <= twistmul_io_B_r_268; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_270 <= twistmul_io_B_r_269; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_271 <= twistmul_io_B_r_270; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_272 <= twistmul_io_B_r_271; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_273 <= twistmul_io_B_r_272; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_274 <= twistmul_io_B_r_273; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_274) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_24 <= 27'shdcf1d2; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_274) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_24 <= 27'sh152e894; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_274) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_24 <= 27'sh1aa8201; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_274) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_24 <= 27'sh95160a; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_24 <= _GEN_643;
    end
    posres_24 <= $signed(twistmul_24_io_Y) < 27'sh0 ? $signed(_posres_T_147) : $signed(twistmul_24_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_3_REG <= posres_24 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_3_REG_1 <= _io_out_3_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_25_REG <= io_in_25;
    end else begin
      formernttbut_io_in_25_REG <= 27'sh0;
    end
    lbuf_io_in_1_REG_3 <= formernttbut_io_out_25; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_24 <= lbuf_3_io_out_1; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_21 <= 27'sh1efa4a5; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_21 <= 27'sh172167a; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_21 <= 27'sh12408ce; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_21 <= 27'sh1aecab5; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_21 <= _GEN_651;
    end
    laternttbut_io_in_11_REG <= twidlemul_24_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_25 <= laternttbut_io_out_11; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_275 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_276 <= twistmul_io_B_r_275; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_277 <= twistmul_io_B_r_276; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_278 <= twistmul_io_B_r_277; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_279 <= twistmul_io_B_r_278; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_280 <= twistmul_io_B_r_279; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_281 <= twistmul_io_B_r_280; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_282 <= twistmul_io_B_r_281; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_283 <= twistmul_io_B_r_282; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_284 <= twistmul_io_B_r_283; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_285 <= twistmul_io_B_r_284; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_285) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_25 <= 27'sh2304f41; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_285) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_25 <= 27'sh38c300; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_285) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_25 <= 27'sh127ee0c; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_285) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_25 <= 27'sh1c16cc1; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_25 <= _GEN_670;
    end
    posres_25 <= $signed(twistmul_25_io_Y) < 27'sh0 ? $signed(_posres_T_153) : $signed(twistmul_25_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_11_REG <= posres_25 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_11_REG_1 <= _io_out_11_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_26_REG <= io_in_26;
    end else begin
      formernttbut_io_in_26_REG <= 27'sh0;
    end
    lbuf_io_in_2_REG_3 <= formernttbut_io_out_26; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_25 <= lbuf_3_io_out_2; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_22 <= 27'sh1d0b4fb; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_22 <= 27'sh1147351; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_22 <= 27'sh2638a63; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_22 <= 27'she805f1; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_22 <= _GEN_678;
    end
    laternttbut_io_in_19_REG <= twidlemul_25_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_26 <= laternttbut_io_out_19; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_286 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_287 <= twistmul_io_B_r_286; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_288 <= twistmul_io_B_r_287; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_289 <= twistmul_io_B_r_288; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_290 <= twistmul_io_B_r_289; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_291 <= twistmul_io_B_r_290; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_292 <= twistmul_io_B_r_291; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_293 <= twistmul_io_B_r_292; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_294 <= twistmul_io_B_r_293; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_295 <= twistmul_io_B_r_294; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_296 <= twistmul_io_B_r_295; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_296) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_26 <= 27'sh248cd4; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_296) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_26 <= 27'sh1e5eb17; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_296) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_26 <= 27'sh2baf1; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_296) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_26 <= 27'shc57e52; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_26 <= _GEN_697;
    end
    posres_26 <= $signed(twistmul_26_io_Y) < 27'sh0 ? $signed(_posres_T_159) : $signed(twistmul_26_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_19_REG <= posres_26 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_19_REG_1 <= _io_out_19_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_27_REG <= io_in_27;
    end else begin
      formernttbut_io_in_27_REG <= 27'sh0;
    end
    lbuf_io_in_3_REG_3 <= formernttbut_io_out_27; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_26 <= lbuf_3_io_out_3; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_23 <= 27'sh2036d77; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_23 <= 27'sh10d4683; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_23 <= 27'sh19af439; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_23 <= 27'shc3e842; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_23 <= _GEN_705;
    end
    laternttbut_io_in_27_REG <= twidlemul_26_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_27 <= laternttbut_io_out_27; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_297 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_298 <= twistmul_io_B_r_297; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_299 <= twistmul_io_B_r_298; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_300 <= twistmul_io_B_r_299; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_301 <= twistmul_io_B_r_300; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_302 <= twistmul_io_B_r_301; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_303 <= twistmul_io_B_r_302; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_304 <= twistmul_io_B_r_303; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_305 <= twistmul_io_B_r_304; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_306 <= twistmul_io_B_r_305; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_307 <= twistmul_io_B_r_306; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_307) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_27 <= 27'shf930fe; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_307) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_27 <= 27'sh1f4b5a4; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_307) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_27 <= 27'sh9ff2fa; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_307) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_27 <= 27'sh7ace29; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_27 <= _GEN_724;
    end
    posres_27 <= $signed(twistmul_27_io_Y) < 27'sh0 ? $signed(_posres_T_165) : $signed(twistmul_27_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_27_REG <= posres_27 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_27_REG_1 <= _io_out_27_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_28_REG <= io_in_28;
    end else begin
      formernttbut_io_in_28_REG <= 27'sh0;
    end
    lbuf_io_in_4_REG_3 <= formernttbut_io_out_28; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_27 <= lbuf_3_io_out_4; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_24 <= 27'sh15a9737; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_24 <= 27'sh14f8291; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_24 <= 27'sh26fca00; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_24 <= 27'sh16462de; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_24 <= _GEN_732;
    end
    laternttbut_io_in_35_REG <= twidlemul_27_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_28 <= laternttbut_io_out_35; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_308 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_309 <= twistmul_io_B_r_308; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_310 <= twistmul_io_B_r_309; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_311 <= twistmul_io_B_r_310; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_312 <= twistmul_io_B_r_311; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_313 <= twistmul_io_B_r_312; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_314 <= twistmul_io_B_r_313; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_315 <= twistmul_io_B_r_314; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_316 <= twistmul_io_B_r_315; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_317 <= twistmul_io_B_r_316; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_318 <= twistmul_io_B_r_317; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_318) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_28 <= 27'sh14986d7; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_318) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_28 <= 27'sh168998f; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_318) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_28 <= 27'sh15df810; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_318) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_28 <= 27'she00bf7; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_28 <= _GEN_751;
    end
    posres_28 <= $signed(twistmul_28_io_Y) < 27'sh0 ? $signed(_posres_T_171) : $signed(twistmul_28_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_35_REG <= posres_28 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_35_REG_1 <= _io_out_35_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_29_REG <= io_in_29;
    end else begin
      formernttbut_io_in_29_REG <= 27'sh0;
    end
    lbuf_io_in_5_REG_3 <= formernttbut_io_out_29; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_28 <= lbuf_3_io_out_5; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_25 <= 27'sh1f2bbe0; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_25 <= 27'sh66d422; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_25 <= 27'sh1cad62; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_25 <= 27'sh1989d25; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_25 <= _GEN_759;
    end
    laternttbut_io_in_43_REG <= twidlemul_28_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_29 <= laternttbut_io_out_43; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_319 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_320 <= twistmul_io_B_r_319; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_321 <= twistmul_io_B_r_320; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_322 <= twistmul_io_B_r_321; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_323 <= twistmul_io_B_r_322; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_324 <= twistmul_io_B_r_323; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_325 <= twistmul_io_B_r_324; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_326 <= twistmul_io_B_r_325; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_327 <= twistmul_io_B_r_326; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_328 <= twistmul_io_B_r_327; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_329 <= twistmul_io_B_r_328; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_329) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_29 <= 27'sh10cbd6a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_329) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_29 <= 27'sh1db0246; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_329) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_29 <= 27'sh1a7dfd7; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_329) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_29 <= 27'sh22c38fb; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_29 <= _GEN_778;
    end
    posres_29 <= $signed(twistmul_29_io_Y) < 27'sh0 ? $signed(_posres_T_177) : $signed(twistmul_29_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_43_REG <= posres_29 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_43_REG_1 <= _io_out_43_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_30_REG <= io_in_30;
    end else begin
      formernttbut_io_in_30_REG <= 27'sh0;
    end
    lbuf_io_in_6_REG_3 <= formernttbut_io_out_30; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_29 <= lbuf_3_io_out_6; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_26 <= 27'sh7cc20; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_26 <= 27'sh14f601; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_26 <= 27'shbc8431; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_26 <= 27'sh141282b; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_26 <= _GEN_786;
    end
    laternttbut_io_in_51_REG <= twidlemul_29_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_30 <= laternttbut_io_out_51; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_330 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_331 <= twistmul_io_B_r_330; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_332 <= twistmul_io_B_r_331; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_333 <= twistmul_io_B_r_332; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_334 <= twistmul_io_B_r_333; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_335 <= twistmul_io_B_r_334; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_336 <= twistmul_io_B_r_335; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_337 <= twistmul_io_B_r_336; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_338 <= twistmul_io_B_r_337; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_339 <= twistmul_io_B_r_338; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_340 <= twistmul_io_B_r_339; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_340) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_30 <= 27'sh1c64d77; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_340) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_30 <= 27'sh7ad470; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_340) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_30 <= 27'sh1a771c; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_340) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_30 <= 27'sh1a105e7; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_30 <= _GEN_805;
    end
    posres_30 <= $signed(twistmul_30_io_Y) < 27'sh0 ? $signed(_posres_T_183) : $signed(twistmul_30_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_51_REG <= posres_30 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_51_REG_1 <= _io_out_51_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_31_REG <= io_in_31;
    end else begin
      formernttbut_io_in_31_REG <= 27'sh0;
    end
    lbuf_io_in_7_REG_3 <= formernttbut_io_out_31; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_30 <= lbuf_3_io_out_7; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_27 <= 27'sha3615e; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_27 <= 27'sh1c2a1; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_27 <= 27'sh1a20ff5; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_27 <= 27'sh27b14c; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_27 <= _GEN_813;
    end
    laternttbut_io_in_59_REG <= twidlemul_30_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_31 <= laternttbut_io_out_59; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_341 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_342 <= twistmul_io_B_r_341; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_343 <= twistmul_io_B_r_342; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_344 <= twistmul_io_B_r_343; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_345 <= twistmul_io_B_r_344; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_346 <= twistmul_io_B_r_345; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_347 <= twistmul_io_B_r_346; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_348 <= twistmul_io_B_r_347; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_349 <= twistmul_io_B_r_348; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_350 <= twistmul_io_B_r_349; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_351 <= twistmul_io_B_r_350; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_351) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_31 <= 27'shaf3bf8; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_351) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_31 <= 27'sh1cb1008; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_351) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_31 <= 27'sh4b9c66; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_351) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_31 <= 27'sh12803ea; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_31 <= _GEN_832;
    end
    posres_31 <= $signed(twistmul_31_io_Y) < 27'sh0 ? $signed(_posres_T_189) : $signed(twistmul_31_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_59_REG <= posres_31 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_59_REG_1 <= _io_out_59_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_32_REG <= io_in_32;
    end else begin
      formernttbut_io_in_32_REG <= 27'sh0;
    end
    lbuf_io_in_0_REG_4 <= formernttbut_io_out_32; // @[src/main/scala/NTT.scala 163:37]
    laternttbut_io_in_4_r <= lbuf_4_io_out_0; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    laternttbut_io_in_4_r_1 <= laternttbut_io_in_4_r; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    laternttbut_io_in_4_r_2 <= laternttbut_io_in_4_r_1; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    laternttbut_io_in_4_r_3 <= laternttbut_io_in_4_r_2; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    laternttbut_io_in_4_r_4 <= laternttbut_io_in_4_r_3; // @[src/main/scala/NTT.scala 166:{72,72,72}]
    twistmul_io_A_REG_32 <= laternttbut_io_out_4; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_352 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_353 <= twistmul_io_B_r_352; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_354 <= twistmul_io_B_r_353; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_355 <= twistmul_io_B_r_354; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_356 <= twistmul_io_B_r_355; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_357 <= twistmul_io_B_r_356; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_358 <= twistmul_io_B_r_357; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_359 <= twistmul_io_B_r_358; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_360 <= twistmul_io_B_r_359; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_361 <= twistmul_io_B_r_360; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_362 <= twistmul_io_B_r_361; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_362) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_32 <= 27'sh23dad60; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_362) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_32 <= 27'sh1ee920e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_362) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_32 <= 27'she7aeb; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_362) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_32 <= 27'sh113cbfa; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_32 <= _GEN_856;
    end
    posres_32 <= $signed(twistmul_32_io_Y) < 27'sh0 ? $signed(_posres_T_195) : $signed(twistmul_32_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_4_REG <= posres_32 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_4_REG_1 <= _io_out_4_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_33_REG <= io_in_33;
    end else begin
      formernttbut_io_in_33_REG <= 27'sh0;
    end
    lbuf_io_in_1_REG_4 <= formernttbut_io_out_33; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_31 <= lbuf_4_io_out_1; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_28 <= 27'sh25607a1; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_28 <= 27'sh1c5ed12; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_28 <= 27'sh8c5b7d; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_28 <= 27'sh92a061; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_28 <= _GEN_864;
    end
    laternttbut_io_in_12_REG <= twidlemul_31_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_33 <= laternttbut_io_out_12; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_363 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_364 <= twistmul_io_B_r_363; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_365 <= twistmul_io_B_r_364; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_366 <= twistmul_io_B_r_365; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_367 <= twistmul_io_B_r_366; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_368 <= twistmul_io_B_r_367; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_369 <= twistmul_io_B_r_368; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_370 <= twistmul_io_B_r_369; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_371 <= twistmul_io_B_r_370; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_372 <= twistmul_io_B_r_371; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_373 <= twistmul_io_B_r_372; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_373) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_33 <= 27'sh14ae195; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_373) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_33 <= 27'sh12cc855; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_373) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_33 <= 27'sh203d348; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_373) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_33 <= 27'sh253e4d3; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_33 <= _GEN_883;
    end
    posres_33 <= $signed(twistmul_33_io_Y) < 27'sh0 ? $signed(_posres_T_201) : $signed(twistmul_33_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_12_REG <= posres_33 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_12_REG_1 <= _io_out_12_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_34_REG <= io_in_34;
    end else begin
      formernttbut_io_in_34_REG <= 27'sh0;
    end
    lbuf_io_in_2_REG_4 <= formernttbut_io_out_34; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_32 <= lbuf_4_io_out_2; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_29 <= 27'sh4f26a5; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_29 <= 27'she04587; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_29 <= 27'sh14159da; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_29 <= 27'sh1ad980f; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_29 <= _GEN_891;
    end
    laternttbut_io_in_20_REG <= twidlemul_32_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_34 <= laternttbut_io_out_20; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_374 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_375 <= twistmul_io_B_r_374; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_376 <= twistmul_io_B_r_375; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_377 <= twistmul_io_B_r_376; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_378 <= twistmul_io_B_r_377; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_379 <= twistmul_io_B_r_378; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_380 <= twistmul_io_B_r_379; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_381 <= twistmul_io_B_r_380; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_382 <= twistmul_io_B_r_381; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_383 <= twistmul_io_B_r_382; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_384 <= twistmul_io_B_r_383; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_384) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_34 <= 27'sh22eb3c3; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_384) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_34 <= 27'sh862474; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_384) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_34 <= 27'sh9d01c4; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_384) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_34 <= 27'sh14e80dd; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_34 <= _GEN_910;
    end
    posres_34 <= $signed(twistmul_34_io_Y) < 27'sh0 ? $signed(_posres_T_207) : $signed(twistmul_34_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_20_REG <= posres_34 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_20_REG_1 <= _io_out_20_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_35_REG <= io_in_35;
    end else begin
      formernttbut_io_in_35_REG <= 27'sh0;
    end
    lbuf_io_in_3_REG_4 <= formernttbut_io_out_35; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_33 <= lbuf_4_io_out_3; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_30 <= 27'sh2700f5f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_30 <= 27'shae4291; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_30 <= 27'sh29bf9b; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_30 <= 27'sh1ea0c91; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_30 <= _GEN_918;
    end
    laternttbut_io_in_28_REG <= twidlemul_33_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_35 <= laternttbut_io_out_28; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_385 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_386 <= twistmul_io_B_r_385; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_387 <= twistmul_io_B_r_386; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_388 <= twistmul_io_B_r_387; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_389 <= twistmul_io_B_r_388; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_390 <= twistmul_io_B_r_389; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_391 <= twistmul_io_B_r_390; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_392 <= twistmul_io_B_r_391; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_393 <= twistmul_io_B_r_392; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_394 <= twistmul_io_B_r_393; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_395 <= twistmul_io_B_r_394; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_395) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_35 <= 27'sh5a12d2; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_395) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_35 <= 27'sh24db282; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_395) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_35 <= 27'sh238f2a5; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_395) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_35 <= 27'sh1e402dd; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_35 <= _GEN_937;
    end
    posres_35 <= $signed(twistmul_35_io_Y) < 27'sh0 ? $signed(_posres_T_213) : $signed(twistmul_35_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_28_REG <= posres_35 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_28_REG_1 <= _io_out_28_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_36_REG <= io_in_36;
    end else begin
      formernttbut_io_in_36_REG <= 27'sh0;
    end
    lbuf_io_in_4_REG_4 <= formernttbut_io_out_36; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_34 <= lbuf_4_io_out_4; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_31 <= 27'sh2018e2a; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_31 <= 27'sh1b3a84f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_31 <= 27'sh3207bf; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_31 <= 27'sh1f9a25f; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_31 <= _GEN_945;
    end
    laternttbut_io_in_36_REG <= twidlemul_34_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_36 <= laternttbut_io_out_36; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_396 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_397 <= twistmul_io_B_r_396; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_398 <= twistmul_io_B_r_397; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_399 <= twistmul_io_B_r_398; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_400 <= twistmul_io_B_r_399; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_401 <= twistmul_io_B_r_400; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_402 <= twistmul_io_B_r_401; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_403 <= twistmul_io_B_r_402; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_404 <= twistmul_io_B_r_403; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_405 <= twistmul_io_B_r_404; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_406 <= twistmul_io_B_r_405; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_406) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_36 <= 27'sh154b6f3; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_406) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_36 <= 27'sh175b5c9; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_406) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_36 <= 27'sh1c40d95; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_406) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_36 <= 27'sh20da109; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_36 <= _GEN_964;
    end
    posres_36 <= $signed(twistmul_36_io_Y) < 27'sh0 ? $signed(_posres_T_219) : $signed(twistmul_36_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_36_REG <= posres_36 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_36_REG_1 <= _io_out_36_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_37_REG <= io_in_37;
    end else begin
      formernttbut_io_in_37_REG <= 27'sh0;
    end
    lbuf_io_in_5_REG_4 <= formernttbut_io_out_37; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_35 <= lbuf_4_io_out_5; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_32 <= 27'sh20e12d7; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_32 <= 27'sh2095fcf; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_32 <= 27'she90504; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_32 <= 27'sh174d73c; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_32 <= _GEN_972;
    end
    laternttbut_io_in_44_REG <= twidlemul_35_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_37 <= laternttbut_io_out_44; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_407 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_408 <= twistmul_io_B_r_407; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_409 <= twistmul_io_B_r_408; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_410 <= twistmul_io_B_r_409; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_411 <= twistmul_io_B_r_410; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_412 <= twistmul_io_B_r_411; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_413 <= twistmul_io_B_r_412; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_414 <= twistmul_io_B_r_413; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_415 <= twistmul_io_B_r_414; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_416 <= twistmul_io_B_r_415; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_417 <= twistmul_io_B_r_416; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_417) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_37 <= 27'sh1e5803d; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_417) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_37 <= 27'sh268bf09; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_417) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_37 <= 27'sh2510ca3; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_417) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_37 <= 27'sh1d7cd6; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_37 <= _GEN_991;
    end
    posres_37 <= $signed(twistmul_37_io_Y) < 27'sh0 ? $signed(_posres_T_225) : $signed(twistmul_37_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_44_REG <= posres_37 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_44_REG_1 <= _io_out_44_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_38_REG <= io_in_38;
    end else begin
      formernttbut_io_in_38_REG <= 27'sh0;
    end
    lbuf_io_in_6_REG_4 <= formernttbut_io_out_38; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_36 <= lbuf_4_io_out_6; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_33 <= 27'sh142edd6; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_33 <= 27'sh9a8116; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_33 <= 27'sh2022325; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_33 <= 27'sh22cd50b; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_33 <= _GEN_999;
    end
    laternttbut_io_in_52_REG <= twidlemul_36_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_38 <= laternttbut_io_out_52; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_418 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_419 <= twistmul_io_B_r_418; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_420 <= twistmul_io_B_r_419; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_421 <= twistmul_io_B_r_420; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_422 <= twistmul_io_B_r_421; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_423 <= twistmul_io_B_r_422; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_424 <= twistmul_io_B_r_423; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_425 <= twistmul_io_B_r_424; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_426 <= twistmul_io_B_r_425; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_427 <= twistmul_io_B_r_426; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_428 <= twistmul_io_B_r_427; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_428) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_38 <= 27'sh22c0b5a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_428) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_38 <= 27'sheeb15e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_428) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_38 <= 27'sh9be248; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_428) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_38 <= 27'sh1ac7862; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_38 <= _GEN_1018;
    end
    posres_38 <= $signed(twistmul_38_io_Y) < 27'sh0 ? $signed(_posres_T_231) : $signed(twistmul_38_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_52_REG <= posres_38 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_52_REG_1 <= _io_out_52_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_39_REG <= io_in_39;
    end else begin
      formernttbut_io_in_39_REG <= 27'sh0;
    end
    lbuf_io_in_7_REG_4 <= formernttbut_io_out_39; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_37 <= lbuf_4_io_out_7; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_34 <= 27'she50df5; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_34 <= 27'sh21dec0a; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_34 <= 27'sh146e370; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_34 <= 27'sha25d4d; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_34 <= _GEN_1026;
    end
    laternttbut_io_in_60_REG <= twidlemul_37_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_39 <= laternttbut_io_out_60; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_429 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_430 <= twistmul_io_B_r_429; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_431 <= twistmul_io_B_r_430; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_432 <= twistmul_io_B_r_431; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_433 <= twistmul_io_B_r_432; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_434 <= twistmul_io_B_r_433; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_435 <= twistmul_io_B_r_434; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_436 <= twistmul_io_B_r_435; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_437 <= twistmul_io_B_r_436; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_438 <= twistmul_io_B_r_437; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_439 <= twistmul_io_B_r_438; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_439) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_39 <= 27'sh194819b; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_439) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_39 <= 27'sh1386597; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_439) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_39 <= 27'sh260f9c3; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_439) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_39 <= 27'sh1c57e5d; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_39 <= _GEN_1045;
    end
    posres_39 <= $signed(twistmul_39_io_Y) < 27'sh0 ? $signed(_posres_T_237) : $signed(twistmul_39_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_60_REG <= posres_39 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_60_REG_1 <= _io_out_60_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_40_REG <= io_in_40;
    end else begin
      formernttbut_io_in_40_REG <= 27'sh0;
    end
    lbuf_io_in_0_REG_5 <= formernttbut_io_out_40; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_38 <= lbuf_5_io_out_0; // @[src/main/scala/NTT.scala 169:46]
    laternttbut_io_in_5_REG <= twidlemul_38_io_Y; // @[src/main/scala/NTT.scala 171:66]
    twistmul_io_A_REG_40 <= laternttbut_io_out_5; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_440 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_441 <= twistmul_io_B_r_440; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_442 <= twistmul_io_B_r_441; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_443 <= twistmul_io_B_r_442; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_444 <= twistmul_io_B_r_443; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_445 <= twistmul_io_B_r_444; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_446 <= twistmul_io_B_r_445; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_447 <= twistmul_io_B_r_446; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_448 <= twistmul_io_B_r_447; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_449 <= twistmul_io_B_r_448; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_450 <= twistmul_io_B_r_449; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_450) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_40 <= 27'sh200ee9b; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_450) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_40 <= 27'sh196671c; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_450) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_40 <= 27'sh3e3c1d; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_450) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_40 <= 27'shc94e88; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_40 <= _GEN_1064;
    end
    posres_40 <= $signed(twistmul_40_io_Y) < 27'sh0 ? $signed(_posres_T_243) : $signed(twistmul_40_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_5_REG <= posres_40 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_5_REG_1 <= _io_out_5_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_41_REG <= io_in_41;
    end else begin
      formernttbut_io_in_41_REG <= 27'sh0;
    end
    lbuf_io_in_1_REG_5 <= formernttbut_io_out_41; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_39 <= lbuf_5_io_out_1; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_35 <= 27'sh5c220f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_35 <= 27'sh338048; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_35 <= 27'sh10d4683; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_35 <= 27'shd85289; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_35 <= _GEN_1072;
    end
    laternttbut_io_in_13_REG <= twidlemul_39_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_41 <= laternttbut_io_out_13; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_451 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_452 <= twistmul_io_B_r_451; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_453 <= twistmul_io_B_r_452; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_454 <= twistmul_io_B_r_453; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_455 <= twistmul_io_B_r_454; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_456 <= twistmul_io_B_r_455; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_457 <= twistmul_io_B_r_456; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_458 <= twistmul_io_B_r_457; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_459 <= twistmul_io_B_r_458; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_460 <= twistmul_io_B_r_459; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_461 <= twistmul_io_B_r_460; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_461) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_41 <= 27'sh183f99a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_461) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_41 <= 27'sh11af1ca; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_461) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_41 <= 27'sh16c9c42; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_461) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_41 <= 27'sh11ec61d; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_41 <= _GEN_1091;
    end
    posres_41 <= $signed(twistmul_41_io_Y) < 27'sh0 ? $signed(_posres_T_249) : $signed(twistmul_41_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_13_REG <= posres_41 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_13_REG_1 <= _io_out_13_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_42_REG <= io_in_42;
    end else begin
      formernttbut_io_in_42_REG <= 27'sh0;
    end
    lbuf_io_in_2_REG_5 <= formernttbut_io_out_42; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_40 <= lbuf_5_io_out_2; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_36 <= 27'sh7961a2; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_36 <= 27'sh10e1470; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_36 <= 27'sh14f601; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_36 <= 27'shc902cb; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_36 <= _GEN_1099;
    end
    laternttbut_io_in_21_REG <= twidlemul_40_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_42 <= laternttbut_io_out_21; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_462 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_463 <= twistmul_io_B_r_462; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_464 <= twistmul_io_B_r_463; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_465 <= twistmul_io_B_r_464; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_466 <= twistmul_io_B_r_465; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_467 <= twistmul_io_B_r_466; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_468 <= twistmul_io_B_r_467; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_469 <= twistmul_io_B_r_468; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_470 <= twistmul_io_B_r_469; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_471 <= twistmul_io_B_r_470; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_472 <= twistmul_io_B_r_471; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_472) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_42 <= 27'sh11ffd85; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_472) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_42 <= 27'sh2358dc3; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_472) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_42 <= 27'sh1bd0d06; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_472) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_42 <= 27'sh1bdc126; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_42 <= _GEN_1118;
    end
    posres_42 <= $signed(twistmul_42_io_Y) < 27'sh0 ? $signed(_posres_T_255) : $signed(twistmul_42_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_21_REG <= posres_42 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_21_REG_1 <= _io_out_21_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_43_REG <= io_in_43;
    end else begin
      formernttbut_io_in_43_REG <= 27'sh0;
    end
    lbuf_io_in_3_REG_5 <= formernttbut_io_out_43; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_41 <= lbuf_5_io_out_3; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_37 <= 27'shc61fb3; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_37 <= 27'sh22d72ba; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_37 <= 27'sh2bf28f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_37 <= 27'sh1db7b34; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_37 <= _GEN_1126;
    end
    laternttbut_io_in_29_REG <= twidlemul_41_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_43 <= laternttbut_io_out_29; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_473 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_474 <= twistmul_io_B_r_473; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_475 <= twistmul_io_B_r_474; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_476 <= twistmul_io_B_r_475; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_477 <= twistmul_io_B_r_476; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_478 <= twistmul_io_B_r_477; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_479 <= twistmul_io_B_r_478; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_480 <= twistmul_io_B_r_479; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_481 <= twistmul_io_B_r_480; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_482 <= twistmul_io_B_r_481; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_483 <= twistmul_io_B_r_482; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_483) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_43 <= 27'sh227b986; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_483) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_43 <= 27'sh226696d; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_483) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_43 <= 27'sh71eec1; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_483) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_43 <= 27'sh20f05ae; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_43 <= _GEN_1145;
    end
    posres_43 <= $signed(twistmul_43_io_Y) < 27'sh0 ? $signed(_posres_T_261) : $signed(twistmul_43_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_29_REG <= posres_43 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_29_REG_1 <= _io_out_29_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_44_REG <= io_in_44;
    end else begin
      formernttbut_io_in_44_REG <= 27'sh0;
    end
    lbuf_io_in_4_REG_5 <= formernttbut_io_out_44; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_42 <= lbuf_5_io_out_4; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_38 <= 27'sh137ffd2; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_38 <= 27'sh698090; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_38 <= 27'sha2be9d; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_38 <= 27'she5c898; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_38 <= _GEN_1153;
    end
    laternttbut_io_in_37_REG <= twidlemul_42_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_44 <= laternttbut_io_out_37; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_484 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_485 <= twistmul_io_B_r_484; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_486 <= twistmul_io_B_r_485; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_487 <= twistmul_io_B_r_486; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_488 <= twistmul_io_B_r_487; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_489 <= twistmul_io_B_r_488; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_490 <= twistmul_io_B_r_489; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_491 <= twistmul_io_B_r_490; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_492 <= twistmul_io_B_r_491; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_493 <= twistmul_io_B_r_492; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_494 <= twistmul_io_B_r_493; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_494) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_44 <= 27'sh167f185; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_494) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_44 <= 27'sh1105442; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_494) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_44 <= 27'sh1bf2d7e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_494) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_44 <= 27'sh182c00e; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_44 <= _GEN_1172;
    end
    posres_44 <= $signed(twistmul_44_io_Y) < 27'sh0 ? $signed(_posres_T_267) : $signed(twistmul_44_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_37_REG <= posres_44 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_37_REG_1 <= _io_out_37_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_45_REG <= io_in_45;
    end else begin
      formernttbut_io_in_45_REG <= 27'sh0;
    end
    lbuf_io_in_5_REG_5 <= formernttbut_io_out_45; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_43 <= lbuf_5_io_out_5; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_39 <= 27'sh21e691b; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_39 <= 27'sh63fc37; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_39 <= 27'sh529109; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_39 <= 27'shef1ace; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_39 <= _GEN_1180;
    end
    laternttbut_io_in_45_REG <= twidlemul_43_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_45 <= laternttbut_io_out_45; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_495 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_496 <= twistmul_io_B_r_495; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_497 <= twistmul_io_B_r_496; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_498 <= twistmul_io_B_r_497; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_499 <= twistmul_io_B_r_498; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_500 <= twistmul_io_B_r_499; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_501 <= twistmul_io_B_r_500; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_502 <= twistmul_io_B_r_501; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_503 <= twistmul_io_B_r_502; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_504 <= twistmul_io_B_r_503; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_505 <= twistmul_io_B_r_504; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_505) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_45 <= 27'sh550585; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_505) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_45 <= 27'sh1955152; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_505) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_45 <= 27'shf39c96; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_505) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_45 <= 27'sh1103679; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_45 <= _GEN_1199;
    end
    posres_45 <= $signed(twistmul_45_io_Y) < 27'sh0 ? $signed(_posres_T_273) : $signed(twistmul_45_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_45_REG <= posres_45 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_45_REG_1 <= _io_out_45_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_46_REG <= io_in_46;
    end else begin
      formernttbut_io_in_46_REG <= 27'sh0;
    end
    lbuf_io_in_6_REG_5 <= formernttbut_io_out_46; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_44 <= lbuf_5_io_out_6; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_40 <= 27'sh888178; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_40 <= 27'sh60a331; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_40 <= 27'shafbb26; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_40 <= 27'sh3267bb; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_40 <= _GEN_1207;
    end
    laternttbut_io_in_53_REG <= twidlemul_44_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_46 <= laternttbut_io_out_53; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_506 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_507 <= twistmul_io_B_r_506; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_508 <= twistmul_io_B_r_507; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_509 <= twistmul_io_B_r_508; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_510 <= twistmul_io_B_r_509; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_511 <= twistmul_io_B_r_510; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_512 <= twistmul_io_B_r_511; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_513 <= twistmul_io_B_r_512; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_514 <= twistmul_io_B_r_513; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_515 <= twistmul_io_B_r_514; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_516 <= twistmul_io_B_r_515; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_516) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_46 <= 27'sh2640e86; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_516) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_46 <= 27'sh1c80ba0; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_516) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_46 <= 27'sh1a87bce; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_516) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_46 <= 27'sh1285bd5; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_46 <= _GEN_1226;
    end
    posres_46 <= $signed(twistmul_46_io_Y) < 27'sh0 ? $signed(_posres_T_279) : $signed(twistmul_46_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_53_REG <= posres_46 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_53_REG_1 <= _io_out_53_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_47_REG <= io_in_47;
    end else begin
      formernttbut_io_in_47_REG <= 27'sh0;
    end
    lbuf_io_in_7_REG_5 <= formernttbut_io_out_47; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_45 <= lbuf_5_io_out_7; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_41 <= 27'sh11bbc7; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_41 <= 27'sh1bfee21; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_41 <= 27'shae93c3; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_41 <= 27'sh1833fc6; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_41 <= _GEN_1234;
    end
    laternttbut_io_in_61_REG <= twidlemul_45_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_47 <= laternttbut_io_out_61; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_517 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_518 <= twistmul_io_B_r_517; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_519 <= twistmul_io_B_r_518; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_520 <= twistmul_io_B_r_519; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_521 <= twistmul_io_B_r_520; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_522 <= twistmul_io_B_r_521; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_523 <= twistmul_io_B_r_522; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_524 <= twistmul_io_B_r_523; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_525 <= twistmul_io_B_r_524; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_526 <= twistmul_io_B_r_525; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_527 <= twistmul_io_B_r_526; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_527) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_47 <= 27'shd40012; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_527) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_47 <= 27'sh1e97105; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_527) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_47 <= 27'shce2b8f; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_527) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_47 <= 27'shb71715; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_47 <= _GEN_1253;
    end
    posres_47 <= $signed(twistmul_47_io_Y) < 27'sh0 ? $signed(_posres_T_285) : $signed(twistmul_47_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_61_REG <= posres_47 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_61_REG_1 <= _io_out_61_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_48_REG <= io_in_48;
    end else begin
      formernttbut_io_in_48_REG <= 27'sh0;
    end
    lbuf_io_in_0_REG_6 <= formernttbut_io_out_48; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_46 <= lbuf_6_io_out_0; // @[src/main/scala/NTT.scala 169:46]
    laternttbut_io_in_6_REG <= twidlemul_46_io_Y; // @[src/main/scala/NTT.scala 171:66]
    twistmul_io_A_REG_48 <= laternttbut_io_out_6; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_528 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_529 <= twistmul_io_B_r_528; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_530 <= twistmul_io_B_r_529; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_531 <= twistmul_io_B_r_530; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_532 <= twistmul_io_B_r_531; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_533 <= twistmul_io_B_r_532; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_534 <= twistmul_io_B_r_533; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_535 <= twistmul_io_B_r_534; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_536 <= twistmul_io_B_r_535; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_537 <= twistmul_io_B_r_536; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_538 <= twistmul_io_B_r_537; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_538) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_48 <= 27'shdab707; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_538) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_48 <= 27'sh18d4934; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_538) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_48 <= 27'sh16009a1; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_538) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_48 <= 27'sh261db87; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_48 <= _GEN_1272;
    end
    posres_48 <= $signed(twistmul_48_io_Y) < 27'sh0 ? $signed(_posres_T_291) : $signed(twistmul_48_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_6_REG <= posres_48 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_6_REG_1 <= _io_out_6_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_49_REG <= io_in_49;
    end else begin
      formernttbut_io_in_49_REG <= 27'sh0;
    end
    lbuf_io_in_1_REG_6 <= formernttbut_io_out_49; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_47 <= lbuf_6_io_out_1; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_42 <= 27'shef1ace; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_42 <= 27'sh195350b; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_42 <= 27'shdcd9d9; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_42 <= 27'sh196cb50; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_42 <= _GEN_1280;
    end
    laternttbut_io_in_14_REG <= twidlemul_47_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_49 <= laternttbut_io_out_14; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_539 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_540 <= twistmul_io_B_r_539; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_541 <= twistmul_io_B_r_540; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_542 <= twistmul_io_B_r_541; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_543 <= twistmul_io_B_r_542; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_544 <= twistmul_io_B_r_543; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_545 <= twistmul_io_B_r_544; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_546 <= twistmul_io_B_r_545; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_547 <= twistmul_io_B_r_546; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_548 <= twistmul_io_B_r_547; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_549 <= twistmul_io_B_r_548; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_549) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_49 <= 27'sh51a94c; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_549) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_49 <= 27'sh2263237; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_549) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_49 <= 27'sh1d54f73; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_549) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_49 <= 27'sh1f95846; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_49 <= _GEN_1299;
    end
    posres_49 <= $signed(twistmul_49_io_Y) < 27'sh0 ? $signed(_posres_T_297) : $signed(twistmul_49_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_14_REG <= posres_49 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_14_REG_1 <= _io_out_14_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_50_REG <= io_in_50;
    end else begin
      formernttbut_io_in_50_REG <= 27'sh0;
    end
    lbuf_io_in_2_REG_6 <= formernttbut_io_out_50; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_48 <= lbuf_6_io_out_2; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_43 <= 27'sh178519c; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_43 <= 27'shbe5f4f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_43 <= 27'sh138a3b8; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_43 <= 27'sh2f9487; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_43 <= _GEN_1307;
    end
    laternttbut_io_in_22_REG <= twidlemul_48_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_50 <= laternttbut_io_out_22; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_550 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_551 <= twistmul_io_B_r_550; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_552 <= twistmul_io_B_r_551; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_553 <= twistmul_io_B_r_552; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_554 <= twistmul_io_B_r_553; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_555 <= twistmul_io_B_r_554; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_556 <= twistmul_io_B_r_555; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_557 <= twistmul_io_B_r_556; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_558 <= twistmul_io_B_r_557; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_559 <= twistmul_io_B_r_558; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_560 <= twistmul_io_B_r_559; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_560) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_50 <= 27'sh19cd769; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_560) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_50 <= 27'sh4ded5b; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_560) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_50 <= 27'sh156c7d2; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_560) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_50 <= 27'sh26fd1fc; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_50 <= _GEN_1326;
    end
    posres_50 <= $signed(twistmul_50_io_Y) < 27'sh0 ? $signed(_posres_T_303) : $signed(twistmul_50_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_22_REG <= posres_50 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_22_REG_1 <= _io_out_22_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_51_REG <= io_in_51;
    end else begin
      formernttbut_io_in_51_REG <= 27'sh0;
    end
    lbuf_io_in_3_REG_6 <= formernttbut_io_out_51; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_49 <= lbuf_6_io_out_3; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_44 <= 27'sh18a00bd; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_44 <= 27'sh1569597; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_44 <= 27'sha04b06; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_44 <= 27'sh188fa10; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_44 <= _GEN_1334;
    end
    laternttbut_io_in_30_REG <= twidlemul_49_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_51 <= laternttbut_io_out_30; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_561 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_562 <= twistmul_io_B_r_561; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_563 <= twistmul_io_B_r_562; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_564 <= twistmul_io_B_r_563; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_565 <= twistmul_io_B_r_564; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_566 <= twistmul_io_B_r_565; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_567 <= twistmul_io_B_r_566; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_568 <= twistmul_io_B_r_567; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_569 <= twistmul_io_B_r_568; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_570 <= twistmul_io_B_r_569; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_571 <= twistmul_io_B_r_570; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_571) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_51 <= 27'sh204551; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_571) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_51 <= 27'shca30a1; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_571) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_51 <= 27'sh25f6dcc; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_571) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_51 <= 27'sh14e711b; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_51 <= _GEN_1353;
    end
    posres_51 <= $signed(twistmul_51_io_Y) < 27'sh0 ? $signed(_posres_T_309) : $signed(twistmul_51_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_30_REG <= posres_51 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_30_REG_1 <= _io_out_30_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_52_REG <= io_in_52;
    end else begin
      formernttbut_io_in_52_REG <= 27'sh0;
    end
    lbuf_io_in_4_REG_6 <= formernttbut_io_out_52; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_50 <= lbuf_6_io_out_4; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_45 <= 27'sh1ec9319; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_45 <= 27'sh2423916; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_45 <= 27'shf1170f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_45 <= 27'shedc03b; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_45 <= _GEN_1361;
    end
    laternttbut_io_in_38_REG <= twidlemul_50_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_52 <= laternttbut_io_out_38; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_572 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_573 <= twistmul_io_B_r_572; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_574 <= twistmul_io_B_r_573; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_575 <= twistmul_io_B_r_574; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_576 <= twistmul_io_B_r_575; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_577 <= twistmul_io_B_r_576; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_578 <= twistmul_io_B_r_577; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_579 <= twistmul_io_B_r_578; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_580 <= twistmul_io_B_r_579; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_581 <= twistmul_io_B_r_580; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_582 <= twistmul_io_B_r_581; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_582) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_52 <= 27'she059c0; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_582) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_52 <= 27'sh1eefbe5; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_582) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_52 <= 27'sh545515; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_582) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_52 <= 27'sh24e965; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_52 <= _GEN_1380;
    end
    posres_52 <= $signed(twistmul_52_io_Y) < 27'sh0 ? $signed(_posres_T_315) : $signed(twistmul_52_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_38_REG <= posres_52 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_38_REG_1 <= _io_out_38_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_53_REG <= io_in_53;
    end else begin
      formernttbut_io_in_53_REG <= 27'sh0;
    end
    lbuf_io_in_5_REG_6 <= formernttbut_io_out_53; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_51 <= lbuf_6_io_out_5; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_46 <= 27'sh20fa258; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_46 <= 27'sh2bf28f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_46 <= 27'sha8ae2e; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_46 <= 27'sh213bf05; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_46 <= _GEN_1388;
    end
    laternttbut_io_in_46_REG <= twidlemul_51_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_53 <= laternttbut_io_out_46; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_583 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_584 <= twistmul_io_B_r_583; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_585 <= twistmul_io_B_r_584; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_586 <= twistmul_io_B_r_585; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_587 <= twistmul_io_B_r_586; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_588 <= twistmul_io_B_r_587; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_589 <= twistmul_io_B_r_588; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_590 <= twistmul_io_B_r_589; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_591 <= twistmul_io_B_r_590; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_592 <= twistmul_io_B_r_591; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_593 <= twistmul_io_B_r_592; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_593) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_53 <= 27'sh1ec9745; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_593) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_53 <= 27'sh26bb703; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_593) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_53 <= 27'sha3d7c6; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_593) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_53 <= 27'sha83e37; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_53 <= _GEN_1407;
    end
    posres_53 <= $signed(twistmul_53_io_Y) < 27'sh0 ? $signed(_posres_T_321) : $signed(twistmul_53_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_46_REG <= posres_53 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_46_REG_1 <= _io_out_46_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_54_REG <= io_in_54;
    end else begin
      formernttbut_io_in_54_REG <= 27'sh0;
    end
    lbuf_io_in_6_REG_6 <= formernttbut_io_out_54; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_52 <= lbuf_6_io_out_6; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_47 <= 27'sh16888ce; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_47 <= 27'sh121bbd6; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_47 <= 27'sh239aede; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_47 <= 27'sh17a6042; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_47 <= _GEN_1415;
    end
    laternttbut_io_in_54_REG <= twidlemul_52_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_54 <= laternttbut_io_out_54; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_594 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_595 <= twistmul_io_B_r_594; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_596 <= twistmul_io_B_r_595; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_597 <= twistmul_io_B_r_596; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_598 <= twistmul_io_B_r_597; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_599 <= twistmul_io_B_r_598; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_600 <= twistmul_io_B_r_599; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_601 <= twistmul_io_B_r_600; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_602 <= twistmul_io_B_r_601; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_603 <= twistmul_io_B_r_602; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_604 <= twistmul_io_B_r_603; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_604) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_54 <= 27'sh13acf84; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_604) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_54 <= 27'sh10201e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_604) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_54 <= 27'sh2438bb7; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_604) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_54 <= 27'sh327cf4; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_54 <= _GEN_1434;
    end
    posres_54 <= $signed(twistmul_54_io_Y) < 27'sh0 ? $signed(_posres_T_327) : $signed(twistmul_54_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_54_REG <= posres_54 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_54_REG_1 <= _io_out_54_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_55_REG <= io_in_55;
    end else begin
      formernttbut_io_in_55_REG <= 27'sh0;
    end
    lbuf_io_in_7_REG_6 <= formernttbut_io_out_55; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_53 <= lbuf_6_io_out_7; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_48 <= 27'sh1012b43; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_48 <= 27'shfcb12; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_48 <= 27'sh23efde4; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_48 <= 27'sh1b2a0b2; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_48 <= _GEN_1442;
    end
    laternttbut_io_in_62_REG <= twidlemul_53_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_55 <= laternttbut_io_out_62; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_605 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_606 <= twistmul_io_B_r_605; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_607 <= twistmul_io_B_r_606; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_608 <= twistmul_io_B_r_607; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_609 <= twistmul_io_B_r_608; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_610 <= twistmul_io_B_r_609; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_611 <= twistmul_io_B_r_610; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_612 <= twistmul_io_B_r_611; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_613 <= twistmul_io_B_r_612; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_614 <= twistmul_io_B_r_613; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_615 <= twistmul_io_B_r_614; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_615) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_55 <= 27'sh156184b; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_615) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_55 <= 27'sh1674f17; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_615) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_55 <= 27'sh2442c4d; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_615) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_55 <= 27'shc56a61; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_55 <= _GEN_1461;
    end
    posres_55 <= $signed(twistmul_55_io_Y) < 27'sh0 ? $signed(_posres_T_333) : $signed(twistmul_55_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_62_REG <= posres_55 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_62_REG_1 <= _io_out_62_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_56_REG <= io_in_56;
    end else begin
      formernttbut_io_in_56_REG <= 27'sh0;
    end
    lbuf_io_in_0_REG_7 <= formernttbut_io_out_56; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_54 <= lbuf_7_io_out_0; // @[src/main/scala/NTT.scala 169:46]
    laternttbut_io_in_7_REG <= twidlemul_54_io_Y; // @[src/main/scala/NTT.scala 171:66]
    twistmul_io_A_REG_56 <= laternttbut_io_out_7; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_616 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_617 <= twistmul_io_B_r_616; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_618 <= twistmul_io_B_r_617; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_619 <= twistmul_io_B_r_618; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_620 <= twistmul_io_B_r_619; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_621 <= twistmul_io_B_r_620; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_622 <= twistmul_io_B_r_621; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_623 <= twistmul_io_B_r_622; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_624 <= twistmul_io_B_r_623; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_625 <= twistmul_io_B_r_624; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_626 <= twistmul_io_B_r_625; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_626) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_56 <= 27'sh1ceb1eb; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_626) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_56 <= 27'sha2f3c3; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_626) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_56 <= 27'sh1088db2; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_626) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_56 <= 27'sh1f27536; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_56 <= _GEN_1480;
    end
    posres_56 <= $signed(twistmul_56_io_Y) < 27'sh0 ? $signed(_posres_T_339) : $signed(twistmul_56_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_7_REG <= posres_56 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_7_REG_1 <= _io_out_7_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_57_REG <= io_in_57;
    end else begin
      formernttbut_io_in_57_REG <= 27'sh0;
    end
    lbuf_io_in_1_REG_7 <= formernttbut_io_out_57; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_55 <= lbuf_7_io_out_1; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_49 <= 27'sh17ff6d4; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_49 <= 27'shbc24ce; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_49 <= 27'sh162edaf; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_49 <= 27'sh1b0643c; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_49 <= _GEN_1488;
    end
    laternttbut_io_in_15_REG <= twidlemul_55_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_57 <= laternttbut_io_out_15; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_627 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_628 <= twistmul_io_B_r_627; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_629 <= twistmul_io_B_r_628; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_630 <= twistmul_io_B_r_629; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_631 <= twistmul_io_B_r_630; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_632 <= twistmul_io_B_r_631; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_633 <= twistmul_io_B_r_632; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_634 <= twistmul_io_B_r_633; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_635 <= twistmul_io_B_r_634; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_636 <= twistmul_io_B_r_635; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_637 <= twistmul_io_B_r_636; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_637) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_57 <= 27'sh2196808; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_637) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_57 <= 27'sh1c0a949; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_637) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_57 <= 27'shaca704; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_637) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_57 <= 27'sh13f82db; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_57 <= _GEN_1507;
    end
    posres_57 <= $signed(twistmul_57_io_Y) < 27'sh0 ? $signed(_posres_T_345) : $signed(twistmul_57_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_15_REG <= posres_57 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_15_REG_1 <= _io_out_15_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_58_REG <= io_in_58;
    end else begin
      formernttbut_io_in_58_REG <= 27'sh0;
    end
    lbuf_io_in_2_REG_7 <= formernttbut_io_out_58; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_56 <= lbuf_7_io_out_2; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_50 <= 27'sh2cdf10; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_50 <= 27'sh1efa4a5; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_50 <= 27'sh26134ef; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_50 <= 27'sh172167a; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_50 <= _GEN_1515;
    end
    laternttbut_io_in_23_REG <= twidlemul_56_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_58 <= laternttbut_io_out_23; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_638 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_639 <= twistmul_io_B_r_638; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_640 <= twistmul_io_B_r_639; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_641 <= twistmul_io_B_r_640; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_642 <= twistmul_io_B_r_641; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_643 <= twistmul_io_B_r_642; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_644 <= twistmul_io_B_r_643; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_645 <= twistmul_io_B_r_644; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_646 <= twistmul_io_B_r_645; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_647 <= twistmul_io_B_r_646; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_648 <= twistmul_io_B_r_647; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_648) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_58 <= 27'sh26572b2; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_648) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_58 <= 27'sh11c5353; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_648) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_58 <= 27'sh163f6c2; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_648) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_58 <= 27'sh72fbb1; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_58 <= _GEN_1534;
    end
    posres_58 <= $signed(twistmul_58_io_Y) < 27'sh0 ? $signed(_posres_T_351) : $signed(twistmul_58_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_23_REG <= posres_58 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_23_REG_1 <= _io_out_23_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_59_REG <= io_in_59;
    end else begin
      formernttbut_io_in_59_REG <= 27'sh0;
    end
    lbuf_io_in_3_REG_7 <= formernttbut_io_out_59; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_57 <= lbuf_7_io_out_3; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_51 <= 27'shfcb12; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_51 <= 27'sh14cf733; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_51 <= 27'shf8ae65; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_51 <= 27'sh2416b7a; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_51 <= _GEN_1542;
    end
    laternttbut_io_in_31_REG <= twidlemul_57_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_59 <= laternttbut_io_out_31; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_649 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_650 <= twistmul_io_B_r_649; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_651 <= twistmul_io_B_r_650; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_652 <= twistmul_io_B_r_651; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_653 <= twistmul_io_B_r_652; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_654 <= twistmul_io_B_r_653; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_655 <= twistmul_io_B_r_654; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_656 <= twistmul_io_B_r_655; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_657 <= twistmul_io_B_r_656; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_658 <= twistmul_io_B_r_657; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_659 <= twistmul_io_B_r_658; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_659) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_59 <= 27'sh1bc37b4; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_659) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_59 <= 27'sh1b34bb8; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_659) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_59 <= 27'sh5fe87d; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_659) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_59 <= 27'sh1250e70; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_59 <= _GEN_1561;
    end
    posres_59 <= $signed(twistmul_59_io_Y) < 27'sh0 ? $signed(_posres_T_357) : $signed(twistmul_59_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_31_REG <= posres_59 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_31_REG_1 <= _io_out_31_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_60_REG <= io_in_60;
    end else begin
      formernttbut_io_in_60_REG <= 27'sh0;
    end
    lbuf_io_in_4_REG_7 <= formernttbut_io_out_60; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_58 <= lbuf_7_io_out_4; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_52 <= 27'sh1539091; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_52 <= 27'sh1d0b4fb; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_52 <= 27'sh3bf60a; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_52 <= 27'sh1147351; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_52 <= _GEN_1569;
    end
    laternttbut_io_in_39_REG <= twidlemul_58_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_60 <= laternttbut_io_out_39; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_660 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_661 <= twistmul_io_B_r_660; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_662 <= twistmul_io_B_r_661; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_663 <= twistmul_io_B_r_662; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_664 <= twistmul_io_B_r_663; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_665 <= twistmul_io_B_r_664; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_666 <= twistmul_io_B_r_665; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_667 <= twistmul_io_B_r_666; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_668 <= twistmul_io_B_r_667; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_669 <= twistmul_io_B_r_668; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_670 <= twistmul_io_B_r_669; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_670) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_60 <= 27'sh21f82; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_670) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_60 <= 27'she6fb85; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_670) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_60 <= 27'sh25fa896; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_670) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_60 <= 27'sh1eecdf1; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_60 <= _GEN_1588;
    end
    posres_60 <= $signed(twistmul_60_io_Y) < 27'sh0 ? $signed(_posres_T_363) : $signed(twistmul_60_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_39_REG <= posres_60 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_39_REG_1 <= _io_out_39_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_61_REG <= io_in_61;
    end else begin
      formernttbut_io_in_61_REG <= 27'sh0;
    end
    lbuf_io_in_5_REG_7 <= formernttbut_io_out_61; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_59 <= lbuf_7_io_out_5; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_53 <= 27'shae93c3; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_53 <= 27'sh2ec6eb; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_53 <= 27'sh16dfb1f; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_53 <= 27'sh18b3769; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_53 <= _GEN_1596;
    end
    laternttbut_io_in_47_REG <= twidlemul_59_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_61 <= laternttbut_io_out_47; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_671 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_672 <= twistmul_io_B_r_671; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_673 <= twistmul_io_B_r_672; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_674 <= twistmul_io_B_r_673; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_675 <= twistmul_io_B_r_674; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_676 <= twistmul_io_B_r_675; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_677 <= twistmul_io_B_r_676; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_678 <= twistmul_io_B_r_677; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_679 <= twistmul_io_B_r_678; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_680 <= twistmul_io_B_r_679; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_681 <= twistmul_io_B_r_680; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_681) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_61 <= 27'sh2574d80; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_681) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_61 <= 27'sh1baf0f3; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_681) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_61 <= 27'sh18a2e8; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_681) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_61 <= 27'sh80a9c8; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_61 <= _GEN_1615;
    end
    posres_61 <= $signed(twistmul_61_io_Y) < 27'sh0 ? $signed(_posres_T_369) : $signed(twistmul_61_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_47_REG <= posres_61 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_47_REG_1 <= _io_out_47_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_62_REG <= io_in_62;
    end else begin
      formernttbut_io_in_62_REG <= 27'sh0;
    end
    lbuf_io_in_6_REG_7 <= formernttbut_io_out_62; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_60 <= lbuf_7_io_out_6; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_54 <= 27'sh2700867; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_54 <= 27'sh2036d77; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_54 <= 27'sh16a2b4; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_54 <= 27'sh10d4683; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_54 <= _GEN_1623;
    end
    laternttbut_io_in_55_REG <= twidlemul_60_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_62 <= laternttbut_io_out_55; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_682 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_683 <= twistmul_io_B_r_682; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_684 <= twistmul_io_B_r_683; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_685 <= twistmul_io_B_r_684; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_686 <= twistmul_io_B_r_685; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_687 <= twistmul_io_B_r_686; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_688 <= twistmul_io_B_r_687; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_689 <= twistmul_io_B_r_688; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_690 <= twistmul_io_B_r_689; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_691 <= twistmul_io_B_r_690; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_692 <= twistmul_io_B_r_691; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_692) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_62 <= 27'shb6b68a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_692) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_62 <= 27'sh13cf060; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_692) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_62 <= 27'sh2451c3e; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_692) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_62 <= 27'sh165bb9a; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_62 <= _GEN_1642;
    end
    posres_62 <= $signed(twistmul_62_io_Y) < 27'sh0 ? $signed(_posres_T_375) : $signed(twistmul_62_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_55_REG <= posres_62 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_55_REG_1 <= _io_out_55_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    if (io_validin) begin // @[src/main/scala/NTT.scala 162:62]
      formernttbut_io_in_63_REG <= io_in_63;
    end else begin
      formernttbut_io_in_63_REG <= 27'sh0;
    end
    lbuf_io_in_7_REG_7 <= formernttbut_io_out_63; // @[src/main/scala/NTT.scala 163:37]
    twidlemul_io_A_REG_61 <= lbuf_7_io_out_7; // @[src/main/scala/NTT.scala 175:42]
    if (3'h7 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_55 <= 27'sh1fb8f00; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h6 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_55 <= 27'sh20f5419; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h5 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_55 <= 27'sh16527d6; // @[src/main/scala/NTT.scala 176:42]
    end else if (3'h4 == cntreg) begin // @[src/main/scala/NTT.scala 176:42]
      twidlemul_io_B_REG_55 <= 27'sh6a3809; // @[src/main/scala/NTT.scala 176:42]
    end else begin
      twidlemul_io_B_REG_55 <= _GEN_1650;
    end
    laternttbut_io_in_63_REG <= twidlemul_61_io_Y; // @[src/main/scala/NTT.scala 177:62]
    twistmul_io_A_REG_63 <= laternttbut_io_out_63; // @[src/main/scala/NTT.scala 180:37]
    twistmul_io_B_r_693 <= cntreg; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_694 <= twistmul_io_B_r_693; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_695 <= twistmul_io_B_r_694; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_696 <= twistmul_io_B_r_695; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_697 <= twistmul_io_B_r_696; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_698 <= twistmul_io_B_r_697; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_699 <= twistmul_io_B_r_698; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_700 <= twistmul_io_B_r_699; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_701 <= twistmul_io_B_r_700; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_702 <= twistmul_io_B_r_701; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    twistmul_io_B_r_703 <= twistmul_io_B_r_702; // @[src/main/scala/NTT.scala 181:{77,77,77}]
    if (3'h7 == twistmul_io_B_r_703) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_63 <= 27'sh847dc5; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h6 == twistmul_io_B_r_703) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_63 <= 27'sh165196a; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h5 == twistmul_io_B_r_703) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_63 <= 27'sh232ced7; // @[src/main/scala/NTT.scala 181:37]
    end else if (3'h4 == twistmul_io_B_r_703) begin // @[src/main/scala/NTT.scala 181:37]
      twistmul_io_B_REG_63 <= 27'sh401bb9; // @[src/main/scala/NTT.scala 181:37]
    end else begin
      twistmul_io_B_REG_63 <= _GEN_1669;
    end
    posres_63 <= $signed(twistmul_63_io_Y) < 27'sh0 ? $signed(_posres_T_381) : $signed(twistmul_63_io_Y); // @[src/main/scala/NTT.scala 182:93]
    io_out_63_REG <= posres_63 * 33'h1a36e2e05; // @[src/main/scala/NTT.scala 183:64]
    io_out_63_REG_1 <= _io_out_63_T_2[59:26]; // @[src/main/scala/NTT.scala 183:139]
    io_validout_r <= lbuf_io_validout; // @[src/main/scala/NTT.scala 156:25 184:32]
    io_validout_r_1 <= io_validout_r; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_2 <= io_validout_r_1; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_3 <= io_validout_r_2; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_4 <= io_validout_r_3; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_5 <= io_validout_r_4; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_6 <= io_validout_r_5; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_7 <= io_validout_r_6; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_8 <= io_validout_r_7; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_9 <= io_validout_r_8; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_10 <= io_validout_r_9; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_11 <= io_validout_r_10; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_12 <= io_validout_r_11; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_13 <= io_validout_r_12; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_14 <= io_validout_r_13; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_15 <= io_validout_r_14; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_16 <= io_validout_r_15; // @[src/main/scala/NTT.scala 187:{33,33,33}]
    io_validout_r_17 <= io_validout_r_16; // @[src/main/scala/NTT.scala 187:{33,33,33}]
  end
endmodule
