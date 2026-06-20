`timescale 1ns / 1ps

module mmu_tb;

    reg clk = 0;
    always #5 clk = ~clk;

    reg reset;
    reg [31:0] vaddr;
    reg [1:0] access;
    reg [7:0] asid;

    wire [31:0] paddr;
    wire page_fault, prot_fault, valid;

    mmu_top uut (
        .clk(clk),
        .reset(reset),
        .vaddr(vaddr),
        .access_type(access),
        .asid(asid),
        .paddr(paddr),
        .page_fault(page_fault),
        .prot_fault(prot_fault),
        .valid(valid)
    );

    initial begin
        reset = 1; #10;
        reset = 0;

        // Test 1
        vaddr = {20'h1, 12'h123}; asid=1; access=0; #10;

        // Test 2
        vaddr = {20'h2, 12'h222}; asid=1; access=0; #10;

        // Test 3 (LRU replacement)
        vaddr = {20'h3, 12'h333}; asid=1; access=0; #10;

        // Test 4 (re-access)
        vaddr = {20'h1, 12'h123}; asid=1; access=0; #10;

        // Test 5 (invalid)
        vaddr = {20'hF, 12'h111}; asid=1; access=0; #10;

        $finish;
    end

endmodule