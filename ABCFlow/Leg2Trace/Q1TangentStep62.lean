/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState63
import ABCFlow.Leg2Data.Q1TangentState62
import ABCFlow.Leg2Trace.Q1Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(634440896645867 : ℚ) / 1152921504606846976, (161505433038721 : ℚ) / 288230376151711744⟩, ⟨(-303597481530087 : ℚ) / 576460752303423488, (-590119543164353 : ℚ) / 1152921504606846976⟩, ⟨(478344015762419 : ℚ) / 1152921504606846976, (493585328015009 : ℚ) / 1152921504606846976⟩], ![⟨(1851477328953521 : ℚ) / 576460752303423488, (1897354029629371 : ℚ) / 576460752303423488⟩, ⟨(-991827758246415 : ℚ) / 288230376151711744, (-1936553617190565 : ℚ) / 576460752303423488⟩, ⟨(3045981741060731 : ℚ) / 1152921504606846976, (3124686051485303 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg2Trace.Q1.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
