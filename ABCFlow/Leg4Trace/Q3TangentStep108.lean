/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState109
import ABCFlow.Leg4Data.Q3TangentState108
import ABCFlow.Leg4Trace.Q3Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-15323511712901 : ℚ) / 288230376151711744, (-4290449618289 : ℚ) / 144115188075855872⟩, ⟨(-276363808940419 : ℚ) / 576460752303423488, (-473506057589285 : ℚ) / 1152921504606846976⟩, ⟨(-152595718627397 : ℚ) / 288230376151711744, (-264690060376823 : ℚ) / 576460752303423488⟩], ![⟨(-115919145441531 : ℚ) / 1152921504606846976, (-17767051517969 : ℚ) / 1152921504606846976⟩, ⟨(-1944022115163415 : ℚ) / 1152921504606846976, (-1652743090896923 : ℚ) / 1152921504606846976⟩, ⟨(-1043747868603079 : ℚ) / 576460752303423488, (-224816089879013 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg4Trace.Q3.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
