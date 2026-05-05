module tb;
  reg rst,clk,wr_en,rd_en;
  reg [7:0] d_in;
  wire full,empty,half_full,almost_full,almost_empty;
  wire [7:0]d_out;
  fifo dut(.rst(rst),.clk(clk),.wr_en(wr_en),.rd_en(rd_en),.d_in(d_in),
          .d_out(d_out),.full(full),.empty(empty),.half_full(half_full),
          .almost_full(almost_full),.almost_empty(almost_empty));
  always #5 clk=~clk;
  initial begin
    clk=0;rst=0;wr_en=0;rd_en=0;d_in=8'h00;
    #10 rst=1;
    //write
    repeat(8)
      begin
        @(posedge clk);
        wr_en=1;
        #2 d_in=$random%256;
      end
    @(posedge clk);
    wr_en=0;
    //read
    repeat(8)
      begin
        @(posedge clk);
        rd_en=1;
      end
    @(posedge clk);
    rd_en=0;
    //write and read 
    repeat(5)
      begin
        @(posedge clk)
        wr_en=1;
        rd_en=1;
        d_in=$random%256;
      end
    @(posedge clk)
    wr_en=0;rd_en=0;
    #20 $finish;
  end
  initial begin
    $monitor("time=%0t clk=%d rst=%b wr_en=%b rd_en=%b d_in=%h d_out=%h full=%b empty=%b half_full=%b almost_full=%b almost_empty=%b",$time,clk,rst,wr_en,rd_en,d_in,d_out,full,empty,half_full,almost_full,almost_empty);
  end
  initial begin
    $dumpfile("dump.vcd");   
    $dumpvars; 
  end
endmodule
