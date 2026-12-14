/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState114
import ABCFlow.Leg3Data.Q3TangentState113
import ABCFlow.Leg3Trace.Q3Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(57446138229647 : ℚ) / 1152921504606846976, (18417119507731 : ℚ) / 288230376151711744⟩, ⟨(-181412922123327 : ℚ) / 1152921504606846976, (-145646907945359 : ℚ) / 1152921504606846976⟩, ⟨(-271271293235283 : ℚ) / 1152921504606846976, (-15624048927181 : ℚ) / 72057594037927936⟩], ![⟨(43126541251549 : ℚ) / 144115188075855872, (209772129825141 : ℚ) / 576460752303423488⟩, ⟨(-180848262220753 : ℚ) / 288230376151711744, (-139716926827731 : ℚ) / 288230376151711744⟩, ⟨(-1138570038323371 : ℚ) / 1152921504606846976, (-65998233543471 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg3Trace.Q3.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
