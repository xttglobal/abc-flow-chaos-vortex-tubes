/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState158
import ABCFlow.Leg6Data.Q2TangentState157
import ABCFlow.Leg6Trace.Q2Step157

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step157 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step157
  inputBox := box157
  outputBox := box158
  tubeBox := ![![⟨(93971727809289 : ℚ) / 288230376151711744, (407847728644367 : ℚ) / 1152921504606846976⟩, ⟨(481861520963329 : ℚ) / 288230376151711744, (2001351975391285 : ℚ) / 1152921504606846976⟩, ⟨(2004166777311531 : ℚ) / 1152921504606846976, (521814331688801 : ℚ) / 288230376151711744⟩], ![⟨(-470409446352717 : ℚ) / 576460752303423488, (-880227249302379 : ℚ) / 1152921504606846976⟩, ⟨(-2519625701690149 : ℚ) / 576460752303423488, (-598677634920423 : ℚ) / 144115188075855872⟩, ⟨(-4976346344746743 : ℚ) / 1152921504606846976, (-4691248361063355 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step157_accepted : step157.check = true := by
  apply step157.check_of_parts ABCFlow.Leg6Trace.Q2.step157_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
