/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState22
import ABCFlow.Leg2Data.Q2TangentState21
import ABCFlow.Leg2Trace.Q2Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(1320824860515 : ℚ) / 576460752303423488, (1496545007501 : ℚ) / 576460752303423488⟩, ⟨(-175080298835 : ℚ) / 576460752303423488, (-78267925881 : ℚ) / 288230376151711744⟩, ⟨(1359536320261 : ℚ) / 576460752303423488, (2989650180361 : ℚ) / 1152921504606846976⟩], ![⟨(-3912532909717 : ℚ) / 72057594037927936, (-51962311283997 : ℚ) / 1152921504606846976⟩, ⟨(-284352305670823 : ℚ) / 576460752303423488, (-540975646609069 : ℚ) / 1152921504606846976⟩, ⟨(-266006315634621 : ℚ) / 576460752303423488, (-505317085393471 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg2Trace.Q2.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
