/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState10
import ABCFlow.Leg4Data.Q1TangentState9
import ABCFlow.Leg4Trace.Q1Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-7384267419 : ℚ) / 576460752303423488, (147280061687 : ℚ) / 1152921504606846976⟩, ⟨(-1280135463397 : ℚ) / 1152921504606846976, (-1139983065251 : ℚ) / 1152921504606846976⟩, ⟨(1069684163311 : ℚ) / 1152921504606846976, (1107961872895 : ℚ) / 1152921504606846976⟩], ![⟨(-286756347486003 : ℚ) / 1152921504606846976, (-260596489554735 : ℚ) / 1152921504606846976⟩, ⟨(-120759319295035 : ℚ) / 576460752303423488, (-207946598652969 : ℚ) / 1152921504606846976⟩, ⟨(-25468875974903 : ℚ) / 144115188075855872, (-174918998424603 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg4Trace.Q1.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
