`timescale 1ns/1ps
`include "common.vh"

/*
 * Streaming-recursive Karatsuba (refactor track, golden-style alignment).
 *
 * Notes:
 * - This file is intentionally separated from the stable module to avoid
 *   breaking existing simulations.
 * - SIZE==1: base_mul leaf.
 * - SIZE>1: sequential K1/K2/K3 recursion, merge, stream out.
 */
module karatsuba_top #(
    parameter SIZE = `VEC_N_SIZE_64
) (
    input  wire                            CLK,
    input  wire                            RST,
    input  wire                            start_i,

    output wire                            a_rd_req_o,
    output wire [`SAFE_CLOG2(SIZE)-1:0]    a_rd_addr_o,
    input  wire [64-1:0]                   a_rd_data_i,

    output wire                            b_rd_req_o,
    output wire [`SAFE_CLOG2(SIZE)-1:0]    b_rd_addr_o,
    input  wire [64-1:0]                   b_rd_data_i,

    output wire                            c_wr_en_o,
    output wire [`SAFE_CLOG2(2*SIZE)-1:0]  c_wr_addr_o,
    output wire [64-1:0]                   c_wr_data_o,

    output wire                            done_o,

    // Debug state for profiling (top-level can aggregate per-state cycles)
    output wire [3:0]                      debug_state_o
);

    localparam DW      = 64;
    localparam AW_IN   = `SAFE_CLOG2(SIZE);
    localparam AW_OUT  = `SAFE_CLOG2(2*SIZE);

    localparam SIZE_L  = (SIZE + 1) / 2;
    localparam SIZE_H  = SIZE / 2;
    localparam AW_L    = `SAFE_CLOG2(SIZE_L);
    localparam AW_CL   = `SAFE_CLOG2(2*SIZE_L);

    localparam S_IDLE          = 4'd0;
    localparam S_LOAD_A        = 4'd1;
    localparam S_LOAD_B        = 4'd2;
    localparam S_PREP_K1       = 4'd3;
    localparam S_RUN_K1        = 4'd4;
    localparam S_PREP_K2       = 4'd5;
    localparam S_RUN_K2        = 4'd6;
    localparam S_PREP_K3       = 4'd7;
    localparam S_RUN_K3        = 4'd8;
    localparam S_MERGE_WRITE   = 4'd9;
    localparam S_STREAM_REQ    = 4'd10;
    localparam S_STREAM_SEND   = 4'd11;
    localparam S_DONE          = 4'd12;
    localparam S_STREAM_FLUSH  = 4'd13;

    generate
        if (SIZE == 1) begin : GEN_BASE
            reg pending_start_r;
            reg [1:0] rd_wait_r;
            reg busy_r;
            reg result_ready_r;
            reg base_start_r;
            reg done_pulse_r;
            reg [DW-1:0] a_val_r, b_val_r;
            reg [2*DW-1:0] c_result_r;
            reg [1:0] wr_idx_r;

            wire base_done_w;
            wire [2*DW-1:0] base_c_w;

            base_mul u_base (
                .CLK(CLK), .RST(RST), .start_i(base_start_r),
                .a_i(a_val_r), .b_i(b_val_r),
                .done_o(base_done_w), .c_o(base_c_w)
            );

            always @(posedge CLK or negedge RST) begin
                if (!RST) begin
                    pending_start_r <= 1'b0;
                    rd_wait_r <= 2'd0;
                    busy_r <= 1'b0;
                    result_ready_r <= 1'b0;
                    base_start_r <= 1'b0;
                    done_pulse_r <= 1'b0;
                    a_val_r <= {DW{1'b0}};
                    b_val_r <= {DW{1'b0}};
                    c_result_r <= {2*DW{1'b0}};
                    wr_idx_r <= 2'd0;
                end else begin
                    base_start_r <= 1'b0;
                    done_pulse_r <= 1'b0;

                    if (start_i && !busy_r) begin
                        pending_start_r <= 1'b1;
                        rd_wait_r <= 2'd0;
                        busy_r <= 1'b1;
                        result_ready_r <= 1'b0;
                    end

                    // For sync RAM sources, data becomes valid one cycle after request.
                    // In recursive mode, there is an extra cycle due to registered read-enable.
                    if (pending_start_r && (rd_wait_r == 2'd0)) begin
                        rd_wait_r <= 2'd1;
                    end else if (pending_start_r && (rd_wait_r == 2'd1)) begin
                        rd_wait_r <= 2'd2;
                    end else if (pending_start_r && (rd_wait_r == 2'd2)) begin
                        a_val_r <= a_rd_data_i;
                        b_val_r <= b_rd_data_i;
                        pending_start_r <= 1'b0;
                        rd_wait_r <= 2'd0;
                        base_start_r <= 1'b1;
                    end

                    if (base_done_w) begin
                        c_result_r <= base_c_w;
                        wr_idx_r <= 2'd0;
                        result_ready_r <= 1'b1;
                    end

                    if (c_wr_en_o)
                        wr_idx_r <= wr_idx_r + 1'b1;

                    if (wr_idx_r == 2'd1 && c_wr_en_o)
                        done_pulse_r <= 1'b1;
                    else if (done_pulse_r) begin
                        result_ready_r <= 1'b0;
                        busy_r <= 1'b0;
                    end
                end
            end

            assign a_rd_req_o = pending_start_r && (rd_wait_r == 2'd0);
            assign a_rd_addr_o = 1'b0;
            assign b_rd_req_o = pending_start_r && (rd_wait_r == 2'd0);
            assign b_rd_addr_o = 1'b0;
            assign c_wr_en_o = (busy_r && result_ready_r && (wr_idx_r < 2'd2));
            assign c_wr_addr_o = wr_idx_r;
            assign c_wr_data_o = (wr_idx_r == 2'd0) ? c_result_r[DW-1:0] : c_result_r[2*DW-1:DW];
            assign done_o = done_pulse_r;
            assign debug_state_o = {2'b00, wr_idx_r};

        end else begin : GEN_RECURSIVE
            reg [3:0] state_r, state_prev_r;
            reg [3:0] next_state_r;
            reg [AW_IN-1:0] load_idx_r;
            reg [1:0] load_pending_r;
            reg [AW_OUT-1:0] stream_idx_r;
            reg stream_valid_r;
            reg done_r;

            // Internal control decode (combinational)
            reg ctrl_done_w;
            reg ctrl_a_we_w;
            reg ctrl_b_we_w;
            reg ctrl_prep_rd_en_w;
            reg ctrl_c_we_a_w;
            reg ctrl_c_en_b_w;
            reg ctrl_child_a_we_w;
            reg ctrl_child_b_we_w;
            reg ctrl_child_a_rd_en_w;
            reg ctrl_child_b_rd_en_w;
            reg ctrl_o_we_w;
            reg ctrl_o_rd_en_w;
            reg ctrl_tmp1_we_w;
            reg ctrl_tmp1_rd_en_w;
            reg ctrl_tmp2_we_w;
            reg ctrl_tmp2_rd_en_w;

            // FSM decoded interface outputs (explicit per-state full assignment)
            reg fsm_a_rd_req_r;
            reg [AW_IN-1:0] fsm_a_rd_addr_r;
            reg fsm_b_rd_req_r;
            reg [AW_IN-1:0] fsm_b_rd_addr_r;
            reg fsm_c_wr_en_r;
            reg [AW_OUT-1:0] fsm_c_wr_addr_r;
            reg [DW-1:0] fsm_c_wr_data_r;
            reg fsm_done_r;

            // Input operand RAMs (A/B)
            reg a_we_r, b_we_r;
            reg [AW_IN-1:0] a_wr_addr_r, b_wr_addr_r;
            reg [DW-1:0] a_wr_data_r, b_wr_data_r;

            // Shared read port for operand preparation
            reg prep_rd_en_r;
            reg [AW_IN-1:0] prep_rd_addr_r;
            wire [DW-1:0] a_ram_dout_b_w;
            wire [DW-1:0] b_ram_dout_b_w;

            dual_port_ram #(.AWIDTH(AW_IN), .DWIDTH(DW)) u_a (
                .clka(CLK), .ena(1'b1), .wea(a_we_r), .addra(a_wr_addr_r), .dina(a_wr_data_r), .douta(),
                .clkb(CLK), .enb(prep_rd_en_r), .web(1'b0), .addrb(prep_rd_addr_r), .dinb({DW{1'b0}}), .doutb(a_ram_dout_b_w)
            );

            dual_port_ram #(.AWIDTH(AW_IN), .DWIDTH(DW)) u_b (
                .clka(CLK), .ena(1'b1), .wea(b_we_r), .addra(b_wr_addr_r), .dina(b_wr_data_r), .douta(),
                .clkb(CLK), .enb(prep_rd_en_r), .web(1'b0), .addrb(prep_rd_addr_r), .dinb({DW{1'b0}}), .doutb(b_ram_dout_b_w)
            );

            // Result accumulation RAM (C)
            reg c_we_a_r;
            reg [AW_OUT-1:0] c_addr_a_r;
            reg [DW-1:0] c_din_a_r;
            reg c_en_b_r;
            reg [AW_OUT-1:0] c_addr_b_r;
            wire [DW-1:0] c_dout_b_w;

            dual_port_ram #(.AWIDTH(AW_OUT), .DWIDTH(DW)) u_c (
                .clka(CLK), .ena(1'b1), .wea(c_we_a_r), .addra(c_addr_a_r), .dina(c_din_a_r), .douta(),
                .clkb(CLK), .enb(c_en_b_r), .web(1'b0), .addrb(c_addr_b_r), .dinb({DW{1'b0}}), .doutb(c_dout_b_w)
            );

            // ====== BRAM Intermediates (instead of FF registers) ======
            // 1. Child operand buffer: SIZE_L words
            reg child_a_we_r, child_b_we_r;
            reg [AW_L-1:0] child_a_wr_addr_r, child_b_wr_addr_r;
            reg [DW-1:0] child_a_wr_data_r, child_b_wr_data_r;
            reg child_a_rd_en_r, child_b_rd_en_r;
            reg [AW_L-1:0] child_a_rd_addr_r, child_b_rd_addr_r;
            wire [DW-1:0] child_a_dout_w, child_b_dout_w;

            dual_port_ram #(.AWIDTH(AW_L), .DWIDTH(DW)) u_child_a (
                .clka(CLK), .ena(1'b1), .wea(child_a_we_r), .addra(child_a_wr_addr_r), .dina(child_a_wr_data_r), .douta(),
                .clkb(CLK), .enb(child_a_rd_en_r), .web(1'b0), .addrb(child_a_rd_addr_r), .dinb({DW{1'b0}}), .doutb(child_a_dout_w)
            );

            dual_port_ram #(.AWIDTH(AW_L), .DWIDTH(DW)) u_child_b (
                .clka(CLK), .ena(1'b1), .wea(child_b_we_r), .addra(child_b_wr_addr_r), .dina(child_b_wr_data_r), .douta(),
                .clkb(CLK), .enb(child_b_rd_en_r), .web(1'b0), .addrb(child_b_rd_addr_r), .dinb({DW{1'b0}}), .doutb(child_b_dout_w)
            );

            // 2. Karatsuba o result: 2*SIZE_L words
            reg o_we_r;
            reg [AW_CL-1:0] o_wr_addr_r;
            reg [DW-1:0] o_wr_data_r;
            reg o_rd_en_r;
            reg [AW_CL-1:0] o_rd_addr_r;
            wire [DW-1:0] o_dout_w;

            dual_port_ram #(.AWIDTH(AW_CL), .DWIDTH(DW)) u_o (
                .clka(CLK), .ena(1'b1), .wea(o_we_r), .addra(o_wr_addr_r), .dina(o_wr_data_r), .douta(),
                .clkb(CLK), .enb(o_rd_en_r), .web(1'b0), .addrb(o_rd_addr_r), .dinb({DW{1'b0}}), .doutb(o_dout_w)
            );

            // 3. Karatsuba tmp1: 2*SIZE_L words
            reg tmp1_we_r;
            reg [AW_CL-1:0] tmp1_wr_addr_r;
            reg [DW-1:0] tmp1_wr_data_r;
            reg tmp1_rd_en_r;
            reg [AW_CL-1:0] tmp1_rd_addr_r;
            wire [DW-1:0] tmp1_dout_w;

            dual_port_ram #(.AWIDTH(AW_CL), .DWIDTH(DW)) u_tmp1 (
                .clka(CLK), .ena(1'b1), .wea(tmp1_we_r), .addra(tmp1_wr_addr_r), .dina(tmp1_wr_data_r), .douta(),
                .clkb(CLK), .enb(tmp1_rd_en_r), .web(1'b0), .addrb(tmp1_rd_addr_r), .dinb({DW{1'b0}}), .doutb(tmp1_dout_w)
            );

            // 4. Karatsuba tmp2: 2*SIZE_H words
            localparam AW_CL_H = `SAFE_CLOG2(2*SIZE_H);
            reg tmp2_we_r;
            reg [AW_CL_H-1:0] tmp2_wr_addr_r;
            reg [DW-1:0] tmp2_wr_data_r;
            reg tmp2_rd_en_r;
            reg [AW_CL_H-1:0] tmp2_rd_addr_r;
            wire [DW-1:0] tmp2_dout_w;

            dual_port_ram #(.AWIDTH(AW_CL_H), .DWIDTH(DW)) u_tmp2 (
                .clka(CLK), .ena(1'b1), .wea(tmp2_we_r), .addra(tmp2_wr_addr_r), .dina(tmp2_wr_data_r), .douta(),
                .clkb(CLK), .enb(tmp2_rd_en_r), .web(1'b0), .addrb(tmp2_rd_addr_r), .dinb({DW{1'b0}}), .doutb(tmp2_dout_w)
            );

            // 5. Mid buffer moved to BRAM to reduce FF/LUT pressure.
            reg mid_we_r;
            reg [AW_CL-1:0] mid_wr_addr_r;
            reg [DW-1:0] mid_wr_data_r;
            reg mid_rd_en_r;
            reg [AW_CL-1:0] mid_rd_addr_r;
            wire [DW-1:0] mid_dout_w;

            dual_port_ram #(.AWIDTH(AW_CL), .DWIDTH(DW)) u_mid (
                .clka(CLK), .ena(1'b1), .wea(mid_we_r), .addra(mid_wr_addr_r), .dina(mid_wr_data_r), .douta(),
                .clkb(CLK), .enb(mid_rd_en_r), .web(1'b0), .addrb(mid_rd_addr_r), .dinb({DW{1'b0}}), .doutb(mid_dout_w)
            );

            // ====== Pipeline latches for ADD2 inputs (BRAM latency compensation) ======
            reg [DW-1:0] o_rd_data_r, tmp1_rd_data_r, tmp2_rd_data_r;

            // Child streaming interface wires
            wire child_a_req_w;
            wire [AW_L-1:0] child_a_addr_w;
            wire child_b_req_w;
            wire [AW_L-1:0] child_b_addr_w;
            wire [DW-1:0] child_a_data_w;
            wire [DW-1:0] child_b_data_w;
            wire child_c_wr_en_w;
            wire [AW_CL-1:0] child_c_wr_addr_w;
            wire [DW-1:0] child_c_wr_data_w;
            wire child_done_w;

            wire run_k1_enter_w;
            wire run_k2_enter_w;
            wire run_k3_enter_w;
            wire load_a_enter_w;
            wire load_b_enter_w;
            wire prep_k1_enter_w;
            wire prep_k2_enter_w;
            wire prep_k3_enter_w;
            wire merge_enter_w;
            wire child_start_w;
            assign load_a_enter_w = (state_r == S_LOAD_A) && (state_prev_r != S_LOAD_A);
            assign load_b_enter_w = (state_r == S_LOAD_B) && (state_prev_r != S_LOAD_B);
            assign prep_k1_enter_w = (state_r == S_PREP_K1) && (state_prev_r != S_PREP_K1);
            assign prep_k2_enter_w = (state_r == S_PREP_K2) && (state_prev_r != S_PREP_K2);
            assign prep_k3_enter_w = (state_r == S_PREP_K3) && (state_prev_r != S_PREP_K3);
            assign merge_enter_w = (state_r == S_MERGE_WRITE) && (state_prev_r != S_MERGE_WRITE);
            assign run_k1_enter_w = (state_r == S_RUN_K1) && (state_prev_r != S_RUN_K1);
            assign run_k2_enter_w = (state_r == S_RUN_K2) && (state_prev_r != S_RUN_K2);
            assign run_k3_enter_w = (state_r == S_RUN_K3) && (state_prev_r != S_RUN_K3);
            assign child_start_w = run_k1_enter_w || run_k2_enter_w || run_k3_enter_w;

            assign child_a_data_w = child_a_dout_w;
            assign child_b_data_w = child_b_dout_w;

            karatsuba_top #(.SIZE(SIZE_L)) child_inst ( 
                .CLK(CLK), .RST(RST), .start_i(child_start_w),
                .a_rd_req_o(child_a_req_w), .a_rd_addr_o(child_a_addr_w), .a_rd_data_i(child_a_data_w),
                .b_rd_req_o(child_b_req_w), .b_rd_addr_o(child_b_addr_w), .b_rd_data_i(child_b_data_w),
                .c_wr_en_o(child_c_wr_en_w), .c_wr_addr_o(child_c_wr_addr_w), .c_wr_data_o(child_c_wr_data_w),
                .done_o(child_done_w)
            );

            // PREP micro-engine
            reg [AW_IN:0] prep_idx_r;
            reg [AW_IN:0] prep_cap_idx_r;
            reg [1:0] prep_pending_r;
            reg [2:0] k3_step_r;
            reg [DW-1:0] k3_low_a_r, k3_low_b_r;

            // MERGE micro-engine: read o/tmp1/tmp2 from BRAM and compute ADD2 output
            reg [AW_OUT-1:0] merge_rd_idx_r;
            reg [1:0] merge_rd_pend_r;
            reg [DW-1:0] o_rd_latch_r, tmp1_rd_latch_r, tmp2_rd_latch_r;

            // Helper wires for address computation (SIZE_L + offset)
            wire [AW_IN:0] k2_addr_base_w = SIZE_L + prep_idx_r;
            wire [AW_IN:0] k3_addr_base_w = SIZE_L + prep_cap_idx_r;
            wire [AW_OUT:0] merge_idx_minus_l_w = merge_rd_idx_r - SIZE_L;
            wire [AW_OUT:0] merge_idx_minus_2l_w = merge_rd_idx_r - 2*SIZE_L;
            wire [AW_OUT:0] merge_mid_hi_idx_w = SIZE_L + merge_idx_minus_2l_w;
            wire [AW_OUT-1:0] merge_idx_next_w = merge_rd_idx_r + {{(AW_OUT-1){1'b0}}, 1'b1};
            wire [AW_OUT:0] merge_idx_next_minus_2l_w = merge_idx_next_w - 2*SIZE_L;

            // Named transition conditions (golden-style readability)
            wire load_a_done_w;
            wire load_b_done_w;
            wire prep_k1_done_w;
            wire prep_k2_done_w;
            wire prep_k3_done_w;
            wire run_k1_done_w;
            wire run_k2_done_w;
            wire run_k3_done_w;
            wire merge_done_w;
            wire stream_last_w;

            assign load_a_done_w = !load_a_enter_w && (load_pending_r == 2'd2) && (load_idx_r == SIZE-1);
            assign load_b_done_w = !load_b_enter_w && (load_pending_r == 2'd2) && (load_idx_r == SIZE-1);
            assign prep_k1_done_w = !prep_k1_enter_w && !(prep_cap_idx_r < SIZE_L);
            assign prep_k2_done_w = !prep_k2_enter_w && !(prep_cap_idx_r < SIZE_L);
            assign prep_k3_done_w = !prep_k3_enter_w && !(prep_cap_idx_r < SIZE_L);
            assign run_k1_done_w = (state_r == S_RUN_K1) && child_done_w;
            assign run_k2_done_w = (state_r == S_RUN_K2) && child_done_w;
            assign run_k3_done_w = (state_r == S_RUN_K3) && child_done_w;
            assign merge_done_w = (merge_rd_pend_r == 2'd3) && (merge_rd_idx_r == 2*SIZE - 1);
            assign stream_last_w = (stream_idx_r == 2*SIZE-1);

            // State transition logic (golden-style: separate combinational next-state decode)
            always @(state_r or start_i or load_a_done_w or load_b_done_w or prep_k1_done_w or prep_k2_done_w or prep_k3_done_w or run_k1_done_w or run_k2_done_w or run_k3_done_w or merge_done_w or stream_last_w) begin
                next_state_r = state_r;
                case (state_r)
                    S_IDLE: begin
                        if (start_i)
                            next_state_r = S_LOAD_A;
                    end

                    S_LOAD_A: begin
                        if (load_a_done_w)
                            next_state_r = S_LOAD_B;
                    end

                    S_LOAD_B: begin
                        if (load_b_done_w)
                            next_state_r = S_PREP_K1;
                    end

                    S_PREP_K1: begin
                        if (prep_k1_done_w)
                            next_state_r = S_RUN_K1;
                    end

                    S_RUN_K1: begin
                        if (run_k1_done_w)
                            next_state_r = S_PREP_K2;
                    end

                    S_PREP_K2: begin
                        if (prep_k2_done_w)
                            next_state_r = S_RUN_K2;
                    end

                    S_RUN_K2: begin
                        if (run_k2_done_w)
                            next_state_r = S_PREP_K3;
                    end

                    S_PREP_K3: begin
                        if (prep_k3_done_w)
                            next_state_r = S_RUN_K3;
                    end

                    S_RUN_K3: begin
                        if (run_k3_done_w)
                            next_state_r = S_MERGE_WRITE;
                    end

                    S_MERGE_WRITE: begin
                        if (merge_done_w)
                            next_state_r = S_STREAM_REQ;
                    end

                    S_STREAM_REQ: begin
                        next_state_r = S_STREAM_SEND;
                    end

                    S_STREAM_SEND: begin
                        if (stream_last_w)
                            next_state_r = S_STREAM_FLUSH;
                        else
                            next_state_r = S_STREAM_REQ;
                    end

                    S_STREAM_FLUSH: begin
                        next_state_r = S_DONE;
                    end

                    S_DONE: begin
                        if (!start_i)
                            next_state_r = S_IDLE;
                    end

                    default: begin
                        next_state_r = S_IDLE;
                    end
                endcase
            end

            // FSM output decode: every state assigns full interface signal set.
            always @(state_r or load_idx_r or stream_valid_r or stream_idx_r or c_dout_b_w or done_r) begin
                case (state_r)
                    S_IDLE: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_LOAD_A: begin
                        fsm_a_rd_req_r  = 1'b1;
                        fsm_a_rd_addr_r = load_idx_r;
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_LOAD_B: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b1;
                        fsm_b_rd_addr_r = load_idx_r;
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_PREP_K1: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_RUN_K1: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_PREP_K2: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_RUN_K2: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_PREP_K3: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_RUN_K3: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_MERGE_WRITE: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end

                    S_STREAM_REQ: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = c_dout_b_w;
                        fsm_done_r      = 1'b0;
                    end

                    S_STREAM_SEND: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = stream_valid_r;
                        fsm_c_wr_addr_r = stream_idx_r - 1'b1;
                        fsm_c_wr_data_r = c_dout_b_w;
                        fsm_done_r      = 1'b0;
                    end

                    S_STREAM_FLUSH: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b1;
                        fsm_c_wr_addr_r = stream_idx_r;
                        fsm_c_wr_data_r = c_dout_b_w;
                        fsm_done_r      = 1'b0;
                    end

                    S_DONE: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b1;
                    end

                    default: begin
                        fsm_a_rd_req_r  = 1'b0;
                        fsm_a_rd_addr_r = {AW_IN{1'b0}};
                        fsm_b_rd_req_r  = 1'b0;
                        fsm_b_rd_addr_r = {AW_IN{1'b0}};
                        fsm_c_wr_en_r   = 1'b0;
                        fsm_c_wr_addr_r = {AW_OUT{1'b0}};
                        fsm_c_wr_data_r = {DW{1'b0}};
                        fsm_done_r      = 1'b0;
                    end
                endcase
            end

            // Internal control decode: full signal assignment for every state.
            always @(state_r or child_a_req_w or child_b_req_w or child_c_wr_en_w or child_c_wr_addr_w or merge_rd_pend_r or merge_rd_idx_r) begin
                case (state_r)
                    S_IDLE: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_LOAD_A: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_LOAD_B: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_PREP_K1: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_RUN_K1: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = child_a_req_w;
                        ctrl_child_b_rd_en_w = child_b_req_w;
                        ctrl_o_we_w = child_c_wr_en_w;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_PREP_K2: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_RUN_K2: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = child_a_req_w;
                        ctrl_child_b_rd_en_w = child_b_req_w;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = child_c_wr_en_w && (child_c_wr_addr_w < 2*SIZE_H);
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_PREP_K3: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_RUN_K3: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = child_a_req_w;
                        ctrl_child_b_rd_en_w = child_b_req_w;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = child_c_wr_en_w;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_MERGE_WRITE: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = ((merge_rd_pend_r == 2'd0) && (merge_rd_idx_r < 2*SIZE) && (merge_rd_idx_r < 2*SIZE_L));
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = ((merge_rd_pend_r == 2'd0) && (merge_rd_idx_r < 2*SIZE) && (merge_rd_idx_r < 2*SIZE_L));
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = ((merge_rd_pend_r == 2'd0) && (merge_rd_idx_r < 2*SIZE) && ((merge_rd_idx_r < 2*SIZE_H) || (merge_rd_idx_r >= 2*SIZE_L)));
                    end

                    S_STREAM_REQ: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b1;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_STREAM_SEND: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_STREAM_FLUSH: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    S_DONE: begin
                        ctrl_done_w = 1'b1;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end

                    default: begin
                        ctrl_done_w = 1'b0;
                        ctrl_a_we_w = 1'b0;
                        ctrl_b_we_w = 1'b0;
                        ctrl_prep_rd_en_w = 1'b0;
                        ctrl_c_we_a_w = 1'b0;
                        ctrl_c_en_b_w = 1'b0;
                        ctrl_child_a_we_w = 1'b0;
                        ctrl_child_b_we_w = 1'b0;
                        ctrl_child_a_rd_en_w = 1'b0;
                        ctrl_child_b_rd_en_w = 1'b0;
                        ctrl_o_we_w = 1'b0;
                        ctrl_o_rd_en_w = 1'b0;
                        ctrl_tmp1_we_w = 1'b0;
                        ctrl_tmp1_rd_en_w = 1'b0;
                        ctrl_tmp2_we_w = 1'b0;
                        ctrl_tmp2_rd_en_w = 1'b0;
                    end
                endcase
            end

            always @(posedge CLK or negedge RST) begin
                if (!RST) begin
                    state_r <= S_IDLE;
                    state_prev_r <= S_IDLE;
                    load_idx_r <= {AW_IN{1'b0}};
                    load_pending_r <= 2'd0;
                    stream_idx_r <= {AW_OUT{1'b0}};
                    stream_valid_r <= 1'b0;
                    done_r <= 1'b0;

                    a_we_r <= 1'b0;
                    b_we_r <= 1'b0;
                    a_wr_addr_r <= {AW_IN{1'b0}};
                    b_wr_addr_r <= {AW_IN{1'b0}};
                    a_wr_data_r <= {DW{1'b0}};
                    b_wr_data_r <= {DW{1'b0}};
                    prep_rd_en_r <= 1'b0;
                    prep_rd_addr_r <= {AW_IN{1'b0}};

                    c_we_a_r <= 1'b0;
                    c_addr_a_r <= {AW_OUT{1'b0}};
                    c_din_a_r <= {DW{1'b0}};
                    c_en_b_r <= 1'b0;
                    c_addr_b_r <= {AW_OUT{1'b0}};

                    child_a_we_r <= 1'b0;
                    child_b_we_r <= 1'b0;
                    child_a_wr_addr_r <= {AW_L{1'b0}};
                    child_b_wr_addr_r <= {AW_L{1'b0}};
                    child_a_wr_data_r <= {DW{1'b0}};
                    child_b_wr_data_r <= {DW{1'b0}};
                    child_a_rd_en_r <= 1'b0;
                    child_b_rd_en_r <= 1'b0;
                    child_a_rd_addr_r <= {AW_L{1'b0}};
                    child_b_rd_addr_r <= {AW_L{1'b0}};

                    o_we_r <= 1'b0;
                    o_wr_addr_r <= {AW_CL{1'b0}};
                    o_wr_data_r <= {DW{1'b0}};
                    o_rd_en_r <= 1'b0;
                    o_rd_addr_r <= {AW_CL{1'b0}};

                    tmp1_we_r <= 1'b0;
                    tmp1_wr_addr_r <= {AW_CL{1'b0}};
                    tmp1_wr_data_r <= {DW{1'b0}};
                    tmp1_rd_en_r <= 1'b0;
                    tmp1_rd_addr_r <= {AW_CL{1'b0}};

                    tmp2_we_r <= 1'b0;
                    tmp2_wr_addr_r <= {AW_CL_H{1'b0}};
                    tmp2_wr_data_r <= {DW{1'b0}};
                    tmp2_rd_en_r <= 1'b0;
                    tmp2_rd_addr_r <= {AW_CL_H{1'b0}};

                    mid_we_r <= 1'b0;
                    mid_wr_addr_r <= {AW_CL{1'b0}};
                    mid_wr_data_r <= {DW{1'b0}};
                    mid_rd_en_r <= 1'b0;
                    mid_rd_addr_r <= {AW_CL{1'b0}};

                    prep_idx_r <= {(AW_IN+1){1'b0}};
                    prep_cap_idx_r <= {(AW_IN+1){1'b0}};
                    prep_pending_r <= 2'd0;
                    k3_step_r <= 3'd0;
                    k3_low_a_r <= {DW{1'b0}};
                    k3_low_b_r <= {DW{1'b0}};

                    merge_rd_idx_r <= {AW_OUT{1'b0}};
                    merge_rd_pend_r <= 2'd0;
                    o_rd_latch_r <= {DW{1'b0}};
                    tmp1_rd_latch_r <= {DW{1'b0}};
                    tmp2_rd_latch_r <= {DW{1'b0}};

                end else begin
                    state_r <= next_state_r;
                    state_prev_r <= state_r;

                    done_r <= ctrl_done_w;
                    a_we_r <= ctrl_a_we_w;
                    b_we_r <= ctrl_b_we_w;
                    prep_rd_en_r <= ctrl_prep_rd_en_w;
                    c_we_a_r <= ctrl_c_we_a_w;
                    c_en_b_r <= ctrl_c_en_b_w;
                    child_a_we_r <= ctrl_child_a_we_w;
                    child_b_we_r <= ctrl_child_b_we_w;
                    child_a_rd_en_r <= ctrl_child_a_rd_en_w;
                    child_b_rd_en_r <= ctrl_child_b_rd_en_w;
                    o_we_r <= ctrl_o_we_w;
                    o_rd_en_r <= ctrl_o_rd_en_w;
                    tmp1_we_r <= ctrl_tmp1_we_w;
                    tmp1_rd_en_r <= ctrl_tmp1_rd_en_w;
                    tmp2_we_r <= ctrl_tmp2_we_w;
                    tmp2_rd_en_r <= ctrl_tmp2_rd_en_w;
                    mid_we_r <= 1'b0;
                    mid_rd_en_r <= 1'b0;

                    case (state_r)
                        S_IDLE: begin
                            load_idx_r <= {AW_IN{1'b0}};
                            load_pending_r <= 2'd0;
                            stream_idx_r <= {AW_OUT{1'b0}};
                            stream_valid_r <= 1'b0;
                        end

                        S_LOAD_A: begin
                            if (load_a_enter_w) begin
                                load_pending_r <= 2'd0;
                            end else begin
                                if (load_pending_r == 2'd0) begin
                                    // Request phase.
                                    load_pending_r <= 2'd1;
                                end else if (load_pending_r == 2'd1) begin
                                    // Wait phase for parent BRAM->child data path.
                                    load_pending_r <= 2'd2;
                                end else begin
                                    // Capture phase: BRAM data is valid now.
                                    a_wr_addr_r <= load_idx_r;
                                    a_wr_data_r <= a_rd_data_i;
                                    a_we_r <= 1'b1;
                                    load_pending_r <= 2'd0;
                                    if (load_idx_r == SIZE-1) begin
                                        load_idx_r <= {AW_IN{1'b0}};
                                    end else begin
                                        load_idx_r <= load_idx_r + 1'b1;
                                    end
                                end
                            end
                        end

                        S_LOAD_B: begin
                            if (load_b_enter_w) begin
                                load_pending_r <= 2'd0;
                            end else begin
                                if (load_pending_r == 2'd0) begin
                                    load_pending_r <= 2'd1;
                                end else if (load_pending_r == 2'd1) begin
                                    load_pending_r <= 2'd2;
                                end else begin
                                    b_wr_addr_r <= load_idx_r;
                                    b_wr_data_r <= b_rd_data_i;
                                    b_we_r <= 1'b1;
                                    load_pending_r <= 2'd0;
                                    if (load_idx_r == SIZE-1) begin
                                        load_idx_r <= {AW_IN{1'b0}};
                                    end else begin
                                        load_idx_r <= load_idx_r + 1'b1;
                                    end
                                end
                            end
                        end

                        S_PREP_K1: begin
                            if (prep_k1_enter_w) begin
                                prep_idx_r <= 0;
                                prep_cap_idx_r <= 0;
                                prep_pending_r <= 2'd0;
                            end else if (prep_cap_idx_r < SIZE_L) begin
                                case (prep_pending_r)
                                    2'd0: begin
                                        prep_rd_en_r <= 1'b1;
                                        prep_rd_addr_r <= prep_idx_r[AW_IN-1:0];
                                        prep_idx_r <= prep_idx_r + 1'b1;
                                        prep_pending_r <= 2'd1;
                                    end
                                    2'd1: begin
                                        prep_pending_r <= 2'd2;
                                    end
                                    default: begin
                                        child_a_we_r <= 1'b1;
                                        child_a_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                        child_a_wr_data_r <= a_ram_dout_b_w;
                                        child_b_we_r <= 1'b1;
                                        child_b_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                        child_b_wr_data_r <= b_ram_dout_b_w;
                                        prep_cap_idx_r <= prep_cap_idx_r + 1'b1;

                                        // Overlap capture of i with request of i+1.
                                        if ((prep_cap_idx_r + 1'b1) < SIZE_L && (prep_idx_r < SIZE_L)) begin
                                            prep_rd_en_r <= 1'b1;
                                            prep_rd_addr_r <= prep_idx_r[AW_IN-1:0];
                                            prep_idx_r <= prep_idx_r + 1'b1;
                                            prep_pending_r <= 2'd1;
                                        end else begin
                                            prep_pending_r <= 2'd0;
                                        end
                                    end
                                endcase
                            end
                        end

                        S_RUN_K1: begin
                            if (child_a_req_w) begin
                                child_a_rd_addr_r <= child_a_addr_w;
                            end
                            if (child_b_req_w) begin
                                child_b_rd_addr_r <= child_b_addr_w;
                            end

                            if (child_c_wr_en_w) begin
                                o_wr_addr_r <= child_c_wr_addr_w;
                                o_wr_data_r <= child_c_wr_data_w;
                            end
                        end

                        S_PREP_K2: begin
                            if (prep_k2_enter_w) begin
                                prep_idx_r <= 0;
                                prep_cap_idx_r <= 0;
                                prep_pending_r <= 2'd0;
                            end else if (prep_cap_idx_r < SIZE_L) begin
                                if (prep_cap_idx_r >= SIZE_H) begin
                                    child_a_we_r <= 1'b1;
                                    child_a_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                    child_a_wr_data_r <= {DW{1'b0}};
                                    child_b_we_r <= 1'b1;
                                    child_b_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                    child_b_wr_data_r <= {DW{1'b0}};
                                    prep_cap_idx_r <= prep_cap_idx_r + 1'b1;
                                end else begin
                                    case (prep_pending_r)
                                        2'd0: begin
                                            prep_rd_en_r <= 1'b1;
                                            prep_rd_addr_r <= k2_addr_base_w[AW_IN-1:0];
                                            prep_idx_r <= prep_idx_r + 1'b1;
                                            prep_pending_r <= 2'd1;
                                        end
                                        2'd1: begin
                                            prep_pending_r <= 2'd2;
                                        end
                                        default: begin
                                            child_a_we_r <= 1'b1;
                                            child_a_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                            child_a_wr_data_r <= a_ram_dout_b_w;
                                            child_b_we_r <= 1'b1;
                                            child_b_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                            child_b_wr_data_r <= b_ram_dout_b_w;
                                            prep_cap_idx_r <= prep_cap_idx_r + 1'b1;

                                            // Overlap capture of i with request of i+1 for upper half.
                                            if ((prep_cap_idx_r + 1'b1) < SIZE_H && (prep_idx_r < SIZE_H)) begin
                                                prep_rd_en_r <= 1'b1;
                                                prep_rd_addr_r <= k2_addr_base_w[AW_IN-1:0];
                                                prep_idx_r <= prep_idx_r + 1'b1;
                                                prep_pending_r <= 2'd1;
                                            end else begin
                                                prep_pending_r <= 2'd0;
                                            end
                                        end
                                    endcase
                                end
                            end
                        end

                        S_RUN_K2: begin
                            if (child_a_req_w) begin
                                child_a_rd_addr_r <= child_a_addr_w;
                            end
                            if (child_b_req_w) begin
                                child_b_rd_addr_r <= child_b_addr_w;
                            end

                            if (child_c_wr_en_w) begin
                                if (child_c_wr_addr_w < 2*SIZE_H) begin
                                    tmp2_wr_addr_r <= child_c_wr_addr_w[AW_CL_H-1:0];
                                    tmp2_wr_data_r <= child_c_wr_data_w;
                                end
                            end

                            if (child_done_w) begin
                                prep_cap_idx_r <= 0;
                            end
                        end

                        S_PREP_K3: begin
                            if (prep_k3_enter_w) begin
                                prep_cap_idx_r <= 0;
                                k3_step_r <= 3'd0;
                            end else if (prep_cap_idx_r < SIZE_L) begin
                                if (prep_cap_idx_r >= SIZE_H) begin
                                    case (k3_step_r)
                                        3'd0: begin
                                            prep_rd_en_r <= 1'b1;
                                            prep_rd_addr_r <= prep_cap_idx_r[AW_IN-1:0];
                                            k3_step_r <= 3'd1;
                                        end
                                        3'd1: begin
                                            k3_step_r <= 3'd2;
                                        end
                                        default: begin
                                            child_a_we_r <= 1'b1;
                                            child_a_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                            child_a_wr_data_r <= a_ram_dout_b_w;
                                            child_b_we_r <= 1'b1;
                                            child_b_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                            child_b_wr_data_r <= b_ram_dout_b_w;
                                            prep_cap_idx_r <= prep_cap_idx_r + 1'b1;
                                            k3_step_r <= 3'd0;
                                        end
                                    endcase
                                end else begin
                                    case (k3_step_r)
                                        3'd0: begin
                                            prep_rd_en_r <= 1'b1;
                                            prep_rd_addr_r <= prep_cap_idx_r[AW_IN-1:0];
                                            k3_step_r <= 3'd1;
                                        end
                                        3'd1: begin
                                            k3_step_r <= 3'd2;
                                        end
                                        3'd2: begin
                                            k3_low_a_r <= a_ram_dout_b_w;
                                            k3_low_b_r <= b_ram_dout_b_w;
                                            prep_rd_en_r <= 1'b1;
                                            prep_rd_addr_r <= k3_addr_base_w[AW_IN-1:0];
                                            k3_step_r <= 3'd3;
                                        end
                                        3'd3: begin
                                            k3_step_r <= 3'd4;
                                        end
                                        default: begin
                                            child_a_we_r <= 1'b1;
                                            child_a_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                            child_a_wr_data_r <= k3_low_a_r ^ a_ram_dout_b_w;
                                            child_b_we_r <= 1'b1;
                                            child_b_wr_addr_r <= prep_cap_idx_r[AW_L-1:0];
                                            child_b_wr_data_r <= k3_low_b_r ^ b_ram_dout_b_w;
                                            prep_cap_idx_r <= prep_cap_idx_r + 1'b1;
                                            k3_step_r <= 3'd0;
                                        end
                                    endcase
                                end
                            end
                        end

                        S_RUN_K3: begin
                            if (child_a_req_w) begin
                                child_a_rd_addr_r <= child_a_addr_w;
                            end
                            if (child_b_req_w) begin
                                child_b_rd_addr_r <= child_b_addr_w;
                            end

                            if (child_c_wr_en_w) begin
                                tmp1_wr_addr_r <= child_c_wr_addr_w;
                                tmp1_wr_data_r <= child_c_wr_data_w;
                            end

                            if (child_done_w) begin
                                merge_rd_idx_r <= {AW_OUT{1'b0}};
                                merge_rd_pend_r <= 2'd0;
                            end
                        end

                        // S_MERGE_WRITE: read o/tmp1/tmp2 from BRAM sequentially and merge
                        S_MERGE_WRITE: begin
                            // On first entry, start reading
                            if (merge_enter_w) begin
                                merge_rd_idx_r <= 0;
                                merge_rd_pend_r <= 2'd0;
                            end

                            // Issue BRAM reads for current index
                            if ((merge_rd_pend_r == 2'd0) && (merge_rd_idx_r < 2*SIZE)) begin
                                if (merge_rd_idx_r < 2*SIZE_L) begin
                                    o_rd_addr_r <= merge_rd_idx_r[AW_CL-1:0];
                                    tmp1_rd_addr_r <= merge_rd_idx_r[AW_CL-1:0];
                                end

                                if (merge_rd_idx_r < 2*SIZE_H) begin
                                    tmp2_rd_addr_r <= merge_rd_idx_r[AW_CL_H-1:0];
                                end else if (merge_rd_idx_r >= 2*SIZE_L) begin
                                    tmp2_rd_addr_r <= merge_idx_minus_2l_w[AW_CL_H-1:0];
                                end
                                merge_rd_pend_r <= 2'd1;
                            end else if (merge_rd_pend_r == 2'd1) begin
                                // Request mid read one phase earlier to align with sync BRAM latency.
                                if ((merge_rd_idx_r >= SIZE_L) && (merge_rd_idx_r < 2*SIZE_L)) begin
                                    mid_rd_en_r <= 1'b1;
                                    mid_rd_addr_r <= merge_idx_minus_l_w[AW_CL-1:0];
                                end else if ((merge_rd_idx_r >= 2*SIZE_L) && (merge_idx_minus_2l_w < SIZE_L)) begin
                                    mid_rd_en_r <= 1'b1;
                                    mid_rd_addr_r <= merge_mid_hi_idx_w[AW_CL-1:0];
                                end
                                // Wait one cycle for BRAM dout to update.
                                merge_rd_pend_r <= 2'd2;
                            end else if (merge_rd_pend_r == 2'd2) begin
                                // Latch the BRAM outputs from this cycle
                                o_rd_latch_r <= o_dout_w;
                                tmp1_rd_latch_r <= tmp1_dout_w;
                                tmp2_rd_latch_r <= tmp2_dout_w;

                                merge_rd_pend_r <= 2'd3;
                            end else if (merge_rd_pend_r == 2'd3) begin
                                // Compute merged result using Karatsuba mapping.
                                if (merge_rd_idx_r < 2*SIZE_L) begin
                                    if (merge_rd_idx_r < 2*SIZE_H)
                                        mid_wr_data_r <= o_rd_latch_r ^ tmp1_rd_latch_r ^ tmp2_rd_latch_r;
                                    else
                                        mid_wr_data_r <= o_rd_latch_r ^ tmp1_rd_latch_r;

                                    mid_we_r <= 1'b1;
                                    mid_wr_addr_r <= merge_rd_idx_r[AW_CL-1:0];

                                    if (merge_rd_idx_r < SIZE_L)
                                        c_din_a_r <= o_rd_latch_r;
                                    else
                                        c_din_a_r <= o_rd_latch_r ^ mid_dout_w;
                                end else begin
                                    c_din_a_r <= tmp2_rd_latch_r;
                                    if (merge_idx_minus_2l_w < SIZE_L)
                                        c_din_a_r <= tmp2_rd_latch_r ^ mid_dout_w;
                                end

                                c_addr_a_r <= merge_rd_idx_r[AW_OUT-1:0];
                                c_we_a_r <= 1'b1;

                                // Move to next word. Prefetch next index in this same cycle
                                // to remove the extra request-only bubble.
                                if (merge_rd_idx_r == 2*SIZE - 1) begin
                                    stream_idx_r <= {AW_OUT{1'b0}};
                                    stream_valid_r <= 1'b0;
                                end else begin
                                    merge_rd_idx_r <= merge_idx_next_w;

                                    if (merge_idx_next_w < 2*SIZE_L) begin
                                        o_rd_en_r <= 1'b1;
                                        o_rd_addr_r <= merge_idx_next_w[AW_CL-1:0];
                                        tmp1_rd_en_r <= 1'b1;
                                        tmp1_rd_addr_r <= merge_idx_next_w[AW_CL-1:0];
                                    end

                                    if (merge_idx_next_w < 2*SIZE_H) begin
                                        tmp2_rd_en_r <= 1'b1;
                                        tmp2_rd_addr_r <= merge_idx_next_w[AW_CL_H-1:0];
                                    end else if (merge_idx_next_w >= 2*SIZE_L) begin
                                        tmp2_rd_en_r <= 1'b1;
                                        tmp2_rd_addr_r <= merge_idx_next_minus_2l_w[AW_CL_H-1:0];
                                    end

                                    merge_rd_pend_r <= 2'd1;
                                end
                            end
                        end

                        S_STREAM_REQ: begin
                            c_addr_b_r <= stream_idx_r;
                        end

                        S_STREAM_SEND: begin
                            stream_valid_r <= 1'b1;
                            if (stream_idx_r == 2*SIZE-1) begin
                            end else begin
                                stream_idx_r <= stream_idx_r + 1'b1;
                            end
                        end

                        S_STREAM_FLUSH: begin
                        end

                        S_DONE: begin
                        end

                        default: begin
                        end
                    endcase
                end
            end

            assign a_rd_req_o  = fsm_a_rd_req_r;
            assign a_rd_addr_o = fsm_a_rd_addr_r;
            assign b_rd_req_o  = fsm_b_rd_req_r;
            assign b_rd_addr_o = fsm_b_rd_addr_r;

            assign c_wr_en_o   = fsm_c_wr_en_r;
            assign c_wr_addr_o = fsm_c_wr_addr_r;
            assign c_wr_data_o = fsm_c_wr_data_r;
            assign done_o      = fsm_done_r;
            assign debug_state_o = state_r;
        end
    endgenerate
endmodule
