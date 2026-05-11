module pynq_spi_text_test_top #(
    parameter integer ENABLE_SPI_STRING_TEST = 1,
    parameter integer CLKS_PER_BIT = 1085,
    parameter integer SPI_CLK_DIV_HALF = 625,
    parameter integer SPI_PERIOD_CLKS = 2500000
) (
    input  wire clk_125m,
    input  wire uart_rx,
    output wire uart_tx,
    output wire p4_spi_mosi,
    input  wire p4_spi_miso,
    output wire p4_spi_sclk,
    output wire p4_spi_cs_n
);

    reg [15:0] rst_count = 16'hFFFF;
    wire rst = (rst_count != 16'd0);

    always @(posedge clk_125m) begin
        if (rst_count != 16'd0) begin
            rst_count <= rst_count - 16'd1;
        end
    end

    wire [7:0] uart_rx_data;
    wire uart_rx_valid;

    uart_rx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) u_uart_rx (
        .clk(clk_125m),
        .rst(rst),
        .rx(uart_rx),
        .data(uart_rx_data),
        .valid(uart_rx_valid)
    );

    reg [831:0] line_buf = 832'd0;
    reg [31:0] line_len = 32'd0;
    reg [831:0] pynq_text = 832'd0;
    reg [31:0] pynq_text_len = 32'd0;
    reg [31:0] pynq_seq = 32'd0;

    always @(posedge clk_125m) begin
        if (rst) begin
            line_buf <= 832'd0;
            line_len <= 32'd0;
            pynq_text <= 832'd0;
            pynq_text_len <= 32'd0;
            pynq_seq <= 32'd0;
        end else if (ENABLE_SPI_STRING_TEST != 0 && uart_rx_valid) begin
            if (uart_rx_data == 8'h0D || uart_rx_data == 8'h0A) begin
                if (line_len != 32'd0) begin
                    pynq_text <= line_buf;
                    pynq_text_len <= line_len;
                    pynq_seq <= (pynq_seq == 32'hFFFFFFFF) ? 32'd1 : (pynq_seq + 32'd1);
                    line_buf <= 832'd0;
                    line_len <= 32'd0;
                end
            end else if (line_len < 32'd104) begin
                line_buf[line_len*8 +: 8] <= uart_rx_data;
                line_len <= line_len + 32'd1;
            end
        end
    end

    wire [1023:0] spi_tx_frame;
    text_frame_builder u_text_frame_builder (
        .seq(pynq_seq),
        .text_len(pynq_text_len),
        .text_bytes(pynq_text),
        .frame(spi_tx_frame)
    );

    reg [31:0] spi_period_count = 32'd0;
    reg spi_start = 1'b0;
    wire spi_busy;
    wire spi_done;
    wire [1023:0] spi_rx_frame;

    always @(posedge clk_125m) begin
        if (rst) begin
            spi_period_count <= 32'd0;
            spi_start <= 1'b0;
        end else begin
            spi_start <= 1'b0;
            if (ENABLE_SPI_STRING_TEST != 0) begin
                if (spi_period_count >= (SPI_PERIOD_CLKS - 1)) begin
                    spi_period_count <= 32'd0;
                    if (!spi_busy) begin
                        spi_start <= 1'b1;
                    end
                end else begin
                    spi_period_count <= spi_period_count + 32'd1;
                end
            end
        end
    end

    spi_master_128b #(
        .CLK_DIV_HALF(SPI_CLK_DIV_HALF)
    ) u_spi_master_128b (
        .clk(clk_125m),
        .rst(rst),
        .start(spi_start),
        .tx_frame(spi_tx_frame),
        .miso(p4_spi_miso),
        .mosi(p4_spi_mosi),
        .sclk(p4_spi_sclk),
        .cs_n(p4_spi_cs_n),
        .rx_frame(spi_rx_frame),
        .busy(spi_busy),
        .done(spi_done)
    );

    wire esp_frame_valid;
    wire [31:0] esp_seq;
    wire [31:0] esp_text_len;
    wire [831:0] esp_text_bytes;

    text_frame_parser u_text_frame_parser (
        .clk(clk_125m),
        .rst(rst),
        .parse_en(spi_done),
        .frame(spi_rx_frame),
        .valid(esp_frame_valid),
        .seq(esp_seq),
        .text_len(esp_text_len),
        .text_bytes(esp_text_bytes)
    );

    reg [31:0] last_esp_seq = 32'd0;
    reg [831:0] print_text = 832'd0;
    reg [31:0] print_text_len = 32'd0;
    reg print_pending = 1'b0;

    always @(posedge clk_125m) begin
        if (rst) begin
            last_esp_seq <= 32'd0;
            print_text <= 832'd0;
            print_text_len <= 32'd0;
            print_pending <= 1'b0;
        end else if (esp_frame_valid && esp_seq != 32'd0 && esp_seq != last_esp_seq) begin
            last_esp_seq <= esp_seq;
            print_text <= esp_text_bytes;
            print_text_len <= esp_text_len;
            print_pending <= 1'b1;
        end else if (print_start_esp) begin
            print_pending <= 1'b0;
        end
    end

    reg [7:0] uart_tx_data = 8'd0;
    reg uart_tx_start = 1'b0;
    wire uart_tx_busy;
    wire uart_tx_done;

    uart_tx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) u_uart_tx (
        .clk(clk_125m),
        .rst(rst),
        .data(uart_tx_data),
        .start(uart_tx_start),
        .tx(uart_tx),
        .busy(uart_tx_busy),
        .done(uart_tx_done)
    );

    localparam [1:0] PRINT_READY = 2'd0;
    localparam [1:0] PRINT_ESP   = 2'd1;

    reg print_active = 1'b1;
    reg [1:0] print_mode = PRINT_READY;
    reg [7:0] print_index = 8'd0;
    reg print_start_esp = 1'b0;

    function [7:0] ready_char;
        input [7:0] idx;
        begin
            case (idx)
            8'd0: ready_char = "P";
            8'd1: ready_char = "Y";
            8'd2: ready_char = "N";
            8'd3: ready_char = "Q";
            8'd4: ready_char = " ";
            8'd5: ready_char = "S";
            8'd6: ready_char = "P";
            8'd7: ready_char = "I";
            8'd8: ready_char = " ";
            8'd9: ready_char = "T";
            8'd10: ready_char = "E";
            8'd11: ready_char = "X";
            8'd12: ready_char = "T";
            8'd13: ready_char = " ";
            8'd14: ready_char = "T";
            8'd15: ready_char = "E";
            8'd16: ready_char = "S";
            8'd17: ready_char = "T";
            8'd18: ready_char = " ";
            8'd19: ready_char = "R";
            8'd20: ready_char = "E";
            8'd21: ready_char = "A";
            8'd22: ready_char = "D";
            8'd23: ready_char = "Y";
            8'd24: ready_char = 8'h0D;
            8'd25: ready_char = 8'h0A;
            default: ready_char = 8'h00;
            endcase
        end
    endfunction

    function [7:0] prefix_char;
        input [7:0] idx;
        begin
            case (idx)
            8'd0: prefix_char = "R";
            8'd1: prefix_char = "X";
            8'd2: prefix_char = "_";
            8'd3: prefix_char = "F";
            8'd4: prefix_char = "R";
            8'd5: prefix_char = "O";
            8'd6: prefix_char = "M";
            8'd7: prefix_char = "_";
            8'd8: prefix_char = "E";
            8'd9: prefix_char = "S";
            8'd10: prefix_char = "P";
            8'd11: prefix_char = ":";
            8'd12: prefix_char = " ";
            default: prefix_char = 8'h00;
            endcase
        end
    endfunction

    always @(posedge clk_125m) begin
        if (rst) begin
            uart_tx_start <= 1'b0;
            uart_tx_data <= 8'd0;
            print_active <= 1'b1;
            print_mode <= PRINT_READY;
            print_index <= 8'd0;
            print_start_esp <= 1'b0;
        end else begin
            uart_tx_start <= 1'b0;
            print_start_esp <= 1'b0;

            if (!print_active && print_pending) begin
                print_active <= 1'b1;
                print_mode <= PRINT_ESP;
                print_index <= 8'd0;
                print_start_esp <= 1'b1;
            end else if (print_active && !uart_tx_busy && !uart_tx_start) begin
                if (print_mode == PRINT_READY) begin
                    if (print_index < 8'd26) begin
                        uart_tx_data <= ready_char(print_index);
                        uart_tx_start <= 1'b1;
                        print_index <= print_index + 8'd1;
                    end else begin
                        print_active <= 1'b0;
                    end
                end else begin
                    if (print_index < 8'd13) begin
                        uart_tx_data <= prefix_char(print_index);
                        uart_tx_start <= 1'b1;
                        print_index <= print_index + 8'd1;
                    end else if (print_index < (8'd13 + print_text_len[7:0])) begin
                        uart_tx_data <= print_text[(print_index - 8'd13)*8 +: 8];
                        uart_tx_start <= 1'b1;
                        print_index <= print_index + 8'd1;
                    end else if (print_index == (8'd13 + print_text_len[7:0])) begin
                        uart_tx_data <= 8'h0D;
                        uart_tx_start <= 1'b1;
                        print_index <= print_index + 8'd1;
                    end else if (print_index == (8'd14 + print_text_len[7:0])) begin
                        uart_tx_data <= 8'h0A;
                        uart_tx_start <= 1'b1;
                        print_index <= print_index + 8'd1;
                    end else begin
                        print_active <= 1'b0;
                    end
                end
            end
        end
    end

endmodule
