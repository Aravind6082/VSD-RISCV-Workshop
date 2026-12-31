\m4_TLV_version 1d: tl-x.org
\SV
   m4_include_lib(['https://raw.githubusercontent.com/BalaDhinesh/RISC-V_MYTH_Workshop/master/tlv_lib/risc-v_shell_lib.tlv'])

\SV
   m4_makerchip_module



\TLV

   // ==========================================
   // RISC-V MYTH Workshop
   // Day 5 - Complete ALU
   // ==========================================

   // ==========================================
   // Sum of 1 to 9 Program
   // Expected Result = 45
   // ==========================================

   m4_asm(ADD, r10, r0, r0)
   m4_asm(ADD, r14, r10, r0)
   m4_asm(ADDI, r12, r10, 1010)
   m4_asm(ADD, r13, r10, r0)

   // Loop
   m4_asm(ADD, r14, r13, r14)
   m4_asm(ADDI, r13, r13, 1)
   m4_asm(BLT, r13, r12, 1111111111000)
   m4_asm(ADD, r10, r14, r0)

   m4_define_hier(['M4_IMEM'], M4_NUM_INSTRS)

   |cpu

      @0

         // =====================================
         // Reset and Program Counter
         // =====================================

         $reset = *reset;

         $pc[31:0] =
            >>1$reset ? 32'b0 :
            >>3$valid_taken_br ? >>3$br_tgt_pc :
            >>1$inc_pc;

         $inc_pc[31:0] = $pc + 32'd4;

      @1

         // =====================================
         // Instruction Fetch
         // =====================================

         $imem_rd_en = !$reset;

         $imem_rd_addr[M4_IMEM_INDEX_CNT-1:0] =
            $pc[M4_IMEM_INDEX_CNT+1:2];

         $instr[31:0] = $imem_rd_data;

         // =====================================
         // Instruction Type Decode
         // =====================================

         $is_i_instr =
            ($instr[6:2] ==? 5'b0000x) ||
            ($instr[6:2] ==? 5'b001x0) ||
            ($instr[6:2] ==? 5'b11001);

         $is_r_instr =
            ($instr[6:2] ==? 5'b01011) ||
            ($instr[6:2] ==? 5'b011x0) ||
            ($instr[6:2] ==? 5'b10100);

         $is_s_instr =
            ($instr[6:2] ==? 5'b0100x);

         $is_b_instr =
            ($instr[6:2] ==? 5'b11000);

         $is_u_instr =
            ($instr[6:2] ==? 5'b0x101);

         $is_j_instr =
            ($instr[6:2] ==? 5'b11011);

         // =====================================
         // Immediate Decode
         // =====================================

         $imm[31:0] =

            $is_i_instr ?
               {{21{$instr[31]}},
                 $instr[30:20]} :

            $is_s_instr ?
               {{21{$instr[31]}},
                 $instr[30:25],
                 $instr[11:7]} :

            $is_b_instr ?
               {{20{$instr[31]}},
                 $instr[7],
                 $instr[30:25],
                 $instr[11:8],
                 1'b0} :

            $is_u_instr ?
               {$instr[31:12], 12'b0} :

            $is_j_instr ?
               {{12{$instr[31]}},
                 $instr[19:12],
                 $instr[20],
                 $instr[30:21],
                 1'b0} :

            32'b0;

         // =====================================
         // Instruction Field Validity
         // =====================================

         $rs1_valid =
            $is_r_instr ||
            $is_i_instr ||
            $is_s_instr ||
            $is_b_instr;

         $rs2_valid =
            $is_r_instr ||
            $is_s_instr ||
            $is_b_instr;

         $rd_valid =
            $is_r_instr ||
            $is_i_instr ||
            $is_u_instr ||
            $is_j_instr;

         $funct3_valid =
            $is_r_instr ||
            $is_i_instr ||
            $is_s_instr ||
            $is_b_instr;

         $funct7_valid = $is_r_instr;

         // =====================================
         // Instruction Fields
         // =====================================

         $opcode[6:0] = $instr[6:0];

         $rs1[4:0] = $instr[19:15];

         $rs2[4:0] = $instr[24:20];

         $rd[4:0] = $instr[11:7];

         $funct3[2:0] = $instr[14:12];

         $funct7[6:0] = $instr[31:25];

         // =====================================
         // Complete Instruction Decode
         // =====================================

         $dec_bits[10:0] =
            {$funct7[5], $funct3, $opcode};

         // Branch Instructions

         $is_beq =
            $dec_bits ==? 11'bx_000_1100011;

         $is_bne =
            $dec_bits ==? 11'bx_001_1100011;

         $is_blt =
            $dec_bits ==? 11'bx_100_1100011;

         $is_bge =
            $dec_bits ==? 11'bx_101_1100011;

         $is_bltu =
            $dec_bits ==? 11'bx_110_1100011;

         $is_bgeu =
            $dec_bits ==? 11'bx_111_1100011;

         // Immediate Arithmetic Instructions

         $is_addi =
            $dec_bits ==? 11'bx_000_0010011;

         $is_slti =
            $dec_bits ==? 11'bx_010_0010011;

         $is_sltiu =
            $dec_bits ==? 11'bx_011_0010011;

         $is_xori =
            $dec_bits ==? 11'bx_100_0010011;

         $is_ori =
            $dec_bits ==? 11'bx_110_0010011;

         $is_andi =
            $dec_bits ==? 11'bx_111_0010011;

         $is_slli =
            $dec_bits ==? 11'b0_001_0010011;

         $is_srli =
            $dec_bits ==? 11'b0_101_0010011;

         $is_srai =
            $dec_bits ==? 11'b1_101_0010011;

         // Register Arithmetic Instructions

         $is_add =
            $dec_bits ==? 11'b0_000_0110011;

         $is_sub =
            $dec_bits ==? 11'b1_000_0110011;

         $is_sll =
            $dec_bits ==? 11'b0_001_0110011;

         $is_slt =
            $dec_bits ==? 11'b0_010_0110011;

         $is_sltu =
            $dec_bits ==? 11'b0_011_0110011;

         $is_xor =
            $dec_bits ==? 11'b0_100_0110011;

         $is_srl =
            $dec_bits ==? 11'b0_101_0110011;

         $is_sra =
            $dec_bits ==? 11'b1_101_0110011;

         $is_or =
            $dec_bits ==? 11'b0_110_0110011;

         $is_and =
            $dec_bits ==? 11'b0_111_0110011;

         // Upper Immediate Instructions

         $is_lui =
            $opcode == 7'b0110111;

         $is_auipc =
            $opcode == 7'b0010111;

         // Jump Instructions

         $is_jal =
            $opcode == 7'b1101111;

         $is_jalr =
            $dec_bits ==? 11'bx_000_1100111;

         // Load Instruction

         $is_load =
            $opcode == 7'b0000011;

         // Store Instructions

         $is_sb =
            $dec_bits ==? 11'bx_000_0100011;

         $is_sh =
            $dec_bits ==? 11'bx_001_0100011;

         $is_sw =
            $dec_bits ==? 11'bx_010_0100011;

         $is_store =
            $is_sb || $is_sh || $is_sw;

         // Suppress warnings for signals
         // reserved for subsequent labs.

         `BOGUS_USE($is_store $funct3_valid $funct7_valid)

      @2

         // =====================================
         // Register File Read
         // =====================================

         $rf_rd_en1 = $rs1_valid;

         $rf_rd_en2 = $rs2_valid;

         $rf_rd_index1[4:0] = $rs1;

         $rf_rd_index2[4:0] = $rs2;

         // Branch Target Address

         $br_tgt_pc[31:0] = $pc + $imm;

      @3

         // =====================================
         // Valid Signal Generation
         // =====================================

         $valid =
            !$reset &&
            !>>1$valid_taken_br &&
            !>>2$valid_taken_br;

         // =====================================
         // Register File Bypass
         // =====================================

         $src1_value[31:0] =
            ($rs1 == 5'd0) ? 32'b0 :
            (>>1$rf_wr_en &&
             (>>1$rf_wr_index == $rs1)) ?
               >>1$result :
               $rf_rd_data1;

         $src2_value[31:0] =
            ($rs2 == 5'd0) ? 32'b0 :
            (>>1$rf_wr_en &&
             (>>1$rf_wr_index == $rs2)) ?
               >>1$result :
               $rf_rd_data2;

         // =====================================
         // Unsigned Comparison Results
         // =====================================

         $sltu_rslt[31:0] =
            {31'b0, ($src1_value < $src2_value)};

         $sltiu_rslt[31:0] =
            {31'b0, ($src1_value < $imm)};

         // =====================================
         // Arithmetic Right Shift Results
         // =====================================

         $sra_ext[63:0] =
            {{32{$src1_value[31]}}, $src1_value}
            >> $src2_value[4:0];

         $srai_ext[63:0] =
            {{32{$src1_value[31]}}, $src1_value}
            >> $imm[4:0];

         // =====================================
         // Complete ALU
         // =====================================

         $result[31:0] =

            // Arithmetic Operations

            $is_add ?
               ($src1_value + $src2_value) :

            $is_addi ?
               ($src1_value + $imm) :

            $is_sub ?
               ($src1_value - $src2_value) :

            // Logical AND

            $is_and ?
               ($src1_value & $src2_value) :

            $is_andi ?
               ($src1_value & $imm) :

            // Logical OR

            $is_or ?
               ($src1_value | $src2_value) :

            $is_ori ?
               ($src1_value | $imm) :

            // Logical XOR

            $is_xor ?
               ($src1_value ^ $src2_value) :

            $is_xori ?
               ($src1_value ^ $imm) :

            // Logical Left Shift

            $is_sll ?
               ($src1_value << $src2_value[4:0]) :

            $is_slli ?
               ($src1_value << $imm[4:0]) :

            // Logical Right Shift

            $is_srl ?
               ($src1_value >> $src2_value[4:0]) :

            $is_srli ?
               ($src1_value >> $imm[4:0]) :

            // Arithmetic Right Shift

            $is_sra ?
               $sra_ext[31:0] :

            $is_srai ?
               $srai_ext[31:0] :

            // Unsigned Comparisons

            $is_sltu ?
               $sltu_rslt :

            $is_sltiu ?
               $sltiu_rslt :

            // Signed Comparisons

            $is_slt ?
               (($src1_value[31] ==
                 $src2_value[31]) ?
                  $sltu_rslt :
                  {31'b0, $src1_value[31]}) :

            $is_slti ?
               (($src1_value[31] ==
                 $imm[31]) ?
                  $sltiu_rslt :
                  {31'b0, $src1_value[31]}) :

            // Upper Immediate Instructions

            $is_lui ?
               $imm :

            $is_auipc ?
               ($pc + $imm) :

            // Jump Return Address

            $is_jal ?
               ($pc + 32'd4) :

            $is_jalr ?
               ($pc + 32'd4) :

            32'b0;

         // =====================================
         // Branch Condition Evaluation
         // =====================================

         $signed = $is_blt || $is_bge;

         `BOGUS_USE($signed)

         $taken_br =

            $is_beq ?
               ($src1_value == $src2_value) :

            $is_bne ?
               ($src1_value != $src2_value) :

            $is_blt ?
               (($src1_value[31] !=
                 $src2_value[31]) ?
                  $src1_value[31] :
                  ($src1_value < $src2_value)) :

            $is_bge ?
               (($src1_value[31] !=
                 $src2_value[31]) ?
                  !$src1_value[31] :
                  ($src1_value >= $src2_value)) :

            $is_bltu ?
               ($src1_value < $src2_value) :

            $is_bgeu ?
               ($src1_value >= $src2_value) :

            1'b0;

         $valid_taken_br = $valid && $taken_br;

         // =====================================
         // Register File Write Back
         // =====================================

         $alu_instr =
            $is_add  || $is_addi ||
            $is_sub  ||
            $is_and  || $is_andi ||
            $is_or   || $is_ori ||
            $is_xor  || $is_xori ||
            $is_sll  || $is_slli ||
            $is_srl  || $is_srli ||
            $is_sra  || $is_srai ||
            $is_slt  || $is_slti ||
            $is_sltu || $is_sltiu ||
            $is_lui  || $is_auipc ||
            $is_jal  || $is_jalr;

         $rf_wr_en =
            $valid &&
            $rd_valid &&
            !$is_load &&
            $alu_instr &&
            ($rd != 5'd0);

         $rf_wr_index[4:0] = $rd;

         $rf_wr_data[31:0] = $result;

         // =====================================
         // Testbench Result Verification
         // =====================================

         $test_pass =
            $rf_wr_en &&
            ($rf_wr_index == 5'd10) &&
            ($rf_wr_data == 32'd45);

   // ==========================================
   // Testbench
   // ==========================================

   *passed = |cpu>>3$test_pass;

   *failed = *cyc_cnt > 200;

   // ==========================================
   // Macro Instantiations
   // ==========================================

   |cpu
      m4+imem(@1)
      m4+rf(@2, @3)
      //m4+dmem(@4)

   m4+cpu_viz(@4)

\SV
   endmodule
