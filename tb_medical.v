/*
 * ==================================================================================
 * Project:       Medical Logic Scenario Testing
 * Filename:      tb_medical.v
 * Description:   Targeted testbench simulating real-world medical scenarios.
 *                Validates specific use cases: Normal, Fall Detection, 
 *                Arrhythmia, and Critical Respiration Failure.
 * Author:        [Natasya Tiara Regina]
 * License:       MIT License (Open Source) / HKI Registered
 * ==================================================================================
 */

`timescale 1ns / 1ps

module tb_medical;

    // ==========================================================================
    // SIGNAL DEFINITIONS
    // ==========================================================================
    
    // Inputs (Register types for driving stimulus)
    reg ecg, ppg, accel, bp, mic, resp;
    
    // Outputs (Wire types for observing response)
    wire y1, y2, y3, y4, y5, y6;

    // ==========================================================================
    // UNIT UNDER TEST (UUT)
    // ==========================================================================
    Medical_FPGA_Controller uut (
        .sensor_ecg(ecg), 
        .sensor_ppg(ppg), 
        .sensor_accel(accel),
        .sensor_bp(bp), 
        .sensor_mic(mic), 
        .sensor_resp(resp),
        
        .act_vibro(y1), 
        .act_led(y2), 
        .act_drug(y3),
        .act_cuff(y4), 
        .act_speaker(y5), 
        .act_pill_emerg(y6)
    );

    // ==========================================================================
    // TEST SCENARIOS
    // ==========================================================================
    initial begin
        // Waveform Dump Setup (for GTKWave)
        $dumpfile("scenario_simulation.vcd");
        $dumpvars(0, tb_medical);

        $display("=== STARTING MEDICAL SCENARIO TEST ===");

        // ----------------------------------------------------------------------
        // Scenario 1: Baseline State (Healthy Patient)
        // Description: All sensors are inactive. System should be idle.
        // ----------------------------------------------------------------------
        ecg=0; ppg=0; accel=0; bp=0; mic=0; resp=0;
        #10; // Wait 10ns

        // ----------------------------------------------------------------------
        // Scenario 2: Fall Detection Event
        // Description: Accelerometer triggers. Drug Dispenser (Y3) should activate.
        // ----------------------------------------------------------------------
        $display("[Scenario 2] Fall Detected...");
        accel = 1;
        #10;
        
        // Reset (Patient recovers)
        accel = 0; 
        #10;

        // ----------------------------------------------------------------------
        // Scenario 3: Cardiac Arrhythmia Detected
        // Description: ECG sensor triggers. Haptic Vibro (Y1) should activate.
        // ----------------------------------------------------------------------
        $display("[Scenario 3] ECG Irregularity Detected...");
        ecg = 1;
        #10;
        
        // ----------------------------------------------------------------------
        // Scenario 4: Critical Multi-Organ Failure (Toffoli Logic Test)
        // Description: 
        // Step A: ECG is already 1. Add PPG=1. (Toffoli inputs: 1, 1, 0) -> Output OFF
        // Step B: Add Respiration=1. (Toffoli inputs: 1, 1, 1) -> Output ON
        // ----------------------------------------------------------------------
        $display("[Scenario 4] Escalating to Critical...");
        
        // Step A: PPG Warning added
        ppg = 1;
        #10;
        
        // Step B: Respiration Failure added -> CRITICAL CONDITION
        $display("[Scenario 4] RESPIRATION FAILURE -> EMERGENCY PILL RELEASED!");
        resp = 1;
        #10;

        // End of Test
        $display("=== TEST COMPLETE ===");
        $finish;
    end
    
    // ==========================================================================
    // REAL-TIME MONITOR
    // ==========================================================================
    // Automatically prints status whenever monitored signals change
    initial begin
        $monitor("Time=%0t ns | Sensors(ECG,PPG,Resp)=%b%b%b | Emergency_Pill_Status=%s", 
                 $time, ecg, ppg, resp, (y6 ? "ACTIVE" : "OFF"));
    end

endmodule