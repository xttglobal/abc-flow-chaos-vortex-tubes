/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState27
import ABCFlow.Leg6Data.Q1TangentState26
import ABCFlow.Leg6Trace.Q1Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(-7800276114717 : ℚ) / 1152921504606846976, (-5033523176111 : ℚ) / 1152921504606846976⟩, ⟨(-39230108125199 : ℚ) / 1152921504606846976, (-36988075495099 : ℚ) / 1152921504606846976⟩, ⟨(-8520782453963 : ℚ) / 576460752303423488, (-1852801959811 : ℚ) / 144115188075855872⟩], ![⟨(-77793038613869 : ℚ) / 288230376151711744, (-297018604442329 : ℚ) / 1152921504606846976⟩, ⟨(445517902939635 : ℚ) / 576460752303423488, (493678373301367 : ℚ) / 576460752303423488⟩, ⟨(1104231808678093 : ℚ) / 1152921504606846976, (604236006444633 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg6Trace.Q1.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
