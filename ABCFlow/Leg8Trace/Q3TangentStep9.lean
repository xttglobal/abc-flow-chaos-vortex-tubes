/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState10
import ABCFlow.Leg8Data.Q3TangentState9
import ABCFlow.Leg8Trace.Q3Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-17078819305 : ℚ) / 1152921504606846976, (48543442747 : ℚ) / 288230376151711744⟩, ⟨(-835405141941 : ℚ) / 576460752303423488, (-1487618121173 : ℚ) / 1152921504606846976⟩, ⟨(349437547095 : ℚ) / 288230376151711744, (45244187263 : ℚ) / 36028797018963968⟩], ![⟨(-35806076627477 : ℚ) / 144115188075855872, (-260168381377285 : ℚ) / 1152921504606846976⟩, ⟨(-121050157333679 : ℚ) / 576460752303423488, (-208609849643935 : ℚ) / 1152921504606846976⟩, ⟨(-203710984465369 : ℚ) / 1152921504606846976, (-21861985187939 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg8Trace.Q3.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
