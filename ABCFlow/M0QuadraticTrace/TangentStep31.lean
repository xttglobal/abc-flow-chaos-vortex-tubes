/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState32
import ABCFlow.M0QuadraticData.TangentState31
import ABCFlow.M0QuadraticTrace.Step31

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step31 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(-10169913167453 : ℚ) / 1152921504606846976, (-8840177571331 : ℚ) / 1152921504606846976⟩, ⟨(2924685760335 : ℚ) / 1152921504606846976, (3659789322517 : ℚ) / 1152921504606846976⟩, ⟨(-7716246080677 : ℚ) / 1152921504606846976, (-3426251655791 : ℚ) / 576460752303423488⟩], ![⟨(65676865678759 : ℚ) / 1152921504606846976, (35465066054131 : ℚ) / 576460752303423488⟩, ⟨(718313188517115 : ℚ) / 1152921504606846976, (726510479577595 : ℚ) / 1152921504606846976⟩, ⟨(375670849844571 : ℚ) / 576460752303423488, (766944175527869 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts M0QuadraticTrace.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
