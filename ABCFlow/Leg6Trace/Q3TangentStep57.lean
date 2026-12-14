/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState58
import ABCFlow.Leg6Data.Q3TangentState57
import ABCFlow.Leg6Trace.Q3Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(-51956193025571 : ℚ) / 1152921504606846976, (-41960656417861 : ℚ) / 1152921504606846976⟩, ⟨(-82675828543621 : ℚ) / 1152921504606846976, (-36084212415311 : ℚ) / 576460752303423488⟩, ⟨(58304621529093 : ℚ) / 1152921504606846976, (4167468865951 : ℚ) / 72057594037927936⟩], ![⟨(-48792659989959 : ℚ) / 144115188075855872, (-293470279167707 : ℚ) / 1152921504606846976⟩, ⟨(-783290785427875 : ℚ) / 1152921504606846976, (-167218565744753 : ℚ) / 288230376151711744⟩, ⟨(717738303846213 : ℚ) / 1152921504606846976, (12285265998637 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg6Trace.Q3.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
