/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState32
import ABCFlow.Leg3Data.Q1TangentState31
import ABCFlow.Leg3Trace.Q1Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(8917216877081 : ℚ) / 1152921504606846976, (10239387608813 : ℚ) / 1152921504606846976⟩, ⟨(-3613808018225 : ℚ) / 1152921504606846976, (-1438235897477 : ℚ) / 576460752303423488⟩, ⟨(3476133586037 : ℚ) / 576460752303423488, (7792713464243 : ℚ) / 1152921504606846976⟩], ![⟨(20871877073151 : ℚ) / 1152921504606846976, (30857701523991 : ℚ) / 1152921504606846976⟩, ⟨(-772717664815217 : ℚ) / 1152921504606846976, (-758428877477731 : ℚ) / 1152921504606846976⟩, ⟨(-693253303125569 : ℚ) / 1152921504606846976, (-343200738730717 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg3Trace.Q1.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
