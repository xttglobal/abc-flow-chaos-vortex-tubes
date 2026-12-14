/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState63
import ABCFlow.Leg3Data.Q2TangentState62
import ABCFlow.Leg3Trace.Q2Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(601853716340685 : ℚ) / 1152921504606846976, (38354946806295 : ℚ) / 72057594037927936⟩, ⟨(-577009745835345 : ℚ) / 1152921504606846976, (-279491234203237 : ℚ) / 576460752303423488⟩, ⟨(57084677599579 : ℚ) / 144115188075855872, (117327879393441 : ℚ) / 288230376151711744⟩], ![⟨(1862140782122803 : ℚ) / 576460752303423488, (3803079650035051 : ℚ) / 1152921504606846976⟩, ⟨(-3983969112620383 : ℚ) / 1152921504606846976, (-969257619847933 : ℚ) / 288230376151711744⟩, ⟨(190972227446941 : ℚ) / 72057594037927936, (1573015881948009 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg3Trace.Q2.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
