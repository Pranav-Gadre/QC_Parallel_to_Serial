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
  parameter  BITS       = $clog2(DATA_W);
  localparam IDLE       = 1'b0;
  localparam SERIAL_OUT = 1'b1;  
  localparam [BITS:0] LIMIT = DATA_W-1;
  localparam [BITS-1:0] LIMIT_TR = LIMIT[BITS-1:0];
  
//  reg                       s_d_out;
  reg                       ready_o;
  reg                       valid_o;
  reg                       state;
  reg  [DATA_W-1:0]         data_i_buff;
  reg  [BITS-1:0] counter;
  
//  assign s_data_o  = s_d_out;
  assign s_data_o  = (state == IDLE && p_valid_i) ? p_data_i[counter] : 
                     (state == SERIAL_OUT) ? data_i_buff[counter] : data_i_buff[counter];
  assign p_ready_o = ready_o;
  assign s_valid_o = valid_o;
  
    always @ (posedge clk or posedge reset) begin 
        if (reset) begin 
        //    s_d_out     <= 0;
            ready_o     <= 1;
            valid_o     <= 0;
            counter     <= 0;
            state       <= 0;
            data_i_buff <= 0;
        end else begin 

            case (state) 
            IDLE : begin 
                if (s_ready_i && p_valid_i) begin 
                    state   <= SERIAL_OUT;
<<<<<<< HEAD
                //    s_d_out <= p_data_i[counter];
                    counter <= (s_ready_i) ? counter + 1 : counter;
=======
                    s_d_out <= p_data_i[counter];
                    counter <= counter + 1;
>>>>>>> parent of e62321b (commit 5: TC 4: transition to shift state is now only dependent on p_ready_i.)
                    ready_o <= 0;
                    valid_o <= 1;
                    data_i_buff <= p_data_i;
                end else begin 
                    state   <= IDLE;
                //    s_d_out <= 0;
                    counter <= counter;
                    ready_o <= 1;
                    valid_o <= 0;
                    data_i_buff <= 0;
                end 
            end 
            SERIAL_OUT : begin
                
                
<<<<<<< HEAD
                if (s_ready_i && counter == LIMIT_TR) begin 
                	  state   <= IDLE;
                //    s_d_out <= data_i_buff[counter];
                    counter <= 0;
                    ready_o <= 1;
                    valid_o <= 0;
                    data_i_buff <= data_i_buff;
                end else if (s_ready_i) begin 
=======
                
                if (!s_ready_i) begin 
                    state   <= SERIAL_OUT;
                    counter <= counter;
                    s_d_out <= data_i_buff[counter];
                    data_i_buff <= data_i_buff;
                    ready_o <= 0;
                    valid_o <= 1;
                end else if (counter == LIMIT_TR) begin 
                    state   <= IDLE;
                    s_d_out <= data_i_buff[counter];
                    counter <= 0;
                    ready_o <= 0;
                    valid_o <= 1;
                    data_i_buff <= 0;
                end else begin 
>>>>>>> parent of e62321b (commit 5: TC 4: transition to shift state is now only dependent on p_ready_i.)
                    state   <= SERIAL_OUT;
                //    s_d_out <= data_i_buff[counter];
                    counter <= counter + 1;
                    ready_o <= 0;
                    valid_o <= 1;
                    data_i_buff <= data_i_buff;
<<<<<<< HEAD
                end else begin 
                  	state   <= SERIAL_OUT;
                    counter <= counter;
                //    s_d_out <= data_i_buff[counter];
                    data_i_buff <= data_i_buff;
                    ready_o <= 0;
                    valid_o <= 1;
=======
>>>>>>> parent of e62321b (commit 5: TC 4: transition to shift state is now only dependent on p_ready_i.)
                end 
            end 
            endcase
        end
    end 

endmodule
