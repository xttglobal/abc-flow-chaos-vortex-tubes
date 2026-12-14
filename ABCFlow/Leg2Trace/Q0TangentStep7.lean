/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState8
import ABCFlow.Leg2Data.Q0TangentState7
import ABCFlow.Leg2Trace.Q0Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-21289630629 : ℚ) / 72057594037927936, (-45962220685 : ℚ) / 288230376151711744⟩, ⟨(-1728427695219 : ℚ) / 1152921504606846976, (-801021933111 : ℚ) / 576460752303423488⟩, ⟨(1113785222309 : ℚ) / 1152921504606846976, (597583940965 : ℚ) / 576460752303423488⟩], ![⟨(-333509881222313 : ℚ) / 1152921504606846976, (-155487257229133 : ℚ) / 576460752303423488⟩, ⟨(-89340291479161 : ℚ) / 576460752303423488, (-138411431209135 : ℚ) / 1152921504606846976⟩, ⟨(-36584949587679 : ℚ) / 288230376151711744, (-59783571541711 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg2Trace.Q0.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
