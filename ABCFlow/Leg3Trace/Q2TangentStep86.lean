/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState87
import ABCFlow.Leg3Data.Q2TangentState86
import ABCFlow.Leg3Trace.Q2Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(26452271899197 : ℚ) / 1152921504606846976, (5743506785801 : ℚ) / 144115188075855872⟩, ⟨(-105472690675641 : ℚ) / 288230376151711744, (-370464666528445 : ℚ) / 1152921504606846976⟩, ⟨(-467506188205381 : ℚ) / 1152921504606846976, (-416300484908865 : ℚ) / 1152921504606846976⟩], ![⟨(30326055525351 : ℚ) / 1152921504606846976, (110971713768373 : ℚ) / 1152921504606846976⟩, ⟨(-1799652635656953 : ℚ) / 1152921504606846976, (-1591949665294787 : ℚ) / 1152921504606846976⟩, ⟨(-1755265328049337 : ℚ) / 1152921504606846976, (-1531394263762737 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg3Trace.Q2.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
