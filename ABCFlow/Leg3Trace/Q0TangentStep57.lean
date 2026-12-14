/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState58
import ABCFlow.Leg3Data.Q0TangentState57
import ABCFlow.Leg3Trace.Q0Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(436446600970797 : ℚ) / 1152921504606846976, (244512138433477 : ℚ) / 576460752303423488⟩, ⟨(-107396866130767 : ℚ) / 288230376151711744, (-47129015736277 : ℚ) / 144115188075855872⟩, ⟨(167764175753477 : ℚ) / 576460752303423488, (188838675637489 : ℚ) / 576460752303423488⟩], ![⟨(336693533681955 : ℚ) / 144115188075855872, (757679623370239 : ℚ) / 288230376151711744⟩, ⟨(-3094889932421207 : ℚ) / 1152921504606846976, (-345390067403995 : ℚ) / 144115188075855872⟩, ⟨(2021686966628053 : ℚ) / 1152921504606846976, (584945455306231 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg3Trace.Q0.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
