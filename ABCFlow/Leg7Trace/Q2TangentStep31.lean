/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState32
import ABCFlow.Leg7Data.Q2TangentState31
import ABCFlow.Leg7Trace.Q2Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(1256293590931 : ℚ) / 144115188075855872, (11515344581093 : ℚ) / 1152921504606846976⟩, ⟨(-1945089236295 : ℚ) / 576460752303423488, (-1551193770351 : ℚ) / 576460752303423488⟩, ⟨(981665242479 : ℚ) / 144115188075855872, (8782517493845 : ℚ) / 1152921504606846976⟩], ![⟨(19664292392201 : ℚ) / 1152921504606846976, (3657971304981 : ℚ) / 144115188075855872⟩, ⟨(-832816128415699 : ℚ) / 1152921504606846976, (-101731771003701 : ℚ) / 144115188075855872⟩, ⟨(-379158144853855 : ℚ) / 576460752303423488, (-746461611910959 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg7Trace.Q2.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
