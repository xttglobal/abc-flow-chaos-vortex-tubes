/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState48
import ABCFlow.Leg2Data.Q1TangentState47
import ABCFlow.Leg2Trace.Q1Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(26298290326491 : ℚ) / 288230376151711744, (123344591799877 : ℚ) / 1152921504606846976⟩, ⟨(-88760918532953 : ℚ) / 1152921504606846976, (-73850970642919 : ℚ) / 1152921504606846976⟩, ⟨(74297437437931 : ℚ) / 1152921504606846976, (21985036662895 : ℚ) / 288230376151711744⟩], ![⟨(589924468902715 : ℚ) / 1152921504606846976, (349184717071771 : ℚ) / 576460752303423488⟩, ⟨(-1045662518134375 : ℚ) / 1152921504606846976, (-976716765439151 : ℚ) / 1152921504606846976⟩, ⟨(-21297863175869 : ℚ) / 576460752303423488, (36453243294871 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg2Trace.Q1.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
