module streaming_histogram(
  input logic clk, reset, sample_valid,
  input logic [3:0] sample, read_bin, output logic [7:0] count
);
  logic [7:0] counts [0:15];
  assign count = counts[read_bin];
  always_ff @(posedge clk) begin
    if(reset) begin for(integer i=0;i<16;i++) counts[i]<=0; end
    else if(sample_valid && counts[sample]!=255) counts[sample]<=counts[sample]+1;
  end
endmodule
