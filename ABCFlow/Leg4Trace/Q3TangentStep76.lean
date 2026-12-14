/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState77
import ABCFlow.Leg4Data.Q3TangentState76
import ABCFlow.Leg4Trace.Q3Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(184485107224707 : ℚ) / 1152921504606846976, (103481343973517 : ℚ) / 576460752303423488⟩, ⟨(-221750992218821 : ℚ) / 1152921504606846976, (-102949582243463 : ℚ) / 576460752303423488⟩, ⟨(-5060569290861 : ℚ) / 72057594037927936, (-5441503909217 : ℚ) / 144115188075855872⟩], ![⟨(377082363678897 : ℚ) / 576460752303423488, (445907439125675 : ℚ) / 576460752303423488⟩, ⟨(-36437922029841 : ℚ) / 36028797018963968, (-1042263691715433 : ℚ) / 1152921504606846976⟩, ⟨(34134406822747 : ℚ) / 1152921504606846976, (107131902967261 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg4Trace.Q3.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
