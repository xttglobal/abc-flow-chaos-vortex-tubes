/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState59
import ABCFlow.Leg2Data.Q2TangentState58
import ABCFlow.Leg2Trace.Q2Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(517726957940793 : ℚ) / 1152921504606846976, (573479794869685 : ℚ) / 1152921504606846976⟩, ⟨(-511494751430805 : ℚ) / 1152921504606846976, (-455599392525235 : ℚ) / 1152921504606846976⟩, ⟨(199361468230759 : ℚ) / 576460752303423488, (443239501697653 : ℚ) / 1152921504606846976⟩], ![⟨(762594939527015 : ℚ) / 288230376151711744, (3391310917309535 : ℚ) / 1152921504606846976⟩, ⟨(-1728741786699181 : ℚ) / 576460752303423488, (-3120110929561435 : ℚ) / 1152921504606846976⟩, ⟨(2354060755873905 : ℚ) / 1152921504606846976, (2676287957869505 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg2Trace.Q2.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
