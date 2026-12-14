/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState121
import ABCFlow.Leg3Data.Q3TangentState120
import ABCFlow.Leg3Trace.Q3Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(24336550729607 : ℚ) / 144115188075855872, (115771341987291 : ℚ) / 576460752303423488⟩, ⟨(49424040260005 : ℚ) / 1152921504606846976, (47158798444473 : ℚ) / 576460752303423488⟩, ⟨(-316244206539873 : ℚ) / 1152921504606846976, (-284627601536129 : ℚ) / 1152921504606846976⟩], ![⟨(972287197006613 : ℚ) / 1152921504606846976, (1164669717910325 : ℚ) / 1152921504606846976⟩, ⟨(175674195825531 : ℚ) / 576460752303423488, (4513036233025 : ℚ) / 9007199254740992⟩, ⟨(-760739997731713 : ℚ) / 576460752303423488, (-1334064050052167 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg3Trace.Q3.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
