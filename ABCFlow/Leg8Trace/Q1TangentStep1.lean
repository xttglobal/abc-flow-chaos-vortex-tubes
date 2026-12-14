/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Trace.Q1TangentStep0
import ABCFlow.Leg8Trace.Q1Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-6731 : ℚ) / 576460752303423488, (13461 : ℚ) / 1152921504606846976⟩, ⟨(-1665 : ℚ) / 144115188075855872, (1665 : ℚ) / 144115188075855872⟩, ⟨(-1473 : ℚ) / 144115188075855872, (1473 : ℚ) / 144115188075855872⟩], ![⟨(-695431 : ℚ) / 288230376151711744, (695431 : ℚ) / 288230376151711744⟩, ⟨(-2756211 : ℚ) / 1152921504606846976, (2756211 : ℚ) / 1152921504606846976⟩, ⟨(-609617 : ℚ) / 288230376151711744, (1219235 : ℚ) / 576460752303423488⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-214570387587 : ℚ) / 288230376151711744, (-415889872245 : ℚ) / 576460752303423488⟩, ⟨(-2041833526057 : ℚ) / 1152921504606846976, (-241479310835 : ℚ) / 144115188075855872⟩, ⟨(242099733803 : ℚ) / 1152921504606846976, (7692339543 : ℚ) / 18014398509481984⟩], ![⟨(-47347584631221 : ℚ) / 144115188075855872, (-375795440825845 : ℚ) / 1152921504606846976⟩, ⟨(86120242594241 : ℚ) / 1152921504606846976, (133996100235319 : ℚ) / 1152921504606846976⟩, ⟨(-12737267537859 : ℚ) / 576460752303423488, (-12537313758459 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg8Trace.Q1.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
