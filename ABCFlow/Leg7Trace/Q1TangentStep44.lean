/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState45
import ABCFlow.Leg7Data.Q1TangentState44
import ABCFlow.Leg7Trace.Q1Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(67247244829101 : ℚ) / 1152921504606846976, (19663396326859 : ℚ) / 288230376151711744⟩, ⟨(-796813782489 : ℚ) / 18014398509481984, (-21159035160009 : ℚ) / 576460752303423488⟩, ⟨(11464492590429 : ℚ) / 288230376151711744, (53956272315625 : ℚ) / 1152921504606846976⟩], ![⟨(165117372782267 : ℚ) / 576460752303423488, (195946131936673 : ℚ) / 576460752303423488⟩, ⟨(-471554081813339 : ℚ) / 576460752303423488, (-919250382441887 : ℚ) / 1152921504606846976⟩, ⟨(-422004837996779 : ℚ) / 1152921504606846976, (-86848034118715 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg7Trace.Q1.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
