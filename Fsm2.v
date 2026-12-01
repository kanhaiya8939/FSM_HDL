module top_module(
    input clk,
    input areset,    // Asynchronous reset to OFF
    input j,
    input k,
    output out); //  

    localparam OFF=0, ON=1; 
    reg state, next_state;
     //state = 0;
    always @(*) begin
        // State transition logic
        case(state)
            OFF : begin
                next_state = (j==1)? ON : OFF; 
            end
            ON:begin
                next_state = (k==1)? OFF : ON; 
            end
            endcase
   
    end

    always @(posedge clk, posedge areset) begin
        // State flip-flops with asynchronous reset
        
        if(areset)begin
           state <= OFF; 
        end
        else begin
        state <=next_state;
       
        end
    end
    // Output logic
            assign out = (state == OFF)?1'b0 : 1'b1;

endmodule
