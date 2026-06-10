# Virtual Memory

* 

`timescale 1ns / 10ps

// Copyright 2023 Sycuricon Group
// Author: Jinyan Xu (phantom@zju.edu.cn)

`include "core_struct.vh"
`include "mem_struct.vh"
`include "csr_struct.vh"

// `define UART_DEBUG
`define CONV_DEBUG

module Testbench;

	import CorePack::*;
	import MemPack::*;
	localparam max_sim_cycle = 32'd5000000;

	reg clk=1'b0;
	reg [31:0] clk_div=32'b0;
	reg rstn=1'b0;

	initial begin
		#20;
		rstn=1'b1;
	end
	always begin
		#5;
		clk=~clk;
	end
	always@(posedge clk)begin
		clk_div <= clk_div + 32'b1;
	end

	wire cosim_valid;
	CoreInfo cosim_core_info;
	CsrPack::CSRPack cosim_csr_info;
	MemInfo cosim_mem_info;
	wire rxd;
	wire rts;
	wire txd;
	wire cts;
	wire core_clk = clk_div[0];
	wire sys_clk = clk;
	wire cosim_interrupt;
	wire cosim_switch_mode;
	wire [63:0] cosim_cause;

    SCPU dut (   
        .core_clk(core_clk),
	    .rstn(rstn),
		.cosim_valid(cosim_valid),
		.cosim_core_info(cosim_core_info),
		.cosim_mem_info(cosim_mem_info),
        .cosim_csr_info(cosim_csr_info),
        .cosim_interrupt(cosim_interrupt),
		.cosim_switch_mode(cosim_switch_mode),
        .cosim_cause(cosim_cause),

		.sys_clk(sys_clk),
		.rxd(rxd),
		.rts(rts),
		.cts(cts),
		.txd(txd)
	);

	`ifdef VERILATE
		initial begin
			$dumpfile({`TOP_DIR,"/Testbench.vcd"});
			$dumpvars(0,dut);
			$dumpon;
		end

		wire error;
        cj_comsimulation difftest (   
            .clk(core_clk),
            .rstn(rstn),
            .cosim_valid(cosim_valid),
            .cosim_pc(cosim_core_info.pc),
            .cosim_inst(cosim_core_info.inst[31:0]),
            .cosim_we(cosim_core_info.rd_we[0]),
            .cosim_rd(cosim_core_info.rd_id[4:0]),
            .cosim_wdate(cosim_core_info.rd_data),
			.cosim_mmio_store(),
			.cosim_mmio_len(),
			.cosim_mmio_val(),
			.cosim_mmio_addr(),

			.cosim_interrupt(cosim_interrupt),
			.cosim_switch_mode(cosim_switch_mode),
        	.cosim_cause(cosim_cause),
            .error(error)
        );

		`ifdef UART_DEBUG
			SimUart #(
				.ClkFrequency(100000000),
				.Baud(10000000),
				.TransmitInterval(20) 
			) sim_uart (
				.sys_clk(sys_clk),
				.rstn(rstn),
				.txd(txd),
				.cts(cts),
				.rxd(rxd),
				.rts(rts)
			);
		`endif

		reg [31:0] cnt=32'b0;
		reg [31:0] instr_cnt=32'b0;  // 新增：指令计数器
		real cpi;                    // 新增：CPI计算结果
		
		always@(posedge core_clk) begin
			if (rstn) begin
				if (cosim_valid) begin
					instr_cnt <= instr_cnt + 1;  // 每个cosim_valid有效周期计数一次指令
				end
			end
		end
		
		always@(negedge clk)begin
			if (rstn) begin
				cnt <= cnt + 32'b1;
				
				// 定期打印CPI信息（例如每10000个周期）
				if (cnt % 10000 == 0 && instr_cnt != 0) begin
					cpi = real'(cnt) / real'(instr_cnt);
					$display("[CPI] At cycle %0d: Instructions=%0d, CPI=%0.4f", 
							cnt, instr_cnt, cpi);
				end
				
				if(error)begin
					// 结束时打印最终CPI
					if (instr_cnt != 0) begin
						cpi = real'(cnt) / real'(instr_cnt);
						$display("[FINAL CPI] Total cycles=%0d, Instructions=%0d, CPI=%0.4f", 
								cnt, instr_cnt, cpi);
					end
					$display("[CJ] something error");
					$dumpoff;
					$finish;
				end else if(cnt==max_sim_cycle)begin
					// 结束时打印最终CPI
					if (instr_cnt != 0) begin
						cpi = real'(cnt) / real'(instr_cnt);
						$display("[FINAL CPI] Total cycles=%0d, Instructions=%0d, CPI=%0.4f", 
								cnt, instr_cnt, cpi);
					end
					$display("[CJ] no simulation time");
					$dumpoff;
					$finish;
				end
			end
		end
	`endif

endmodule





`timescale 1ns / 10ps

// Copyright 2023 Sycuricon Group
// Author: Jinyan Xu (phantom@zju.edu.cn)

`include "core_struct.vh"
`include "mem_struct.vh"
`include "csr_struct.vh"

// `define UART_DEBUG
`define CONV_DEBUG

module Testbench;

	import CorePack::*;
	import MemPack::*;
	localparam max_sim_cycle = 32'd5000000;

	reg clk=1'b0;
	reg [31:0] clk_div=32'b0;
	reg rstn=1'b0;

	initial begin
		#20;
		rstn=1'b1;
	end
	always begin
		#5;
		clk=~clk;
	end
	always@(posedge clk)begin
		clk_div <= clk_div + 32'b1;
	end

	wire cosim_valid;
	CoreInfo cosim_core_info;
	CsrPack::CSRPack cosim_csr_info;
	MemInfo cosim_mem_info;
	wire rxd;
	wire rts;
	wire txd;
	wire cts;
	wire core_clk = clk_div[0];
	wire sys_clk = clk;
	wire cosim_interrupt;
	wire cosim_switch_mode;
	wire [63:0] cosim_cause;

    SCPU dut (   
        .core_clk(core_clk),
	    .rstn(rstn),
		.cosim_valid(cosim_valid),
		.cosim_core_info(cosim_core_info),
		.cosim_mem_info(cosim_mem_info),
        .cosim_csr_info(cosim_csr_info),
        .cosim_interrupt(cosim_interrupt),
		.cosim_switch_mode(cosim_switch_mode),
        .cosim_cause(cosim_cause),

		.sys_clk(sys_clk),
		.rxd(rxd),
		.rts(rts),
		.cts(cts),
		.txd(txd)
	);

	`ifdef VERILATE
		initial begin
			$dumpfile({`TOP_DIR,"/Testbench.vcd"});
			$dumpvars(0,dut);
			$dumpon;
		end

		wire error;
        cj_comsimulation difftest (   
            .clk(core_clk),
            .rstn(rstn),
            .cosim_valid(cosim_valid),
            .cosim_pc(cosim_core_info.pc),
            .cosim_inst(cosim_core_info.inst[31:0]),
            .cosim_we(cosim_core_info.rd_we[0]),
            .cosim_rd(cosim_core_info.rd_id[4:0]),
            .cosim_wdate(cosim_core_info.rd_data),
			.cosim_mmio_store(),
			.cosim_mmio_len(),
			.cosim_mmio_val(),
			.cosim_mmio_addr(),

			.cosim_interrupt(cosim_interrupt),
			.cosim_switch_mode(cosim_switch_mode),
        	.cosim_cause(cosim_cause),
            .error(error)
        );

		`ifdef UART_DEBUG
			SimUart #(
				.ClkFrequency(100000000),
				.Baud(10000000),
				.TransmitInterval(20) 
			) sim_uart (
				.sys_clk(sys_clk),
				.rstn(rstn),
				.txd(txd),
				.cts(cts),
				.rxd(rxd),
				.rts(rts)
			);
		`endif

		reg [31:0] cnt=32'b0;
		always@(negedge clk)begin
			cnt<=cnt+32'b1;
			if(error)begin
				$display("[CJ] something error");
				$dumpoff;
				$finish;
			end else if(cnt==max_sim_cycle)begin
				$display("[CJ] no simulation time");
				$dumpoff;
				$finish;
			end
		end
	`endif

endmodule


`include "core_struct.vh"
`include "mem_ift.vh"
`include "csr_struct.vh"

module Core (
    input clk,
    input rst,
    input time_int,

    Mem_ift.Master imem_ift,
    Mem_ift.Master dmem_ift,
    output cosim_valid,
    output CorePack::CoreInfo cosim_core_info,
    
    output CsrPack::CSRPack cosim_csr_info,
    output cosim_interrupt,
    output cosim_switch_mode,
    output CorePack::data_t cosim_cause
);

    import CorePack::*;
    import CsrPack::*;
    
    // fill your code
    logic [63:0] next_pc;
    logic [63:0] pc;
    logic [31:0] inst;
    logic [31:0] inst_temp;
    logic [63:0] alu_res;          
    logic [63:0] ro_addr;
    logic [63:0] ro_rdata;
    logic [3 :0] immgen_op;
    logic [3 :0] alu_op;
    logic [2 :0] cmp_op;
    logic [1 :0] alu_asel;
    logic [1 :0] alu_bsel;
    logic [1 :0] wb_sel;
    logic [2 :0] mem_op;
    logic [4 :0] len_mdata;
    logic [63:0] wb_val;

    logic        we_reg;
    logic        we_mem;
    logic        re_mem;
    logic        npc_sel;         
    logic        br_taken;
    logic        is_b;
    logic        is_j;

    logic [63:0] IF_ID_pc;
    logic        IF_ID_valid;
    logic        rst_a;

    logic [63:0] forward_r1;
    logic [63:0] forward_r2;

    logic        mem_read;
    logic        flag1;
    logic        flag2;
    logic [31:0] IF_ID_inst;

    logic [2:0]  state;

    logic        csr_we;
    logic [11:0] csr_addr_wb;
    logic        check_csr;
    logic [1:0]  csr_op;
    logic [1:0]  csr_asel;
    logic [1:0]  csr_bsel;
    logic [63:0] csr_alu_res;
    logic [11:0] csr_addr;
    logic [63:0] csr_val_id;

    logic        switch_mode;

    // IF
    // 因为架构的设计，在开始时需要延迟一拍,stop相当于执行2拍的rst信号
    always @(posedge clk) begin
        if(rst)begin
            rst_a <= 1;
        end else begin
            rst_a <= 0;
        end
    end

    logic        stop;
    assign stop = rst | (!rst & rst_a);

    //特权级切换引发的pc改变
    logic        switch_mode_temp;
    logic [63:0] pc_csr_temp;


    //当FSM正在访存时需要切换特权态的操作：延长switch_mode和pc_csr信号直到取指结束
    always@(posedge clk)begin
        if(!hit_icache & switch_mode & !switch_mode_temp)begin
            switch_mode_temp <= 1;
            pc_csr_temp <= pc_csr;
        end else if(!hit_icache & !switch_mode & switch_mode_temp)begin
            switch_mode_temp <= 1;
            pc_csr_temp <= pc_csr_temp;
        end else begin
            switch_mode_temp <= 0;
            pc_csr_temp <= 0;
        end
    end

    logic        switch_mode_t;
    logic [63:0] pc_csr_t;

    always_comb begin
        if(switch_mode)begin
            switch_mode_t = 1;
            pc_csr_t = pc_csr;
        end else if(switch_mode_temp)begin
            switch_mode_t = 1;
            pc_csr_t = pc_csr_temp;
        end else begin
            switch_mode_t = 0;
            pc_csr_t = 0;
        end
    end

    logic pc_stall_1;
    assign pc_stall_1 = (!hit_icache)&&(ID_EX_npc_sel|br_taken);

    //PC 
    always @(posedge clk) begin
        if (stop) begin 
            pc <= 64'b0;
        end else if(switch_mode_t)begin
            pc <= pc_csr_t;    
        end else if(lu_stall | mem_stall | !hit_icache ) begin
            pc <= pc;
        end else if(refetch)begin
            pc <= next_pc;
        end else if(jump_pred_if)begin
            pc <= pc_target_if;
        end else begin
            pc <= pc + 4;
        end
    end

    // IMEM Inst memory
    logic [63:0] icache_request_addr;
    logic        hit_icache;
    logic        finish_rd;
    assign ro_addr = hit_icache ? 0 : icache_request_addr;

    always_comb begin
        imem_ift.r_request_bits.raddr   = ro_addr;
        imem_ift.w_request_bits.wdata   = 0;
        imem_ift.w_request_bits.waddr   = 0;
        imem_ift.w_request_bits.wmask   = 0;
        imem_ift.w_request_valid        = 0;
        imem_ift.w_reply_ready          = 0;
        ro_rdata                        = imem_ift.r_reply_bits.rdata;
    end


    //Icache
    Icache icache(
        .clk(clk),
        .rst(rst),
        .pc(pc),
        .imem_data(ro_rdata),
        .switch_mode(switch_mode),
        .rvalid_in(imem_ift.r_reply_valid),
        .inst(inst),
        .icache_request_addr(icache_request_addr),
        .hit_icache(hit_icache),
        .finish_rd(finish_rd)
    );

    // IF/ID
    // jump_pred_if随流水线流下的载体
    logic IF_ID_jump;

    //switch_mode_t clear everything
    //mem_stall stall pc,IF/ID,ID/EX,EX/MEM, flush MEM/WB (if_stall && !mem_stall)
    always @(posedge clk) begin
        if (rst |stop |switch_mode_t|refetch|(!hit_icache && !mem_stall && !lu_stall)) begin 
            IF_ID_jump <= 0;
            IF_ID_inst <= 0;
            IF_ID_valid <= 0;
            IF_ID_pc <= 0;
        end else if(mem_stall | lu_stall ) begin
            IF_ID_jump <= IF_ID_jump;
            IF_ID_inst <= IF_ID_inst;
            IF_ID_valid <= IF_ID_valid;
            IF_ID_pc <= IF_ID_pc;
        end else begin
            IF_ID_jump <= jump_pred_if;
            IF_ID_inst <= inst;
            IF_ID_valid <= 1;
            IF_ID_pc <= pc; 
        end
    end

    //ID
    logic [4 :0] rs1;
    logic [4 :0] rs2;
    logic [4 :0] rd;
    logic [63:0] read_data_1;
    logic [63:0] read_data_2;
    logic judge_b_j;

    always_comb begin
        rs1 = IF_ID_inst[19:15];
        rs2 = IF_ID_inst[24:20];
        rd  = IF_ID_inst[11:7];
    end

    //Controller  npc_sel设计为是否是jtype(必跳)

    controller ctrl(.inst(IF_ID_inst),
                    .we_reg(we_reg),
                    .we_mem(we_mem),
                    .re_mem(re_mem),
                    .is_b(is_b),
                    .is_j(is_j),
                    .npc_sel(npc_sel),
                    .immgen_op(immgen_op),
                    .alu_op(alu_op),
                    .cmp_op(cmp_op),
                    .alu_asel(alu_asel),
                    .alu_bsel(alu_bsel),
                    .wb_sel(wb_sel),
                    .mem_op(mem_op),
                    .len_mdata(len_mdata),
                    .mem_read(mem_read)
    );

    // judgbe the inst is whether b type or j type or not.
    assign judge_b_j = is_b | is_j;

    // CSRcontroller
    logic csr_reg_we;

    CSRcontroller csr_ctrl(.inst(IF_ID_inst),
                           .check_csr(check_csr),
                           .csr_addr(csr_addr),
                           .csr_we(csr_we),
                           .csr_op(csr_op),
                           .csr_asel(csr_asel),
                           .csr_bsel(csr_bsel),
                           .csr_reg_we(csr_reg_we)
    );

    logic [63:0] csr_read_value;

    always_comb begin
        if(flag_csr)begin
            csr_read_value = forward_csr;
        end else begin
            csr_read_value = csr_val_id;
        end
    end

    //写register的使能信号
    logic  we_total;
    assign we_total = MEM_WB_we_reg | MEM_WB_csr_reg_we;

    //RegFile
    RegFile regfile(
                .clk(clk),
                .rst(rst),
                .we(we_total),
                .read_addr_1(rs1),
                .read_addr_2(rs2),
                .write_addr(MEM_WB_rd),
                .write_data(wb_val),
                .read_data_1(read_data_1),
                .read_data_2(read_data_2)
    );


    // Forwarding机制下输入ALU的data的选择
    logic [63:0] select_data1;
    logic [63:0] select_data2;

    always_comb begin
        if (flag1) begin
            select_data1 = forward_r1;
        end else if(flag_csr1)begin
            select_data1 = forward_csr_r1;
        end else begin
            select_data1 = read_data_1; 
        end
        if (flag2) begin
            select_data2 = forward_r2;
        end else if(flag_csr2)begin
            select_data2 = forward_csr_r2;
        end else begin
            select_data2 = read_data_2;
        end
    end


    // Imm Gen 立即数生成器
    logic [63:0] Imm;
    always_comb begin
        case(immgen_op)
            IMM0: Imm = 64'b0;
            I_IMM: Imm = {{52{IF_ID_inst[31]}}, IF_ID_inst[31:20]};
            S_IMM: Imm = {{52{IF_ID_inst[31]}}, IF_ID_inst[31:25], IF_ID_inst[11:7]};
            B_IMM: Imm = {{51{IF_ID_inst[31]}}, IF_ID_inst[31], IF_ID_inst[7], IF_ID_inst[30:25], IF_ID_inst[11:8], 1'b0};
            U_IMM: Imm = {{32{IF_ID_inst[31]}}, IF_ID_inst[31:12], 12'b0};
            UJ_IMM: Imm = {{43{IF_ID_inst[31]}}, IF_ID_inst[31], IF_ID_inst[19:12], IF_ID_inst[20], IF_ID_inst[30:21], 1'b0};
            default: Imm = 64'b0;
        endcase
    end

    //在ID阶段检测异常和中断，并将异常信息传递
    CsrPack::ExceptPack except_id = '{except: 1'b0, epc: 64'h0, ecause: 64'h0, etval: 64'h0};
    CsrPack::ExceptPack except_exe;
    logic except_happen_id;
    IDExceptExamine id_except_examine(.clk(clk),
                                      .rst(rst),
                                      .stall(stall),
                                      .flush(refetch),
                                      .pc_id(IF_ID_pc),
                                      .priv(priv),
                                      .inst_id(IF_ID_inst),
                                      .valid_id(IF_ID_valid),
                                      .except_id(except_id),
                                      .except_exe(except_exe),
                                      .except_happen_id(except_happen_id)
    );

    //ID/EX
    logic        ID_EX_valid;
    logic [4:0]  ID_EX_rd;
    logic [4:0]  ID_EX_rs1;
    logic [4:0]  ID_EX_rs2;
    logic [31:0] ID_EX_inst;
    logic        ID_EX_we_reg;
    logic [63:0] ID_EX_data1;
    logic [63:0] ID_EX_data2;
    logic [63:0] ID_EX_Imm;
    logic [63:0] ID_EX_pc;
    logic        ID_EX_we_mem;
    logic        ID_EX_re_mem;
    logic        ID_EX_npc_sel;
    logic [3:0]  ID_EX_alu_op;
    logic [2:0]  ID_EX_cmp_op;
    logic [1:0]  ID_EX_alu_asel;
    logic [1:0]  ID_EX_alu_bsel;
    logic [1:0]  ID_EX_wb_sel;
    logic [2:0]  ID_EX_mem_op;
    logic [4:0]  ID_EX_len_mdata;
    logic        ID_EX_mem_read;
    logic        ID_EX_csr_we;
    logic [1:0]  ID_EX_csr_op;
    logic        ID_EX_check_csr;
    logic [1:0]  ID_EX_csr_asel;
    logic [1:0]  ID_EX_csr_bsel;
    logic [11:0] ID_EX_csr_addr;
    logic [63:0] ID_EX_csr_read_value;
    logic        ID_EX_csr_reg_we;
    logic        ID_EX_judge_b_j;
    logic        ID_EX_jump;

    CsrPack::ExceptPack EX2 = '{except: 1'b0, epc: 64'h0, ecause: 64'h0, etval: 64'h0};

    always @(posedge clk) begin
        if (rst | (refetch & hit_icache & !mem_stall & !pc_stall_1)|switch_mode_t | (lu_stall && !dcache_stall)) begin
            EX2 <= '{except: 1'b0, epc: 64'h0, ecause: 64'h0, etval: 64'h0};
            ID_EX_csr_reg_we     <= 0;
            ID_EX_jump           <= 0;
            ID_EX_judge_b_j      <= 0;
            ID_EX_csr_we         <= 0;
            ID_EX_csr_read_value <= 0;
            ID_EX_csr_addr <= 0;
            ID_EX_check_csr <= 0;
            ID_EX_csr_asel <= 0;
            ID_EX_csr_bsel <= 0;
            ID_EX_csr_op <= 0;
            ID_EX_mem_read <= 0;
            ID_EX_valid <= 0;
            ID_EX_rs1 <= 0;
            ID_EX_rs2 <= 0;
            ID_EX_rd <= 0;
            ID_EX_inst <= 0;
            ID_EX_we_reg <= 0;
            ID_EX_pc <= 0;
            ID_EX_data1 <= 0;
            ID_EX_data2 <= 0;
            ID_EX_we_mem <= 0;
            ID_EX_re_mem <= 0;
            ID_EX_npc_sel <= 0;
            ID_EX_alu_op <= 0;
            ID_EX_cmp_op <= 0;
            ID_EX_alu_asel <= 0;
            ID_EX_alu_bsel <= 0;
            ID_EX_wb_sel <= 0;
            ID_EX_mem_op <= 0;
            ID_EX_len_mdata <= 0;
            ID_EX_Imm <= 0;
        end else if(mem_stall | (refetch && !hit_icache ) | (pc_stall_1 && refetch)) begin
            ID_EX_csr_reg_we <= ID_EX_csr_reg_we;
            ID_EX_jump <= ID_EX_jump;
            ID_EX_judge_b_j <= ID_EX_judge_b_j;
            ID_EX_csr_we <= ID_EX_csr_we;
            ID_EX_csr_read_value <= ID_EX_csr_read_value;
            ID_EX_csr_addr <= ID_EX_csr_addr;
            ID_EX_check_csr <= ID_EX_check_csr;
            ID_EX_csr_asel <= ID_EX_csr_asel;
            ID_EX_csr_bsel <= ID_EX_csr_bsel;
            ID_EX_csr_op <= ID_EX_csr_op;
            EX2 <= EX2;
            ID_EX_mem_read <= ID_EX_mem_read;
            ID_EX_valid <= ID_EX_valid;
            ID_EX_rs1 <= ID_EX_rs1;
            ID_EX_rs2 <= ID_EX_rs2;
            ID_EX_pc <= ID_EX_pc;
            ID_EX_inst <= ID_EX_inst;
            ID_EX_rd <= ID_EX_rd;
            ID_EX_we_reg <= ID_EX_we_reg;
            ID_EX_data1 <= ID_EX_data1;
            ID_EX_data2 <= ID_EX_data2;
            ID_EX_we_mem <= ID_EX_we_mem;
            ID_EX_re_mem <= ID_EX_re_mem;  
            ID_EX_npc_sel <= ID_EX_npc_sel;
            ID_EX_alu_op <= ID_EX_alu_op;
            ID_EX_cmp_op <= ID_EX_cmp_op;
            ID_EX_alu_asel <= ID_EX_alu_asel;
            ID_EX_alu_bsel <= ID_EX_alu_bsel;
            ID_EX_wb_sel <= ID_EX_wb_sel;
            ID_EX_mem_op <= ID_EX_mem_op;
            ID_EX_len_mdata <= ID_EX_len_mdata;
            ID_EX_Imm <= ID_EX_Imm;
        end else begin
            ID_EX_csr_reg_we <= csr_reg_we;
            ID_EX_jump <= IF_ID_jump;
            ID_EX_judge_b_j <= judge_b_j;
            ID_EX_csr_we <= csr_we;
            ID_EX_csr_read_value <= csr_read_value;
            ID_EX_csr_addr <= csr_addr;
            ID_EX_check_csr <= check_csr;
            ID_EX_csr_asel <= csr_asel;
            ID_EX_csr_bsel <= csr_bsel;
            ID_EX_csr_op <= csr_op;
            EX2 <= except_exe;
            ID_EX_mem_read <= mem_read;
            ID_EX_valid <= IF_ID_valid;
            ID_EX_rs1 <= rs1;
            ID_EX_rs2 <= rs2;
            ID_EX_pc <= IF_ID_pc;
            ID_EX_inst <= IF_ID_inst;
            ID_EX_rd <= rd;
            ID_EX_we_reg <= we_reg;
            ID_EX_data1 <= select_data1;
            ID_EX_data2 <= select_data2;
            ID_EX_we_mem <= we_mem;
            ID_EX_re_mem <= re_mem;
            ID_EX_npc_sel <= npc_sel;
            ID_EX_alu_op <= alu_op;
            ID_EX_cmp_op <= cmp_op;
            ID_EX_alu_asel <= alu_asel;
            ID_EX_alu_bsel <= alu_bsel;
            ID_EX_wb_sel <= wb_sel;
            ID_EX_mem_op <= mem_op;
            ID_EX_len_mdata <= len_mdata;
            ID_EX_Imm <= Imm;
        end
    end

    //EX
    // ALU_a
    logic [63:0] alu_a;
    always_comb begin
        if(ID_EX_check_csr)begin
            alu_a = ID_EX_csr_read_value;
        end else begin 
            case(ID_EX_alu_asel)
            ASEL0:     alu_a = 64'b0;
            ASEL_REG:  alu_a = ID_EX_data1;
            ASEL_PC:   alu_a = ID_EX_pc;
            default:   alu_a = 64'b0;
            endcase
        end
    end

    // ALU_b
    logic [63:0] alu_b;
    always_comb begin
        if(ID_EX_check_csr)begin
            alu_b = ID_EX_csr_read_value;
        end else begin
            case(ID_EX_alu_bsel)
            BSEL0:     alu_b = 64'b0;
            BSEL_REG:  alu_b = ID_EX_data2;
            BSEL_IMM:  alu_b = ID_EX_Imm;
            default:   alu_b = 64'b0;
            endcase
        end
    end

    //alu_op
    logic [3:0] alu_op_id;
    always_comb begin
        if(ID_EX_check_csr)begin
            alu_op_id = ALU_ADD;
        end else begin
            alu_op_id = ID_EX_alu_op;
        end
    end

    //CSR_ALU_a
    logic [63:0] csr_alu_a;
    always_comb begin
        case(ID_EX_csr_asel)
            ASEL_CSRREG: csr_alu_a = ID_EX_csr_read_value; 
            ASEL_CSR0  : csr_alu_a = 0;
            default:     csr_alu_a = 0;
        endcase
    end

    //CSR_ALU_b
    logic [63:0] csr_alu_b;
    always_comb begin
        case(ID_EX_csr_bsel)
            BSEL_GPREG: csr_alu_b = ID_EX_data1; 
            BSEL_CSRIMM:csr_alu_b = {59'b0, ID_EX_inst[19:15]};
            BSEL_CSR0:  csr_alu_b = 0;
            default:    csr_alu_b = 0;
        endcase
    end

    //ALU
    ALU alu_unit(.a(alu_a),
                 .b(alu_b),
                 .alu_op(alu_op_id),
                 .res(alu_res)
    );

    //CSR_ALU
    CSRALU csr_alu_unit(.csr_a(csr_alu_a),
                        .csr_b(csr_alu_b), 
                        .csr_op(ID_EX_csr_op),
                        .result(csr_alu_res)
    );

    //Branch Comparator(CMP)
    Cmp cmp(.a(ID_EX_data1),
            .b(ID_EX_data2),
            .cmp_op(ID_EX_cmp_op),
            .npc_sel(ID_EX_npc_sel),
            .cmp_res(br_taken)
    );

    assign next_pc = (br_taken | ID_EX_npc_sel) ? alu_res : ID_EX_pc + 4;

    //Data Packge
    logic [63:0] wdata_data;
    logic [31:0] address = {29'b0, alu_res[2:0]};

    always_comb begin
        for (integer i = 0; i < 64; i = i + 1) begin
            if(i<(address<<3))begin
                wdata_data[i] = 0;
            end else begin
                wdata_data[i] = ID_EX_data2[i - (address<<3)];
            end
        end
    end

    //Data Mask Generation
    logic [7 :0] wdata_mask;
    logic [31:0] len_mask;
    always_comb begin
        len_mask = {27'b0, ID_EX_len_mdata[4:0]};
        len_mask = (len_mask<<3);
        wdata_mask = 8'b0;
        for (integer i = 0; i < 8; i = i + 1) begin
            if (i < address + len_mask / 8 && i >= address) begin
                wdata_mask[i] = 1;
            end
        end
    end

    logic        flag_csr;
    logic        flag_csr1;
    logic        flag_csr2;
    logic [63:0] forward_csr;
    logic [63:0] forward_csr_r1;
    logic [63:0] forward_csr_r2;
    logic        flag_exe_1;
    logic        flag_exe_2;
    logic        lu_stall;

    always_comb begin
        if(flag_exe_1 | flag_exe_2)begin
            lu_stall = 1;
        end else begin
            lu_stall = 0;
        end
    end

    Forwarding forwarding(.rs1(rs1),
                          .rs2(rs2),
                          .EX_MEM_rd(EX_MEM_rd),
                          .MEM_WB_rd(MEM_WB_rd),
                          .ID_EX_rd(ID_EX_rd),
                          .EX_MEM_we_reg(EX_MEM_we_reg),
                          .MEM_WB_we_reg(MEM_WB_we_reg),
                          .ID_EX_we_reg(ID_EX_we_reg),
                          .alu_res(alu_res),
                          .EX_MEM_alu_res(EX_MEM_alu_res),
                          .wb_val(wb_val),
                          .flag1(flag1),
                          .flag2(flag2),
                          .flag_csr1(flag_csr1),
                          .flag_csr2(flag_csr2),
                          .forward_r1(forward_r1),
                          .forward_r2(forward_r2),
                          .forward_csr_r1(forward_csr_r1),
                          .forward_csr_r2(forward_csr_r2),
                          .csr_addr(csr_addr),
                          .ID_EX_csr_addr(ID_EX_csr_addr),
                          .EX_MEM_csr_addr(EX_MEM_csr_addr),
                          .MEM_WB_csr_addr(MEM_WB_csr_addr),
                          .csr_we(csr_we),
                          .ID_EX_csr_we(ID_EX_csr_we),
                          .EX_MEM_csr_we(EX_MEM_csr_we),
                          .MEM_WB_csr_we(MEM_WB_csr_we),
                          .csr_alu_res(csr_alu_res),
                          .EX_MEM_csr_alu_res(EX_MEM_csr_alu_res),
                          .MEM_WB_csr_alu_res(MEM_WB_csr_alu_res),
                          .ID_EX_csr_reg_we(ID_EX_csr_reg_we),
                          .EX_MEM_csr_reg_we(EX_MEM_csr_reg_we),
                          .MEM_WB_csr_reg_we(MEM_WB_csr_reg_we),
                          .ID_EX_csr_read_value(ID_EX_csr_read_value),
                          .EX_MEM_csr_read_value(EX_MEM_csr_read_value),
                          .MEM_WB_csr_read_value(MEM_WB_csr_read_value),
                          .ID_EX_re_mem(ID_EX_re_mem),
                          .EX_MEM_re_mem(EX_MEM_re_mem),
                          .rdata_cpu(rdata_cpu),
                          .ID_EX_rs1(ID_EX_rs1),
                          .ID_EX_rs2(ID_EX_rs2),
                          .rvalid_in(dmem_ift.r_reply_valid),
                          .tru_data(tru_data),
                          .ID_EX_npc_sel(ID_EX_npc_sel),
                          .EX_MEM_npc_sel(EX_MEM_npc_sel),
                          .MEM_WB_npc_sel(MEM_WB_npc_sel),
                          .ID_EX_pc(ID_EX_pc),
                          .EX_MEM_pc(EX_MEM_pc),
                          .MEM_WB_pc(MEM_WB_pc),
                          .flag_exe_1(flag_exe_1),
                          .flag_exe_2(flag_exe_2),
                          .forward_csr(forward_csr),
                          .flag_csr(flag_csr)
    );

    //EX/MEM
    logic [7 :0] EX_MEM_wdata_mask;
    logic [63:0] EX_MEM_wdata_data;
    logic [63:0] EX_MEM_alu_res;
    logic [63:0] EX_MEM_next_pc;
    logic        EX_MEM_valid;
    logic        EX_MEM_npc_sel;
    logic [63:0] EX_MEM_data1;
    logic [63:0] EX_MEM_data2;
    logic [4:0]  EX_MEM_rs1;
    logic [4:0]  EX_MEM_rs2;
    logic [31:0] EX_MEM_inst;
    logic [4:0]  EX_MEM_rd;
    logic        EX_MEM_we_reg;
    logic [63:0] EX_MEM_pc;
    logic        EX_MEM_we_mem;
    logic        EX_MEM_re_mem;
    logic [1:0]  EX_MEM_wb_sel;
    logic [2:0]  EX_MEM_mem_op;
    logic [31:0] EX_MEM_len_mask;
    logic [31:0] EX_MEM_address;
    logic [11:0] EX_MEM_csr_addr;
    logic [63:0] EX_MEM_csr_alu_res;
    logic        EX_MEM_csr_we;
    logic [63:0] EX_MEM_csr_read_value;
    logic        EX_MEM_br_taken;
    logic        EX_MEM_csr_reg_we;
    CsrPack::ExceptPack EX3 = '{except: 1'b0, epc: 64'h0, ecause: 64'h0, etval: 64'h0};
    always @(posedge clk) begin
        if (rst | (refetch & !hit_icache & !mem_stall )|switch_mode_t|(pc_stall_1 && refetch && !mem_stall)) begin
            EX_MEM_csr_reg_we <= 0;
            EX_MEM_br_taken <= 0;
            EX_MEM_csr_read_value <= 0;
            EX_MEM_csr_addr <= 0; 
            EX_MEM_csr_we <= 0;
            EX_MEM_csr_alu_res <= 0;
            EX_MEM_wdata_mask <= 0;
            EX_MEM_wdata_data <= 0;
            EX_MEM_alu_res <= 0;
            EX_MEM_next_pc <= 0;
            EX_MEM_valid <= 0;
            EX_MEM_npc_sel <= 0;
            EX_MEM_data1 <= 0;
            EX_MEM_data2 <= 0;
            EX_MEM_pc <= 0;
            EX_MEM_inst <= 0;
            EX_MEM_rd <= 0;
            EX_MEM_rs1 <= 0;
            EX_MEM_rs2 <= 0;
            EX_MEM_we_reg <= 0;
            EX_MEM_we_mem <= 0;
            EX_MEM_re_mem <= 0;
            EX_MEM_wb_sel <= 0;
            EX_MEM_mem_op <= 0;
            EX_MEM_len_mask <= 0;
            EX_MEM_address <= 0;
        end else if(mem_stall) begin
            EX_MEM_csr_reg_we <= EX_MEM_csr_reg_we;
            EX_MEM_br_taken <= EX_MEM_br_taken;
            EX_MEM_csr_read_value <= EX_MEM_csr_read_value;
            EX_MEM_csr_addr <= EX_MEM_csr_addr;
            EX_MEM_csr_we <= EX_MEM_csr_we;
            EX_MEM_csr_alu_res <= EX_MEM_csr_alu_res;
            EX3 <= EX3;
            EX_MEM_wdata_mask <= EX_MEM_wdata_mask;
            EX_MEM_wdata_data <= EX_MEM_wdata_data;
            EX_MEM_alu_res <= EX_MEM_alu_res;
            EX_MEM_next_pc <= EX_MEM_next_pc;
            EX_MEM_valid <= EX_MEM_valid;
            EX_MEM_npc_sel <= EX_MEM_npc_sel;
            EX_MEM_data1 <= EX_MEM_data1;
            EX_MEM_data2 <= EX_MEM_data2;
            EX_MEM_rs1 <= EX_MEM_rs1;
            EX_MEM_rs2 <= EX_MEM_rs2;
            EX_MEM_pc <= EX_MEM_pc;
            EX_MEM_inst <= EX_MEM_inst;
            EX_MEM_rd <= EX_MEM_rd;
            EX_MEM_we_reg <= EX_MEM_we_reg;
            EX_MEM_we_mem <= EX_MEM_we_mem;
            EX_MEM_re_mem <= EX_MEM_re_mem;
            EX_MEM_wb_sel <= EX_MEM_wb_sel;
            EX_MEM_mem_op <= EX_MEM_mem_op;
            EX_MEM_len_mask <= EX_MEM_len_mask;
            EX_MEM_address <= EX_MEM_address;
        end else begin
            EX_MEM_csr_reg_we <= ID_EX_csr_reg_we;
            EX_MEM_br_taken <= br_taken;
            EX_MEM_csr_read_value <= ID_EX_csr_read_value;
            EX_MEM_csr_addr <= ID_EX_csr_addr;
            EX_MEM_csr_we <= ID_EX_csr_we;
            EX_MEM_csr_alu_res <= csr_alu_res;
            EX3 <= except_exe;
            EX_MEM_wdata_mask <= wdata_mask;
            EX_MEM_wdata_data <= wdata_data;
            EX_MEM_alu_res <= alu_res;
            EX_MEM_next_pc <= next_pc;
            EX_MEM_valid <= ID_EX_valid;
            EX_MEM_npc_sel <= ID_EX_npc_sel;
            EX_MEM_data1 <= ID_EX_data1;
            EX_MEM_data2 <= ID_EX_data2;
            EX_MEM_rs1 <= ID_EX_rs1;
            EX_MEM_rs2 <= ID_EX_rs2;
            EX_MEM_pc <= ID_EX_pc;
            EX_MEM_inst <= ID_EX_inst;
            EX_MEM_rd <= ID_EX_rd;
            EX_MEM_we_reg <= ID_EX_we_reg;
            EX_MEM_we_mem <= ID_EX_we_mem;
            EX_MEM_re_mem <= ID_EX_re_mem;  
            EX_MEM_wb_sel <= ID_EX_wb_sel;
            EX_MEM_mem_op <= ID_EX_mem_op;
            EX_MEM_len_mask <= len_mask;
            EX_MEM_address <= address;
        end
    end


    //MEM
    //DMEM
    logic [63:0] read_data;
    always_comb begin
        if(is_mmio)begin
            dmem_ift.r_request_bits.raddr = EX_MEM_alu_res;
            dmem_ift.w_request_bits.waddr = EX_MEM_alu_res;
            dmem_ift.w_request_bits.wdata = EX_MEM_wdata_data;
            dmem_ift.w_request_bits.wmask = EX_MEM_wdata_mask;
        end else begin
            dmem_ift.r_request_bits.raddr = raddr_out;
            dmem_ift.w_request_bits.waddr = waddr_out;
            dmem_ift.w_request_bits.wdata = wdata_out;
            dmem_ift.w_request_bits.wmask = wmask_out;
        end
    end

    always_comb begin
        if(is_mmio)begin
            read_data = dmem_ift.r_reply_bits.rdata;
        end else begin
            read_data = rdata_cpu;
        end
    end

    // Data Truncation
    logic [63:0] tru_data;
    always_comb begin
        for (integer i = 0; i < 64; i = i + 1)begin
            if(i >= EX_MEM_len_mask)begin
                case(EX_MEM_mem_op)
                    MEM_UW, MEM_UH, MEM_UB: tru_data[i] = 0;
                    default: tru_data[i] = read_data[(EX_MEM_address<<3) + EX_MEM_len_mask - 1];
                endcase
            end else begin
                tru_data[i] = read_data[(EX_MEM_address<<3) + i];
            end
        end
    end

    logic [63:0] rdata_cpu;
    logic        hit_dcache;
    logic        ren_mem;
    logic        wen_mem;
    CorePack::addr_t  raddr_out;
    CorePack::addr_t  waddr_out;
    CorePack::data_t  wdata_out;
    CorePack::mask_t  wmask_out;

    logic        dcache_stall;
    assign       dcache_stall = (!hit_dcache) && (EX_MEM_re_mem|EX_MEM_we_mem);
    logic        is_mmio;

    Dcache dcache (
        .clk(clk),
        .rst(rst),
        .addr_cpu(EX_MEM_alu_res),
        .wdata_cpu(EX_MEM_wdata_data),
        .wen_cpu(EX_MEM_we_mem),
        .wmask_cpu(EX_MEM_wdata_mask),
        .ren_cpu(EX_MEM_re_mem),
        .rdata_cpu(rdata_cpu),
        .hit_cpu(hit_dcache),
        .ren_mem(ren_mem),
        .wen_mem(wen_mem),
        .raddr_out(raddr_out),
        .waddr_out(waddr_out),
        .wdata_out(wdata_out),
        .wmask_out(wmask_out),
        .rdata_in(dmem_ift.r_reply_bits.rdata),
        .wvalid_in(dmem_ift.w_reply_valid),
        .rvalid_in(dmem_ift.r_reply_valid),
        .switch_mode(switch_mode),
        .mmio(is_mmio)
    );

    //MEM/WB
    logic [63:0] MEM_WB_next_pc;
    logic        MEM_WB_valid;
    logic        MEM_WB_npc_sel;
    logic [63:0] MEM_WB_raddr;
    logic [63:0] MEM_WB_wdata;
    logic        MEM_WB_w_request_valid;
    logic [63:0] MEM_WB_w_request_rdata;
    logic [63:0] MEM_WB_data1;
    logic [63:0] MEM_WB_data2;
    logic [63:0] MEM_WB_pc;
    logic [63:0] MEM_WB_alu_res;
    logic [1:0]  MEM_WB_wb_sel;
    logic [4:0]  MEM_WB_rd;
    logic        MEM_WB_we_reg;
    logic [31:0] MEM_WB_inst;
    logic [4:0]  MEM_WB_rs1;
    logic [4:0]  MEM_WB_rs2;
    logic [63:0] WB_read_data;
    logic [63:0] MEM_WB_csr_alu_res;
    logic [11:0] MEM_WB_csr_addr;
    logic        MEM_WB_csr_we;
    logic [63:0] MEM_WB_csr_read_value;
    logic        MEM_WB_csr_reg_we;
    logic        MEM_WB_br_taken;
    logic [63:0] WB_tru_data;

    CsrPack::ExceptPack EX4 = '{except: 1'b0, epc: 64'h0, ecause: 64'h0, etval: 64'h0};
    always @(posedge clk) begin
        if (rst | mem_stall | switch_mode_t) begin
            EX4 <= '{except: 1'b0, epc: 64'h0, ecause: 64'h0, etval: 64'h0};
            WB_tru_data       <= 0;
            MEM_WB_csr_reg_we <= 0;
            MEM_WB_br_taken <= 0;
            MEM_WB_csr_read_value <= 0;
            MEM_WB_csr_we <= 0;
            MEM_WB_csr_addr <= 0;
            MEM_WB_csr_alu_res <= 0;
            MEM_WB_next_pc <= 0;
            MEM_WB_valid <= 0;
            MEM_WB_npc_sel <= 0;
            MEM_WB_raddr <= 0;
            MEM_WB_wdata <= 0;
            MEM_WB_w_request_valid <= 0;
            MEM_WB_w_request_rdata <= 0;
            MEM_WB_data1 <= 0;
            MEM_WB_data2 <= 0;
            MEM_WB_inst <= 0;
            MEM_WB_pc <= 0;
            MEM_WB_alu_res <= 0;
            MEM_WB_wb_sel <= 0;
            MEM_WB_rd <= 0;
            MEM_WB_we_reg <= 0;
            MEM_WB_rs1 <= 0;
            MEM_WB_rs2 <= 0;
            WB_read_data <= 0;
        end else begin
            WB_tru_data       <= tru_data;
            MEM_WB_csr_reg_we <= EX_MEM_csr_reg_we;
            MEM_WB_br_taken <= EX_MEM_br_taken;
            MEM_WB_csr_read_value <= EX_MEM_csr_read_value;
            MEM_WB_csr_we <= EX_MEM_csr_we;
            MEM_WB_csr_addr <= EX_MEM_csr_addr;
            MEM_WB_csr_alu_res <= EX_MEM_csr_alu_res;
            EX4 <= EX3;
            WB_read_data <= read_data;
            MEM_WB_next_pc <= EX_MEM_next_pc;
            MEM_WB_valid <= EX_MEM_valid;
            MEM_WB_npc_sel <= EX_MEM_npc_sel;
            MEM_WB_raddr <= dmem_ift.r_request_bits.raddr;
            MEM_WB_wdata <= dmem_ift.w_request_bits.wdata;
            MEM_WB_w_request_valid <= dmem_ift.w_request_valid;
            MEM_WB_w_request_rdata <= dmem_ift.r_reply_bits.rdata;
            MEM_WB_data1 <= EX_MEM_data1;
            MEM_WB_data2 <= EX_MEM_data2;
            MEM_WB_pc <= EX_MEM_pc;
            MEM_WB_alu_res <= EX_MEM_alu_res;
            MEM_WB_wb_sel <= EX_MEM_wb_sel;
            MEM_WB_rd <= EX_MEM_rd;
            MEM_WB_we_reg <= EX_MEM_we_reg; 
            MEM_WB_inst <= EX_MEM_inst;
            MEM_WB_rs1 <= EX_MEM_rs1;
            MEM_WB_rs2 <= EX_MEM_rs2;
        end
    end

    //WB
    //wb_val
    always_comb begin
        if(MEM_WB_csr_reg_we) begin
            wb_val = MEM_WB_csr_read_value;
        end else begin 
            case(MEM_WB_wb_sel)
            WB_SEL0:    wb_val = 64'b0;
            WB_SEL_ALU: wb_val = MEM_WB_alu_res;
            WB_SEL_MEM: wb_val = WB_tru_data;
            WB_SEL_PC:  wb_val = MEM_WB_pc + 4;
            default :   wb_val = 64'b0;
            endcase
        end
    end

    //FSM
    logic  if_stall;
    logic  mem_stall;
    
    assign mem_stall = dcache_stall;
    logic  mem_stall1;
    logic  stall; 
    assign stall = mem_stall | (refetch & !hit_icache);

    FSM fsm(
       .clk(clk),
       .rst(rst),
       .re_mem(ren_mem),
       .we_mem(wen_mem),
       .i_r_request_ready(imem_ift.r_request_ready),
       .i_r_reply_valid(imem_ift.r_reply_valid),
       .d_w_request_ready(dmem_ift.w_request_ready),
       .d_w_reply_valid(dmem_ift.w_reply_valid),
       .d_r_request_ready(dmem_ift.r_request_ready),
       .d_r_reply_valid(dmem_ift.r_reply_valid),
       .i_r_request_valid(imem_ift.r_request_valid),
       .i_r_reply_ready(imem_ift.r_reply_ready),
       .d_w_request_valid(dmem_ift.w_request_valid),
       .d_w_reply_ready(dmem_ift.w_reply_ready),
       .d_r_request_valid(dmem_ift.r_request_valid),
       .d_r_reply_ready(dmem_ift.r_reply_ready),
       .if_stall(if_stall),
       .mem_stall(mem_stall1),
       .state(state),
       .hit_icache(hit_icache),
       .hit_dcache(hit_dcache),
       .finish_rd(finish_rd),
       .is_mmio(is_mmio)
    );

    data_t       pc_ret;
    logic [1:0]  priv;
    logic [63:0] pc_csr;
    logic [1:0]  csr_ret;

    assign pc_ret = MEM_WB_pc+4;

    //csr_ret
    always_comb begin
        case(MEM_WB_inst)
            MRET:begin 
                csr_ret[0] = 0;
                csr_ret[1] = 1;
            end
            SRET:begin
                csr_ret[0] = 1;
                csr_ret[1] = 0;
            end
            default: csr_ret = 2'b0;
        endcase
    end

    // CSR Module
    CSRModule csr_module(
        .clk(clk),
        .rst(rst),
        .csr_we_wb(MEM_WB_csr_we),
        .csr_addr_wb(MEM_WB_csr_addr),
        .csr_val_wb(MEM_WB_csr_alu_res),
        .csr_addr_id(csr_addr),
        .csr_val_id(csr_val_id),
        .pc_ret(pc_ret),
        .valid_wb(MEM_WB_valid),
        .time_int(time_int),
        .csr_ret(csr_ret),
        .except_commit(EX4),
        .priv(priv),
        .switch_mode(switch_mode),
        .pc_csr(pc_csr),
        .cosim_interrupt(cosim_interrupt),
        .cosim_cause(cosim_cause),
        .cosim_csr_info(cosim_csr_info)
    );

    assign cosim_switch_mode = switch_mode;

    // Branch Prediction
    logic        jump_pred_if; 
    logic [63:0] pc_target_if;
    logic        is_jump_exe; 
    logic        inst_is_jump_exe; 
    logic        refetch;
    assign       is_jump_exe = br_taken | ID_EX_npc_sel;
    assign       inst_is_jump_exe = ID_EX_judge_b_j;

    BranchPrediction BP(
        .clk(clk),
        .rst(rst),
        .pc_if(pc),
        .jump_pred_if(jump_pred_if),
        .pc_target_if(pc_target_if),
        .jump_pred_exe(ID_EX_jump),
        .pc_exe(ID_EX_pc),
        .pc_target_exe(next_pc),
        .is_jump_exe(is_jump_exe),
        .inst_is_jump_exe(inst_is_jump_exe),
        .refetch(refetch),
        .stall(stall)
    );

    assign cosim_valid               = MEM_WB_valid;
    assign cosim_core_info.pc        = MEM_WB_pc;
    assign cosim_core_info.inst      = {32'b0,MEM_WB_inst};   
    assign cosim_core_info.rs1_id    = {59'b0, MEM_WB_rs1};
    assign cosim_core_info.rs1_data  = MEM_WB_data1;
    assign cosim_core_info.rs2_id    = {59'b0, MEM_WB_rs2};
    assign cosim_core_info.rs2_data  = MEM_WB_data2;
    assign cosim_core_info.alu       = MEM_WB_alu_res;
    assign cosim_core_info.mem_addr  = MEM_WB_raddr;
    assign cosim_core_info.mem_we    = {63'b0, MEM_WB_w_request_valid};
    assign cosim_core_info.mem_wdata = MEM_WB_wdata;
    assign cosim_core_info.mem_rdata = MEM_WB_w_request_rdata;
    assign cosim_core_info.rd_we     = {63'b0, we_total};
    assign cosim_core_info.rd_id     = {59'b0, MEM_WB_rd}; 
    assign cosim_core_info.rd_data   = wb_val;
    assign cosim_core_info.br_taken  = {63'b0, MEM_WB_br_taken};
    assign cosim_core_info.npc       = MEM_WB_next_pc;

endmodule

