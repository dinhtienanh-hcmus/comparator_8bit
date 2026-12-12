`timescale 100ps / 100ps

module cmp_8bit_tb();

reg  [7:0] A;
reg  [7:0] B;
wire GT, EQ, LT;

cmp_8bit x1 (
    .A(A),
    .B(B),
    .GT(GT),
    .EQ(EQ),
    .LT(LT),
    .VDD(1'b1),
    .GND(1'b0)
);

initial begin
    $dumpfile("cmp_8bit.vcd");
    $dumpvars(1, cmp_8bit_tb);
end

integer i, j;
integer error_count = 0;
reg exp_gt, exp_eq, exp_lt;

initial begin
    for (i = 0; i < 256; i = i + 1) begin
        for (j = 0; j < 256; j = j + 1) begin
            A = i[7:0];
            B = j[7:0];
            #10;
            exp_gt = ($signed(A) >  $signed(B));
            exp_eq = ($signed(A) == $signed(B));
            exp_lt = ($signed(A) <  $signed(B));
            if (GT !== exp_gt || EQ !== exp_eq || LT !== exp_lt) begin
                error_count = error_count + 1;
            end
        end
    end
    if (error_count == 0) begin
        $display("---------------------------------------");
        $display("TEST PASSED: All 65536 cases successful!");
        $display("---------------------------------------");
    end else begin
        $display("TEST FAILED: %0d errors found.", error_count);
    end
    $finish;
end
endmodule
