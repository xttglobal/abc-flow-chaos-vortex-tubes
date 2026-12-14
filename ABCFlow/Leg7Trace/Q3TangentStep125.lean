/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState126
import ABCFlow.Leg7Data.Q3TangentState125
import ABCFlow.Leg7Trace.Q3Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(455522005031503 : ℚ) / 1152921504606846976, (16943256609353 : ℚ) / 36028797018963968⟩, ⟨(75449476616277 : ℚ) / 288230376151711744, (389694675616667 : ℚ) / 1152921504606846976⟩, ⟨(-79039395117331 : ℚ) / 144115188075855872, (-272960032646895 : ℚ) / 576460752303423488⟩], ![⟨(978126592191567 : ℚ) / 576460752303423488, (1181419552800161 : ℚ) / 576460752303423488⟩, ⟨(1398317362007553 : ℚ) / 1152921504606846976, (1803546855853981 : ℚ) / 1152921504606846976⟩, ⟨(-685550355928733 : ℚ) / 288230376151711744, (-1158254420072239 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg7Trace.Q3.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
