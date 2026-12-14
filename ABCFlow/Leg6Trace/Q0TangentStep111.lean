/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState112
import ABCFlow.Leg6Data.Q0TangentState111
import ABCFlow.Leg6Trace.Q0Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(-316798790807039 : ℚ) / 1152921504606846976, (-270085557577397 : ℚ) / 1152921504606846976⟩, ⟨(161768770252385 : ℚ) / 1152921504606846976, (203716915819187 : ℚ) / 1152921504606846976⟩, ⟨(-257362135873275 : ℚ) / 1152921504606846976, (-28070559610153 : ℚ) / 144115188075855872⟩], ![⟨(287015552580543 : ℚ) / 288230376151711744, (1360501065455417 : ℚ) / 1152921504606846976⟩, ⟨(-1723340428646547 : ℚ) / 1152921504606846976, (-1559604242411917 : ℚ) / 1152921504606846976⟩, ⟨(331367533589401 : ℚ) / 1152921504606846976, (549576300911917 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg6Trace.Q0.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
