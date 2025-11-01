module memory_system (
    input [7:0] data,
    input store,
    input [1:0] addr,
    output [7:0] memory
);
    wire [7:0] w0,w1,w2,w3;
    wire s0,s1,s2,s3;
    wire [7:0] m0,m1,m2,m3;
    
    wire final_data;

    byte_memory register1(
        .d(w0),
        .e(s0),
        .m(m0)
    );
    
    byte_memory register2(
        .d(w1),
        .e(s1),
        .m(m1)
    );
    
    byte_memory register3(
        .d(w2),
        .e(s2),
        .m(m2)
    );
    
    byte_memory register4(
        .d(w3),
        .e(s3),
        .m(m3)
    );


    demux demux_inst1(
        .data(data),
        .sel(addr),
        .A(w0),
        .B(w1),
        .C(w2),
        .D(w3)
    );
    
    demux demux_inst2(
        .data(store),
        .sel(addr),
        .A(s0),
        .B(s1),
        .C(s2),
        .D(s3)
    );
    
    mux mux_inst1(
        .A(m0),
        .B(m1),
        .C(m2),
        .D(m3),
        .sel(addr),
        .data(memory)
    );


endmodule