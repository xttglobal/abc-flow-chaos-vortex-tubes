/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState58
import ABCFlow.Leg6Data.Q2TangentState57
import ABCFlow.Leg6Trace.Q2Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(-51934510373689 : ℚ) / 1152921504606846976, (-41942777102779 : ℚ) / 1152921504606846976⟩, ⟨(-41328411340375 : ℚ) / 576460752303423488, (-72153677810345 : ℚ) / 1152921504606846976⟩, ⟨(58285011209393 : ℚ) / 1152921504606846976, (66654661270145 : ℚ) / 1152921504606846976⟩], ![⟨(-389331742122553 : ℚ) / 1152921504606846976, (-36576183633125 : ℚ) / 144115188075855872⟩, ⟨(-391112723282043 : ℚ) / 576460752303423488, (-667968308963495 : ℚ) / 1152921504606846976⟩, ⟨(716985526730341 : ℚ) / 1152921504606846976, (392668622314081 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg6Trace.Q2.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
