/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState40
import ABCFlow.Leg8Data.Q3TangentState39
import ABCFlow.Leg8Trace.Q3Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(8620268871179 : ℚ) / 288230376151711744, (20067264754365 : ℚ) / 576460752303423488⟩, ⟨(-22581918591491 : ℚ) / 1152921504606846976, (-18607917984543 : ℚ) / 1152921504606846976⟩, ⟨(11833904785785 : ℚ) / 576460752303423488, (27445215605409 : ℚ) / 1152921504606846976⟩], ![⟨(150584166801387 : ℚ) / 1152921504606846976, (180377006217301 : ℚ) / 1152921504606846976⟩, ⟨(-204304038876301 : ℚ) / 288230376151711744, (-812583626646997 : ℚ) / 1152921504606846976⟩, ⟨(-582976712337701 : ℚ) / 1152921504606846976, (-67989194088561 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg8Trace.Q3.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
