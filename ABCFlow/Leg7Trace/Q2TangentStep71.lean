/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState72
import ABCFlow.Leg7Data.Q2TangentState71
import ABCFlow.Leg7Trace.Q2Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(361666952994979 : ℚ) / 1152921504606846976, (208193905756059 : ℚ) / 576460752303423488⟩, ⟨(-202738776393115 : ℚ) / 576460752303423488, (-353648749266727 : ℚ) / 1152921504606846976⟩, ⟨(119872866491739 : ℚ) / 1152921504606846976, (184683749324451 : ℚ) / 1152921504606846976⟩], ![⟨(857854480095549 : ℚ) / 576460752303423488, (2038936048090835 : ℚ) / 1152921504606846976⟩, ⟨(-582929350579369 : ℚ) / 288230376151711744, (-2005911398169471 : ℚ) / 1152921504606846976⟩, ⟨(1076242908175913 : ℚ) / 1152921504606846976, (352766694483609 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg7Trace.Q2.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
