/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState35
import ABCFlow.Leg4Data.Q3TangentState34
import ABCFlow.Leg4Trace.Q3Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(12763121522295 : ℚ) / 1152921504606846976, (14739350928877 : ℚ) / 1152921504606846976⟩, ⟨(-101280542549 : ℚ) / 18014398509481984, (-5253906424969 : ℚ) / 1152921504606846976⟩, ⟨(4656713566429 : ℚ) / 576460752303423488, (5285509155933 : ℚ) / 576460752303423488⟩], ![⟨(40955329310125 : ℚ) / 1152921504606846976, (52925515570165 : ℚ) / 1152921504606846976⟩, ⟨(-786548121818337 : ℚ) / 1152921504606846976, (-780152306170373 : ℚ) / 1152921504606846976⟩, ⟨(-346600012859059 : ℚ) / 576460752303423488, (-683140076656137 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg4Trace.Q3.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
