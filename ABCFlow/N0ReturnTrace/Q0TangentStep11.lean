/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState12
import ABCFlow.N0ReturnData.Q0TangentState11
import ABCFlow.N0ReturnTrace.Q0Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(384182309105 : ℚ) / 1152921504606846976, (589615496903 : ℚ) / 1152921504606846976⟩, ⟨(-38494919671 : ℚ) / 36028797018963968, (-1058289663813 : ℚ) / 1152921504606846976⟩, ⟨(704252788127 : ℚ) / 576460752303423488, (183371877983 : ℚ) / 144115188075855872⟩], ![⟨(-235515198354189 : ℚ) / 1152921504606846976, (-3272051375573 : ℚ) / 18014398509481984⟩, ⟨(-298104423388751 : ℚ) / 1152921504606846976, (-269272717853857 : ℚ) / 1152921504606846976⟩, ⟨(-32484791818637 : ℚ) / 144115188075855872, (-28885501895571 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.N0ReturnTrace.Q0.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
