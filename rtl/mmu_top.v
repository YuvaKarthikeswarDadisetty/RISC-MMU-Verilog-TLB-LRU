`timescale 1ns / 1ps

module mmu_top (
    input clk,
    input reset,

    input [31:0] vaddr,
    input [1:0] access_type,
    input [7:0] asid,

    output reg [31:0] paddr,
    output reg page_fault,
    output reg prot_fault,
    output reg valid
);

    // Address split
    wire [19:0] vpn;
    wire [11:0] offset;

    assign vpn = vaddr[31:12];
    assign offset = vaddr[11:0];

    // 2 sets → index = 1 bit
    wire set_index;
    assign set_index = vpn[0];

    // TLB: [set][way]
    reg [19:0] tlb_vpn [1:0][1:0];
    reg [19:0] tlb_pfn [1:0][1:0];
    reg [7:0]  tlb_asid[1:0][1:0];
    reg        tlb_valid[1:0][1:0];
    reg [2:0]  tlb_perm[1:0][1:0];

    // LRU (1 bit per set)
    reg lru [1:0];

    // Page table (small simulated)
    reg [19:0] pt_pfn [0:15];
    reg        pt_valid [0:15];
    reg [2:0]  pt_perm [0:15];

    integer i, j;
    integer way;

    // HIT logic
    reg hit;
    reg [19:0] hit_pfn;
    reg [2:0] hit_perm;

    always @(*) begin
        hit = 0;
        hit_pfn = 0;
        hit_perm = 0;

        for (j = 0; j < 2; j = j + 1) begin
            if (tlb_valid[set_index][j] &&
                tlb_vpn[set_index][j] == vpn &&
                tlb_asid[set_index][j] == asid) begin

                hit = 1;
                hit_pfn = tlb_pfn[set_index][j];
                hit_perm = tlb_perm[set_index][j];
            end
        end
    end

    // MAIN LOGIC
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            valid <= 0;
            page_fault <= 0;
            prot_fault <= 0;

            for (i = 0; i < 2; i = i + 1) begin
                for (j = 0; j < 2; j = j + 1) begin
                    tlb_valid[i][j] <= 0;
                end
                lru[i] <= 0;
            end

        end else begin

            if (hit) begin
                // Permission check
                case (access_type)
                    2'b00: prot_fault <= ~hit_perm[0];
                    2'b01: prot_fault <= ~hit_perm[1];
                    2'b10: prot_fault <= ~hit_perm[2];
                    default: prot_fault <= 0;
                endcase

                if (!prot_fault) begin
                    paddr <= {hit_pfn, offset};
                    valid <= 1;
                end else begin
                    valid <= 0;
                end

                page_fault <= 0;

            end else begin
                // MISS → PAGE TABLE WALK
                if (pt_valid[vpn[3:0]]) begin

                    way = lru[set_index];

                    tlb_vpn[set_index][way]   <= vpn;
                    tlb_pfn[set_index][way]   <= pt_pfn[vpn[3:0]];
                    tlb_asid[set_index][way]  <= asid;
                    tlb_valid[set_index][way] <= 1;
                    tlb_perm[set_index][way]  <= pt_perm[vpn[3:0]];

                    lru[set_index] <= ~way;

                    paddr <= {pt_pfn[vpn[3:0]], offset};
                    valid <= 1;
                    page_fault <= 0;

                end else begin
                    page_fault <= 1;
                    valid <= 0;
                end
            end
        end
    end

    // Page table initialization
    initial begin
        pt_valid[1] = 1; pt_pfn[1] = 20'hAAA; pt_perm[1] = 3'b111;
        pt_valid[2] = 1; pt_pfn[2] = 20'hBBB; pt_perm[2] = 3'b101;
        pt_valid[3] = 1; pt_pfn[3] = 20'hCCC; pt_perm[3] = 3'b110;
        pt_valid[4] = 0;
    end

endmodule