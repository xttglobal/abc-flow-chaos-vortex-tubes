/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState19
import ABCFlow.Leg2Data.Q1TangentState18
import ABCFlow.Leg2Trace.Q1Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(896684157331 : ℚ) / 576460752303423488, (512178085281 : ℚ) / 288230376151711744⟩, ⟨(-372199385975 : ℚ) / 1152921504606846976, (-310940506659 : ℚ) / 1152921504606846976⟩, ⟨(517121258835 : ℚ) / 288230376151711744, (1130623167573 : ℚ) / 576460752303423488⟩], ![⟨(-24517121454487 : ℚ) / 288230376151711744, (-41836139933733 : ℚ) / 576460752303423488⟩, ⟨(-15190545818153 : ℚ) / 36028797018963968, (-114622185551591 : ℚ) / 288230376151711744⟩, ⟨(-452403106271355 : ℚ) / 1152921504606846976, (-425085771451035 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg2Trace.Q1.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
