/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState78
import ABCFlow.Leg2Data.Q3TangentState77
import ABCFlow.Leg2Trace.Q3Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(148105838871245 : ℚ) / 1152921504606846976, (163189525857959 : ℚ) / 1152921504606846976⟩, ⟨(-199060656309079 : ℚ) / 1152921504606846976, (-195656769298059 : ℚ) / 1152921504606846976⟩, ⟨(-19276107471869 : ℚ) / 144115188075855872, (-30640240532595 : ℚ) / 288230376151711744⟩], ![⟨(592254628520225 : ℚ) / 1152921504606846976, (345618316144171 : ℚ) / 576460752303423488⟩, ⟨(-1062160339487239 : ℚ) / 1152921504606846976, (-250117319338637 : ℚ) / 288230376151711744⟩, ⟨(-169664620213873 : ℚ) / 576460752303423488, (-91075990729821 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg2Trace.Q3.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
