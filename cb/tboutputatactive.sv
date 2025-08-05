`timescale 1ns/1ns

interface arb_if(input bit clk);
  logic [1:0] grant, request;
  logic rst;

  clocking cb @(posedge clk);
    // default output #0;
    output request;
    input grant;
  endclocking

  modport TEST(clocking cb, output rst);
  modport DUT(input request, rst, output grant);
endinterface

program test(arb_if arbif);
  initial begin
    @(posedge arbif.clk) arbif.cb.request <= 3;
    @(posedge arbif.clk) arbif.cb.request <= 2;
    @(posedge arbif.clk) arbif.cb.request <= 1;
    #50ns $display("end of test");
    $finish;
  end
endprogram

module arb(arb_if.DUT arbif);
  initial begin
    $monitor("@%0t: postponed arbif.request = %h", $time, arbif.request);
    #5 $display("@%0t: active arbif.request = %h", $time, arbif.request);
    #10 $display("@%0t: active arbif.request = %h", $time, arbif.request);
    #10 $display("@%0t: active arbif.request = %h", $time, arbif.request);
  end
endmodule

module top;
  bit clk;
  arb_if arbif(clk);
  test tb(arbif);
  arb dut(arbif.DUT);

  initial begin
    clk = 0;
  end

  initial forever #5 clk = ~clk;
endmodule