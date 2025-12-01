/*
 * ==================================================================================
 * Project:       Medical Logic Verification Suite
 * Filename:      tb_full_simulation.v
 * Description:   Testbench environment for verifying the Medical Controller logic.
 *                Performs an exhaustive simulation of all 64 possible input states
 *                (Truth Table verification) to validate Quantum Gate behaviors.
 * Author:        [natasya Tiara Regina]
 * License:       MIT License (Open Source) / HKI Registered
 * ==================================================================================
 */

`timescale 1ns / 1ps

module tb_full_simulation;

    // ==========================================================================
    // SIGNAL DECLARATIONS
    // ==========================================================================
    
    // Test Inputs (Reg type for driving values)
    // Bit mapping: [5:Resp] [4:Mic] [3:BP] [2:Accel] [1:PPG] [0:ECG]
    reg [5:0] inputs;
    
    // Test Outputs (Wire type for monitoring results)
    wire y1, y2, y3, y4, y5, y6;
    
    // Simulation Variables
    integer i;

    // ==========================================================================
    // DUT INSTANTIATION (Device Under Test)
    // ==========================================================================
    Medical_Controller2 uut (
        .sensor_ecg(inputs[0]),     // Connect Bit 0 -> ECG
        .sensor_ppg(inputs[1]),     // Connect Bit 1 -> PPG
        .sensor_accel(inputs[2]),   // Connect Bit 2 -> Accelerometer
        .sensor_bp(inputs[3]),      // Connect Bit 3 -> BP Monitor
        .sensor_mic(inputs[4]),     // Connect Bit 4 -> Microphone
        .sensor_resp(inputs[5]),    // Connect Bit 5 -> Respiration
        
        .act_vibro(y1),
        .act_led(y2),
        .act_drug(y3),
        .act_cuff(y4),
        .act_speaker(y5),
        .act_pill_emerg(y6)
    );

    // ==========================================================================
    // SIMULATION PROCESS
    // ==========================================================================
    initial begin
        // 1. Initialize Simulation Dumps (For Waveform Viewer)
        $dumpfile("full_logic_simulation.vcd");
        $dumpvars(0, tb_full_simulation);

        // 2. Print Header to Console
        $display("=================================================================================");
        $display("                   FULL LOGIC VERIFICATION (STATES 0 - 63)                       ");
        $display("=================================================================================");
        $display("NO | INPUT SENSORS (Bin)    | OUTPUT ACTUATORS (Bin) | SYSTEM STATUS");
        $display("   | F E D C B A            | Y6 Y5 Y4 Y3 Y2 Y1      | (Condition Check)");
        $display("---| (Resp Mic BP Acc PPG ECG)| (Pill Spk Cuff Drg LED Vib)| ---------------------");

        // 3. Exhaustive Loop (Truth Table Generation)
        for (i = 0; i < 64; i = i + 1) begin
            inputs = i; // Drive inputs with counter value
            
            #10; // Wait 10ns for logic propagation
            
            // 4. Result Monitor
            if (y6 == 1) begin
                // Highlight Critical States (Toffoli Gate Active)
                $display("%2d | %b %b %b %b %b %b            | %b  %b  %b  %b  %b  %b       | >>> CRITICAL RELEASE <<<", 
                    i, inputs[5], inputs[4], inputs[3], inputs[2], inputs[1], inputs[0],
                       y6, y5, y4, y3, y2, y1);
            end else begin
                // Normal Operation States
                $display("%2d | %b %b %b %b %b %b            | %b  %b  %b  %b  %b  %b       | Locked (Safe)", 
                    i, inputs[5], inputs[4], inputs[3], inputs[2], inputs[1], inputs[0],
                       y6, y5, y4, y3, y2, y1);
            end
        end
        
        $display("=================================================================================");
        $display("Simulation Complete.");
        $finish; // End Simulation
    end

endmodule