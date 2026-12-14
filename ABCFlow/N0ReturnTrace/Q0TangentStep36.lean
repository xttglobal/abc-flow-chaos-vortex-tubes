/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState37
import ABCFlow.N0ReturnData.Q0TangentState36
import ABCFlow.N0ReturnTrace.Q0Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(653172811095 : ℚ) / 36028797018963968, (24220988422821 : ℚ) / 1152921504606846976⟩, ⟨(-5971287034929 : ℚ) / 576460752303423488, (-9757884775961 : ℚ) / 1152921504606846976⟩, ⟨(14759872393451 : ℚ) / 1152921504606846976, (4224678107769 : ℚ) / 288230376151711744⟩], ![⟨(42653094370931 : ℚ) / 576460752303423488, (104237243901295 : ℚ) / 1152921504606846976⟩, ⟨(-800271809542381 : ℚ) / 1152921504606846976, (-795855828821405 : ℚ) / 1152921504606846976⟩, ⟨(-654447927691343 : ℚ) / 1152921504606846976, (-632447391553473 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.N0ReturnTrace.Q0.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
