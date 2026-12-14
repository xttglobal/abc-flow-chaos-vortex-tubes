/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState143
import ABCFlow.Leg6Data.Q0TangentState142
import ABCFlow.Leg6Trace.Q0Step142

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step142 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step142
  inputBox := box142
  outputBox := box143
  tubeBox := ![![⟨(-197785608285241 : ℚ) / 1152921504606846976, (-22028741358271 : ℚ) / 144115188075855872⟩, ⟨(203652013075095 : ℚ) / 576460752303423488, (56418074764315 : ℚ) / 144115188075855872⟩, ⟨(457501859145061 : ℚ) / 1152921504606846976, (64992797430545 : ℚ) / 144115188075855872⟩], ![⟨(72400431920869 : ℚ) / 288230376151711744, (188106187287353 : ℚ) / 576460752303423488⟩, ⟨(-85391383110847 : ℚ) / 72057594037927936, (-1268163881953817 : ℚ) / 1152921504606846976⟩, ⟨(-15058455201233 : ℚ) / 18014398509481984, (-192868803588063 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step142_accepted : step142.check = true := by
  apply step142.check_of_parts ABCFlow.Leg6Trace.Q0.step142_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
