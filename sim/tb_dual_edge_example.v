`timescale 1ns/1ps

module tb_dual_edge_example;

    // Signaux de test
    reg  clk;
    reg  rst;
    reg  entree;
    wire sig1;
    wire sig2;

    // Instanciation du module à tester (DUT)
    dual_edge_example dut (
        .clk    (clk),
        .rst    (rst),
        .entree (entree),
        .sig1   (sig1),
        .sig2   (sig2)
    );

    // Génération de l'horloge : période = 10 ns (front montant à 5, 15, 25... ns)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Export des formes d'ondes et affichage console
    initial begin
        $dumpfile("dual_edge.vcd");
        $dumpvars(0, tb_dual_edge_example);
        $monitor("t=%0t ns | clk=%b rst=%b entree=%b | sig1=%b sig2=%b",
                 $time, clk, rst, entree, sig1, sig2);
    end

    // Séquence de stimuli
    initial begin
        // Initialisation et reset actif
        rst    = 1'b1;
        entree = 1'b0;

        // Relâchement du reset après le premier cycle, avant le front montant à t=15 ns
        #12;
        rst    = 1'b0;
        entree = 1'b1;   // sig1 passe à 1 à t=15 ns (posedge), sig2 à t=20 ns (negedge)

        #10;
        entree = 1'b0;   // sig1 passe à 0 à t=25 ns (posedge), sig2 à t=30 ns (negedge)

        #10;
        entree = 1'b1;   // Impulsion d'un cycle : sig1=1 à t=35 ns, sig2=1 à t=40 ns

        #10;
        entree = 1'b0;   // sig1=0 à t=45 ns, sig2=0 à t=50 ns

        #18;
        $finish;
    end

endmodule