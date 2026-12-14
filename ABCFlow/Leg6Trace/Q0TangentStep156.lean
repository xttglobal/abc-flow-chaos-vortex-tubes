/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState157
import ABCFlow.Leg6Data.Q0TangentState156
import ABCFlow.Leg6Trace.Q0Step156

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step156 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step156
  inputBox := box156
  outputBox := box157
  tubeBox := ![![⟨(349501555608355 : ℚ) / 1152921504606846976, (196778833681171 : ℚ) / 576460752303423488⟩, ⟨(1874872459822905 : ℚ) / 1152921504606846976, (1992685423626727 : ℚ) / 1152921504606846976⟩, ⟨(1944234771078863 : ℚ) / 1152921504606846976, (516986128179969 : ℚ) / 288230376151711744⟩], ![⟨(-934876100644985 : ℚ) / 1152921504606846976, (-422535563903065 : ℚ) / 576460752303423488⟩, ⟨(-2496744231647709 : ℚ) / 576460752303423488, (-4639898738949297 : ℚ) / 1152921504606846976⟩, ⟨(-152989196084967 : ℚ) / 36028797018963968, (-2257084991618835 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step156_accepted : step156.check = true := by
  apply step156.check_of_parts ABCFlow.Leg6Trace.Q0.step156_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
