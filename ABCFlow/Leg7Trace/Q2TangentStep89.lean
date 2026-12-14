/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState90
import ABCFlow.Leg7Data.Q2TangentState89
import ABCFlow.Leg7Trace.Q2Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-14057142813905 : ℚ) / 576460752303423488, (2340922741159 : ℚ) / 576460752303423488⟩, ⟨(-711770873457023 : ℚ) / 1152921504606846976, (-155929828040063 : ℚ) / 288230376151711744⟩, ⟨(-381691627015209 : ℚ) / 576460752303423488, (-339686323068601 : ℚ) / 576460752303423488⟩], ![⟨(-90203836881273 : ℚ) / 576460752303423488, (-34520577116001 : ℚ) / 576460752303423488⟩, ⟨(-2603505178427517 : ℚ) / 1152921504606846976, (-285655125237837 : ℚ) / 144115188075855872⟩, ⟨(-2557002466751217 : ℚ) / 1152921504606846976, (-2237653077906813 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg7Trace.Q2.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
