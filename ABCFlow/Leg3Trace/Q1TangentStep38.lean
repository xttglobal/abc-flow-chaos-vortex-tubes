/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState39
import ABCFlow.Leg3Data.Q1TangentState38
import ABCFlow.Leg3Trace.Q1Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(24325957560637 : ℚ) / 1152921504606846976, (28278536869345 : ℚ) / 1152921504606846976⟩, ⟨(-7660503158851 : ℚ) / 576460752303423488, (-12595453536575 : ℚ) / 1152921504606846976⟩, ⟨(2102326560577 : ℚ) / 144115188075855872, (607149353247 : ℚ) / 36028797018963968⟩], ![⟨(15359544536971 : ℚ) / 144115188075855872, (36989699788817 : ℚ) / 288230376151711744⟩, ⟨(-401315573982999 : ℚ) / 576460752303423488, (-799660111244395 : ℚ) / 1152921504606846976⟩, ⟨(-607926545994793 : ℚ) / 1152921504606846976, (-575041944169095 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg3Trace.Q1.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
