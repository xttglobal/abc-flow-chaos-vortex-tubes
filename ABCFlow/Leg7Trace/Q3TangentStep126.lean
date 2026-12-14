/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState127
import ABCFlow.Leg7Data.Q3TangentState126
import ABCFlow.Leg7Trace.Q3Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(65959308427313 : ℚ) / 144115188075855872, (312319662847193 : ℚ) / 576460752303423488⟩, ⟨(188429279963021 : ℚ) / 576460752303423488, (235866000952469 : ℚ) / 576460752303423488⟩, ⟨(-711641048189853 : ℚ) / 1152921504606846976, (-76909092953887 : ℚ) / 144115188075855872⟩], ![⟨(1132140423078021 : ℚ) / 576460752303423488, (680337651090563 : ℚ) / 288230376151711744⟩, ⟨(859971219830653 : ℚ) / 576460752303423488, (270114178954909 : ℚ) / 144115188075855872⟩, ⟨(-3100817123688435 : ℚ) / 1152921504606846976, (-2627401038278339 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg7Trace.Q3.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
