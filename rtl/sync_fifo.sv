module sync_fifo #(parameter DEPTH = 8, DATAWIDTH = 16;)
(
    input   logic                   clk,
    input   logic                   rst,

    input   logic                   rd_en,
    output  logic   [DATAWIDTH-1:0] rd_data,
    output  logic                   full,

    input   logic                   wr_en,
    output  logic   [DATAWIDTH-1:0] wr_data,
    output  logic                   empty
);

    localparam int ADDRWIDTH = $clog2(DEPTH);

    logic [DATAWIDTH-1:0] mem [0:DEPTH-1];
endmodule