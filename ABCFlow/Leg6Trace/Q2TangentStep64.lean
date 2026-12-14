/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState65
import ABCFlow.Leg6Data.Q2TangentState64
import ABCFlow.Leg6Trace.Q2Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(-63919134207051 : ℚ) / 576460752303423488, (-3698489040891 : ℚ) / 36028797018963968⟩, ⟨(-158118317166883 : ℚ) / 1152921504606846976, (-18659684583297 : ℚ) / 144115188075855872⟩, ⟨(114356345308613 : ℚ) / 1152921504606846976, (119661641555521 : ℚ) / 1152921504606846976⟩], ![⟨(-1123729727366455 : ℚ) / 1152921504606846976, (-1029308293804549 : ℚ) / 1152921504606846976⟩, ⟨(-1587595014809005 : ℚ) / 1152921504606846976, (-186199084263649 : ℚ) / 144115188075855872⟩, ⟨(578334334395855 : ℚ) / 576460752303423488, (37288612655947 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg6Trace.Q2.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
