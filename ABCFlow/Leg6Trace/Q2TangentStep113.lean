/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState114
import ABCFlow.Leg6Data.Q2TangentState113
import ABCFlow.Leg6Trace.Q2Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(-13404047994415 : ℚ) / 36028797018963968, (-367154383888633 : ℚ) / 1152921504606846976⟩, ⟨(249340456900159 : ℚ) / 1152921504606846976, (306010465675777 : ℚ) / 1152921504606846976⟩, ⟨(-169101261467397 : ℚ) / 576460752303423488, (-293230525713067 : ℚ) / 1152921504606846976⟩], ![⟨(1585072815810517 : ℚ) / 1152921504606846976, (1869036159200277 : ℚ) / 1152921504606846976⟩, ⟨(-1072216435389489 : ℚ) / 576460752303423488, (-1904875724731411 : ℚ) / 1152921504606846976⟩, ⟨(194204596482407 : ℚ) / 288230376151711744, (528475423597807 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg6Trace.Q2.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
