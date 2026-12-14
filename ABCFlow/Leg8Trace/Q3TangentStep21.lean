/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState22
import ABCFlow.Leg8Data.Q3TangentState21
import ABCFlow.Leg8Trace.Q3Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(3013220239329 : ℚ) / 1152921504606846976, (3413476662895 : ℚ) / 1152921504606846976⟩, ⟨(-401949546321 : ℚ) / 1152921504606846976, (-45058975183 : ℚ) / 144115188075855872⟩, ⟨(1549386240053 : ℚ) / 576460752303423488, (851761180427 : ℚ) / 288230376151711744⟩], ![⟨(-62488272991941 : ℚ) / 1152921504606846976, (-51853981718633 : ℚ) / 1152921504606846976⟩, ⟨(-285302693687885 : ℚ) / 576460752303423488, (-542585909779731 : ℚ) / 1152921504606846976⟩, ⟨(-534375795403533 : ℚ) / 1152921504606846976, (-507442710307107 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg8Trace.Q3.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
