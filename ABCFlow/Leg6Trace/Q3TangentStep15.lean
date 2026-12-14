/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState16
import ABCFlow.Leg6Data.Q3TangentState15
import ABCFlow.Leg6Trace.Q3Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(-69876581893 : ℚ) / 4503599627370496, (-17493912864191 : ℚ) / 1152921504606846976⟩, ⟨(-4849554107641 : ℚ) / 288230376151711744, (-18148866980405 : ℚ) / 1152921504606846976⟩, ⟨(-222374147721 : ℚ) / 1152921504606846976, (35672464609 : ℚ) / 144115188075855872⟩], ![⟨(-114801094072197 : ℚ) / 1152921504606846976, (-50051958091739 : ℚ) / 576460752303423488⟩, ⟨(221827010268311 : ℚ) / 1152921504606846976, (31106614163327 : ℚ) / 144115188075855872⟩, ⟨(293081693805511 : ℚ) / 1152921504606846976, (333318631777753 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg6Trace.Q3.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
