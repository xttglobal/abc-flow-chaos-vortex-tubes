/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState146
import ABCFlow.Leg6Data.Q2TangentState145
import ABCFlow.Leg6Trace.Q2Step145

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step145 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step145
  inputBox := box145
  outputBox := box146
  tubeBox := ![![⟨(-66769317868287 : ℚ) / 576460752303423488, (-103766798079437 : ℚ) / 1152921504606846976⟩, ⟨(560419007702493 : ℚ) / 1152921504606846976, (638071443310417 : ℚ) / 1152921504606846976⟩, ⟨(81338657100955 : ℚ) / 144115188075855872, (733308096422173 : ℚ) / 1152921504606846976⟩], ![⟨(19888121384201 : ℚ) / 288230376151711744, (167631950237439 : ℚ) / 1152921504606846976⟩, ⟨(-443764755068335 : ℚ) / 288230376151711744, (-393932679405145 : ℚ) / 288230376151711744⟩, ⟨(-1541811803264093 : ℚ) / 1152921504606846976, (-1298363728082993 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step145_accepted : step145.check = true := by
  apply step145.check_of_parts ABCFlow.Leg6Trace.Q2.step145_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
