/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState83
import ABCFlow.Leg2Data.Q3TangentState82
import ABCFlow.Leg2Trace.Q3Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(92271917192273 : ℚ) / 1152921504606846976, (52548282788183 : ℚ) / 576460752303423488⟩, ⟨(-279887286192879 : ℚ) / 1152921504606846976, (-63175168775661 : ℚ) / 288230376151711744⟩, ⟨(-316415458879473 : ℚ) / 1152921504606846976, (-139919245532631 : ℚ) / 576460752303423488⟩], ![⟨(146163862428125 : ℚ) / 576460752303423488, (88796827788589 : ℚ) / 288230376151711744⟩, ⟨(-1218412056426127 : ℚ) / 1152921504606846976, (-1123664080075571 : ℚ) / 1152921504606846976⟩, ⟨(-1050634265268697 : ℚ) / 1152921504606846976, (-891290452305315 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg2Trace.Q3.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
