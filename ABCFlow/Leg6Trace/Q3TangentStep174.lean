/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState175
import ABCFlow.Leg6Data.Q3TangentState174
import ABCFlow.Leg6Trace.Q3Step174

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step174 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step174
  inputBox := box174
  outputBox := box175
  tubeBox := ![![⟨(-7536419094559 : ℚ) / 72057594037927936, (-91793667124355 : ℚ) / 1152921504606846976⟩, ⟨(133342405283895 : ℚ) / 576460752303423488, (20783274659093 : ℚ) / 72057594037927936⟩, ⟨(417958318800457 : ℚ) / 1152921504606846976, (231596584619359 : ℚ) / 576460752303423488⟩], ![⟨(435612502220015 : ℚ) / 1152921504606846976, (524068340194535 : ℚ) / 1152921504606846976⟩, ⟨(-215339677617423 : ℚ) / 288230376151711744, (-656923943247469 : ℚ) / 1152921504606846976⟩, ⟨(-582366189675457 : ℚ) / 576460752303423488, (-1040602579858193 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step174_accepted : step174.check = true := by
  apply step174.check_of_parts ABCFlow.Leg6Trace.Q3.step174_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
