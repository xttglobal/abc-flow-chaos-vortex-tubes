/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState146
import ABCFlow.Leg6Data.Q0TangentState145
import ABCFlow.Leg6Trace.Q0Step145

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step145 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step145
  inputBox := box145
  outputBox := box146
  tubeBox := ![![⟨(-66435778539215 : ℚ) / 576460752303423488, (-51530617765103 : ℚ) / 576460752303423488⟩, ⟨(561344473053359 : ℚ) / 1152921504606846976, (19974221371825 : ℚ) / 36028797018963968⟩, ⟨(651658174409123 : ℚ) / 1152921504606846976, (367174742289857 : ℚ) / 576460752303423488⟩], ![⟨(9608557282033 : ℚ) / 144115188075855872, (164483008363861 : ℚ) / 1152921504606846976⟩, ⟨(-884322502100871 : ℚ) / 576460752303423488, (-1569844523149215 : ℚ) / 1152921504606846976⟩, ⟨(-1535886034342249 : ℚ) / 1152921504606846976, (-323357563652403 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step145_accepted : step145.check = true := by
  apply step145.check_of_parts ABCFlow.Leg6Trace.Q0.step145_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
