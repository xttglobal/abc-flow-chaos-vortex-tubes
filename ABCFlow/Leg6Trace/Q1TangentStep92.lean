/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState93
import ABCFlow.Leg6Data.Q1TangentState92
import ABCFlow.Leg6Trace.Q1Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-10235597292023 : ℚ) / 576460752303423488, (-2315174871801 : ℚ) / 144115188075855872⟩, ⟨(-59572726387475 : ℚ) / 1152921504606846976, (-29203028470173 : ℚ) / 576460752303423488⟩, ⟨(-75440061747101 : ℚ) / 1152921504606846976, (-18224091514587 : ℚ) / 288230376151711744⟩], ![⟨(19257438607303 : ℚ) / 576460752303423488, (25622076165247 : ℚ) / 576460752303423488⟩, ⟨(-1048872689400495 : ℚ) / 1152921504606846976, (-1031155024041033 : ℚ) / 1152921504606846976⟩, ⟨(-948480801718885 : ℚ) / 1152921504606846976, (-932731067955907 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg6Trace.Q1.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
