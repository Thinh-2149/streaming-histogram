module streaming_histogram(
  input logic clk, reset, sample_valid,
  input logic [3:0] sample, read_bin, output logic [7:0] count
);
  logic [7:0] bins [0:15];
  assign count = bins[read_bin];
  always_ff @(posedge clk) begin
    if(reset) begin for(integer i=0;i<16;i++) bins[i]<=0; end
    else if(sample_valid && bins[sample]!=255) bins[sample]<=bins[sample]+1;
  end
endmodule
