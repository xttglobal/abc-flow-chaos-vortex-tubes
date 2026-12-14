/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState90
import ABCFlow.Leg4Data.Q2TangentState89
import ABCFlow.Leg4Trace.Q2Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-1488540508223 : ℚ) / 576460752303423488, (11009813917187 : ℚ) / 576460752303423488⟩, ⟨(-286490776348185 : ℚ) / 576460752303423488, (-250888142278889 : ℚ) / 576460752303423488⟩, ⟨(-620526275255645 : ℚ) / 1152921504606846976, (-69024335047151 : ℚ) / 144115188075855872⟩], ![⟨(-18403053147649 : ℚ) / 288230376151711744, (5672574339987 : ℚ) / 576460752303423488⟩, ⟨(-1025122816294147 : ℚ) / 576460752303423488, (-1798995340675587 : ℚ) / 1152921504606846976⟩, ⟨(-2028033396292511 : ℚ) / 1152921504606846976, (-1772837156337011 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg4Trace.Q2.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
