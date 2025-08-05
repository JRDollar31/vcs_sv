`timescale 1ns/1ns

interface arb_if(input bit clk);
  logic [1:0] grant, request;
  logic rst;

  clocking cb @(posedge clk);
    // default input #0;
    output request;
    input grant;
  endclocking

  modport TEST(clocking cb, output rst);
  modport DUT(input request, rst, output grant);
endinterface

program test(arb_if.TEST arbif);
  initial begin
    $monitor("@%0t: postponed arbif.cb.grant = %h", $time, arbif.cb.grant);
    #50ns $display("end of test");
  end
endprogram

module arb(arb_if.DUT arbif);
  initial begin
    #7 arbif.grant = 1;
    $display("@%0t: active arbif.grant = %h", $time, arbif.grant);
    #10 arbif.grant = 2;
    $display("@%0t: active arbif.grant = %h", $time, arbif.grant);
    #8 arbif.grant = 3;
    $display("@%0t: active arbif.grant = %h", $time, arbif.grant);
  end
endmodule

module top;
  bit clk;
  arb_if arbif(clk);
  test tb(arbif.TEST);
  arb dut(arbif.DUT);

  initial begin
    clk = 0;
  end

  initial forever #5 clk = ~clk;
endmodule