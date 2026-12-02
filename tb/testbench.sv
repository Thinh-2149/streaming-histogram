`timescale 1ns/1ps
module testbench;
  logic clk=0, reset=1;
  logic sample_valid=0; logic [3:0] sample,read_bin=2; wire [7:0] count;
  streaming_histogram dut(.*);
  task tick;
    begin #2; clk=1; #2; clk=0; #2; end
  endtask
  initial begin
    $dumpfile("build/trace.vcd");
    $dumpvars(0,testbench);
    tick;
    reset=0;
    sample_valid=1; sample=2; tick; if(count!==1) $fatal; $display("ROW 1 2 1 %0d",count);
sample=5; tick; if(count!==1) $fatal; $display("ROW 2 5 1 %0d",count);
sample=2; tick; if(count!==2) $fatal; $display("ROW 3 2 1 %0d",count);
sample_valid=0; tick; if(count!==2) $fatal; $display("ROW 4 2 0 %0d",count);
sample_valid=1; repeat(260) tick; if(count!==255) $fatal;
    read_bin=5; #1; if(count!==1) $fatal(1,"Other bins changed during saturation");
reset=1; tick; if(count!==0) $fatal(1,"Reset failed");
    $display("CHECK_OK");
    $finish;
  end
endmodule
