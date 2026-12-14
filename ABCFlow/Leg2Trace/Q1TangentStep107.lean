/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState108
import ABCFlow.Leg2Data.Q1TangentState107
import ABCFlow.Leg2Trace.Q1Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-10269906712583 : ℚ) / 288230376151711744, (-8844450558929 : ℚ) / 576460752303423488⟩, ⟨(-446589277125255 : ℚ) / 1152921504606846976, (-190979812462587 : ℚ) / 576460752303423488⟩, ⟨(-124519658657017 : ℚ) / 288230376151711744, (-216081980723311 : ℚ) / 576460752303423488⟩], ![⟨(-2801834186061 : ℚ) / 72057594037927936, (47849594677827 : ℚ) / 1152921504606846976⟩, ⟨(-870214248462493 : ℚ) / 576460752303423488, (-1479110124868673 : ℚ) / 1152921504606846976⟩, ⟨(-1881160780221191 : ℚ) / 1152921504606846976, (-1626142859655703 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg2Trace.Q1.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
