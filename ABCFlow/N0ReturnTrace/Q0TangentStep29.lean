/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState30
import ABCFlow.N0ReturnData.Q0TangentState29
import ABCFlow.N0ReturnTrace.Q0Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(7859956701607 : ℚ) / 1152921504606846976, (8990297069027 : ℚ) / 1152921504606846976⟩, ⟨(-2628017204973 : ℚ) / 1152921504606846976, (-2060143208525 : ℚ) / 1152921504606846976⟩, ⟨(6457138161853 : ℚ) / 1152921504606846976, (3595477820879 : ℚ) / 576460752303423488⟩], ![⟨(2070442637261 : ℚ) / 576460752303423488, (12749463277553 : ℚ) / 1152921504606846976⟩, ⟨(-747601205041537 : ℚ) / 1152921504606846976, (-728827403880609 : ℚ) / 1152921504606846976⟩, ⟨(-683444453918709 : ℚ) / 1152921504606846976, (-167452997338635 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.N0ReturnTrace.Q0.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
