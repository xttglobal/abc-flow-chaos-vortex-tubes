/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState57
import ABCFlow.Leg2Data.Q1TangentState56
import ABCFlow.Leg2Trace.Q1Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(412305076387109 : ℚ) / 1152921504606846976, (467694882835655 : ℚ) / 1152921504606846976⟩, ⟨(-202134902937361 : ℚ) / 576460752303423488, (-175074033233193 : ℚ) / 576460752303423488⟩, ⟨(39364575009111 : ℚ) / 144115188075855872, (44900734135553 : ℚ) / 144115188075855872⟩], ![⟨(2415262837211547 : ℚ) / 1152921504606846976, (2751908410235725 : ℚ) / 1152921504606846976⟩, ⟨(-704410229553403 : ℚ) / 288230376151711744, (-2494260672320909 : ℚ) / 1152921504606846976⟩, ⟨(874758145649835 : ℚ) / 576460752303423488, (1033275994516157 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg2Trace.Q1.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
