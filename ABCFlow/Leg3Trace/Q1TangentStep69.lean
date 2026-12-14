/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState70
import ABCFlow.Leg3Data.Q1TangentState69
import ABCFlow.Leg3Trace.Q1Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(78797324695853 : ℚ) / 288230376151711744, (180906393967473 : ℚ) / 576460752303423488⟩, ⟨(-87662688990179 : ℚ) / 288230376151711744, (-153157045287363 : ℚ) / 576460752303423488⟩, ⟨(138038317721951 : ℚ) / 1152921504606846976, (95537237580707 : ℚ) / 576460752303423488⟩], ![⟨(1771548586551815 : ℚ) / 1152921504606846976, (522275140421501 : ℚ) / 288230376151711744⟩, ⟨(-2351333670304617 : ℚ) / 1152921504606846976, (-2031919132964753 : ℚ) / 1152921504606846976⟩, ⟨(1233676703696031 : ℚ) / 1152921504606846976, (775893874486525 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg3Trace.Q1.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
