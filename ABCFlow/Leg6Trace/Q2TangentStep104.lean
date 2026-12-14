/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState105
import ABCFlow.Leg6Data.Q2TangentState104
import ABCFlow.Leg6Trace.Q2Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-13264749603211 : ℚ) / 144115188075855872, (-45356565483269 : ℚ) / 576460752303423488⟩, ⟨(1377094140179 : ℚ) / 576460752303423488, (16464111480631 : ℚ) / 1152921504606846976⟩, ⟨(-29995666177303 : ℚ) / 288230376151711744, (-27902928180777 : ℚ) / 288230376151711744⟩], ![⟨(364397345844545 : ℚ) / 1152921504606846976, (108254795656197 : ℚ) / 288230376151711744⟩, ⟨(-1134815509868779 : ℚ) / 1152921504606846976, (-138714990590491 : ℚ) / 144115188075855872⟩, ⟨(-573693153790101 : ℚ) / 1152921504606846976, (-484395199843717 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg6Trace.Q2.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
