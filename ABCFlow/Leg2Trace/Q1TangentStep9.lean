/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState10
import ABCFlow.Leg2Data.Q1TangentState9
import ABCFlow.Leg2Trace.Q1Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-1753483705 : ℚ) / 144115188075855872, (170748992597 : ℚ) / 1152921504606846976⟩, ⟨(-1460209561403 : ℚ) / 1152921504606846976, (-1299626625941 : ℚ) / 1152921504606846976⟩, ⟨(76563213839 : ℚ) / 72057594037927936, (1269104980189 : ℚ) / 1152921504606846976⟩], ![⟨(-17922775300889 : ℚ) / 72057594037927936, (-32558230236569 : ℚ) / 144115188075855872⟩, ⟨(-242428851079719 : ℚ) / 1152921504606846976, (-104485936963163 : ℚ) / 576460752303423488⟩, ⟨(-6335905170433 : ℚ) / 36028797018963968, (-21744208564487 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg2Trace.Q1.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
