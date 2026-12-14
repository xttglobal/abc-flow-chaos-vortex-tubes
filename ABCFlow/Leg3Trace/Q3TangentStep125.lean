/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState126
import ABCFlow.Leg3Data.Q3TangentState125
import ABCFlow.Leg3Trace.Q3Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(416431397803393 : ℚ) / 1152921504606846976, (489104696582545 : ℚ) / 1152921504606846976⟩, ⟨(298403451784363 : ℚ) / 1152921504606846976, (1444617492625 : ℚ) / 4503599627370496⟩, ⟨(-279174996218009 : ℚ) / 576460752303423488, (-243323188882919 : ℚ) / 576460752303423488⟩], ![⟨(1027966950689971 : ℚ) / 576460752303423488, (2443717695818443 : ℚ) / 1152921504606846976⟩, ⟨(785878027733859 : ℚ) / 576460752303423488, (1947752716559049 : ℚ) / 1152921504606846976⟩, ⟨(-2794995366748059 : ℚ) / 1152921504606846976, (-2395866290178865 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg3Trace.Q3.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
