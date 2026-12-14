/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState4
import ABCFlow.Leg7Data.Q1TangentState3
import ABCFlow.Leg7Trace.Q1Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-389249403863 : ℚ) / 576460752303423488, (-724346989879 : ℚ) / 1152921504606846976⟩, ⟨(-2070431346323 : ℚ) / 1152921504606846976, (-1995799291585 : ℚ) / 1152921504606846976⟩, ⟨(328746505497 : ℚ) / 576460752303423488, (217611324393 : ℚ) / 288230376151711744⟩], ![⟨(-375398580539921 : ℚ) / 1152921504606846976, (-46379547247881 : ℚ) / 144115188075855872⟩, ⟨(-1628691362923 : ℚ) / 288230376151711744, (20933681427649 : ℚ) / 576460752303423488⟩, ⟨(-30307350772003 : ℚ) / 576460752303423488, (-21661785808493 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg7Trace.Q1.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
