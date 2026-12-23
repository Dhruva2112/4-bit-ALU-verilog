module ALU_4bit(

  input wire[3:0]A,B,
  input wire[3:0]S,
  output reg[3:0]Y
);
  
  always@(*)begin
    
    case(S)
      
      4'b0000: Y=A+B;
      4'b0001: Y=A-B;
      4'b0010: Y=A*B;
      4'b0011: begin
        if(B!=0)
          
          Y=A/B;
        else
          Y=4'b0000;
      end
      
      4'b0100: Y=A&B;
      4'b0101: Y=A|B;
      4'b0110: Y=~A;
      4'b0111: Y=~(A&B);
      4'b1000: Y=~(A|B);
      4'b1001: Y=A^B;
      4'b1010: Y=~(A^B);
      
      default:Y=4'b0000;
      
    endcase
  end
endmodule
