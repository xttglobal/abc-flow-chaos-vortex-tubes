/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState108
import ABCFlow.Leg2Data.Q3TangentState107
import ABCFlow.Leg2Trace.Q3Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-20767634160541 : ℚ) / 576460752303423488, (-9029341597137 : ℚ) / 576460752303423488⟩, ⟨(-448494361725347 : ℚ) / 1152921504606846976, (-383590400449309 : ℚ) / 1152921504606846976⟩, ⟨(-250030599330245 : ℚ) / 576460752303423488, (-433841014688225 : ℚ) / 1152921504606846976⟩], ![⟨(-5956864792483 : ℚ) / 144115188075855872, (2882509830841 : ℚ) / 72057594037927936⟩, ⟨(-440429898949509 : ℚ) / 288230376151711744, (-1497292871544491 : ℚ) / 1152921504606846976⟩, ⟨(-1903912277544945 : ℚ) / 1152921504606846976, (-1645609571381405 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg2Trace.Q3.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
