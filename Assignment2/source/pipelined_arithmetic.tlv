\m5_TLV_version 1d: tl-x.org
\SV
   // Reconstructed wrapper: the successful screenshot shows m5_makerchip_module.
   // If preprocessing fails, retain the header of a working Makerchip TLV template.
   m5_makerchip_module
\TLV
   |arithmetic
      @0
         $reset = *reset;

         // Student ID: 2550406
         // Selected ID: 50406

         $a[7:0] = 8'd50;
         $b[7:0] = 8'd4;
         $c[7:0] = 8'd6;

         // D = 15 (Unused)

         $toggle = $reset ? 1'b0 : !>>1$toggle;
         $valid_in = !$reset && $toggle;

      @1
         $product[15:0] = $a * $b;
         $valid_s1 = $valid_in;

      @2
         $y[16:0] = $product + $c;
         $valid_out = $valid_s1;

         *failed = $valid_out && ($y != 17'd206);
         *passed = *cyc_cnt > 20;
\SV
   endmodule
