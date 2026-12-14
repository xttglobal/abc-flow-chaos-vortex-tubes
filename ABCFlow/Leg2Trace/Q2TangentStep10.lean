/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState11
import ABCFlow.Leg2Data.Q2TangentState10
import ABCFlow.Leg2Trace.Q2Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(168977449695 : ℚ) / 1152921504606846976, (358474794073 : ℚ) / 1152921504606846976⟩, ⟨(-162866400901 : ℚ) / 144115188075855872, (-142614130667 : ℚ) / 144115188075855872⟩, ⟨(633283720297 : ℚ) / 576460752303423488, (655263572283 : ℚ) / 576460752303423488⟩], ![⟨(-65223518657717 : ℚ) / 288230376151711744, (-234656832599333 : ℚ) / 1152921504606846976⟩, ⟨(-67723128803065 : ℚ) / 288230376151711744, (-120051698320591 : ℚ) / 576460752303423488⟩, ⟨(-115707530763609 : ℚ) / 576460752303423488, (-101282420729323 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg2Trace.Q2.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
