/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState82
import ABCFlow.Leg6Data.Q2TangentState81
import ABCFlow.Leg6Trace.Q2Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(-21981614215251 : ℚ) / 1152921504606846976, (-9533633225629 : ℚ) / 576460752303423488⟩, ⟨(-30166916692053 : ℚ) / 576460752303423488, (-59083943017139 : ℚ) / 1152921504606846976⟩, ⟨(-37491116238957 : ℚ) / 1152921504606846976, (-3952940797957 : ℚ) / 144115188075855872⟩], ![⟨(-67415537798421 : ℚ) / 576460752303423488, (-103539782819611 : ℚ) / 1152921504606846976⟩, ⟨(-842673512018835 : ℚ) / 1152921504606846976, (-831644029407235 : ℚ) / 1152921504606846976⟩, ⟨(-570751505632019 : ℚ) / 1152921504606846976, (-502446378099985 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg6Trace.Q2.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
