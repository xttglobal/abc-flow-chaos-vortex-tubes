/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState181
import ABCFlow.Leg6Data.Q1TangentState180
import ABCFlow.Leg6Trace.Q1Step180

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step180 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step180
  inputBox := box180
  outputBox := box181
  tubeBox := ![![⟨(-321771509244379 : ℚ) / 1152921504606846976, (-4041272595247 : ℚ) / 18014398509481984⟩, ⟨(-30145048347541 : ℚ) / 576460752303423488, (13594727065433 : ℚ) / 1152921504606846976⟩, ⟨(209229778615289 : ℚ) / 576460752303423488, (468177866473165 : ℚ) / 1152921504606846976⟩], ![⟨(871452735850829 : ℚ) / 1152921504606846976, (276059703599055 : ℚ) / 288230376151711744⟩, ⟨(18357917845167 : ℚ) / 288230376151711744, (40754778336719 : ℚ) / 144115188075855872⟩, ⟨(-693749895219093 : ℚ) / 576460752303423488, (-1162326750252423 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step180_accepted : step180.check = true := by
  apply step180.check_of_parts ABCFlow.Leg6Trace.Q1.step180_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
