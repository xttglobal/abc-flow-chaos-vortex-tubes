/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState22
import ABCFlow.Leg8Data.Q2TangentState21
import ABCFlow.Leg8Trace.Q2Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(1506839271343 : ℚ) / 576460752303423488, (3414046460841 : ℚ) / 1152921504606846976⟩, ⟨(-12562101447 : ℚ) / 36028797018963968, (-360434555179 : ℚ) / 1152921504606846976⟩, ⟨(1549661239649 : ℚ) / 576460752303423488, (1703831410455 : ℚ) / 576460752303423488⟩], ![⟨(-62532248318525 : ℚ) / 1152921504606846976, (-6487726155665 : ℚ) / 144115188075855872⟩, ⟨(-570461315148941 : ℚ) / 1152921504606846976, (-271231621290835 : ℚ) / 576460752303423488⟩, ⟨(-267121086159711 : ℚ) / 576460752303423488, (-507323316260217 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg8Trace.Q2.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
