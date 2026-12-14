module decoder_2_4(y,i,en);
   input [1:0]i;
   input en;
   output [3:0]y;


  assign y= {en & i[1] &i[0],
            en & i[1] & ~i[0],
            en & ~i[1] & i[0],
            en & ~i[1] & ~i[0]};
endmodule