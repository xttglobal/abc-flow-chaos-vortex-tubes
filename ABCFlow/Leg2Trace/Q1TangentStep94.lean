/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState95
import ABCFlow.Leg2Data.Q1TangentState94
import ABCFlow.Leg2Trace.Q1Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-207811512742963 : ℚ) / 1152921504606846976, (-176709240204493 : ℚ) / 1152921504606846976⟩, ⟨(-1081962206962233 : ℚ) / 1152921504606846976, (-498771929671239 : ℚ) / 576460752303423488⟩, ⟨(-1115207476119605 : ℚ) / 1152921504606846976, (-257523901830547 : ℚ) / 288230376151711744⟩], ![⟨(-789772749553435 : ℚ) / 1152921504606846976, (-682074093293937 : ℚ) / 1152921504606846976⟩, ⟨(-2093053833271055 : ℚ) / 576460752303423488, (-1923062951055777 : ℚ) / 576460752303423488⟩, ⟨(-4169282478682519 : ℚ) / 1152921504606846976, (-3817878727833749 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg2Trace.Q1.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
