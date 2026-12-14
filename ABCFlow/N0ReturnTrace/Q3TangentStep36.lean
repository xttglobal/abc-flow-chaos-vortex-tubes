/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState37
import ABCFlow.N0ReturnData.Q3TangentState36
import ABCFlow.N0ReturnTrace.Q3Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(10438459602563 : ℚ) / 576460752303423488, (24191473189689 : ℚ) / 1152921504606846976⟩, ⟨(-5958713719499 : ℚ) / 576460752303423488, (-2434309114197 : ℚ) / 288230376151711744⟩, ⟨(7371279929021 : ℚ) / 576460752303423488, (4219384067621 : ℚ) / 288230376151711744⟩], ![⟨(43020598488501 : ℚ) / 576460752303423488, (105080622931499 : ℚ) / 1152921504606846976⟩, ⟨(-6268822542303 : ℚ) / 9007199254740992, (-398932687291179 : ℚ) / 576460752303423488⟩, ⟨(-655709336368861 : ℚ) / 1152921504606846976, (-158426448615409 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.N0ReturnTrace.Q3.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
