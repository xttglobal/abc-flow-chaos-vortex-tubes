/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState71
import ABCFlow.Leg2Data.Q3TangentState70
import ABCFlow.Leg2Trace.Q3Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(146393798445363 : ℚ) / 576460752303423488, (168394789478091 : ℚ) / 576460752303423488⟩, ⟨(-163789268851109 : ℚ) / 576460752303423488, (-285916024913317 : ℚ) / 1152921504606846976⟩, ⟨(46659888149305 : ℚ) / 576460752303423488, (72900532759639 : ℚ) / 576460752303423488⟩], ![⟨(762809470385031 : ℚ) / 576460752303423488, (1811644600475519 : ℚ) / 1152921504606846976⟩, ⟨(-2074049968050903 : ℚ) / 1152921504606846976, (-1785164845567099 : ℚ) / 1152921504606846976⟩, ⟨(118594122364983 : ℚ) / 144115188075855872, (155854914248027 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg2Trace.Q3.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
