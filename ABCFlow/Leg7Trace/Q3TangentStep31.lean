/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState32
import ABCFlow.Leg7Data.Q3TangentState31
import ABCFlow.Leg7Trace.Q3Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(10046945960717 : ℚ) / 1152921504606846976, (1438904265167 : ℚ) / 144115188075855872⟩, ⟨(-60736362053 : ℚ) / 18014398509481984, (-3099962713267 : ℚ) / 1152921504606846976⟩, ⟨(1962768351327 : ℚ) / 288230376151711744, (2194954696677 : ℚ) / 288230376151711744⟩], ![⟨(9903531165461 : ℚ) / 576460752303423488, (459770527833 : ℚ) / 18014398509481984⟩, ⟨(-416686001360617 : ℚ) / 576460752303423488, (-814360201914155 : ℚ) / 1152921504606846976⟩, ⟨(-758722903302763 : ℚ) / 1152921504606846976, (-746837141750775 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg7Trace.Q3.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
