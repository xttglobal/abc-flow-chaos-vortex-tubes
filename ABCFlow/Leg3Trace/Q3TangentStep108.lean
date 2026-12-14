/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState109
import ABCFlow.Leg3Data.Q3TangentState108
import ABCFlow.Leg3Trace.Q3Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-22561461277951 : ℚ) / 1152921504606846976, (-1910407406425 : ℚ) / 1152921504606846976⟩, ⟨(-381195867794939 : ℚ) / 1152921504606846976, (-325246534618709 : ℚ) / 1152921504606846976⟩, ⟨(-107691539777449 : ℚ) / 288230376151711744, (-375016075457357 : ℚ) / 1152921504606846976⟩], ![⟨(19722668339839 : ℚ) / 1152921504606846976, (52962167562673 : ℚ) / 576460752303423488⟩, ⟨(-787176327368973 : ℚ) / 576460752303423488, (-666504993035573 : ℚ) / 576460752303423488⟩, ⟨(-1730768849329649 : ℚ) / 1152921504606846976, (-375637099430837 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg3Trace.Q3.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
