/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState82
import ABCFlow.Leg8Data.Q0TangentState81
import ABCFlow.Leg8Trace.Q0Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(120977947809093 : ℚ) / 1152921504606846976, (33669253027937 : ℚ) / 288230376151711744⟩, ⟨(-144771571197357 : ℚ) / 576460752303423488, (-265022781456939 : ℚ) / 1152921504606846976⟩, ⟨(-79973749893271 : ℚ) / 288230376151711744, (-280804275902959 : ℚ) / 1152921504606846976⟩], ![⟨(350360897821669 : ℚ) / 1152921504606846976, (103855483411239 : ℚ) / 288230376151711744⟩, ⟨(-1125890804098501 : ℚ) / 1152921504606846976, (-528744451789135 : ℚ) / 576460752303423488⟩, ⟨(-885399867149031 : ℚ) / 1152921504606846976, (-183677944752023 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg8Trace.Q0.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
