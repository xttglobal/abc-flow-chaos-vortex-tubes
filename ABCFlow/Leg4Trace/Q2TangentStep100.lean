/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState101
import ABCFlow.Leg4Data.Q2TangentState100
import ABCFlow.Leg4Trace.Q2Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-244194898124699 : ℚ) / 1152921504606846976, (-233020714831373 : ℚ) / 1152921504606846976⟩, ⟨(-604789863760517 : ℚ) / 576460752303423488, (-1147930803557389 : ℚ) / 1152921504606846976⟩, ⟨(-631463743189519 : ℚ) / 576460752303423488, (-1207304105769009 : ℚ) / 1152921504606846976⟩], ![⟨(-396690331868889 : ℚ) / 576460752303423488, (-367772120026157 : ℚ) / 576460752303423488⟩, ⟨(-4204088624565247 : ℚ) / 1152921504606846976, (-1981382851001865 : ℚ) / 576460752303423488⟩, ⟨(-4280071372287157 : ℚ) / 1152921504606846976, (-2031522966405349 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg4Trace.Q2.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
