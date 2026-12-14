/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState46
import ABCFlow.Leg6Data.Q1TangentState45
import ABCFlow.Leg6Trace.Q1Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(9442793453235 : ℚ) / 1152921504606846976, (11147336194881 : ℚ) / 1152921504606846976⟩, ⟨(-11855346904113 : ℚ) / 576460752303423488, (-23143768432617 : ℚ) / 1152921504606846976⟩, ⟨(6101564078915 : ℚ) / 576460752303423488, (7001336601097 : ℚ) / 576460752303423488⟩], ![⟨(169494607020685 : ℚ) / 1152921504606846976, (175908666531981 : ℚ) / 1152921504606846976⟩, ⟨(15554408582387 : ℚ) / 576460752303423488, (80390114973843 : ℚ) / 1152921504606846976⟩, ⟨(508395875056915 : ℚ) / 1152921504606846976, (532532145870879 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg6Trace.Q1.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
