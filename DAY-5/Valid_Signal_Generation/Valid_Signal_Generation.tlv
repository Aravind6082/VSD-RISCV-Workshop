\m4_TLV_version 1d: tl-x.org
\SV
   // This code can be found in: https://github.com/stevehoover/RISC-V_MYTH_Workshop
   
   m4_include_lib(['https://raw.githubusercontent.com/BalaDhinesh/RISC-V_MYTH_Workshop/master/tlv_lib/risc-v_shell_lib.tlv'])

\SV
   m4_makerchip_module   // (Expanded in Nav-TLV pane.)
\TLV

   // /====================\
   // | Sum 1 to 9 Program |
   // \====================/
   //
   // Program for MYTH Workshop to test RV32I
   // Add 1,2,3,...,9 (in that order).
   //
   // Regs:
   //  r10 (a0): In: 0, Out: final sum
   //  r12 (a2): 10
   //  r13 (a3): 1..10
   //  r14 (a4): Sum
   // 
   // External to function:
   m4_asm(ADD, r10, r0, r0)             // Initialize r10 (a0) to 0.
   // Function:
   m4_asm(ADD, r14, r10, r0)            // Initialize sum register a4 with 0x0
   m4_asm(ADDI, r12, r10, 1010)         // Store count of 10 in register a2.
   m4_asm(ADD, r13, r10, r0)            // Initialize intermediate sum register a3 with 0
   // Loop:
   m4_asm(ADD, r14, r13, r14)           // Incremental addition
   m4_asm(ADDI, r13, r13, 1)            // Increment intermediate register by 1
   m4_asm(BLT, r13, r12, 1111111111000) // If a3 is less than a2, branch to label named <loop>
   m4_asm(ADD, r10, r14, r0)            // Store final result to register a0 so that it can be read by main program
   
   // Optional:
   // m4_asm(JAL, r7, 00000000000000000000) // Done. Jump to itself (infinite loop). (Up to 20-bit signed immediate plus implicit 0 bit (unlike JALR) provides byte address; last immediate bit should also be 0)
   m4_define_hier(['M4_IMEM'], M4_NUM_INSTRS)
   
   |cpu
      @0
         // Reset
         $reset = *reset;

         // Start Pulse
         $start = >>1$reset && !$reset;

         // 3-Cycle Valid Signal
         $valid = $reset ? 1'b0 :
                  $start ? 1'b1 :
                           >>3$valid;

         // Program Counter
         $pc[31:0] =
            >>1$reset          ? 32'b0 :
            >>3$valid_taken_br ? >>3$br_tgt_pc :
                                 >>3$inc_pc;

         // Increment Program Counter
         $inc_pc[31:0] = $pc + 32'd4;

      @1
         // Instruction Fetch
         $imem_rd_en = !$reset;

         $imem_rd_addr[M4_IMEM_INDEX_CNT-1:0] =
            $pc[M4_IMEM_INDEX_CNT+1:2];

         $instr[31:0] = $imem_rd_data;

         // ===================================
         // Instruction Type Decode
         // ===================================

         // I-Type
         $is_i_instr =
            ($instr[6:2] ==? 5'b0000x) ||
            ($instr[6:2] ==? 5'b001x0) ||
            ($instr[6:2] ==? 5'b11001);

         // R-Type
         $is_r_instr =
            ($instr[6:2] ==? 5'b01011) ||
            ($instr[6:2] ==? 5'b011x0) ||
            ($instr[6:2] ==? 5'b10100);

         // S-Type
         $is_s_instr =
            ($instr[6:2] ==? 5'b0100x);

         // B-Type
         $is_b_instr =
            ($instr[6:2] ==? 5'b11000);

         // U-Type
         $is_u_instr =
            ($instr[6:2] ==? 5'b0x101);

         // J-Type
         $is_j_instr =
            ($instr[6:2] ==? 5'b11011);

         // ===================================
         // Immediate Decode
         // ===================================

         $imm[31:0] =
            $is_i_instr ? {{21{$instr[31]}},
                           $instr[30:20]} :

            $is_s_instr ? {{21{$instr[31]}},
                           $instr[30:25],
                           $instr[11:7]} :

            $is_b_instr ? {{20{$instr[31]}},
                           $instr[7],
                           $instr[30:25],
                           $instr[11:8],
                           1'b0} :

            $is_u_instr ? {$instr[31:12],
                           12'b0} :

            $is_j_instr ? {{12{$instr[31]}},
                           $instr[19:12],
                           $instr[20],
                           $instr[30:21],
                           1'b0} :

                           32'b0;

         // ===================================
         // Instruction Field Validity
         // ===================================

         $rs1_valid =
            $is_r_instr || $is_i_instr ||
            $is_s_instr || $is_b_instr;

         $rs2_valid =
            $is_r_instr || $is_s_instr ||
            $is_b_instr;

         $rd_valid =
            $is_r_instr || $is_i_instr ||
            $is_u_instr || $is_j_instr;

         $funct3_valid =
            $is_r_instr || $is_i_instr ||
            $is_s_instr || $is_b_instr;

         $funct7_valid = $is_r_instr;

         // Opcode
         $opcode[6:0] = $instr[6:0];

         // Source Register 1
         ?$rs1_valid
            $rs1[4:0] = $instr[19:15];

         // Source Register 2
         ?$rs2_valid
            $rs2[4:0] = $instr[24:20];

         // Destination Register
         ?$rd_valid
            $rd[4:0] = $instr[11:7];

         // Function 3
         ?$funct3_valid
            $funct3[2:0] = $instr[14:12];

         // Function 7
         ?$funct7_valid
            $funct7[6:0] = $instr[31:25];

         // ===================================
         // Instruction Decode
         // ===================================

         $dec_bits[10:0] =
            {$instr[30], $funct3, $opcode};

         // Branch Instructions
         $is_beq  = $dec_bits ==? 11'bx_000_1100011;
         $is_bne  = $dec_bits ==? 11'bx_001_1100011;
         $is_blt  = $dec_bits ==? 11'bx_100_1100011;
         $is_bge  = $dec_bits ==? 11'bx_101_1100011;
         $is_bltu = $dec_bits ==? 11'bx_110_1100011;
         $is_bgeu = $dec_bits ==? 11'bx_111_1100011;

         // Arithmetic Instructions
         $is_addi = $dec_bits ==? 11'bx_000_0010011;

         $is_add = ($opcode == 7'b0110011) &&
                   ($funct3 == 3'b000) &&
                   ($funct7 == 7'b0000000);

         // ===================================
         // Register File Read
         // ===================================

         $rf_rd_en1 = $rs1_valid;
         $rf_rd_index1[4:0] = $rs1;

         $rf_rd_en2 = $rs2_valid;
         $rf_rd_index2[4:0] = $rs2;

         // Source Register Values
         $src1_value[31:0] = $rf_rd_data1;
         $src2_value[31:0] = $rf_rd_data2;

         // ===================================
         // ALU Operations
         // ===================================

         $result[31:0] =
            $is_addi ? $src1_value + $imm :
            $is_add  ? $src1_value + $src2_value :
                       32'bx;

         // ===================================
         // Register File Write
         // ===================================

         $rf_wr_en =
            $valid &&
            $rd_valid &&
            ($rd != 5'd0) &&
            !$reset &&
            ($is_add || $is_addi);

         $rf_wr_index[4:0] = $rd;
         $rf_wr_data[31:0] = $result;

         // ===================================
         // Branch Execution
         // ===================================

         $taken_br =
            $is_beq  ? ($src1_value == $src2_value) :

            $is_bne  ? ($src1_value != $src2_value) :

            $is_blt  ? (($src1_value < $src2_value) ^
                        ($src1_value[31] !=
                         $src2_value[31])) :

            $is_bge  ? (($src1_value >= $src2_value) ^
                        ($src1_value[31] !=
                         $src2_value[31])) :

            $is_bltu ? ($src1_value < $src2_value) :

            $is_bgeu ? ($src1_value >= $src2_value) :

                       1'b0;

         // Valid Branch Control
         $valid_taken_br = $valid && $taken_br;

         // Branch Target Address
         $br_tgt_pc[31:0] = $pc + $imm;

         // ===================================
         // Testbench
         // ===================================

         *passed = |cpu/xreg[10]>>5$value == 32'd45;

   *failed = !*passed && (*cyc_cnt > 200);

   // ===================================
   // Macro Instantiations
   // ===================================
   |cpu
      m4+imem(@1)    // Args: (read stage)
      m4+rf(@1, @1)  // Args: (read stage, write stage) - if equal, no register bypass is required
      //m4+dmem(@4)    // Args: (read/write stage)

   m4+cpu_viz(@4)    // For visualisation, argument should be at least equal to the last stage of CPU logic. @4 would work for all labs.
\SV
   endmodule
