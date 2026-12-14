/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState108
import ABCFlow.Leg3Data.Q2TangentState107
import ABCFlow.Leg3Trace.Q2Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-21043783491341 : ℚ) / 576460752303423488, (-9813058260769 : ℚ) / 576460752303423488⟩, ⟨(-217014890270693 : ℚ) / 576460752303423488, (-371448743610007 : ℚ) / 1152921504606846976⟩, ⟨(-241528269239703 : ℚ) / 576460752303423488, (-419096938084287 : ℚ) / 1152921504606846976⟩], ![⟨(-3695385807685 : ℚ) / 72057594037927936, (35001568239219 : ℚ) / 1152921504606846976⟩, ⟨(-446496340710301 : ℚ) / 288230376151711744, (-379734307995395 : ℚ) / 288230376151711744⟩, ⟨(-963285320328125 : ℚ) / 576460752303423488, (-416195510861841 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg3Trace.Q2.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
