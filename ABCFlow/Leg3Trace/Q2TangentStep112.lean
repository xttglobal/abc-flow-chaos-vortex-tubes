/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState113
import ABCFlow.Leg3Data.Q2TangentState112
import ABCFlow.Leg3Trace.Q2Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(43026701227133 : ℚ) / 1152921504606846976, (7374256939231 : ℚ) / 144115188075855872⟩, ⟨(-214471000744311 : ℚ) / 1152921504606846976, (-88306157454563 : ℚ) / 576460752303423488⟩, ⟨(-289959507507551 : ℚ) / 1152921504606846976, (-262920398281281 : ℚ) / 1152921504606846976⟩], ![⟨(71280804711551 : ℚ) / 288230376151711744, (354483158638119 : ℚ) / 1152921504606846976⟩, ⟨(-864556428496391 : ℚ) / 1152921504606846976, (-693938426598941 : ℚ) / 1152921504606846976⟩, ⟨(-299102221949617 : ℚ) / 288230376151711744, (-1089870644118115 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg3Trace.Q2.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
