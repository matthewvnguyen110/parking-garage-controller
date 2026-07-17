`timescale 1ns/1ps

module parking_garage #(
    parameter CAPACITY = 8
)(
    input clk,
    input reset,
    input car_enter,
    input car_exit,

    output reg entry_gate_open,
    output reg exit_gate_open,
    output garage_full,
    output garage_empty,
    output reg [3:0] car_count,
    output [3:0] available_spaces,
    output reg [1:0] state
);

parameter IDLE       = 2'b00;
parameter ENTRY_OPEN = 2'b01;
parameter EXIT_OPEN  = 2'b10;
parameter BOTH_OPEN  = 2'b11;

assign garage_full = (car_count == CAPACITY);
assign garage_empty = (car_count == 0);
assign available_spaces = CAPACITY - car_count;

always @(posedge clk) begin
    if (reset) begin
        state <= IDLE;
        car_count <= 0;
        entry_gate_open <= 0;
        exit_gate_open <= 0;
    end
    else begin
        case (state)

            IDLE: begin
                entry_gate_open <= 0;
                exit_gate_open <= 0;

                // Both entry and exit are requested.
                if (car_enter && car_exit) begin
                    if (garage_empty) begin
                        // No car can exit an empty garage.
                        state <= ENTRY_OPEN;
                    end
                    else begin
                        // One enters and one exits, so count stays unchanged.
                        state <= BOTH_OPEN;
                    end
                end

                // Entry request only.
                else if (car_enter && !garage_full) begin
                    state <= ENTRY_OPEN;
                end

                // Exit request only.
                else if (car_exit && !garage_empty) begin
                    state <= EXIT_OPEN;
                end

                // Invalid requests remain in IDLE.
                else begin
                    state <= IDLE;
                end
            end

            ENTRY_OPEN: begin
                entry_gate_open <= 1;
                exit_gate_open <= 0;

                if (!garage_full) begin
                    car_count <= car_count + 1;
                end

                state <= IDLE;
            end

            EXIT_OPEN: begin
                entry_gate_open <= 0;
                exit_gate_open <= 1;

                if (!garage_empty) begin
                    car_count <= car_count - 1;
                end

                state <= IDLE;
            end

            BOTH_OPEN: begin
                entry_gate_open <= 1;
                exit_gate_open <= 1;

                // One car enters while one exits.
                // The number of cars does not change.
                car_count <= car_count;

                state <= IDLE;
            end

            default: begin
                state <= IDLE;
                car_count <= 0;
                entry_gate_open <= 0;
                exit_gate_open <= 0;
            end

        endcase
    end
end

endmodule