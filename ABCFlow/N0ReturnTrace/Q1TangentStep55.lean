/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState56
import ABCFlow.N0ReturnData.Q1TangentState55
import ABCFlow.N0ReturnTrace.Q1Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(193624767705337 : ℚ) / 576460752303423488, (55484464319647 : ℚ) / 144115188075855872⟩, ⟨(-376969137713405 : ℚ) / 1152921504606846976, (-80731909637293 : ℚ) / 288230376151711744⟩, ⟨(293858066950457 : ℚ) / 1152921504606846976, (339074729153301 : ℚ) / 1152921504606846976⟩], ![⟨(263683950746325 : ℚ) / 144115188075855872, (1214925121262045 : ℚ) / 576460752303423488⟩, ⟨(-2507393001201025 : ℚ) / 1152921504606846976, (-2208525066311341 : ℚ) / 1152921504606846976⟩, ⟨(364641457730553 : ℚ) / 288230376151711744, (880116393132579 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.N0ReturnTrace.Q1.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
