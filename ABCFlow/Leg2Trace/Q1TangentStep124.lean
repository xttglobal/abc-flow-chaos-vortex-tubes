/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState125
import ABCFlow.Leg2Data.Q1TangentState124
import ABCFlow.Leg2Trace.Q1Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(386043692661201 : ℚ) / 1152921504606846976, (56991665412927 : ℚ) / 144115188075855872⟩, ⟨(130113872784883 : ℚ) / 576460752303423488, (330983572252053 : ℚ) / 1152921504606846976⟩, ⟨(-265229327381269 : ℚ) / 576460752303423488, (-230675185352609 : ℚ) / 576460752303423488⟩], ![⟨(902889402120943 : ℚ) / 576460752303423488, (1078676494311777 : ℚ) / 576460752303423488⟩, ⟨(164615354221845 : ℚ) / 144115188075855872, (416837965307151 : ℚ) / 288230376151711744⟩, ⟨(-2504872506418073 : ℚ) / 1152921504606846976, (-2139912574989839 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg2Trace.Q1.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
