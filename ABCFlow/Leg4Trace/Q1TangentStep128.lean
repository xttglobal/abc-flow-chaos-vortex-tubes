/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState129
import ABCFlow.Leg4Data.Q1TangentState128
import ABCFlow.Leg4Trace.Q1Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(302791388368879 : ℚ) / 576460752303423488, (638793573369509 : ℚ) / 1152921504606846976⟩, ⟨(468824337929231 : ℚ) / 1152921504606846976, (249703760797475 : ℚ) / 576460752303423488⟩, ⟨(-90137836010579 : ℚ) / 144115188075855872, (-687506799369383 : ℚ) / 1152921504606846976⟩], ![⟨(1229647451982845 : ℚ) / 576460752303423488, (2635916601512923 : ℚ) / 1152921504606846976⟩, ⟨(124330045851899 : ℚ) / 72057594037927936, (2147789834908191 : ℚ) / 1152921504606846976⟩, ⟨(-46677413388239 : ℚ) / 18014398509481984, (-2802154068558009 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg4Trace.Q1.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
