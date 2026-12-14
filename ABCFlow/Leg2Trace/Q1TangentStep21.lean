/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState22
import ABCFlow.Leg2Data.Q1TangentState21
import ABCFlow.Leg2Trace.Q1Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(165128060013 : ℚ) / 72057594037927936, (46774788307 : ℚ) / 18014398509481984⟩, ⟨(-43774367683 : ℚ) / 144115188075855872, (-78260079975 : ℚ) / 288230376151711744⟩, ⟨(2719551514465 : ℚ) / 1152921504606846976, (747547087875 : ℚ) / 288230376151711744⟩], ![⟨(-62644105740411 : ℚ) / 1152921504606846976, (-52009682170005 : ℚ) / 1152921504606846976⟩, ⟨(-568561049923635 : ℚ) / 1152921504606846976, (-270426679109581 : ℚ) / 576460752303423488⟩, ⟨(-265939581269535 : ℚ) / 576460752303423488, (-505197765990187 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg2Trace.Q1.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
