/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState54
import ABCFlow.Leg2Data.Q2TangentState53
import ABCFlow.Leg2Trace.Q2Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(269358527291947 : ℚ) / 1152921504606846976, (156395894204073 : ℚ) / 576460752303423488⟩, ⟨(-255920443695623 : ℚ) / 1152921504606846976, (-216084338428651 : ℚ) / 1152921504606846976⟩, ⟨(201277516282703 : ℚ) / 1152921504606846976, (29461834269053 : ℚ) / 144115188075855872⟩], ![⟨(783427400371863 : ℚ) / 576460752303423488, (114381650591443 : ℚ) / 72057594037927936⟩, ⟨(-1954476950192745 : ℚ) / 1152921504606846976, (-1723495034479097 : ℚ) / 1152921504606846976⟩, ⟨(469927412060947 : ℚ) / 576460752303423488, (1190533814061137 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg2Trace.Q2.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
