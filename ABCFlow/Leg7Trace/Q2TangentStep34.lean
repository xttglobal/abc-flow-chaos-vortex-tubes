/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState35
import ABCFlow.Leg7Data.Q2TangentState34
import ABCFlow.Leg7Trace.Q2Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(3796704170253 : ℚ) / 288230376151711744, (17502017342741 : ℚ) / 1152921504606846976⟩, ⟨(-7394465160009 : ℚ) / 1152921504606846976, (-5994541359439 : ℚ) / 1152921504606846976⟩, ⟨(11090170439883 : ℚ) / 1152921504606846976, (12544837084779 : ℚ) / 1152921504606846976⟩], ![⟨(25547528292885 : ℚ) / 576460752303423488, (64557744802375 : ℚ) / 1152921504606846976⟩, ⟨(-865481076603945 : ℚ) / 1152921504606846976, (-853891244092733 : ℚ) / 1152921504606846976⟩, ⟨(-378923416612273 : ℚ) / 576460752303423488, (-750811555616313 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg7Trace.Q2.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
