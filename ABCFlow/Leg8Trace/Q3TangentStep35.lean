/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState36
import ABCFlow.Leg8Data.Q3TangentState35
import ABCFlow.Leg8Trace.Q3Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(19114737044477 : ℚ) / 1152921504606846976, (22107970519645 : ℚ) / 1152921504606846976⟩, ⟨(-10279078311707 : ℚ) / 1152921504606846976, (-4183067732751 : ℚ) / 576460752303423488⟩, ⟨(3425271264951 : ℚ) / 288230376151711744, (15609592933421 : ℚ) / 1152921504606846976⟩], ![⟨(34684492967909 : ℚ) / 576460752303423488, (85789781020147 : ℚ) / 1152921504606846976⟩, ⟨(-806393233747059 : ℚ) / 1152921504606846976, (-400044859752937 : ℚ) / 576460752303423488⟩, ⟨(-339569244775655 : ℚ) / 576460752303423488, (-662777424669583 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg8Trace.Q3.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
