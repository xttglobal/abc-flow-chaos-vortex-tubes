/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState100
import ABCFlow.Leg7Data.Q3TangentState99
import ABCFlow.Leg7Trace.Q3Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-143273862092401 : ℚ) / 576460752303423488, (-68849386971277 : ℚ) / 288230376151711744⟩, ⟨(-169786311124073 : ℚ) / 144115188075855872, (-323554588470571 : ℚ) / 288230376151711744⟩, ⟨(-1419811815177043 : ℚ) / 1152921504606846976, (-1362773821748391 : ℚ) / 1152921504606846976⟩], ![⟨(-239641417154401 : ℚ) / 288230376151711744, (-894237121661509 : ℚ) / 1152921504606846976⟩, ⟨(-4866542665885079 : ℚ) / 1152921504606846976, (-4608672927328039 : ℚ) / 1152921504606846976⟩, ⟨(-2469642495388135 : ℚ) / 576460752303423488, (-4710782907844383 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg7Trace.Q3.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
