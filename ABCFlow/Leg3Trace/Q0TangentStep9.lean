/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState10
import ABCFlow.Leg3Data.Q0TangentState9
import ABCFlow.Leg3Trace.Q0Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-3328931251 : ℚ) / 288230376151711744, (39681596251 : ℚ) / 288230376151711744⟩, ⟨(-1359452362635 : ℚ) / 1152921504606846976, (-1209994576251 : ℚ) / 1152921504606846976⟩, ⟨(142524398151 : ℚ) / 144115188075855872, (1181221958121 : ℚ) / 1152921504606846976⟩], ![⟨(-71696273989465 : ℚ) / 288230376151711744, (-260500818394355 : ℚ) / 1152921504606846976⟩, ⟨(-15146748902221 : ℚ) / 72057594037927936, (-52220123640727 : ℚ) / 288230376151711744⟩, ⟨(-202794683573137 : ℚ) / 1152921504606846976, (-86998408580485 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg3Trace.Q0.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
