// SPDX-FileCopyrightText: 2026 Konrad Jansen
// SPDX-FileCopyrightText: 2026 Vincent Quentin Ulitzsch
// SPDX-FileCopyrightText: 2026 Niclas Kuehnapfel
// SPDX-License-Identifier: Apache-2.0

module sim_cpu
(
    input  wire        clk,         // clock signal
    input  wire        i_rst,       // active high reset
    input  wire        i_timer_irq, // active high timer interrupt signal
    output wire        fail,        // set to high when core detects the attack and guarantues to thwart it;
                                    // not necessary, but speeds up exhaustive simulations

    // instruction bus
    output wire [31:0] o_ibus_adr,  // address
    output wire        o_ibus_cyc,  // aka req, bus request
    input  wire        i_ibus_gnt,  // bus grant; request is being processed;
                                    // is set to high/low in the same cycle as cyc, unless dbus_cyc/gnt is set
    input  wire [31:0] i_ibus_rdt,  // read data, valid when ack is high
    input  wire        i_ibus_ack,  // indicates that rdt is valid; matches gnt, delayed by one cycle

    // data bus
    output wire [31:0] o_dbus_adr,  // address
    output wire [31:0] o_dbus_dat,  // data to be written
    output wire        o_dbus_we,   // write enable
    output wire [3:0]  o_dbus_be,   // aka sel, byte enable
    output wire        o_dbus_cyc,  // aka req, bus request
    input  wire        i_dbus_gnt,  // bus grant; request is being processed;
                                    // is set to high/low in the same cycle as cyc
    input  wire [31:0] i_dbus_rdt,  // read data, valid when ack is high
    input  wire        i_dbus_ack   // indicates that rdt is valid; matches gnt, delayed by one cycle
);

/* Instantiate your design here, using the provided inputs and outputs */

endmodule
