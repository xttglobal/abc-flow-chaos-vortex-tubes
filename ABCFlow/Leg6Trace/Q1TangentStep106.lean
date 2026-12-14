/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState107
import ABCFlow.Leg6Data.Q1TangentState106
import ABCFlow.Leg6Trace.Q1Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-144820758432257 : ℚ) / 1152921504606846976, (-123511640221903 : ℚ) / 1152921504606846976⟩, ⟨(15948503493587 : ℚ) / 576460752303423488, (25357103587301 : ℚ) / 576460752303423488⟩, ⟨(-35622566299723 : ℚ) / 288230376151711744, (-32440364862613 : ℚ) / 288230376151711744⟩], ![⟨(126461158540913 : ℚ) / 288230376151711744, (150295209716217 : ℚ) / 288230376151711744⟩, ⟨(-1208550874538329 : ℚ) / 1152921504606846976, (-1160656253368189 : ℚ) / 1152921504606846976⟩, ⟨(-390812942292473 : ℚ) / 1152921504606846976, (-137836362672095 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg6Trace.Q1.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
