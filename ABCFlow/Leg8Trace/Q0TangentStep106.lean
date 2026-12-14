/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState107
import ABCFlow.Leg8Data.Q0TangentState106
import ABCFlow.Leg8Trace.Q0Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-18791878059611 : ℚ) / 288230376151711744, (-5702015245101 : ℚ) / 144115188075855872⟩, ⟨(-591891953098981 : ℚ) / 1152921504606846976, (-507600329284205 : ℚ) / 1152921504606846976⟩, ⟨(-652301360493579 : ℚ) / 1152921504606846976, (-564913486387829 : ℚ) / 1152921504606846976⟩], ![⟨(-138454440619259 : ℚ) / 1152921504606846976, (-543918885685 : ℚ) / 18014398509481984⟩, ⟨(-504089668523051 : ℚ) / 288230376151711744, (-859895890921061 : ℚ) / 576460752303423488⟩, ⟨(-537006399349683 : ℚ) / 288230376151711744, (-925423444670735 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg8Trace.Q0.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
