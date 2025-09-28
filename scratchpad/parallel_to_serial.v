module parallel_to_serial #(
  parameter DATA_W = 16
) (
  input   wire                clk,
  input   wire                reset,

  input   wire                p_valid_i,
  input   wire [DATA_W-1:0]   p_data_i,
  output  wire                p_ready_o,

  output  wire                s_valid_o,
  output  wire                s_data_o,
  input   wire                s_ready_i
);

    // Write your logic here...
    localparam IDLE = 0,
               SOUT = 1;

    
    generate 
    
    if (DATA_W == 1) begin : generate_block_1
    
        assign p_ready_o = s_ready_i;
        assign s_data_o  = p_data_i;
        assign s_valid_o = p_valid_i;
        
    end else begin : generate_block_2
    
        reg                       state;
        reg                       s_data;
        reg                       s_valid;
        reg  [DATA_W-1:0]         p_data_i_0; 
        // using count instead of FOR loop so that can exit SOUT at terminal count.
        reg  [$clog2(DATA_W)-1:0] count;
        
        assign p_ready_o = ~s_valid;
        assign s_data_o  = s_data;
        assign s_valid_o = s_valid;
        
        always @ (posedge clk or posedge reset) begin 
            if (reset) begin 
                state      <= IDLE;
                p_data_i_0 <= 0;
                count      <= 0;     
                s_data     <= 0;
                s_valid    <= 0;
            end else begin 
                case (state)
                IDLE : begin 
                // We go to SOUT even if s_ready_i is not 1.
                // We incrementally shift the next bit, IF s_ready_i is 1 in SOUT;
                //  if (p_valid_i & s_ready_i) begin 
                    if (p_valid_i) begin 
                        state      <= SOUT;
                        count      <= 1;
                        p_data_i_0 <= p_data_i;
                        s_data     <= p_data_i[0];
                        s_valid    <= 1;
                    end else begin 
                        state      <= IDLE;
                        count      <= count;
                        s_data     <= s_data;
                        s_valid    <= 0;
                        p_data_i_0 <= p_data_i_0;
                    end 
                end 
                SOUT : begin 
                    s_valid <= 1;
                    // assuming s_ready_i is 1 continuously.
                    s_data <= p_data_i_0[count];
                    // Independent IF 
                    if (s_ready_i) 
                        count  <= (&count) ? 0 : count + 1'b1; 
                    else 
                        count  <= count;
                    // Independent IF 
                    if (&count)
                        state <= IDLE;
                    else 
                        state <= SOUT;
                end 
                endcase
            end 
        end 
        
    end 
    
    endgenerate 
    
    

endmodule
