`timescale 1ns/1ns
typedef struct packed {
  bit [7:0] r;
  bit [7:0] g;
  bit [7:0] b;
} rgb_t_a;

typedef int rgb_t_b;
typedef bit [31:0] rgb_t_c;

module tb;
  import "DPI-C" pure function rgb_t_a f();
  import "DPI-C" pure function rgb_t_b f();
  import "DPI-C" pure function rgb_t_c f();
  import "DPI-C" pure function void check_b(bit [31:0] data, int size);
  import "DPI-C" pure function void check_c(byte data[], int size);

  initial begin
    
    rgb_t_a rgb_a = f();
    rgb_t_b rgb_b = f();
    rgb_t_c rgb_c = f();


    byte a[] = '{8'h1, 8'h2, 8'h3};
    bit [31:0] b;
    byte c[4];

    b = {>>{a, 8'h4}};
    c = {>>{a, 8'h4}};
    

    $display("----SV struct----");
    $display("%x, %x, %x", rgb_a.r, rgb_a.g, rgb_a.b);
    $display("----SV int----");
    $display("%x", rgb_b);
    $display("----SV bit[31:0]----");
    $display("%x, %x, %x", rgb_c[23:16], rgb_c[15:8], rgb_c[7:0]);


    $display("----SV b----");
    $display("b: %x", b);


    $display("----SV c----");
    foreach (c[i]) begin
      $display("c[%0d]: %x", i, c[i]);
    end


    $display("----CPP b----");
    check_b(b, 4);

    $display("----CPP c----");
    check_c(c, 4);

    
  end
endmodule