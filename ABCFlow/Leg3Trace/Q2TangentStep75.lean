/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState76
import ABCFlow.Leg3Data.Q2TangentState75
import ABCFlow.Leg3Trace.Q2Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(83071163539411 : ℚ) / 576460752303423488, (11612245340279 : ℚ) / 72057594037927936⟩, ⟨(-199011939519657 : ℚ) / 1152921504606846976, (-185984486443357 : ℚ) / 1152921504606846976⟩, ⟨(-2640060216201 : ℚ) / 36028797018963968, (-12786263227027 : ℚ) / 288230376151711744⟩], ![⟨(382211350322831 : ℚ) / 576460752303423488, (3520773680231 : ℚ) / 4503599627370496⟩, ⟨(-600054050500451 : ℚ) / 576460752303423488, (-135106024347207 : ℚ) / 144115188075855872⟩, ⟨(-22707262719923 : ℚ) / 1152921504606846976, (159869887332931 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg3Trace.Q2.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
