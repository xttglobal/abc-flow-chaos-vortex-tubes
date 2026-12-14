/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState127
import ABCFlow.Leg3Data.Q1TangentState126
import ABCFlow.Leg3Trace.Q1Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(480254643758973 : ℚ) / 1152921504606846976, (541229858424837 : ℚ) / 1152921504606846976⟩, ⟨(181162103373143 : ℚ) / 576460752303423488, (420224583966583 : ℚ) / 1152921504606846976⟩, ⟨(-304055019787955 : ℚ) / 576460752303423488, (-274082565178089 : ℚ) / 576460752303423488⟩], ![⟨(2355896692936879 : ℚ) / 1152921504606846976, (1343411633931821 : ℚ) / 576460752303423488⟩, ⟨(1876081823058717 : ℚ) / 1152921504606846976, (546541117917915 : ℚ) / 288230376151711744⟩, ⟨(-1516769205100765 : ℚ) / 576460752303423488, (-1347687459489025 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg3Trace.Q1.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
