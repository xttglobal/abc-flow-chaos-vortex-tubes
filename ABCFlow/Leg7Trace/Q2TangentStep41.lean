/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState42
import ABCFlow.Leg7Data.Q2TangentState41
import ABCFlow.Leg7Trace.Q2Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(42364517556265 : ℚ) / 1152921504606846976, (49379780213037 : ℚ) / 1152921504606846976⟩, ⟨(-7277264546009 : ℚ) / 288230376151711744, (-24075147140567 : ℚ) / 1152921504606846976⟩, ⟨(14354663038573 : ℚ) / 576460752303423488, (8365898725025 : ℚ) / 288230376151711744⟩], ![⟨(99386103039853 : ℚ) / 576460752303423488, (236811673115917 : ℚ) / 1152921504606846976⟩, ⟨(-223996138678219 : ℚ) / 288230376151711744, (-444048106447131 : ℚ) / 576460752303423488⟩, ⟨(-593081137751445 : ℚ) / 1152921504606846976, (-271733395886901 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg7Trace.Q2.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
