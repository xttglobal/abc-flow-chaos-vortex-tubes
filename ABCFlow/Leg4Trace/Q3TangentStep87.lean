/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState88
import ABCFlow.Leg4Data.Q3TangentState87
import ABCFlow.Leg4Trace.Q3Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(21350837799863 : ℚ) / 576460752303423488, (61766985371229 : ℚ) / 1152921504606846976⟩, ⟨(-441607558419113 : ℚ) / 1152921504606846976, (-388312287752187 : ℚ) / 1152921504606846976⟩, ⟨(-493117893626151 : ℚ) / 1152921504606846976, (-439032095549271 : ℚ) / 1152921504606846976⟩], ![⟨(40518160201913 : ℚ) / 576460752303423488, (4728134720195 : ℚ) / 36028797018963968⟩, ⟨(-1620228593659937 : ℚ) / 1152921504606846976, (-717224296415179 : ℚ) / 576460752303423488⟩, ⟨(-792760693474441 : ℚ) / 576460752303423488, (-1379843065770091 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg4Trace.Q3.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
