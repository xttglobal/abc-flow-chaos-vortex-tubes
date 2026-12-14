/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState35
import ABCFlow.Leg6Data.Q3TangentState34
import ABCFlow.Leg6Trace.Q3Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(6386648326825 : ℚ) / 576460752303423488, (14529487507537 : ℚ) / 1152921504606846976⟩, ⟨(-37596643205453 : ℚ) / 1152921504606846976, (-35259460954193 : ℚ) / 1152921504606846976⟩, ⟨(-3137022645695 : ℚ) / 288230376151711744, (-9639124573933 : ℚ) / 1152921504606846976⟩], ![⟨(-110136983910169 : ℚ) / 1152921504606846976, (-59368088733413 : ℚ) / 1152921504606846976⟩, ⟨(206609329649463 : ℚ) / 288230376151711744, (928241680867047 : ℚ) / 1152921504606846976⟩, ⟨(67614407118517 : ℚ) / 72057594037927936, (1171383581599505 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg6Trace.Q3.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
