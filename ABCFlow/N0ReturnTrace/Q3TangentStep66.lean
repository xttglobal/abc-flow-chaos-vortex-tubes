/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState67
import ABCFlow.N0ReturnData.Q3TangentState66
import ABCFlow.N0ReturnTrace.Q3Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(505902038388225 : ℚ) / 1152921504606846976, (281984085453473 : ℚ) / 576460752303423488⟩, ⟨(-541315983007581 : ℚ) / 1152921504606846976, (-487220590707279 : ℚ) / 1152921504606846976⟩, ⟨(162198248420905 : ℚ) / 576460752303423488, (193270797352637 : ℚ) / 576460752303423488⟩], ![⟨(2669313330247505 : ℚ) / 1152921504606846976, (3021902760692757 : ℚ) / 1152921504606846976⟩, ⟨(-3277027295873153 : ℚ) / 1152921504606846976, (-1465925058876709 : ℚ) / 576460752303423488⟩, ⟨(2125643176990465 : ℚ) / 1152921504606846976, (2456596628122787 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.N0ReturnTrace.Q3.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
