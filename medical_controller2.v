/*
 * ==================================================================================
 * Project:       Bio-Medical Safety Logic Unit (Variant 2)
 * Filename:      medical_controller2.v
 * Description:   Hardware Description Language (Verilog) implementation of
 *                Bio-Medical control logic. Designed for rapid synthesis
 *                on CPLD/FPGA devices.
 *                
 * Logic Model:   Quantum-Inspired Gates (CNOT & Toffoli)
 * Author:        [Natasya Tiara Regina]
 * License:       MIT License (Open Source) / HKI Registered
 * ==================================================================================
 */

`timescale 1ns / 1ps

module Medical_Controller2 (
    // ==========================================================================
    // PORT DECLARATIONS
    // ==========================================================================
    
    // --- INPUT SENSORS (Active High) ---
    input wire sensor_ecg,      // Bit 0 (A) - Electrocardiogram
    input wire sensor_ppg,      // Bit 1 (B) - Photoplethysmogram
    input wire sensor_accel,    // Bit 2 (C) - Accelerometer
    input wire sensor_bp,       // Bit 3 (D) - Blood Pressure Monitor
    input wire sensor_mic,      // Bit 4 (E) - Acoustic Sensor
    input wire sensor_resp,     // Bit 5 (F) - Respiration Rate
    
    // --- OUTPUT ACTUATORS (Active High) ---
    output wire act_vibro,      // Y1 - Haptic Feedback
    output wire act_led,        // Y2 - Visual Indicator
    output wire act_drug,       // Y3 - Automated Injector
    output wire act_cuff,       // Y4 - Pressure Control
    output wire act_speaker,    // Y5 - Auditory Alarm
    output wire act_pill_emerg  // Y6 - Critical Release Mechanism
);

    // ==========================================================================
    // LOGIC ARCHITECTURE
    // ==========================================================================

    // --------------------------------------------------------------------------
    // 1. Reflexive Response Layer (Direct Mapping)
    // --------------------------------------------------------------------------
    // Simulates CNOT (Controlled-NOT) gate behavior where the control qubit
    // directly influences the target state. Used for immediate feedback.
    // --------------------------------------------------------------------------
    assign act_vibro    = sensor_ecg;
    assign act_led      = sensor_ppg;
    assign act_drug     = sensor_accel;
    assign act_cuff     = sensor_bp;
    assign act_speaker  = sensor_mic;

    // --------------------------------------------------------------------------
    // 2. Safety Interlock Layer (Conditional Trigger)
    // --------------------------------------------------------------------------
    // Simulates Toffoli (CCNOT) gate behavior. 
    // This acts as a hardware safety lock. The critical actuator activates 
    // ONLY when multiple specific biological parameters are met simultaneously.
    // Logic: Output = ECG AND PPG AND RESP
    // --------------------------------------------------------------------------
    assign act_pill_emerg = sensor_ecg & sensor_ppg & sensor_resp;

endmodule