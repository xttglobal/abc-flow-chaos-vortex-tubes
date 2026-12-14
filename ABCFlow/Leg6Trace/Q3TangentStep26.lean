/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState27
import ABCFlow.Leg6Data.Q3TangentState26
import ABCFlow.Leg6Trace.Q3Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(-1946755013787 : ℚ) / 288230376151711744, (-5019952719879 : ℚ) / 1152921504606846976⟩, ⟨(-39233663406675 : ℚ) / 1152921504606846976, (-18496004077989 : ℚ) / 576460752303423488⟩, ⟨(-8524955732363 : ℚ) / 576460752303423488, (-14831265973665 : ℚ) / 1152921504606846976⟩], ![⟨(-155457807342547 : ℚ) / 576460752303423488, (-37101371849583 : ℚ) / 144115188075855872⟩, ⟨(890948450017287 : ℚ) / 1152921504606846976, (493601875420333 : ℚ) / 576460752303423488⟩, ⟨(1104040370909541 : ℚ) / 1152921504606846976, (1208198125222947 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg6Trace.Q3.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
