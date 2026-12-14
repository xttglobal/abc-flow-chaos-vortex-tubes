/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState22
import ABCFlow.Leg7Data.Q2TangentState21
import ABCFlow.Leg7Trace.Q2Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(2830397683495 : ℚ) / 1152921504606846976, (3201544448505 : ℚ) / 1152921504606846976⟩, ⟨(-403219075541 : ℚ) / 1152921504606846976, (-370382155693 : ℚ) / 1152921504606846976⟩, ⟨(1442411312265 : ℚ) / 576460752303423488, (3171243314245 : ℚ) / 1152921504606846976⟩], ![⟨(-62286212064661 : ℚ) / 1152921504606846976, (-25880916649461 : ℚ) / 576460752303423488⟩, ⟨(-293194533460875 : ℚ) / 576460752303423488, (-555906347154469 : ℚ) / 1152921504606846976⟩, ⟨(-138735780998803 : ℚ) / 288230376151711744, (-131482944422827 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg7Trace.Q2.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
