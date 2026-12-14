/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState146
import ABCFlow.Leg6Data.Q1TangentState145
import ABCFlow.Leg6Trace.Q1Step145

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step145 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step145
  inputBox := box145
  outputBox := box146
  tubeBox := ![![⟨(-66602327198699 : ℚ) / 576460752303423488, (-103413572776461 : ℚ) / 1152921504606846976⟩, ⟨(560881840179661 : ℚ) / 1152921504606846976, (638623427853049 : ℚ) / 1152921504606846976⟩, ⟨(651184076261085 : ℚ) / 1152921504606846976, (366914554312449 : ℚ) / 576460752303423488⟩], ![⟨(39103339228111 : ℚ) / 576460752303423488, (166053472603601 : ℚ) / 1152921504606846976⟩, ⟨(-885926722833125 : ℚ) / 576460752303423488, (-98299286106163 : ℚ) / 72057594037927936⟩, ⟨(-192356468453345 : ℚ) / 144115188075855872, (-1295900130234875 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step145_accepted : step145.check = true := by
  apply step145.check_of_parts ABCFlow.Leg6Trace.Q1.step145_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
