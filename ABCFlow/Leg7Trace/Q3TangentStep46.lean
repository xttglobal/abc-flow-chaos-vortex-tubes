/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState47
import ABCFlow.Leg7Data.Q3TangentState46
import ABCFlow.Leg7Trace.Q3Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(11482294950555 : ℚ) / 144115188075855872, (107615054185521 : ℚ) / 1152921504606846976⟩, ⟨(-9205625943543 : ℚ) / 144115188075855872, (-61204177469025 : ℚ) / 1152921504606846976⟩, ⟨(31724779854509 : ℚ) / 576460752303423488, (74964988238557 : ℚ) / 1152921504606846976⟩], ![⟨(115993593822929 : ℚ) / 288230376151711744, (549854123111317 : ℚ) / 1152921504606846976⟩, ⟨(-1019964132734395 : ℚ) / 1152921504606846976, (-975524616314177 : ℚ) / 1152921504606846976⟩, ⟨(-65834988829107 : ℚ) / 288230376151711744, (-166410138164609 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg7Trace.Q3.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
