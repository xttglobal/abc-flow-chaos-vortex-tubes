/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState57
import ABCFlow.Leg8Data.Q1TangentState56
import ABCFlow.Leg8Trace.Q1Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(469570488264101 : ℚ) / 1152921504606846976, (66661801126139 : ℚ) / 144115188075855872⟩, ⟨(-460177881127419 : ℚ) / 1152921504606846976, (-49758671831107 : ℚ) / 144115188075855872⟩, ⟨(358345901067035 : ℚ) / 1152921504606846976, (102323186702707 : ℚ) / 288230376151711744⟩], ![⟨(150643567437887 : ℚ) / 72057594037927936, (2749701878099983 : ℚ) / 1152921504606846976⟩, ⟨(-2816258637558875 : ℚ) / 1152921504606846976, (-311391499783109 : ℚ) / 144115188075855872⟩, ⟨(434589902176657 : ℚ) / 288230376151711744, (2057808933725429 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg8Trace.Q1.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
