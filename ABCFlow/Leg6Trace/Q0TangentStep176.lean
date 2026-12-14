/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState177
import ABCFlow.Leg6Data.Q0TangentState176
import ABCFlow.Leg6Trace.Q0Step176

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step176 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step176
  inputBox := box176
  outputBox := box177
  tubeBox := ![![⟨(-173174231132569 : ℚ) / 1152921504606846976, (-138797274342849 : ℚ) / 1152921504606846976⟩, ⟨(81186962857507 : ℚ) / 576460752303423488, (56395325459055 : ℚ) / 288230376151711744⟩, ⟨(195645670778201 : ℚ) / 576460752303423488, (52467635397755 : ℚ) / 144115188075855872⟩], ![⟨(547516381288349 : ℚ) / 1152921504606846976, (661513929425937 : ℚ) / 1152921504606846976⟩, ⟨(-557527682037005 : ℚ) / 1152921504606846976, (-350467991812287 : ℚ) / 1152921504606846976⟩, ⟨(-1093574456654175 : ℚ) / 1152921504606846976, (-505569982473395 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step176_accepted : step176.check = true := by
  apply step176.check_of_parts ABCFlow.Leg6Trace.Q0.step176_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
