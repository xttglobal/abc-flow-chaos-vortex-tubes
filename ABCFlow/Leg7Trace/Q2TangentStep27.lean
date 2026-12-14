/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState28
import ABCFlow.Leg7Data.Q2TangentState27
import ABCFlow.Leg7Trace.Q2Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(5954278230791 : ℚ) / 1152921504606846976, (3385106138673 : ℚ) / 576460752303423488⟩, ⟨(-1519992458681 : ℚ) / 1152921504606846976, (-296029413013 : ℚ) / 288230376151711744⟩, ⟨(1291334709827 : ℚ) / 288230376151711744, (2859287598467 : ℚ) / 576460752303423488⟩], ![⟨(-12283622222241 : ℚ) / 1152921504606846976, (-4658792493907 : ℚ) / 1152921504606846976⟩, ⟨(-188639656764701 : ℚ) / 288230376151711744, (-727702476089849 : ℚ) / 1152921504606846976⟩, ⟨(-176496036956389 : ℚ) / 288230376151711744, (-341323916625437 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg7Trace.Q2.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
