/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState35
import ABCFlow.Leg2Data.Q3TangentState34
import ABCFlow.Leg2Trace.Q3Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(14556760055573 : ℚ) / 1152921504606846976, (16809382184263 : ℚ) / 1152921504606846976⟩, ⟨(-923526516817 : ℚ) / 144115188075855872, (-5986005214311 : ℚ) / 1152921504606846976⟩, ⟨(331880766495 : ℚ) / 36028797018963968, (3012295860777 : ℚ) / 288230376151711744⟩], ![⟨(27765547074337 : ℚ) / 576460752303423488, (69930924562951 : ℚ) / 1152921504606846976⟩, ⟨(-397913204728735 : ℚ) / 576460752303423488, (-787983160392263 : ℚ) / 1152921504606846976⟩, ⟨(-682919038976287 : ℚ) / 1152921504606846976, (-671229195600681 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg2Trace.Q3.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
