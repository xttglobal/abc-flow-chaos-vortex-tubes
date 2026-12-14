/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState190
import ABCFlow.Leg6Data.Q2TangentState189
import ABCFlow.Leg6Trace.Q2Step189

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step189 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step189
  inputBox := box189
  outputBox := box190
  tubeBox := ![![⟨(-915248996636719 : ℚ) / 1152921504606846976, (-430777378452131 : ℚ) / 576460752303423488⟩, ⟨(-705088920312791 : ℚ) / 1152921504606846976, (-41238685711207 : ℚ) / 72057594037927936⟩, ⟨(474783850842825 : ℚ) / 576460752303423488, (504242487308099 : ℚ) / 576460752303423488⟩], ![⟨(2721923202091041 : ℚ) / 1152921504606846976, (748795049258967 : ℚ) / 288230376151711744⟩, ⟨(1094703690231129 : ℚ) / 576460752303423488, (1208810063279179 : ℚ) / 576460752303423488⟩, ⟨(-1635917960019893 : ℚ) / 576460752303423488, (-2970266088280053 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step189_accepted : step189.check = true := by
  apply step189.check_of_parts ABCFlow.Leg6Trace.Q2.step189_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
