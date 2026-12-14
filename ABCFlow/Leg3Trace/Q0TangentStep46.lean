/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState47
import ABCFlow.Leg3Data.Q0TangentState46
import ABCFlow.Leg3Trace.Q0Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(20914441848637 : ℚ) / 288230376151711744, (24517291819121 : ℚ) / 288230376151711744⟩, ⟨(-17212962428073 : ℚ) / 288230376151711744, (-57233019115297 : ℚ) / 1152921504606846976⟩, ⟨(14653044953893 : ℚ) / 288230376151711744, (69318332956325 : ℚ) / 1152921504606846976⟩], ![⟨(244441968821531 : ℚ) / 576460752303423488, (579281071092205 : ℚ) / 1152921504606846976⟩, ⟨(-484151677399659 : ℚ) / 576460752303423488, (-458232344691845 : ℚ) / 576460752303423488⟩, ⟨(-150257495189575 : ℚ) / 1152921504606846976, (-25274976081211 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg3Trace.Q0.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
