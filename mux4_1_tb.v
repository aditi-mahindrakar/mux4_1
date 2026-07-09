`timescale 1ps/1ps 

module mux4_1_tb();

    reg  [3:0] data_in;
    reg  [1:0] sel;
    wire       y_out;		
								
    mux4_1 dut (
        .data_in(data_in),
        .sel(sel),
        .y_out(y_out)
    );

    task initialize;
        begin
            data_in = 4'b0000;
            sel     = 2'b00;
        end
    endtask

    task stimulus(input [3:0] i, input [1:0] j);
        begin 
            #10;
            data_in = i;
            sel     = j;
        end
    endtask
		  
    initial begin
        initialize;
        stimulus(4'd5, 2'd2); 
        stimulus(4'd3, 2'd1); 
        stimulus(4'd0, 2'd0); 
    end

    initial begin
        $monitor("data_in=%b, sel=%b and y_out=%b", data_in, sel, y_out); 
    end

    initial begin
        #100 $finish;
    end
   
endmodule
