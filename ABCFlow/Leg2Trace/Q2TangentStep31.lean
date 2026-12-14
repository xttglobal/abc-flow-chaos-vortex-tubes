/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState32
import ABCFlow.Leg2Data.Q2TangentState31
import ABCFlow.Leg2Trace.Q2Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(9574911003899 : ℚ) / 1152921504606846976, (42946641805 : ℚ) / 4503599627370496⟩, ⟨(-3877914500559 : ℚ) / 1152921504606846976, (-3086474886709 : ℚ) / 1152921504606846976⟩, ⟨(7465868964185 : ℚ) / 1152921504606846976, (8367941086573 : ℚ) / 1152921504606846976⟩], ![⟨(10940515707399 : ℚ) / 576460752303423488, (32027262957479 : ℚ) / 1152921504606846976⟩, ⟨(-773689088658831 : ℚ) / 1152921504606846976, (-379639860467405 : ℚ) / 576460752303423488⟩, ⟨(-692885738320741 : ℚ) / 1152921504606846976, (-343041996139861 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg2Trace.Q2.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
