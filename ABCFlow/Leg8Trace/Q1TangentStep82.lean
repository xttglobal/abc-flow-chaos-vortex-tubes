/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState83
import ABCFlow.Leg8Data.Q1TangentState82
import ABCFlow.Leg8Trace.Q1Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(26807719816333 : ℚ) / 288230376151711744, (121980099094883 : ℚ) / 1152921504606846976⟩, ⟨(-79970110149171 : ℚ) / 288230376151711744, (-289005931197113 : ℚ) / 1152921504606846976⟩, ⟨(-90293697535967 : ℚ) / 288230376151711744, (-159618494503233 : ℚ) / 576460752303423488⟩], ![⟨(74038289315535 : ℚ) / 288230376151711744, (11236283557165 : ℚ) / 36028797018963968⟩, ⟨(-1215691192913527 : ℚ) / 1152921504606846976, (-1122230110650865 : ℚ) / 1152921504606846976⟩, ⟨(-260190928158803 : ℚ) / 288230376151711744, (-881205057056205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg8Trace.Q1.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
