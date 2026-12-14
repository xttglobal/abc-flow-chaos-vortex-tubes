/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState40
import ABCFlow.Leg4Data.Q3TangentState39
import ABCFlow.Leg4Trace.Q3Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(26604352128951 : ℚ) / 1152921504606846976, (30973938906221 : ℚ) / 1152921504606846976⟩, ⟨(-17459294399003 : ℚ) / 1152921504606846976, (-14389874567253 : ℚ) / 1152921504606846976⟩, ⟨(9154514928805 : ℚ) / 576460752303423488, (21247724388491 : ℚ) / 1152921504606846976⟩], ![⟨(119354317269085 : ℚ) / 1152921504606846976, (71883960970491 : ℚ) / 576460752303423488⟩, ⟨(-392981269412907 : ℚ) / 576460752303423488, (-783701090100491 : ℚ) / 1152921504606846976⟩, ⟨(-596519689822609 : ℚ) / 1152921504606846976, (-561262991812889 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg4Trace.Q3.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
