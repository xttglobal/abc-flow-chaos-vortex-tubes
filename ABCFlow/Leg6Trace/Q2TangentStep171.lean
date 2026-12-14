/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState172
import ABCFlow.Leg6Data.Q2TangentState171
import ABCFlow.Leg6Trace.Q2Step171

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step171 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step171
  inputBox := box171
  outputBox := box172
  tubeBox := ![![⟨(-50797211814565 : ℚ) / 1152921504606846976, (-19300226230109 : ℚ) / 1152921504606846976⟩, ⟨(216909278384369 : ℚ) / 576460752303423488, (258000868902541 : ℚ) / 576460752303423488⟩, ⟨(522350393333695 : ℚ) / 1152921504606846976, (599009121574859 : ℚ) / 1152921504606846976⟩], ![⟨(264360207509077 : ℚ) / 1152921504606846976, (350861158372287 : ℚ) / 1152921504606846976⟩, ⟨(-675303338207475 : ℚ) / 576460752303423488, (-277808463541943 : ℚ) / 288230376151711744⟩, ⟨(-1445746190089079 : ℚ) / 1152921504606846976, (-620803559571729 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step171_accepted : step171.check = true := by
  apply step171.check_of_parts ABCFlow.Leg6Trace.Q2.step171_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
