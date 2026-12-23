module ALU_4bit_tb;
  
  reg[3:0]A,B;
  reg[3:0]S;
  wire[3:0]Y;
  
  ALU_4bit uut(
  
    .A(A), .B(B),
    .S(S),
    .Y(Y)
  );
  
  initial begin
    
    $monitor("time=%0t A=%b B=%b S=%b Y=%b", $time, A, B, S, Y );
    
    $dumpfile("ALU_4bit.vcd");
    $dumpvars(0,ALU_4bit_tb);
    
    A=4'b1100;
    B=4'b0100;
    
    S=4'b0000; #10;
     S=4'b0001; #10;
     S=4'b0010; #10;
     S=4'b0011; #10;
     S=4'b0100; #10;
     S=4'b0101; #10;
     S=4'b0110; #10;
     S=4'b0111; #10;
     S=4'b1000; #10;
     S=4'b1001; #10;
     S=4'b1010; #10;
 
    $finish;
  end
endmodule
    
