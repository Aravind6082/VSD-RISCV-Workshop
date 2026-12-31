\m5_TLV_version 1d: tl-x.org
\m5
   
   // ============================================
   // Welcome, new visitors! Try the "Learn" menu.
   // ============================================
   
   //use(m5-1.0)   /// uncomment to use M5 macro library.
\SV
   // Macro providing required top-level module definition, random
   // stimulus support, and Verilator config.
   m5_makerchip_module   // (Expanded in Nav-TLV view.)
\TLV
   // Connect SV inputs to TLV pipesignals.
   $val1[31:0] = $rand1[3:0];
   $val2[31:0] = $rand2[3:0];

   $op[1:0] = 2'b00;

   $sum[31:0]  = $val1 + $val2;
   $diff[31:0] = $val1 - $val2;
   $prod[31:0] = $val1 * $val2;
   $quot[31:0] = $val1 / $val2;

   $cout[31:0] = 
      ($op == 0) ? $sum :
      ($op == 1) ? $diff :
      ($op == 2) ? $prod : $quot;
   *passed = *cyc_cnt > 40;
   *failed = 1'b0;

   endmodule
