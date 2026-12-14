/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState86
import ABCFlow.Leg8Data.Q1TangentState85
import ABCFlow.Leg8Trace.Q1Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(53625931160379 : ℚ) / 1152921504606846976, (74768209757771 : ℚ) / 1152921504606846976⟩, ⟨(-455519923493769 : ℚ) / 1152921504606846976, (-401404309890807 : ℚ) / 1152921504606846976⟩, ⟨(-511251770692107 : ℚ) / 1152921504606846976, (-455126450006717 : ℚ) / 1152921504606846976⟩], ![⟨(101056889460419 : ℚ) / 1152921504606846976, (44183930698499 : ℚ) / 288230376151711744⟩, ⟨(-204387832945703 : ℚ) / 144115188075855872, (-727687629078443 : ℚ) / 576460752303423488⟩, ⟨(-786587808881527 : ℚ) / 576460752303423488, (-683723785402825 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg8Trace.Q1.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
