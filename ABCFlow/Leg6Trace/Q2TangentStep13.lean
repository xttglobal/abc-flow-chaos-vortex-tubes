/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState14
import ABCFlow.Leg6Data.Q2TangentState13
import ABCFlow.Leg6Trace.Q2Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(-17196858869051 : ℚ) / 1152921504606846976, (-8342407387509 : ℚ) / 576460752303423488⟩, ⟨(-4236799021677 : ℚ) / 288230376151711744, (-15778656751089 : ℚ) / 1152921504606846976⟩, ⟨(338896899235 : ℚ) / 576460752303423488, (978674807837 : ℚ) / 1152921504606846976⟩], ![⟨(-86713085148737 : ℚ) / 1152921504606846976, (-18630930752905 : ℚ) / 288230376151711744⟩, ⟨(179880920401121 : ℚ) / 1152921504606846976, (99524808373135 : ℚ) / 576460752303423488⟩, ⟨(113163329236833 : ℚ) / 576460752303423488, (257645949278387 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg6Trace.Q2.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
