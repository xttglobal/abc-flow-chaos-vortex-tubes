/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState84
import ABCFlow.Leg6Data.Q0TangentState83
import ABCFlow.Leg6Trace.Q0Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(-17798151667141 : ℚ) / 1152921504606846976, (-499593327515 : ℚ) / 36028797018963968⟩, ⟨(-59214771521857 : ℚ) / 1152921504606846976, (-58890072640921 : ℚ) / 1152921504606846976⟩, ⟨(-1466124807223 : ℚ) / 36028797018963968, (-5246854558283 : ℚ) / 144115188075855872⟩], ![⟨(-42468842213495 : ℚ) / 576460752303423488, (-3883093401803 : ℚ) / 72057594037927936⟩, ⟨(-872755895625029 : ℚ) / 1152921504606846976, (-853946835429973 : ℚ) / 1152921504606846976⟩, ⟨(-340490724890019 : ℚ) / 576460752303423488, (-155763234941965 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg6Trace.Q0.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
