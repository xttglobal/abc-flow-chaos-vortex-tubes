/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState79
import ABCFlow.Leg2Data.Q0TangentState78
import ABCFlow.Leg2Trace.Q0Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(68121848907071 : ℚ) / 576460752303423488, (149482175600777 : ℚ) / 1152921504606846976⟩, ⟨(-204598475307213 : ℚ) / 1152921504606846976, (-197554101917655 : ℚ) / 1152921504606846976⟩, ⟨(-184477004560873 : ℚ) / 1152921504606846976, (-19213315841247 : ℚ) / 144115188075855872⟩], ![⟨(257310116228931 : ℚ) / 576460752303423488, (599354135054859 : ℚ) / 1152921504606846976⟩, ⟨(-254738202327891 : ℚ) / 288230376151711744, (-122833133587773 : ℚ) / 144115188075855872⟩, ⟨(-472262927334015 : ℚ) / 1152921504606846976, (-162197088354655 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg2Trace.Q0.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
