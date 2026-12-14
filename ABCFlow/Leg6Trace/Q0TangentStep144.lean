/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState145
import ABCFlow.Leg6Data.Q0TangentState144
import ABCFlow.Leg6Trace.Q0Step144

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step144 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step144
  inputBox := box144
  outputBox := box145
  tubeBox := ![![⟨(-157005864174703 : ℚ) / 1152921504606846976, (-8170031750977 : ℚ) / 72057594037927936⟩, ⟨(124873565326241 : ℚ) / 288230376151711744, (282470959357533 : ℚ) / 576460752303423488⟩, ⟨(17734468857 : ℚ) / 35184372088832, (327787385822373 : ℚ) / 576460752303423488⟩], ![⟨(75747469272159 : ℚ) / 576460752303423488, (235868007792639 : ℚ) / 1152921504606846976⟩, ⟨(-1602818810805197 : ℚ) / 1152921504606846976, (-720069552104191 : ℚ) / 576460752303423488⟩, ⟨(-83082838621379 : ℚ) / 72057594037927936, (-1108068671347069 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step144_accepted : step144.check = true := by
  apply step144.check_of_parts ABCFlow.Leg6Trace.Q0.step144_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
