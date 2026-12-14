/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState54
import ABCFlow.Leg2Data.Q1TangentState53
import ABCFlow.Leg2Trace.Q1Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(269474232744849 : ℚ) / 1152921504606846976, (78228141446695 : ℚ) / 288230376151711744⟩, ⟨(-128030117811155 : ℚ) / 576460752303423488, (-54053183967345 : ℚ) / 288230376151711744⟩, ⟨(100689913544519 : ℚ) / 576460752303423488, (235802346311245 : ℚ) / 1152921504606846976⟩], ![⟨(1563572597512883 : ℚ) / 1152921504606846976, (913108965782391 : ℚ) / 576460752303423488⟩, ⟨(-1951151826224495 : ℚ) / 1152921504606846976, (-1720660687428055 : ℚ) / 1152921504606846976⟩, ⟨(938035588773305 : ℚ) / 1152921504606846976, (594114896255539 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg2Trace.Q1.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
