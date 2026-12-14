/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState95
import ABCFlow.Leg6Data.Q0TangentState94
import ABCFlow.Leg6Trace.Q0Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-25676482212953 : ℚ) / 1152921504606846976, (-22765302815319 : ℚ) / 1152921504606846976⟩, ⟨(-14229209967621 : ℚ) / 288230376151711744, (-54694992173387 : ℚ) / 1152921504606846976⟩, ⟨(-79691343558349 : ℚ) / 1152921504606846976, (-77428034384737 : ℚ) / 1152921504606846976⟩], ![⟨(31909636274293 : ℚ) / 576460752303423488, (79102999851143 : ℚ) / 1152921504606846976⟩, ⟨(-1067025294588341 : ℚ) / 1152921504606846976, (-1054224436065835 : ℚ) / 1152921504606846976⟩, ⟨(-946680592949599 : ℚ) / 1152921504606846976, (-235134379810071 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg6Trace.Q0.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
