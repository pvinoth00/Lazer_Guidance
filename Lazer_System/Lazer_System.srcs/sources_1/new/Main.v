`timescale 1ns / 1ps

module Main(
    output reg        sck,
    output reg        cs,
    input             miso,
    output reg        mosi,
    input             clk,
    output reg [15:0] x_pos,
    output reg [15:0] y_pos,
    output reg [15:0] box_w,
    output reg [15:0] box_h
    );

    reg [127:0] inputData;
    reg [6:0]   counter;
    reg [7:0]   rx_count;
    reg [4:0]   state;
    reg [6:0]   request_index;
    wire [47:0] request_packet = {8'hAE, 8'hC1, 8'h20, 8'h02, 8'hFF, 8'hFF};

    initial begin
        counter       = 0;
        cs            = 1;
        rx_count      = 0;
        request_index = 48;
    end

    always @(posedge clk) begin
        counter <= counter + 1;
        if (counter >= 31) begin
            counter <= 0;
            sck     <= ~sck;
        end
    end

    always @(posedge clk) begin
        if (counter == 30 && sck == 0) begin
            case (state)

            0: begin // send request packet
                cs   <= 0;
                mosi <= request_packet[request_index - 1];
                if (request_index == 1) begin
                    state         <= 1;
                    request_index <= 48;
                end else begin
                    request_index <= request_index - 1;
                end
            end

            1: begin // receive 128 bits into shift register
                inputData <= {inputData[126:0], miso};
                cs        <= 0;
                if (rx_count == 127) begin
                    state    <= 2;
                    rx_count <= 0;
                end else begin
                    rx_count <= rx_count + 1;
                end
            end

            2: begin // latch and extract fields
                cs    <= 1;
                x_pos <= inputData[63:48];
                y_pos <= inputData[47:32];
                box_w <= inputData[31:16];
                box_h <= inputData[15:0];
                state <= 0;
            end

            endcase
        end
    end

endmodule
