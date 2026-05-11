`timescale 1ns / 1ps

// PYNQ-Z2 PL-only pin frequency test.
//
// Test notes:
// - Disconnect all external modules before programming this bitstream.
// - Do not connect ADC, DDS, ESP32, or any device that may drive these pins.
// - Connect logic analyzer GND to PYNQ-Z2 GND.
// - Logic analyzer threshold should be set for 3.3V LVCMOS signals.
// - If a hardware pin shows the wrong frequency, record it as a pin/XDC mapping mismatch.
// - If a pin has no waveform, check the XDC port name, PACKAGE_PIN, and programmed bitstream.
// - If a waveform is noisy or irregular, check for connected external hardware, missing GND,
//   or an incorrect logic analyzer threshold.

module square_gen #(
    parameter integer CLK_HZ  = 125_000_000,
    parameter integer FREQ_HZ = 1000
)(
    input  wire clk,
    output reg  wave
);
    localparam integer TOGGLE_COUNT = CLK_HZ / (2 * FREQ_HZ);

    reg [31:0] cnt = 32'd0;

    initial begin
        wave = 1'b0;
    end

    always @(posedge clk) begin
        if (cnt == TOGGLE_COUNT - 1) begin
            cnt  <= 32'd0;
            wave <= ~wave;
        end else begin
            cnt <= cnt + 1'b1;
        end
    end
endmodule

module pin_test_top (
    input  wire clk_125m,

    output wire gpio_01_w18,
    output wire gpio_02_w19,
    output wire gpio_03_v6,
    output wire gpio_04_u7,
    output wire gpio_05_v7,
    output wire gpio_06_u8,
    output wire gpio_07_v8,
    output wire gpio_08_v10,
    output wire gpio_09_w10,
    output wire gpio_10_y16,
    output wire gpio_11_y6,
    output wire gpio_12_y7,
    output wire gpio_13_w8,
    output wire gpio_14_y8,
    output wire gpio_15_w9,

    output wire gpio_16_y18,
    output wire gpio_17_y19,
    output wire gpio_18_c20,
    output wire gpio_19_w6,
    output wire gpio_20_u18,
    output wire gpio_21_u19,
    output wire gpio_22_f19,
    output wire gpio_23_f20,
    output wire gpio_24_y17,
    output wire gpio_25_b20,
    output wire gpio_26_b19,
    output wire gpio_27_a20,
    output wire gpio_28_y9,

    output wire pmodb_p1,
    output wire pmodb_p2,
    output wire pmodb_p3,
    output wire pmodb_p4,
    output wire pmodb_p7,
    output wire pmodb_p8,
    output wire pmodb_p9,
    output wire pmodb_p10,
    output wire ar_uart_rx_test,
    output wire ar_uart_tx_test
);

    square_gen #(.FREQ_HZ(1000))  u_gpio_01 (.clk(clk_125m), .wave(gpio_01_w18));
    square_gen #(.FREQ_HZ(2000))  u_gpio_02 (.clk(clk_125m), .wave(gpio_02_w19));
    square_gen #(.FREQ_HZ(3000))  u_gpio_03 (.clk(clk_125m), .wave(gpio_03_v6));
    square_gen #(.FREQ_HZ(4000))  u_gpio_04 (.clk(clk_125m), .wave(gpio_04_u7));
    square_gen #(.FREQ_HZ(5000))  u_gpio_05 (.clk(clk_125m), .wave(gpio_05_v7));
    square_gen #(.FREQ_HZ(6000))  u_gpio_06 (.clk(clk_125m), .wave(gpio_06_u8));
    square_gen #(.FREQ_HZ(7000))  u_gpio_07 (.clk(clk_125m), .wave(gpio_07_v8));
    square_gen #(.FREQ_HZ(8000))  u_gpio_08 (.clk(clk_125m), .wave(gpio_08_v10));
    square_gen #(.FREQ_HZ(9000))  u_gpio_09 (.clk(clk_125m), .wave(gpio_09_w10));
    square_gen #(.FREQ_HZ(10000)) u_gpio_10 (.clk(clk_125m), .wave(gpio_10_y16));
    square_gen #(.FREQ_HZ(11000)) u_gpio_11 (.clk(clk_125m), .wave(gpio_11_y6));
    square_gen #(.FREQ_HZ(12000)) u_gpio_12 (.clk(clk_125m), .wave(gpio_12_y7));
    square_gen #(.FREQ_HZ(13000)) u_gpio_13 (.clk(clk_125m), .wave(gpio_13_w8));
    square_gen #(.FREQ_HZ(14000)) u_gpio_14 (.clk(clk_125m), .wave(gpio_14_y8));
    square_gen #(.FREQ_HZ(15000)) u_gpio_15 (.clk(clk_125m), .wave(gpio_15_w9));

    square_gen #(.FREQ_HZ(16000)) u_gpio_16 (.clk(clk_125m), .wave(gpio_16_y18));
    square_gen #(.FREQ_HZ(17000)) u_gpio_17 (.clk(clk_125m), .wave(gpio_17_y19));
    square_gen #(.FREQ_HZ(18000)) u_gpio_18 (.clk(clk_125m), .wave(gpio_18_c20));
    square_gen #(.FREQ_HZ(19000)) u_gpio_19 (.clk(clk_125m), .wave(gpio_19_w6));
    square_gen #(.FREQ_HZ(20000)) u_gpio_20 (.clk(clk_125m), .wave(gpio_20_u18));
    square_gen #(.FREQ_HZ(21000)) u_gpio_21 (.clk(clk_125m), .wave(gpio_21_u19));
    square_gen #(.FREQ_HZ(22000)) u_gpio_22 (.clk(clk_125m), .wave(gpio_22_f19));
    square_gen #(.FREQ_HZ(23000)) u_gpio_23 (.clk(clk_125m), .wave(gpio_23_f20));
    square_gen #(.FREQ_HZ(24000)) u_gpio_24 (.clk(clk_125m), .wave(gpio_24_y17));
    square_gen #(.FREQ_HZ(25000)) u_gpio_25 (.clk(clk_125m), .wave(gpio_25_b20));
    square_gen #(.FREQ_HZ(26000)) u_gpio_26 (.clk(clk_125m), .wave(gpio_26_b19));
    square_gen #(.FREQ_HZ(27000)) u_gpio_27 (.clk(clk_125m), .wave(gpio_27_a20));
    square_gen #(.FREQ_HZ(28000)) u_gpio_28 (.clk(clk_125m), .wave(gpio_28_y9));

    square_gen #(.FREQ_HZ(29000)) u_pmodb_p1  (.clk(clk_125m), .wave(pmodb_p1));
    square_gen #(.FREQ_HZ(30000)) u_pmodb_p2  (.clk(clk_125m), .wave(pmodb_p2));
    square_gen #(.FREQ_HZ(31000)) u_pmodb_p3  (.clk(clk_125m), .wave(pmodb_p3));
    square_gen #(.FREQ_HZ(32000)) u_pmodb_p4  (.clk(clk_125m), .wave(pmodb_p4));
    square_gen #(.FREQ_HZ(33000)) u_pmodb_p7  (.clk(clk_125m), .wave(pmodb_p7));
    square_gen #(.FREQ_HZ(34000)) u_pmodb_p8  (.clk(clk_125m), .wave(pmodb_p8));
    square_gen #(.FREQ_HZ(35000)) u_pmodb_p9  (.clk(clk_125m), .wave(pmodb_p9));
    square_gen #(.FREQ_HZ(36000)) u_pmodb_p10 (.clk(clk_125m), .wave(pmodb_p10));

    // ============================================================
    // Arduino J4 UART pin test
    // AR0 / J4 pin1 / T14 -> 37 kHz
    // AR1 / J4 pin2 / U12 -> 38 kHz
    // ============================================================

    square_gen #(.FREQ_HZ(37_000)) u_ar_uart_rx_test (
        .clk(clk_125m),
        .wave(ar_uart_rx_test)
    );

    square_gen #(.FREQ_HZ(38_000)) u_ar_uart_tx_test (
        .clk(clk_125m),
        .wave(ar_uart_tx_test)
    );

endmodule
