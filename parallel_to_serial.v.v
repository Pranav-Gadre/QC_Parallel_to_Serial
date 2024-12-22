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
  
  reg                       s_d_out;
  reg                       ready_o;
  reg                       valid_o;
  reg  [$clog2(DATA_W)-1:0] counter;
  
  always @ (posedge clk or posedge reset) begin 
    if (reset) begin 
      s_d_out <= 0;
      ready_o <= 1;
      valid_o <= 0;
      counter <= 0;
    end else begin 
    
    
    end
  end 

endmodule
