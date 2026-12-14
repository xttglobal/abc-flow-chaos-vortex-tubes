/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState116
import ABCFlow.Leg7Data.Q3TangentState115
import ABCFlow.Leg7Trace.Q3Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(46035192801439 : ℚ) / 576460752303423488, (57428324389699 : ℚ) / 576460752303423488⟩, ⟨(-191880544281851 : ℚ) / 1152921504606846976, (-73432823561711 : ℚ) / 576460752303423488⟩, ⟨(-82074254046063 : ℚ) / 288230376151711744, (-307091919367545 : ℚ) / 1152921504606846976⟩], ![⟨(455411112661743 : ℚ) / 1152921504606846976, (551444980172001 : ℚ) / 1152921504606846976⟩, ⟨(-659062191386519 : ℚ) / 1152921504606846976, (-236500342277193 : ℚ) / 576460752303423488⟩, ⟨(-1219750293685075 : ℚ) / 1152921504606846976, (-1147091334430261 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg7Trace.Q3.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
