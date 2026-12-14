/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState118
import ABCFlow.Leg3Data.Q2TangentState117
import ABCFlow.Leg3Trace.Q2Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(7635642126709 : ℚ) / 72057594037927936, (36512738464649 : ℚ) / 288230376151711744⟩, ⟨(-55403002222945 : ℚ) / 1152921504606846976, (-19506370037719 : ℚ) / 1152921504606846976⟩, ⟨(-127471885245687 : ℚ) / 576460752303423488, (-121913544110031 : ℚ) / 576460752303423488⟩], ![⟨(627785549569455 : ℚ) / 1152921504606846976, (374421034237739 : ℚ) / 576460752303423488⟩, ⟨(-37351568899967 : ℚ) / 288230376151711744, (27051895872289 : ℚ) / 1152921504606846976⟩, ⟨(-291308876100569 : ℚ) / 288230376151711744, (-270714260948941 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg3Trace.Q2.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
