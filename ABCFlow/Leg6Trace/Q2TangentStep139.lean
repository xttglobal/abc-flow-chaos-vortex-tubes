/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState140
import ABCFlow.Leg6Data.Q2TangentState139
import ABCFlow.Leg6Trace.Q2Step139

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step139 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step139
  inputBox := box139
  outputBox := box140
  tubeBox := ![![⟨(-254169363400765 : ℚ) / 1152921504606846976, (-115885976402953 : ℚ) / 576460752303423488⟩, ⟨(168005753875379 : ℚ) / 576460752303423488, (353728123281823 : ℚ) / 1152921504606846976⟩, ⟨(295797358169859 : ℚ) / 1152921504606846976, (10935614262835 : ℚ) / 36028797018963968⟩], ![⟨(254258493120593 : ℚ) / 576460752303423488, (311443719610479 : ℚ) / 576460752303423488⟩, ⟨(-627019171147871 : ℚ) / 576460752303423488, (-599058567532615 : ℚ) / 576460752303423488⟩, ⟨(-59767763595925 : ℚ) / 144115188075855872, (-292501399836871 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step139_accepted : step139.check = true := by
  apply step139.check_of_parts ABCFlow.Leg6Trace.Q2.step139_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
