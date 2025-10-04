module test_MIPS32;
    
    reg clk1, clk2;
    integer k;

    MIPS32_pipel mips(clk1,clk2);

    initial begin
        clk1 = 0 ; clk2=0;               //two phase clk generation
        repeat (20)
        begin
            #5 clk1=1; #5 clk1=0;
            #5 clk2=1; #5 clk2=0;
        end
    end


    initial begin
        for (k=0; k<31; k++)
        mips.Reg[k]=k;

        mips.Mem[0] = 32'h2801000a;     //ADDI r1,r0,10
        mips.Mem[1] = 32'h28020014;     //ADDI R2,r0,10 
        mips.Mem[2] = 32'h28030019;     //ADDI R2,r0,10 
        mips.Mem[3] = 32'h0ce77800;     //OR r7,r7,r7 ------dummy instruction
        mips.Mem[4] = 32'h0ce77800;     //OR r7,r7,r7 ------dummy instruction
        mips.Mem[5] = 32'h00222000;     //ADD R4,r1,R2 
        mips.Mem[6] = 32'h0ce77800;     //OR r7,r7,r7 ------dummy instruction
        mips.Mem[7] = 32'h00832800;     //ADD R5,r4,R3
        mips.Mem[8] = 32'hfc000000;     //HLT 

        mips.HALTED = 0;
        mips.PC = 0;
        mips.TAKEN_BRANCH = 0;

        #280
        for(k=0;k<6;k++)
        $display ("R%1d - %2d", k, mips.Reg[k]); 
    end

    initial begin
        $dumpfile ("mips32.vcd");
        $dumpvars (0, test_MIPS32);
        #300 $finish;
    end
    
endmodule