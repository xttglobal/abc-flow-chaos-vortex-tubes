/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState90
import ABCFlow.Leg6Data.Q3TangentState89
import ABCFlow.Leg6Trace.Q3Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-7960246225463 : ℚ) / 576460752303423488, (-7553600295819 : ℚ) / 576460752303423488⟩, ⟨(-30355505387117 : ℚ) / 576460752303423488, (-60427028466429 : ℚ) / 1152921504606846976⟩, ⟨(-34005217970613 : ℚ) / 576460752303423488, (-64841429086577 : ℚ) / 1152921504606846976⟩], ![⟨(526480955091 : ℚ) / 144115188075855872, (16297153110753 : ℚ) / 1152921504606846976⟩, ⟨(-62649739234169 : ℚ) / 72057594037927936, (-122432126349343 : ℚ) / 144115188075855872⟩, ⟨(-906706770300937 : ℚ) / 1152921504606846976, (-437504252459923 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg6Trace.Q3.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
