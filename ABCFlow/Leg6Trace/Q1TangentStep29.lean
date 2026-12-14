/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState30
import ABCFlow.Leg6Data.Q1TangentState29
import ABCFlow.Leg6Trace.Q1Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(818039025563 : ℚ) / 1152921504606846976, (966713740995 : ℚ) / 288230376151711744⟩, ⟨(-2681391858927 : ℚ) / 72057594037927936, (-5206447278687 : ℚ) / 144115188075855872⟩, ⟨(-19989383717313 : ℚ) / 1152921504606846976, (-18986381444985 : ℚ) / 1152921504606846976⟩], ![⟨(-296791166341735 : ℚ) / 1152921504606846976, (-68909190204885 : ℚ) / 288230376151711744⟩, ⟨(1096456227993997 : ℚ) / 1152921504606846976, (576315404397771 : ℚ) / 576460752303423488⟩, ⟨(660032580692033 : ℚ) / 576460752303423488, (86062633246941 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg6Trace.Q1.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
