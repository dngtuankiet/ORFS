`timescale 1 ns / 1 ps

// sky130hd SRAM-backed implementation of the 1d_cnn Dual_Port_BRAM abstraction.
//
// The available hard macro is 1RW1R. By default only 64-bit memories are mapped
// to SRAM; narrower banks fall back to logic to avoid creating too many macros.
// The SRAM path preserves the existing two-port RTL interface by routing any
// write to the macro RW port and any read to the macro read-only port.
module Dual_Port_BRAM
#(
    parameter AWIDTH = 10,
    parameter DWIDTH = 32,
    parameter SRAM_MIN_DWIDTH = 64
)
(
    input  wire                 clka,
    input  wire                 rst_n,

    input  wire                 ena,
    input  wire                 wea,
    input  wire [AWIDTH-1:0]    addra,
    input  wire [DWIDTH-1:0]    dina,
    output wire [DWIDTH-1:0]    douta,

    input  wire                 clkb,
    input  wire                 enb,
    input  wire                 web,
    input  wire [AWIDTH-1:0]    addrb,
    input  wire [DWIDTH-1:0]    dinb,
    output wire [DWIDTH-1:0]    doutb
);

    localparam DEPTH          = (1 << AWIDTH);
    localparam MACRO_AW       = 8;
    localparam MACRO_DW       = 64;
    localparam USE_SRAM       = (AWIDTH >= MACRO_AW) &&
                                (DWIDTH >= SRAM_MIN_DWIDTH) &&
                                (DWIDTH <= MACRO_DW);
    localparam BANKS          = (DEPTH + (1 << MACRO_AW) - 1) >> MACRO_AW;
    localparam BANK_SEL_W     = (BANKS <= 1) ? 1 : $clog2(BANKS);
    localparam ADDR_SLICE_W   = (AWIDTH < MACRO_AW) ? AWIDTH : MACRO_AW;
    localparam ADDR_PAD_W     = MACRO_AW - ADDR_SLICE_W;

    genvar bank_g;
    generate
        if (USE_SRAM) begin : gen_sram
            wire                         write_a_w;
            wire                         write_b_w;
            wire                         write_en_w;
            wire [AWIDTH-1:0]            write_addr_w;
            wire [DWIDTH-1:0]            write_data_w;
            wire [AWIDTH-1:0]            write_bank_full_w;
            wire [BANK_SEL_W-1:0]        write_bank_w;
            wire [MACRO_AW-1:0]          macro_write_addr_w;
            wire [MACRO_DW-1:0]          macro_write_data_w;

            wire                         read_a_w;
            wire                         read_b_w;
            wire                         read_en_w;
            wire [AWIDTH-1:0]            read_addr_w;
            wire [AWIDTH-1:0]            read_bank_full_w;
            wire [BANK_SEL_W-1:0]        read_bank_w;
            wire [MACRO_AW-1:0]          macro_read_addr_w;

            reg  [BANK_SEL_W-1:0]        read_bank_q;
            reg                          read_to_a_q;
            reg                          read_to_b_q;
            wire [MACRO_DW-1:0]          macro_dout0_w [0:BANKS-1];
            wire [MACRO_DW-1:0]          macro_dout1_w [0:BANKS-1];

            assign write_a_w             = ena && wea;
            assign write_b_w             = enb && web;
            assign write_en_w            = write_a_w || write_b_w;
            assign write_addr_w          = write_a_w ? addra : addrb;
            assign write_data_w          = write_a_w ? dina  : dinb;
            assign write_bank_full_w     = write_addr_w >> MACRO_AW;
            assign write_bank_w          = write_bank_full_w[BANK_SEL_W-1:0];
            assign macro_write_addr_w    = {{ADDR_PAD_W{1'b0}}, write_addr_w[ADDR_SLICE_W-1:0]};
            assign macro_write_data_w    = {{(MACRO_DW-DWIDTH){1'b0}}, write_data_w};

            assign read_a_w              = ena && !wea;
            assign read_b_w              = enb && !web;
            assign read_en_w             = read_a_w || read_b_w;
            assign read_addr_w           = read_a_w ? addra : addrb;
            assign read_bank_full_w      = read_addr_w >> MACRO_AW;
            assign read_bank_w           = read_bank_full_w[BANK_SEL_W-1:0];
            assign macro_read_addr_w     = {{ADDR_PAD_W{1'b0}}, read_addr_w[ADDR_SLICE_W-1:0]};

            always @(posedge clka) begin
                if (!rst_n) begin
                    read_bank_q <= {BANK_SEL_W{1'b0}};
                    read_to_a_q <= 1'b0;
                    read_to_b_q <= 1'b0;
                end
                else begin
                    read_bank_q <= read_bank_w;
                    read_to_a_q <= read_a_w;
                    read_to_b_q <= (!read_a_w) && read_b_w;
                end
            end

            for (bank_g = 0; bank_g < BANKS; bank_g = bank_g + 1) begin : gen_sram_bank
                sky130_sram_1rw1r_64x256_8 u_sram (
                    .clk0   (clka),
                    .csb0   (!(write_en_w && (write_bank_w == bank_g[BANK_SEL_W-1:0]))),
                    .web0   (!write_en_w),
                    .wmask0 ({8{write_en_w}}),
                    .addr0  (macro_write_addr_w),
                    .din0   (macro_write_data_w),
                    .dout0  (macro_dout0_w[bank_g]),
                    .clk1   (clkb),
                    .csb1   (!(read_en_w && (read_bank_w == bank_g[BANK_SEL_W-1:0]))),
                    .addr1  (macro_read_addr_w),
                    .dout1  (macro_dout1_w[bank_g])
                );
            end

            assign douta = read_to_a_q ? macro_dout1_w[read_bank_q][DWIDTH-1:0] : {DWIDTH{1'b0}};
            assign doutb = read_to_b_q ? macro_dout1_w[read_bank_q][DWIDTH-1:0] : {DWIDTH{1'b0}};
        end
        else begin : gen_rtl_fallback
            reg [DWIDTH-1:0] mem [0:DEPTH-1];
            reg [DWIDTH-1:0] douta_r;
            reg [DWIDTH-1:0] doutb_r;

            always @(posedge clka) begin
                if (!rst_n) begin
                    douta_r <= {DWIDTH{1'b0}};
                end
                else if (ena) begin
                    if (wea) begin
                        mem[addra] <= dina;
                    end
                    douta_r <= mem[addra];
                end
                else begin
                    douta_r <= {DWIDTH{1'b0}};
                end
            end

            always @(posedge clkb) begin
                if (!rst_n) begin
                    doutb_r <= {DWIDTH{1'b0}};
                end
                else if (enb) begin
                    if (web) begin
                        mem[addrb] <= dinb;
                    end
                    doutb_r <= mem[addrb];
                end
                else begin
                    doutb_r <= {DWIDTH{1'b0}};
                end
            end

            assign douta = douta_r;
            assign doutb = doutb_r;
        end
    endgenerate

endmodule
