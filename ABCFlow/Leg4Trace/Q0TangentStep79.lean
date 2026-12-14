/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState80
import ABCFlow.Leg4Data.Q0TangentState79
import ABCFlow.Leg4Trace.Q0Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(144263173334679 : ℚ) / 1152921504606846976, (79096690027927 : ℚ) / 576460752303423488⟩, ⟨(-208419322098281 : ℚ) / 1152921504606846976, (-6347444821097 : ℚ) / 36028797018963968⟩, ⟨(-176272466986247 : ℚ) / 1152921504606846976, (-18011800403287 : ℚ) / 144115188075855872⟩], ![⟨(510581583369915 : ℚ) / 1152921504606846976, (594636240651099 : ℚ) / 1152921504606846976⟩, ⟨(-959717525611273 : ℚ) / 1152921504606846976, (-456973400590587 : ℚ) / 576460752303423488⟩, ⟨(-189092589233847 : ℚ) / 576460752303423488, (-7361424703923 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg4Trace.Q0.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
