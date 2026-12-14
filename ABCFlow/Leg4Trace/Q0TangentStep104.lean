/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState105
import ABCFlow.Leg4Data.Q0TangentState104
import ABCFlow.Leg4Trace.Q0Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-168106330131021 : ℚ) / 1152921504606846976, (-68960980719891 : ℚ) / 576460752303423488⟩, ⟨(-445114380527149 : ℚ) / 576460752303423488, (-787077261667747 : ℚ) / 1152921504606846976⟩, ⟨(-477268194872253 : ℚ) / 576460752303423488, (-850249916977883 : ℚ) / 1152921504606846976⟩], ![⟨(-122009811414047 : ℚ) / 288230376151711744, (-374543297294871 : ℚ) / 1152921504606846976⟩, ⟨(-3072032244370749 : ℚ) / 1152921504606846976, (-1349521407080335 : ℚ) / 576460752303423488⟩, ⟨(-801061806341269 : ℚ) / 288230376151711744, (-2832131820151935 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg4Trace.Q0.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
