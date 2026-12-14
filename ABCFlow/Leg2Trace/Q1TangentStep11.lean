/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState12
import ABCFlow.Leg2Data.Q1TangentState11
import ABCFlow.Leg2Trace.Q1Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(89359090837 : ℚ) / 288230376151711744, (274276463215 : ℚ) / 576460752303423488⟩, ⟨(-1146036541147 : ℚ) / 1152921504606846976, (-246146078959 : ℚ) / 288230376151711744⟩, ⟨(655169247519 : ℚ) / 576460752303423488, (1364730415707 : ℚ) / 1152921504606846976⟩], ![⟨(-235506929437967 : ℚ) / 1152921504606846976, (-209402493322623 : ℚ) / 1152921504606846976⟩, ⟨(-74526907424149 : ℚ) / 288230376151711744, (-33659381352061 : ℚ) / 144115188075855872⟩, ⟨(-129947194848539 : ℚ) / 576460752303423488, (-231099778700773 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg2Trace.Q1.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
