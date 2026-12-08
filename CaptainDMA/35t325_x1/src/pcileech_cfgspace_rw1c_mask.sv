//
// PCILeech FPGA.
//
// PCIe shadow configuration space write-1-to-clear (RW1C) mask.
//
// Same interface as the drom_pcie_cfgspace_writemask DROM: 'a' is the DWORD
// address (0..1023) of the 4kB shadow configuration space, 'spo' is a 32-bit
// mask in the same bit/byte order as the writemask DROM output.
//
// A bit set in 'spo' marks an RW1C bit. It is only honoured where the
// writemask bit is also set. For configuration writes from PCIe TLPs a 1
// clears the bit and a 0 leaves it unchanged. Writes from the pcileech host
// software (USB) ignore this mask and stay plain RW.
//
// The shipped body is all-zero (no RW1C bits). A generator may replace this
// file with one that adds sparse entries to the case statement:
//     10'dN: spo_r = 32'hXXXXXXXX;
// Keep the 'default:' entry, which must stay all-zero.
//

`timescale 1ns / 1ps

module pcileech_cfgspace_rw1c_mask(
    input  [9:0]        a,      // DWORD address, same as drom_pcie_cfgspace_writemask .a
    output [31:0]       spo     // RW1C mask, same bit/byte order as the writemask DROM output
);

    bit [31:0] spo_r;

    always_comb begin
        case (a)
            default: spo_r = 32'h00000000;
        endcase
    end

    assign spo = spo_r;

endmodule
