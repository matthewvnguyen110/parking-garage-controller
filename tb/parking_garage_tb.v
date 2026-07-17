`timescale 1ns/1ps

module parking_garage_tb;

reg clk;
reg reset;
reg car_enter;
reg car_exit;

wire entry_gate_open;
wire exit_gate_open;
wire garage_full;
wire garage_empty;
wire [3:0] car_count;
wire [3:0] available_spaces;
wire [1:0] state;

parking_garage #(
    .CAPACITY(8)
) dut (
    .clk(clk),
    .reset(reset),
    .car_enter(car_enter),
    .car_exit(car_exit),
    .entry_gate_open(entry_gate_open),
    .exit_gate_open(exit_gate_open),
    .garage_full(garage_full),
    .garage_empty(garage_empty),
    .car_count(car_count),
    .available_spaces(available_spaces),
    .state(state)
);

// 100 MHz simulated clock
always #5 clk = ~clk;

task request_entry;
begin
    @(negedge clk);
    car_enter = 1;
    car_exit = 0;

    @(negedge clk);
    car_enter = 0;

    // Give the FSM time to enter ENTRY_OPEN and return to IDLE.
    repeat (2) @(negedge clk);
end
endtask

task request_exit;
begin
    @(negedge clk);
    car_enter = 0;
    car_exit = 1;

    @(negedge clk);
    car_exit = 0;

    repeat (2) @(negedge clk);
end
endtask

task request_both;
begin
    @(negedge clk);
    car_enter = 1;
    car_exit = 1;

    @(negedge clk);
    car_enter = 0;
    car_exit = 0;

    repeat (2) @(negedge clk);
end
endtask

initial begin
    $dumpfile("parking_garage.vcd");
    $dumpvars(0, parking_garage_tb);

    clk = 0;
    reset = 1;
    car_enter = 0;
    car_exit = 0;

    // Hold reset for three clock cycles.
    repeat (3) @(negedge clk);
    reset = 0;

    // Test 1: invalid exit while garage is empty.
    request_exit();

    // Test 2: add three cars.
    request_entry();
    request_entry();
    request_entry();

    // Test 3: remove one car.
    request_exit();

    // Test 4: simultaneous entry and exit.
    request_both();

    // Test 5: fill remaining spaces.
    request_entry();
    request_entry();
    request_entry();
    request_entry();
    request_entry();
    request_entry();

    // Test 6: attempt another entry while full.
    request_entry();

    // Test 7: simultaneous entry and exit while full.
    request_both();

    // Test 8: drain the garage.
    request_exit();
    request_exit();
    request_exit();
    request_exit();
    request_exit();
    request_exit();
    request_exit();
    request_exit();

    // Test 9: simultaneous request while empty.
    // According to our design, this acts as an entry only.
    request_both();

    repeat (5) @(negedge clk);
    $finish;
end

initial begin
    $monitor(
        "Time=%0t | state=%b | enter=%b exit=%b | entry_gate=%b exit_gate=%b | cars=%0d spaces=%0d | full=%b empty=%b",
        $time,
        state,
        car_enter,
        car_exit,
        entry_gate_open,
        exit_gate_open,
        car_count,
        available_spaces,
        garage_full,
        garage_empty
    );
end

endmodule