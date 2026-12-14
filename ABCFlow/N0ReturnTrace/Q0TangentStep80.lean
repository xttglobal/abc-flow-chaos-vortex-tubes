/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState81
import ABCFlow.N0ReturnData.Q0TangentState80
import ABCFlow.N0ReturnTrace.Q0Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(123475526035261 : ℚ) / 1152921504606846976, (135833556572251 : ℚ) / 1152921504606846976⟩, ⟨(-249102072327959 : ℚ) / 1152921504606846976, (-115639253363709 : ℚ) / 576460752303423488⟩, ⟨(-132700707961735 : ℚ) / 576460752303423488, (-230763788079457 : ℚ) / 1152921504606846976⟩], ![⟨(396756237054335 : ℚ) / 1152921504606846976, (232461722888355 : ℚ) / 576460752303423488⟩, ⟨(-66141190205073 : ℚ) / 72057594037927936, (-506000416595541 : ℚ) / 576460752303423488⟩, ⟨(-747382343112193 : ℚ) / 1152921504606846976, (-603104896316905 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.N0ReturnTrace.Q0.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
