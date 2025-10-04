module test2_MIPS32;
    
    reg clk1, clk2;
    integer k;

    MIPS32_pipel mipst(clk1,clk2);

    initial begin
        clk1 = 0 ; clk2=0;               //two phase clk generation
        repeat (50)
        begin
            #5 clk1=1; #5 clk1=0;
            #5 clk2=1; #5 clk2=0;
        end
    end


    initial begin
        for (k=0; k<31; k++)
        mipst.Reg[k]=k;

        mipst.Mem[0] = 32'h28010078;     //ADDI r1,r0,120
        mipst.Mem[1] = 32'h0c631800;     //OR r3,r3,r3 ------dummy instruction 
        mipst.Mem[2] = 32'h20220000;     //LW r2,0(r1) 
        mipst.Mem[3] = 32'h0c631800;     //OR r3,r3,r3 ------dummy instruction 
        mipst.Mem[4] = 32'h2842002d;     //add r2,r2,45
        mipst.Mem[5] = 32'h0c631800;     //OR r3,r3,r3 ------dummy instruction 
        mipst.Mem[6] = 32'h24220001;     //sw r2,1(r1)
        mipst.Mem[7] = 32'hfc000000;     //hlt

        mipst.Mem[120]=85;
        mipst.PC = 0;
        mipst.HALTED=0;
        mipst.TAKEN_BRANCH = 0;

       
       #500 $display ("Mem[120]: %4d \nMem[121]: %4d", mipst.Mem[120], mipst.Mem[121]);
    end 
    

    initial begin
        $dumpfile ("mips_two.vcd");
        $dumpvars (0, test2_MIPS32);
        #600 $finish;
    end
    
endmodule