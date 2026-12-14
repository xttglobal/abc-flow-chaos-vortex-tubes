/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState31
import ABCFlow.Leg2Data.Q3TangentState30
import ABCFlow.Leg2Trace.Q3Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(8355498791141 : ℚ) / 1152921504606846976, (9575325645533 : ℚ) / 1152921504606846976⟩, ⟨(-3086796025135 : ℚ) / 1152921504606846976, (-609713729687 : ℚ) / 288230376151711744⟩, ⟨(417767004229 : ℚ) / 72057594037927936, (7466180998473 : ℚ) / 1152921504606846976⟩], ![⟨(3218190197155 : ℚ) / 288230376151711744, (5540600283507 : ℚ) / 288230376151711744⟩, ⟨(-762556554149223 : ℚ) / 1152921504606846976, (-745841155819545 : ℚ) / 1152921504606846976⟩, ⟨(-690709260435639 : ℚ) / 1152921504606846976, (-680270627657331 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg2Trace.Q3.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
