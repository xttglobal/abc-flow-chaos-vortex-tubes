/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState123
import ABCFlow.Leg3Data.Q3TangentState122
import ABCFlow.Leg3Trace.Q3Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(132546210412645 : ℚ) / 576460752303423488, (314712151327771 : ℚ) / 1152921504606846976⟩, ⟨(67644258042751 : ℚ) / 576460752303423488, (47556222135869 : ℚ) / 288230376151711744⟩, ⟨(-97839203860123 : ℚ) / 288230376151711744, (-343733314873373 : ℚ) / 1152921504606846976⟩], ![⟨(1313551493792409 : ℚ) / 1152921504606846976, (393673138380679 : ℚ) / 288230376151711744⟩, ⟨(769436153444797 : ℚ) / 1152921504606846976, (1051810449148771 : ℚ) / 1152921504606846976⟩, ⟨(-1923220369423549 : ℚ) / 1152921504606846976, (-413097118770249 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg3Trace.Q3.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
