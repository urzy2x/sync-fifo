module sync_fifo #(parameter DEPTH = 8, DATAWIDTH = 16;)
(
    input   logic                   clk,
    input   logic                   rst,        //active high reset

    input   logic                   rd_en,
    output  logic   [DATAWIDTH-1:0] rd_data,
    output  logic                   full,

    input   logic                   wr_en,
    input   logic   [DATAWIDTH-1:0] wr_data,
    output  logic                   empty
);

    localparam int ADDRWIDTH = $clog2(DEPTH);   //3 bit Address width that selects the slot in the FIFO

    logic [DATAWIDTH-1:0] mem [0:DEPTH-1];      //The FIFO memory
    logic [ADDRWIDTH:0] rd_ptr, wr_ptr;         //1 bit wider, use extra bit to track overflow laps

    assign full = ((wr_ptr[ADDRWIDTH] != rd_ptr[ADDRWIDTH]) && (wr_ptr[ADDRWIDTH-1:0] == rd_ptr[ADDRWIDTH-1:0]));
    assign empty = (wr_ptr == rd_ptr);

    //Write logic
    always_ff @(posedge clk) begin
        if(rst) begin
            wr_ptr <= 1'b0;
        end else begin
            if(wr_en && !full) begin
                mem[wr_ptr[ADDRWIDTH-1:0]] <= wr_data;
                wr_ptr <= wr_ptr + 1'b1;
            end
        end
    end

    //Read Logic
    always_ff @(posedge clk) begin
        if(rst) begin
            rd_ptr <= 1'b0;
        end else begin
            if(rd_en && !empty) begin
                rd_ptr <= rd_ptr + 1'b1;
            end
        end
    end

    assign rd_data = mem[rd_ptr[ADDRWIDTH-1:0]];
endmodule