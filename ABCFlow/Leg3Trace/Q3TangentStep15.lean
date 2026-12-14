/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState16
import ABCFlow.Leg3Data.Q3TangentState15
import ABCFlow.Leg3Trace.Q3Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1055028431543 : ℚ) / 1152921504606846976, (623859221511 : ℚ) / 576460752303423488⟩, ⟨(-141746562667 : ℚ) / 288230376151711744, (-7182982101 : ℚ) / 18014398509481984⟩, ⟨(1512291345565 : ℚ) / 1152921504606846976, (1629955917817 : ℚ) / 1152921504606846976⟩], ![⟨(-146417217662543 : ℚ) / 1152921504606846976, (-126743823413129 : ℚ) / 1152921504606846976⟩, ⟨(-404295051098915 : ℚ) / 1152921504606846976, (-377455207233123 : ℚ) / 1152921504606846976⟩, ⟨(-185550256201929 : ℚ) / 576460752303423488, (-343427503591687 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg3Trace.Q3.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
