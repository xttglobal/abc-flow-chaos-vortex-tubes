/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState123
import ABCFlow.Leg8Data.Q3TangentState122
import ABCFlow.Leg8Trace.Q3Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(322573887989807 : ℚ) / 1152921504606846976, (6004349280427 : ℚ) / 18014398509481984⟩, ⟨(165416565557685 : ℚ) / 1152921504606846976, (233341213606467 : ℚ) / 1152921504606846976⟩, ⟨(-476659840092165 : ℚ) / 1152921504606846976, (-416927425070443 : ℚ) / 1152921504606846976⟩], ![⟨(668069704686253 : ℚ) / 576460752303423488, (100528931646373 : ℚ) / 72057594037927936⟩, ⟨(392894451500181 : ℚ) / 576460752303423488, (539297072841391 : ℚ) / 576460752303423488⟩, ⟨(-1959567288543179 : ℚ) / 1152921504606846976, (-837712211723497 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg8Trace.Q3.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
