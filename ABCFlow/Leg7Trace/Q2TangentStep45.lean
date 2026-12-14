/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState46
import ABCFlow.Leg7Data.Q2TangentState45
import ABCFlow.Leg7Trace.Q2Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(78561044290883 : ℚ) / 1152921504606846976, (91968442956955 : ℚ) / 1152921504606846976⟩, ⟨(-61304833386875 : ℚ) / 1152921504606846976, (-25456197969363 : ℚ) / 576460752303423488⟩, ⟨(210470402633 : ℚ) / 4503599627370496, (63541038278693 : ℚ) / 1152921504606846976⟩], ![⟨(391580915877075 : ℚ) / 1152921504606846976, (464342814079877 : ℚ) / 1152921504606846976⟩, ⟨(-487916790825895 : ℚ) / 576460752303423488, (-942851071029285 : ℚ) / 1152921504606846976⟩, ⟨(-347943385944309 : ℚ) / 1152921504606846976, (-262931682464683 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg7Trace.Q2.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
