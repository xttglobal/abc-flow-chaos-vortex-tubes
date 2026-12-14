/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState76
import ABCFlow.Leg6Data.Q1TangentState75
import ABCFlow.Leg6Trace.Q1Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(-51176519473673 : ℚ) / 1152921504606846976, (-21451376389099 : ℚ) / 576460752303423488⟩, ⟨(-80095931941921 : ℚ) / 1152921504606846976, (-9127274262865 : ℚ) / 144115188075855872⟩, ⟨(3111748596013 : ℚ) / 1152921504606846976, (3438239130537 : ℚ) / 288230376151711744⟩], ![⟨(-419319608215421 : ℚ) / 1152921504606846976, (-170610532084007 : ℚ) / 576460752303423488⟩, ⟨(-7356172569661 : ℚ) / 9007199254740992, (-442233208571351 : ℚ) / 576460752303423488⟩, ⟨(-105924704124743 : ℚ) / 1152921504606846976, (1372852838295 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg6Trace.Q1.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
