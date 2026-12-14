/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState47
import ABCFlow.Leg3Data.Q3TangentState46
import ABCFlow.Leg3Trace.Q3Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(83533692667915 : ℚ) / 1152921504606846976, (97922764738661 : ℚ) / 1152921504606846976⟩, ⟨(-17177338146831 : ℚ) / 288230376151711744, (-57114031835073 : ℚ) / 1152921504606846976⟩, ⟨(58507967551993 : ℚ) / 1152921504606846976, (69193999702147 : ℚ) / 1152921504606846976⟩], ![⟨(246044447644101 : ℚ) / 576460752303423488, (291512417084763 : ℚ) / 576460752303423488⟩, ⟨(-972368344917987 : ℚ) / 1152921504606846976, (-920188338538297 : ℚ) / 1152921504606846976⟩, ⟨(-75020354297191 : ℚ) / 576460752303423488, (-49922311753831 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg3Trace.Q3.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
