module fifo(input rst,clk,wr_en,rd_en,
            input [7:0] d_in,
            output reg [7:0] d_out,
            output full,empty,half_full,almost_full,almost_empty);
  reg [7:0] mem [7:0];
  reg [2:0] wr_ptr,rd_ptr;
  reg [3:0] count;
  integer i;
  always @(posedge clk or negedge rst)
    begin
      if(rst==0)
        begin
          for(i=0;i<8;i=i+1)
            mem[i]<=0;
          wr_ptr<=0;
          rd_ptr<=0;
          count<=0;
          d_out<=0;
        end
      else 
        begin
          //write
          if(wr_en && !full)
            begin
              mem[wr_ptr]<= d_in;
              wr_ptr<=(wr_ptr==7)?0 : wr_ptr+1;
            end
          //read
          if(rd_en && !empty)
            begin
              d_out<=mem[rd_ptr];
              rd_ptr<=(rd_ptr==7)?0 : rd_ptr+1;
            end
          case({wr_en && !full, rd_en && !empty})
            2'b10 : count <= count + 1; 
            2'b01 : count <= count - 1; 
            default: count <= count;    
          endcase
        end
    end
  assign full=(count==8);
  assign empty=(count==0);
  assign half_full=(count==4);
  assign almost_full=(count==7);
  assign almost_empty=(count==1);
endmodule
