/*
 * ==================================================================================
 * Project:       Medical Quantum Logic Controller (FPGA Implementation)
 * Filename:      medical_controller.v
 * Description:   Combinational logic circuit implementing Quantum Gate behaviors
 *                (CNOT & Toffoli) for biomedical actuator control.
 *                Designed for synthesis on FPGA (Field Programmable Gate Array).
 * Author:        [Natasya Tiara Regina]
 * License:       MIT License (Open Source) / HKI Registered
 * Date:          [30 November 2025]
 * ==================================================================================
 */

`timescale 1ns / 1ps

module Medical_FPGA_Controller (
    // --- SENSOR INPUTS (Active High) ---
    input wire sensor_ecg,      // Input A: Electrocardiogram Sensor
    input wire sensor_ppg,      // Input B: Photoplethysmogram Sensor
    input wire sensor_accel,    // Input C: Accelerometer (Motion)
    input wire sensor_bp,       // Input D: Blood Pressure Sensor
    input wire sensor_mic,      // Input E: Microphone
    input wire sensor_resp,     // Input F: Respiration Sensor
    
    // --- ACTUATOR OUTPUTS (Active High) ---
    output wire act_vibro,      // Output Y1: Tactile Vibration Alert
    output wire act_led,        // Output Y2: LED Indicator
    output wire act_drug,       // Output Y3: Drug Delivery System
    output wire act_cuff,       // Output Y4: BP Cuff Inflation
    output wire act_speaker,    // Output Y5: Audio Alert
    output wire act_pill_emerg  // Output Y6: Critical Emergency Pill (Safety Lock)
);

    // ==========================================================================
    // LOGIC IMPLEMENTATION
    // ==========================================================================

    // --------------------------------------------------------------------------
    // 1. Direct Response Logic (Simulating CNOT Gate Behavior)
    // --------------------------------------------------------------------------
    // In a CNOT gate configuration where the Control is the Sensor and the 
    // Target is initialized to |0>, the Output becomes equal to the Input.
    // --------------------------------------------------------------------------
    assign act_vibro   = sensor_ecg;    // Maps ECG activity to Vibration
    assign act_led     = sensor_ppg;    // Maps PPG Pulse to LED Blink
    assign act_drug    = sensor_accel;  // Maps Motion to Drug Dispenser (Example)
    assign act_cuff    = sensor_bp;     // Maps BP Signal to Cuff Pump
    assign act_speaker = sensor_mic;    // Maps Sound to Speaker Output

    // --------------------------------------------------------------------------
    // 2. Critical Safety Logic (Simulating Toffoli Gate Behavior)
    // --------------------------------------------------------------------------
    // The Toffoli Gate (CCNOT) acts as a conditional logic gate.
    // The Target (Emergency Pill) is triggered ONLY IF all Control bits are High.
    // Logic: Output = ECG AND PPG AND RESP
    // --------------------------------------------------------------------------
    assign act_pill_emerg = sensor_ecg & sensor_ppg & sensor_resp;

endmodule