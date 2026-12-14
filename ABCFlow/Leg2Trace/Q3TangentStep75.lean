/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState76
import ABCFlow.Leg2Data.Q3TangentState75
import ABCFlow.Leg2Trace.Q3Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(21816388163479 : ℚ) / 144115188075855872, (97508274018863 : ℚ) / 576460752303423488⟩, ⟨(-104846910430889 : ℚ) / 576460752303423488, (-196446105146947 : ℚ) / 1152921504606846976⟩, ⟨(-23317561934205 : ℚ) / 288230376151711744, (-29102791809933 : ℚ) / 576460752303423488⟩], ![⟨(760522812176453 : ℚ) / 1152921504606846976, (448046532052657 : ℚ) / 576460752303423488⟩, ⟨(-74990475495375 : ℚ) / 72057594037927936, (-541553980421699 : ℚ) / 576460752303423488⟩, ⟨(-10837967157627 : ℚ) / 288230376151711744, (138866646865257 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg2Trace.Q3.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
