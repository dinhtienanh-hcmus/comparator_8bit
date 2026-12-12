// sch_path: /home/me/VLSI_CAI_TIEN/xschem/cmp_8bit.sch
module cmp_8bit
(
  output wire GT,
  output wire EQ,
  output wire LT,
  input wire VDD,
  input wire GND,
  input wire [7:0] A,
  input wire [7:0] B
);
wire net10 ;
wire net11 ;
wire net12 ;
wire net13 ;
wire net14 ;
wire net15 ;
wire net16 ;
wire net17 ;
wire net18 ;
wire net19 ;
wire net20 ;
wire net21 ;
wire net22 ;
wire net23 ;
wire net1 ;
wire net2 ;
wire net3 ;
wire net4 ;
wire net5 ;
wire net6 ;
wire net7 ;
wire net8 ;
wire net9 ;

sky130_fd_sc_hd__inv_1
x1 ( 
 .A( A[7] ),
 .Y( net1 )
);


sky130_fd_sc_hd__inv_1
x2 ( 
 .A( B[0] ),
 .Y( net8 )
);


sky130_fd_sc_hd__inv_1
x3 ( 
 .A( B[1] ),
 .Y( net7 )
);


sky130_fd_sc_hd__inv_1
x4 ( 
 .A( B[2] ),
 .Y( net6 )
);


sky130_fd_sc_hd__inv_1
x5 ( 
 .A( B[6] ),
 .Y( net2 )
);


sky130_fd_sc_hd__inv_1
x6 ( 
 .A( B[5] ),
 .Y( net3 )
);


sky130_fd_sc_hd__inv_1
x7 ( 
 .A( B[4] ),
 .Y( net4 )
);


sky130_fd_sc_hd__inv_1
x8 ( 
 .A( B[3] ),
 .Y( net5 )
);


sky130_fd_sc_hd__nor2_1
x9 ( 
 .A( B[7] ),
 .B( net1 ),
 .Y( net12 )
);


sky130_fd_sc_hd__a22oi_1
x10 ( 
 .A1( B[7] ),
 .A2( net1 ),
 .B1( A[6] ),
 .B2( net2 ),
 .Y( net9 )
);


sky130_fd_sc_hd__o22ai_1
x11 ( 
 .A1( A[6] ),
 .A2( net2 ),
 .B1( A[5] ),
 .B2( net3 ),
 .Y( net10 )
);


sky130_fd_sc_hd__a22oi_1
x12 ( 
 .A1( A[5] ),
 .A2( net3 ),
 .B1( A[4] ),
 .B2( net4 ),
 .Y( net11 )
);


sky130_fd_sc_hd__o22ai_1
x13 ( 
 .A1( A[4] ),
 .A2( net4 ),
 .B1( A[3] ),
 .B2( net5 ),
 .Y( net13 )
);


sky130_fd_sc_hd__a22oi_1
x14 ( 
 .A1( A[3] ),
 .A2( net5 ),
 .B1( A[2] ),
 .B2( net6 ),
 .Y( net14 )
);


sky130_fd_sc_hd__o22ai_1
x15 ( 
 .A1( A[2] ),
 .A2( net6 ),
 .B1( A[1] ),
 .B2( net7 ),
 .Y( net15 )
);


sky130_fd_sc_hd__a22oi_1
x16 ( 
 .A1( A[1] ),
 .A2( net7 ),
 .B1( A[0] ),
 .B2( net8 ),
 .Y( net16 )
);


sky130_fd_sc_hd__nor2_1
x17 ( 
 .A( A[0] ),
 .B( net8 ),
 .Y( net17 )
);


sky130_fd_sc_hd__o21ai_1
x18 ( 
 .A1( net10 ),
 .A2( net11 ),
 .B1( net9 ),
 .Y( net18 )
);


sky130_fd_sc_hd__nor3_1
x19 ( 
 .A( net12 ),
 .B( net10 ),
 .C( net13 ),
 .Y( net19 )
);


sky130_fd_sc_hd__o21ai_1
x20 ( 
 .A1( net15 ),
 .A2( net16 ),
 .B1( net14 ),
 .Y( net20 )
);


sky130_fd_sc_hd__nor2_1
x21 ( 
 .A( net15 ),
 .B( net17 ),
 .Y( net21 )
);


sky130_fd_sc_hd__a21oi_1
x22 ( 
 .A1( net19 ),
 .A2( net20 ),
 .B1( net18 ),
 .Y( net22 )
);


sky130_fd_sc_hd__nand2_1
x23 ( 
 .A( net19 ),
 .B( net21 ),
 .Y( net23 )
);


sky130_fd_sc_hd__nor2_1
x24 ( 
 .A( net12 ),
 .B( net22 ),
 .Y( GT )
);


sky130_fd_sc_hd__nor2b_2
x25 ( 
 .A( net23 ),
 .B_N( net22 ),
 .Y( EQ )
);


sky130_fd_sc_hd__a21o_1
x26 ( 
 .A1( net22 ),
 .A2( net23 ),
 .B1( net12 ),
 .X( LT )
);

endmodule
