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
   |calc
      @1
         $reset = *reset;

         // Single-bit counter
         $valid = $reset ? 1'b0 : !>>1$valid;

         // Validity condition
         $valid_or_reset = $valid || $reset;

      ?$valid_or_reset
         @1
            // Calculator inputs
            $val1[31:0] = >>2$out;
            $val2[31:0] = 32'd3;
            $op[1:0] = 2'b00;

            // Arithmetic operations
            $sum[31:0] = $val1 + $val2;
            $diff[31:0] = $val1 - $val2;
            $prod[31:0] = $val1 * $val2;
            $quot[31:0] = ($val2 != 0) ?
                          ($val1 / $val2) : 32'b0;

         @2
            // Calculator output
            $out[31:0] = $reset ? 32'b0 :
                         ($op == 2'b00) ? $sum :
                         ($op == 2'b01) ? $diff :
                         ($op == 2'b10) ? $prod :
                                          $quot;
   *passed = *cyc_cnt > 20;
   *failed = 1'b0;

   endmodule
