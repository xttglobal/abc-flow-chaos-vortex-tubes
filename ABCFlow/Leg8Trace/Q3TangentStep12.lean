/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState13
import ABCFlow.Leg8Data.Q3TangentState12
import ABCFlow.Leg8Trace.Q3Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(625474246023 : ℚ) / 1152921504606846976, (422394512891 : ℚ) / 576460752303423488⟩, ⟨(-1139307618063 : ℚ) / 1152921504606846976, (-961871605689 : ℚ) / 1152921504606846976⟩, ⟨(1555928793285 : ℚ) / 1152921504606846976, (817267215757 : ℚ) / 576460752303423488⟩], ![⟨(-105304533174827 : ℚ) / 576460752303423488, (-185556759764693 : ℚ) / 1152921504606846976⟩, ⟨(-2536197881963 : ℚ) / 9007199254740992, (-296973296829195 : ℚ) / 1152921504606846976⟩, ⟨(-144562198323743 : ℚ) / 576460752303423488, (-130274803009369 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg8Trace.Q3.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
