/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState64
import ABCFlow.Leg3Data.Q2TangentState63
import ABCFlow.Leg3Trace.Q2Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(289625602628533 : ℚ) / 576460752303423488, (302720558198941 : ℚ) / 576460752303423488⟩, ⟨(-142197595205723 : ℚ) / 288230376151711744, (-137298750115161 : ℚ) / 288230376151711744⟩, ⟨(214982561809165 : ℚ) / 576460752303423488, (458527428609235 : ℚ) / 1152921504606846976⟩], ![⟨(222246686143359 : ℚ) / 72057594037927936, (3746883246895509 : ℚ) / 1152921504606846976⟩, ⟨(-1964712074494335 : ℚ) / 576460752303423488, (-117837771266935 : ℚ) / 36028797018963968⟩, ⟨(2943510682955651 : ℚ) / 1152921504606846976, (3095536163612193 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg3Trace.Q2.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
