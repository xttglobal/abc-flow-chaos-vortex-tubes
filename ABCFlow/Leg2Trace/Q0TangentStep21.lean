/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState22
import ABCFlow.Leg2Data.Q0TangentState21
import ABCFlow.Leg2Trace.Q0Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(2642448111029 : ℚ) / 1152921504606846976, (2994082781593 : ℚ) / 1152921504606846976⟩, ⟨(-175114679707 : ℚ) / 576460752303423488, (-156504501179 : ℚ) / 576460752303423488⟩, ⟨(680007570247 : ℚ) / 288230376151711744, (1495363203473 : ℚ) / 576460752303423488⟩], ![⟨(-3917979187583 : ℚ) / 72057594037927936, (-6507129110869 : ℚ) / 144115188075855872⟩, ⟨(-142104381360401 : ℚ) / 288230376151711744, (-540731098330367 : ℚ) / 1152921504606846976⟩, ⟨(-132936429926173 : ℚ) / 288230376151711744, (-505078465242927 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg2Trace.Q0.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
