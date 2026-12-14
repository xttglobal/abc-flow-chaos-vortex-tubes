/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState122
import ABCFlow.Leg2Data.Q1TangentState121
import ABCFlow.Leg2Trace.Q1Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(244250034826261 : ℚ) / 1152921504606846976, (290438679833233 : ℚ) / 1152921504606846976⟩, ⟨(101677764032219 : ℚ) / 1152921504606846976, (154706080104119 : ℚ) / 1152921504606846976⟩, ⟨(-373606011579289 : ℚ) / 1152921504606846976, (-41336280317965 : ℚ) / 144115188075855872⟩], ![⟨(1149127279496281 : ℚ) / 1152921504606846976, (1378470435323301 : ℚ) / 1152921504606846976⟩, ⟨(290225253013677 : ℚ) / 576460752303423488, (836250671603869 : ℚ) / 1152921504606846976⟩, ⟨(-862177416707989 : ℚ) / 576460752303423488, (-372551248683017 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg2Trace.Q1.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
