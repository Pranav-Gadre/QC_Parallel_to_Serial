module parallel_to_serial #(
  parameter DATA_W = 1,
  parameter BITS   = (DATA_W > 1) ? $clog2(DATA_W) : 1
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
  
    generate
    
    if (BITS == 1) begin 
        assign s_valid_o = (reset) ? 0 : (clk) ?  p_valid_i : p_valid_i;
        assign p_ready_o = (reset) ? 0 : (clk) ?  s_ready_i : s_ready_i;
        assign s_data_o  = (reset) ? 0 : (clk) ?  p_data_i  : p_data_i ;
    
    end else begin 
  
        localparam IDLE       = 1'b0;
        localparam SERIAL_OUT = 1'b1;  
        localparam [BITS:0] LIMIT = (BITS != 1) ? DATA_W-1 : 1;
        localparam [(BITS)-1:0] LIMIT_TR = LIMIT[(BITS)-1:0];

        //  reg                       s_d_out;
        //  reg                       ready_o;
        //  reg                       valid_o;
        reg                       state;
        reg  [DATA_W-1:0]         data_i_buff;
        reg  [BITS-1:0] counter;
        //  reg  [BITS:0] counter;

        //  assign s_data_o  = s_d_out;
        //  assign s_data_o  = (state == IDLE && p_valid_i) ? p_data_i[0] : data_i_buff[counter];
        assign s_data_o = data_i_buff[counter];

        assign p_ready_o = /* ready_o */ (state == IDLE);
        assign s_valid_o = /* valid_o */ (state == SERIAL_OUT);

        always @ (posedge clk or posedge reset) begin 
            if (reset) begin 
            //    s_d_out     <= 0;
            //    ready_o     <= 1;
            //    valid_o     <= 0;
                counter     <= 0;
                state       <= 0;
                data_i_buff <= 0;
            end else begin 
                case (state) 
                IDLE : begin 
                    if (p_valid_i) begin 
                        state   <= SERIAL_OUT;
                    //    s_d_out <= p_data_i[counter];
                    //    counter <= /*(s_ready_i) ? counter + 1 :*/ counter;
                    //    counter <= (s_ready_i) ? 1 : 0;
                        counter <= 0;
                    //   ready_o <= 0;
                    //   valid_o <= 1;
                        data_i_buff <= p_data_i;
                    end else begin 
                        state   <= IDLE;
                    //    s_d_out <= 0;
                        counter <= counter;
                    //    ready_o <= 1;
                    //    valid_o <= 0;
                        data_i_buff <= data_i_buff;
                    end 
                end 
                SERIAL_OUT : begin
                    
                    
                    if (s_ready_i && counter == LIMIT_TR) begin 
                    //	state   <= SERIAL_OUT;
                    //    s_d_out <= data_i_buff[counter];
                    //    counter <= counter + 1;
                        state   <= IDLE;
                        counter <= counter;
                    //    ready_o <= 0;
                    //    valid_o <= 1;
                        data_i_buff <= data_i_buff;
                    end else if (s_ready_i) begin 
                        state   <= SERIAL_OUT;
                    //    s_d_out <= data_i_buff[counter];
                        counter <= counter + 1;
                    //    ready_o <= 0;
                    //    valid_o <= 1;
                        data_i_buff <= data_i_buff;
                    end else begin 
                        state   <= SERIAL_OUT;
                        counter <= counter;
                    //    s_d_out <= data_i_buff[counter];
                    //    s_d_out <= s_d_out;
                        data_i_buff <= data_i_buff;
                    //    ready_o <= 0;
                    //    valid_o <= 1;
                    end 
                end 
                endcase
            end
        end 
        
    end 
    
    endgenerate
    
endmodule

//  parameter  BITS  = $clog2(DATA_W)
//  parameter BITS = $clog_2(DATA_W)
//  parameter  BITS_0 = `b_check(BITS)

//PARAMETER_BITS_GREATER_THAN_ZERO
//`define bgo (b) ((b) > (0) ? (b) : (1))

/*
// Write your logic here...
    function clog_2(input a, output b);
    begin 
      if (a > 1) begin 
        b = $clog2(a);
      end else begin 
        b = 1;
      end 
    end 
    endfunction
*/


