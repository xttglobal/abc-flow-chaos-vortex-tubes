/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState21
import ABCFlow.Leg7Data.Q1TangentState20
import ABCFlow.Leg7Trace.Q1Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(1249848571951 : ℚ) / 576460752303423488, (2831380086887 : ℚ) / 1152921504606846976⟩, ⟨(-379830566911 : ℚ) / 1152921504606846976, (-44623500511 : ℚ) / 144115188075855872⟩, ⟨(2629006783827 : ℚ) / 1152921504606846976, (2885966457699 : ℚ) / 1152921504606846976⟩], ![⟨(-36440940155993 : ℚ) / 576460752303423488, (-30648152161245 : ℚ) / 576460752303423488⟩, ⟨(-555987943895697 : ℚ) / 1152921504606846976, (-525562009042199 : ℚ) / 1152921504606846976⟩, ⟨(-526154173545869 : ℚ) / 1152921504606846976, (-497136066244923 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg7Trace.Q1.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
