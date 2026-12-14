/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState42
import ABCFlow.Leg4Data.Q0TangentState41
import ABCFlow.Leg4Trace.Q0Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(2257645973939 : ℚ) / 72057594037927936, (42167223210545 : ℚ) / 1152921504606846976⟩, ⟨(-25575246061637 : ℚ) / 1152921504606846976, (-21153716596353 : ℚ) / 1152921504606846976⟩, ⟨(24764790500047 : ℚ) / 1152921504606846976, (28959865748923 : ℚ) / 1152921504606846976⟩], ![⟨(169510387317987 : ℚ) / 1152921504606846976, (202691420496403 : ℚ) / 1152921504606846976⟩, ⟨(-98270424800841 : ℚ) / 144115188075855872, (-391035191105107 : ℚ) / 576460752303423488⟩, ⟨(-32519686112755 : ℚ) / 72057594037927936, (-236788344450609 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg4Trace.Q0.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
