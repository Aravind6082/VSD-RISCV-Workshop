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
   $in1[3:0] = 5;
   $in2[3:0] = 10;

   $out[4:0] = $in1[3:0] + $in2[3:0];

   *passed = *cyc_cnt > 40;
   *failed = 1'b0;

   endmodule
