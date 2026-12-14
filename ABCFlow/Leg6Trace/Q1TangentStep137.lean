/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState138
import ABCFlow.Leg6Data.Q1TangentState137
import ABCFlow.Leg6Trace.Q1Step137

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step137 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step137
  inputBox := box137
  outputBox := box138
  tubeBox := ![![⟨(-297652487690249 : ℚ) / 1152921504606846976, (-134630702969185 : ℚ) / 576460752303423488⟩, ⟨(324233239786645 : ℚ) / 1152921504606846976, (334191338580057 : ℚ) / 1152921504606846976⟩, ⟨(95661964934771 : ℚ) / 576460752303423488, (61837041637177 : ℚ) / 288230376151711744⟩], ![⟨(342917547700051 : ℚ) / 576460752303423488, (417644016767631 : ℚ) / 576460752303423488⟩, ⟨(-1353083416353065 : ℚ) / 1152921504606846976, (-1238083067802187 : ℚ) / 1152921504606846976⟩, ⟨(-75410398580935 : ℚ) / 576460752303423488, (3347961253469 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step137_accepted : step137.check = true := by
  apply step137.check_of_parts ABCFlow.Leg6Trace.Q1.step137_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
