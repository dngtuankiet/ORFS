// Sky130HD implementation of the vector_mul dual_port_ram abstraction.
// Port A maps to the SRAM RW port; Port B maps to the SRAM read-only port.
module dual_port_ram
#(
  parameter AWIDTH = 12,
  parameter DWIDTH = 64
)
(
  input clka,
  input ena,
  input wea,
  input [AWIDTH-1:0] addra,
  input [DWIDTH-1:0] dina,
  output [DWIDTH-1:0] douta,

  input clkb,
  input enb,
  input web,
  input [AWIDTH-1:0] addrb,
  input [DWIDTH-1:0] dinb,
  output [DWIDTH-1:0] doutb
);

  localparam DEPTH = (1 << AWIDTH);
  localparam USE_SRAM_64X256 = (AWIDTH >= 7) && (DWIDTH <= 64);
  localparam MACRO256_AW = 8;
  localparam MACRO256_DW = 64;
  localparam BANKS256 = (DEPTH + (1 << MACRO256_AW) - 1) >> MACRO256_AW;
  localparam BANK_SEL_W = (BANKS256 <= 1) ? 1 : $clog2(BANKS256);
  localparam ADDR_SLICE_W = (AWIDTH < MACRO256_AW) ? AWIDTH : MACRO256_AW;
  localparam ADDR_PAD_W = MACRO256_AW - ADDR_SLICE_W;

  genvar i;
  generate
    if (USE_SRAM_64X256) begin : gen_sram_64x256
      wire [BANK_SEL_W-1:0] bank_a_w = addra >> MACRO256_AW;
      wire [BANK_SEL_W-1:0] bank_b_w = addrb >> MACRO256_AW;
      reg [BANK_SEL_W-1:0] bank_a_q;
      reg [BANK_SEL_W-1:0] bank_b_q;
      wire [MACRO256_DW-1:0] douta_bank_w [0:BANKS256-1];
      wire [MACRO256_DW-1:0] doutb_bank_w [0:BANKS256-1];
      wire [MACRO256_DW-1:0] dina_padded_w = {{(MACRO256_DW-DWIDTH){1'b0}}, dina};
      wire [MACRO256_AW-1:0] macro_addra_w = {{ADDR_PAD_W{1'b0}}, addra[ADDR_SLICE_W-1:0]};
      wire [MACRO256_AW-1:0] macro_addrb_w = {{ADDR_PAD_W{1'b0}}, addrb[ADDR_SLICE_W-1:0]};

      always @(posedge clka) begin
        if (ena)
          bank_a_q <= bank_a_w;
      end

      always @(posedge clkb) begin
        if (enb)
          bank_b_q <= bank_b_w;
      end

      for (i = 0; i < BANKS256; i = i + 1) begin : gen_sram_bank
        sky130_sram_1rw1r_64x256_8 u_sram (
          .clk0(clka),
          .csb0(!(ena && (bank_a_w == i[BANK_SEL_W-1:0]))),
          .web0(!wea),
          .wmask0({8{wea}}),
          .addr0(macro_addra_w),
          .din0(dina_padded_w),
          .dout0(douta_bank_w[i]),
          .clk1(clkb),
          .csb1(!(enb && !web && (bank_b_w == i[BANK_SEL_W-1:0]))),
          .addr1(macro_addrb_w),
          .dout1(doutb_bank_w[i])
        );
      end

      assign douta = douta_bank_w[bank_a_q][DWIDTH-1:0];
      assign doutb = doutb_bank_w[bank_b_q][DWIDTH-1:0];
    end else begin : gen_rtl_ram
      reg [DWIDTH-1:0] douta_r;
      reg [DWIDTH-1:0] doutb_r;
      reg [DWIDTH-1:0] mem [0:DEPTH-1];

      always @(posedge clka) begin
        if (ena) begin
          if (wea)
            mem[addra] <= dina;
          douta_r <= mem[addra];
        end
      end

      always @(posedge clkb) begin
        if (enb) begin
          if (web)
            mem[addrb] <= dinb;
          doutb_r <= mem[addrb];
        end
      end

      assign douta = douta_r;
      assign doutb = doutb_r;
    end
  endgenerate

endmodule
