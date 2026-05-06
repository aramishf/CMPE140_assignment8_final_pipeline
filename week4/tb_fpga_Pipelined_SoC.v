module tb_fpga_Pipelined_SoC;
    reg             clk_tb, rst_tb, button_tb;
    reg     [4:0]   switches_tb;
    wire            factErr_tb;
    wire            dispSel_tb;
    wire    [3:0]   LEDSEL_tb;
    wire    [7:0]   LEDOUT_tb;
    integer         i;
    
    fpga_Pipelined_SoC DUT (
        .clk        (clk_tb),
        .rst        (rst_tb),
        .button     (),
        .switches   (switches_tb),
        .factErr    (factErr_tb),
        .dispSel    (dispSel_tb),
        .LEDSEL     (LEDSEL_tb),
        .LEDOUT     (LEDOUT_tb)
    );
    
    task tick; 
    begin 
        clk_tb = 0; #5;
        clk_tb = 1; #5;
    end
    endtask
    
    initial begin
        rst_tb = 1;
        tick;
        rst_tb = 0;
        i = 0;
        
        switches_tb = 5'b00100; // n = 4, sel = 1
        
        while(i < 100) begin
            tick;
            i = i+1; 
        end
        
    end
    
endmodule
