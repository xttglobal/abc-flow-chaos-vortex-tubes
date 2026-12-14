/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState11
import ABCFlow.N0ReturnData.Q0TangentState10
import ABCFlow.N0ReturnTrace.Q0Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(11350417981 : ℚ) / 72057594037927936, (48163423581 : ℚ) / 144115188075855872⟩, ⟨(-1400419963707 : ℚ) / 1152921504606846976, (-153280665757 : ℚ) / 144115188075855872⟩, ⟨(1361592108075 : ℚ) / 1152921504606846976, (1408865313655 : ℚ) / 1152921504606846976⟩], ![⟨(-260924152435887 : ℚ) / 1152921504606846976, (-234688606722387 : ℚ) / 1152921504606846976⟩, ⟨(-270893422611359 : ℚ) / 1152921504606846976, (-120053248841839 : ℚ) / 576460752303423488⟩, ⟨(-7229640754843 : ℚ) / 36028797018963968, (-202499411969449 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.N0ReturnTrace.Q0.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
