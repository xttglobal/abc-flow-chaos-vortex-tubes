/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState115
import ABCFlow.Leg3Data.Q3TangentState114
import ABCFlow.Leg3Trace.Q3Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(72001187179289 : ℚ) / 1152921504606846976, (44638347373037 : ℚ) / 576460752303423488⟩, ⟨(-74694048282409 : ℚ) / 576460752303423488, (-57479236352227 : ℚ) / 576460752303423488⟩, ⟨(-257756547854429 : ℚ) / 1152921504606846976, (-241954131444105 : ℚ) / 1152921504606846976⟩], ![⟨(406515800413911 : ℚ) / 1152921504606846976, (488635721359493 : ℚ) / 1152921504606846976⟩, ⟨(-290525668448275 : ℚ) / 576460752303423488, (-104968948976545 : ℚ) / 288230376151711744⟩, ⟨(-549355444360023 : ℚ) / 576460752303423488, (-1039518648499339 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg3Trace.Q3.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
