/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState116
import ABCFlow.Leg4Data.Q1TangentState115
import ABCFlow.Leg4Trace.Q1Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(18817297011747 : ℚ) / 288230376151711744, (95045095343833 : ℚ) / 1152921504606846976⟩, ⟨(-6076030022179 : ℚ) / 36028797018963968, (-152527812864281 : ℚ) / 1152921504606846976⟩, ⟨(-312753464215247 : ℚ) / 1152921504606846976, (-145304336137581 : ℚ) / 576460752303423488⟩], ![⟨(44380635778617 : ℚ) / 144115188075855872, (434105787899429 : ℚ) / 1152921504606846976⟩, ⟨(-10166041519029 : ℚ) / 18014398509481984, (-243006693940427 : ℚ) / 576460752303423488⟩, ⟨(-138965995341533 : ℚ) / 144115188075855872, (-129490872774609 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg4Trace.Q1.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
