/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState29
import ABCFlow.Leg4Data.Q0TangentState28
import ABCFlow.Leg4Trace.Q0Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(5616171568783 : ℚ) / 1152921504606846976, (6412180031203 : ℚ) / 1152921504606846976⟩, ⟨(-1690712120637 : ℚ) / 1152921504606846976, (-41146042539 : ℚ) / 36028797018963968⟩, ⟨(4734845210037 : ℚ) / 1152921504606846976, (2630427638255 : ℚ) / 576460752303423488⟩], ![⟨(-9913427399621 : ℚ) / 1152921504606846976, (-337033894613 : ℚ) / 144115188075855872⟩, ⟨(-728659112691887 : ℚ) / 1152921504606846976, (-708382596314703 : ℚ) / 1152921504606846976⟩, ⟨(-339226299823337 : ℚ) / 576460752303423488, (-661457191458033 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg4Trace.Q0.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
