/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState29
import ABCFlow.Leg6Data.Q0TangentState28
import ABCFlow.Leg6Trace.Q0Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(-1080114712061 : ℚ) / 576460752303423488, (444279626517 : ℚ) / 576460752303423488⟩, ⟨(-21163405172325 : ℚ) / 576460752303423488, (-40539390451595 : ℚ) / 1152921504606846976⟩, ⟨(-19764610430579 : ℚ) / 1152921504606846976, (-18118252714787 : ℚ) / 1152921504606846976⟩], ![⟨(-307284415937163 : ℚ) / 1152921504606846976, (-296658215680961 : ℚ) / 1152921504606846976⟩, ⟨(1046621797225907 : ℚ) / 1152921504606846976, (562788692387033 : ℚ) / 576460752303423488⟩, ⟨(1268554926611705 : ℚ) / 1152921504606846976, (337549904054965 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg6Trace.Q0.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
