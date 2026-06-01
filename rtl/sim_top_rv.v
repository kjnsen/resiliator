// SPDX-FileCopyrightText: 2026 Konrad Jansen
// SPDX-FileCopyrightText: 2026 Vincent Quentin Ulitzsch
// SPDX-FileCopyrightText: 2026 Niclas Kuehnapfel
// SPDX-License-Identifier: Apache-2.0

module sim_top
   (input wire clk,
    input wire rst, // Active high reset
    output wire fail,
    output wire [31:0] gpio);

    sim dut(clk, rst, fail, gpio);

endmodule
