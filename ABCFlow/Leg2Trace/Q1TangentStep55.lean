/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState56
import ABCFlow.Leg2Data.Q1TangentState55
import ABCFlow.Leg2Trace.Q1Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(22530124277453 : ℚ) / 72057594037927936, (206605894559999 : ℚ) / 576460752303423488⟩, ⟨(-350933328196067 : ℚ) / 1152921504606846976, (-75153214661149 : ℚ) / 288230376151711744⟩, ⟨(273596454468439 : ℚ) / 1152921504606846976, (39463692819595 : ℚ) / 144115188075855872⟩], ![⟨(1053036896838143 : ℚ) / 576460752303423488, (2426054821495671 : ℚ) / 1152921504606846976⟩, ⟨(-2503695382915205 : ℚ) / 1152921504606846976, (-551311451077839 : ℚ) / 288230376151711744⟩, ⟨(1456258020350013 : ℚ) / 1152921504606846976, (1757593890625805 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg2Trace.Q1.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
