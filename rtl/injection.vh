// SPDX-FileCopyrightText: 2026 Konrad Jansen
// SPDX-FileCopyrightText: 2026 Vincent Quentin Ulitzsch
// SPDX-FileCopyrightText: 2026 Niclas Kuehnapfel
// SPDX-License-Identifier: Apache-2.0

`ifndef INJECTION_VH
`define INJECTION_VH

// These macros can be used when controlling gpio directly through
// (System-)Verilog

// Normal signaling of a successful/failed fault injection attack
`define RESILIATOR_SUCCESS    32'hbf4a79cc
`define RESILIATOR_FAILURE    32'h40b58633

// When CP_SUCCESS is encountered, the injection is counted as success iff
// CHECKPOINT has been encountered before
`define RESILIATOR_CP_SUCCESS 32'h28c618b6
`define RESILIATOR_CHECKPOINT 32'hd739e749

// Define injection window
`define RESILIATOR_START_INJ  32'h00000001
`define RESILIATOR_END_INJ    32'h00000002

`endif // INJECTION_VH
