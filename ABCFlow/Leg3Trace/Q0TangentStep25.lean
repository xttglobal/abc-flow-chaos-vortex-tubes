/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState26
import ABCFlow.Leg3Data.Q0TangentState25
import ABCFlow.Leg3Trace.Q0Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(4055522644035 : ℚ) / 1152921504606846976, (4606346838055 : ℚ) / 1152921504606846976⟩, ⟨(-103355588579 : ℚ) / 144115188075855872, (-635199042229 : ℚ) / 1152921504606846976⟩, ⟨(465224001801 : ℚ) / 144115188075855872, (4110985864015 : ℚ) / 1152921504606846976⟩], ![⟨(-27684456998841 : ℚ) / 1152921504606846976, (-19645449161633 : ℚ) / 1152921504606846976⟩, ⟨(-5234431084285 : ℚ) / 9007199254740992, (-644768691245247 : ℚ) / 1152921504606846976⟩, ⟨(-156269299781525 : ℚ) / 288230376151711744, (-602174022340527 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg3Trace.Q0.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
