/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState134
import ABCFlow.Leg6Data.Q2TangentState133
import ABCFlow.Leg6Trace.Q2Step133

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step133 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step133
  inputBox := box133
  outputBox := box134
  tubeBox := ![![⟨(-435556642633869 : ℚ) / 1152921504606846976, (-95650050507727 : ℚ) / 288230376151711744⟩, ⟨(92799018990129 : ℚ) / 288230376151711744, (416298496631183 : ℚ) / 1152921504606846976⟩, ⟨(-47758649546661 : ℚ) / 1152921504606846976, (24971206899953 : ℚ) / 1152921504606846976⟩], ![⟨(1262835798582367 : ℚ) / 1152921504606846976, (1536846954157261 : ℚ) / 1152921504606846976⟩, ⟨(-1963186103356373 : ℚ) / 1152921504606846976, (-1693665498670185 : ℚ) / 1152921504606846976⟩, ⟨(40562768271025 : ℚ) / 72057594037927936, (235329624269693 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step133_accepted : step133.check = true := by
  apply step133.check_of_parts ABCFlow.Leg6Trace.Q2.step133_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
