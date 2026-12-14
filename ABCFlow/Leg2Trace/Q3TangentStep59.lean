/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState60
import ABCFlow.Leg2Data.Q3TangentState59
import ABCFlow.Leg2Trace.Q3Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(564654027595571 : ℚ) / 1152921504606846976, (19265332412893 : ℚ) / 36028797018963968⟩, ⟨(-558277665205847 : ℚ) / 1152921504606846976, (-252261884781367 : ℚ) / 576460752303423488⟩, ⟨(435512478401057 : ℚ) / 1152921504606846976, (476604636953809 : ℚ) / 1152921504606846976⟩], ![⟨(3337123293966755 : ℚ) / 1152921504606846976, (3654745730607869 : ℚ) / 1152921504606846976⟩, ⟨(-3739769120222099 : ℚ) / 1152921504606846976, (-3414419099557661 : ℚ) / 1152921504606846976⟩, ⟨(2630356173881797 : ℚ) / 1152921504606846976, (1466983456268585 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg2Trace.Q3.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
