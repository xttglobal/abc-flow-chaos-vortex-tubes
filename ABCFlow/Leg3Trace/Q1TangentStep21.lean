/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState22
import ABCFlow.Leg3Data.Q1TangentState21
import ABCFlow.Leg3Trace.Q1Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(2459580083761 : ℚ) / 1152921504606846976, (348358552775 : ℚ) / 144115188075855872⟩, ⟨(-326722442243 : ℚ) / 1152921504606846976, (-18255688859 : ℚ) / 72057594037927936⟩, ⟨(2531115127029 : ℚ) / 1152921504606846976, (2783053491593 : ℚ) / 1152921504606846976⟩], ![⟨(-15714832093221 : ℚ) / 288230376151711744, (-13063124176479 : ℚ) / 288230376151711744⟩, ⟨(-568531566328347 : ℚ) / 1152921504606846976, (-270414134954453 : ℚ) / 576460752303423488⟩, ⟨(-532119642681701 : ℚ) / 1152921504606846976, (-505418456981301 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg3Trace.Q1.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
