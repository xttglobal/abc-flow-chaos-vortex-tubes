/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState125
import ABCFlow.Leg3Data.Q2TangentState124
import ABCFlow.Leg3Trace.Q2Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(359640624407293 : ℚ) / 1152921504606846976, (424726972891071 : ℚ) / 1152921504606846976⟩, ⟨(14977736331003 : ℚ) / 72057594037927936, (9561457705257 : ℚ) / 36028797018963968⟩, ⟨(-496269734197461 : ℚ) / 1152921504606846976, (-431972456894637 : ℚ) / 1152921504606846976⟩], ![⟨(885321190051107 : ℚ) / 576460752303423488, (2115312487900919 : ℚ) / 1152921504606846976⟩, ⟨(1278142146303259 : ℚ) / 1152921504606846976, (1623680431763119 : ℚ) / 1152921504606846976⟩, ⟨(-2464542497977963 : ℚ) / 1152921504606846976, (-263323816601123 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg3Trace.Q2.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
