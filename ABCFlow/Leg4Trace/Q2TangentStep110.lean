/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState111
import ABCFlow.Leg4Data.Q2TangentState110
import ABCFlow.Leg4Trace.Q2Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-7785778912423 : ℚ) / 576460752303423488, (3669743430609 : ℚ) / 576460752303423488⟩, ⟨(-6613691126989 : ℚ) / 18014398509481984, (-359971301355113 : ℚ) / 1152921504606846976⟩, ⟨(-483220068067891 : ℚ) / 1152921504606846976, (-421757998906905 : ℚ) / 1152921504606846976⟩], ![⟨(21594833109161 : ℚ) / 576460752303423488, (62421586266049 : ℚ) / 576460752303423488⟩, ⟨(-185037601755313 : ℚ) / 144115188075855872, (-1245861300301559 : ℚ) / 1152921504606846976⟩, ⟨(-1653621508204651 : ℚ) / 1152921504606846976, (-1436604902486929 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg4Trace.Q2.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
