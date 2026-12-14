/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState141
import ABCFlow.Leg6Data.Q1TangentState140
import ABCFlow.Leg6Trace.Q1Step140

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step140 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step140
  inputBox := box140
  outputBox := box141
  tubeBox := ![![⟨(-234720233055671 : ℚ) / 1152921504606846976, (-213909689449539 : ℚ) / 1152921504606846976⟩, ⟨(21970386683117 : ℚ) / 72057594037927936, (377507428603129 : ℚ) / 1152921504606846976⟩, ⟨(348151565125249 : ℚ) / 1152921504606846976, (50475000409903 : ℚ) / 144115188075855872⟩], ![⟨(107509166894369 : ℚ) / 288230376151711744, (531815229394467 : ℚ) / 1152921504606846976⟩, ⟨(-624080655175391 : ℚ) / 576460752303423488, (-1208215150576021 : ℚ) / 1152921504606846976⟩, ⟨(-636632765944397 : ℚ) / 1152921504606846976, (-454518507479053 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step140_accepted : step140.check = true := by
  apply step140.check_of_parts ABCFlow.Leg6Trace.Q1.step140_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
