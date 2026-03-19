module counter
    import vga_pkg::*;
    (
    input  logic clk,
    input  logic rst_n,
    output logic [10:0] hcount,
    output logic [10:0] vcount
);
    /* Local variables and signals */
    logic [10:0] hor_val_nxt, vcount_nxt;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            vcount <= '0;
            hcount <= '0;
        end else begin
            vcount <= vcount_nxt;
            hcount <= hor_val_nxt;
        end
    end

    always_comb begin
           
            if (hcount == HOR_TOTAL_TIME - 1) begin
                hor_val_nxt = '0;
               
                if (vcount == VER_TOTAL_TIME - 1) begin
                    vcount_nxt = '0;
                end else begin
                    vcount_nxt = vcount + 1;
                end
            end else begin
                hor_val_nxt = hcount + 1;
                vcount_nxt = vcount;
            end          
    end


endmodule