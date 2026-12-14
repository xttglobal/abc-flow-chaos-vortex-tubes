/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState124
import ABCFlow.Leg7Data.Q1TangentState123
import ABCFlow.Leg7Trace.Q1Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(336545897878263 : ℚ) / 1152921504606846976, (201266538569723 : ℚ) / 576460752303423488⟩, ⟨(170733621436519 : ℚ) / 1152921504606846976, (243101273859781 : ℚ) / 1152921504606846976⟩, ⟨(-249437916896763 : ℚ) / 576460752303423488, (-434741980217877 : ℚ) / 1152921504606846976⟩], ![⟨(360065478421353 : ℚ) / 288230376151711744, (872522415836115 : ℚ) / 576460752303423488⟩, ⟨(416692715918327 : ℚ) / 576460752303423488, (1158827415996167 : ℚ) / 1152921504606846976⟩, ⟨(-1059403459577501 : ℚ) / 576460752303423488, (-899668402569593 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg7Trace.Q1.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
