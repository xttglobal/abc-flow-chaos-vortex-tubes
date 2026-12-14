/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState172
import ABCFlow.Leg6Data.Q3TangentState171
import ABCFlow.Leg6Trace.Q3Step171

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step171 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step171
  inputBox := box171
  outputBox := box172
  tubeBox := ![![⟨(-3160752705499 : ℚ) / 72057594037927936, (-4756827780833 : ℚ) / 288230376151711744⟩, ⟨(434596775348789 : ℚ) / 1152921504606846976, (129228927282339 : ℚ) / 288230376151711744⟩, ⟨(130761471190207 : ℚ) / 288230376151711744, (599882542435585 : ℚ) / 1152921504606846976⟩], ![⟨(264126137626957 : ℚ) / 1152921504606846976, (350979894289019 : ℚ) / 1152921504606846976⟩, ⟨(-339101780357717 : ℚ) / 288230376151711744, (-279017269531425 : ℚ) / 288230376151711744⟩, ⟨(-1451633833401679 : ℚ) / 1152921504606846976, (-77904439216739 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step171_accepted : step171.check = true := by
  apply step171.check_of_parts ABCFlow.Leg6Trace.Q3.step171_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
