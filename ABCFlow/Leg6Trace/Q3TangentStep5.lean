/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState6
import ABCFlow.Leg6Data.Q3TangentState5
import ABCFlow.Leg6Trace.Q3Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-6638083956343 : ℚ) / 576460752303423488, (-12934492846189 : ℚ) / 1152921504606846976⟩, ⟨(-1969642744771 : ℚ) / 288230376151711744, (-6629771368339 : ℚ) / 1152921504606846976⟩, ⟨(604566946743 : ℚ) / 576460752303423488, (1379208256957 : ℚ) / 1152921504606846976⟩], ![⟨(-17528857552507 : ℚ) / 1152921504606846976, (-6359716857703 : ℚ) / 576460752303423488⟩, ⟨(108842390458017 : ℚ) / 1152921504606846976, (112221600849841 : ℚ) / 1152921504606846976⟩, ⟨(66695802584987 : ℚ) / 1152921504606846976, (81324539468623 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg6Trace.Q3.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
