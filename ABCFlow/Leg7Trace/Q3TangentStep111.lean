/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState112
import ABCFlow.Leg7Data.Q3TangentState111
import ABCFlow.Leg7Trace.Q3Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(16632917146951 : ℚ) / 1152921504606846976, (39353857165541 : ℚ) / 1152921504606846976⟩, ⟨(-370656288695701 : ℚ) / 1152921504606846976, (-39065361619039 : ℚ) / 144115188075855872⟩, ⟨(-441877362441657 : ℚ) / 1152921504606846976, (-389603499875835 : ℚ) / 1152921504606846976⟩], ![⟨(11625860184739 : ℚ) / 72057594037927936, (134793156286163 : ℚ) / 576460752303423488⟩, ⟨(-334197515798367 : ℚ) / 288230376151711744, (-555843700810569 : ℚ) / 576460752303423488⟩, ⟨(-391641039840873 : ℚ) / 288230376151711744, (-1379292048067527 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg7Trace.Q3.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
