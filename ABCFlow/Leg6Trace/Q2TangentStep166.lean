/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState167
import ABCFlow.Leg6Data.Q2TangentState166
import ABCFlow.Leg6Trace.Q2Step166

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step166 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step166
  inputBox := box166
  outputBox := box167
  tubeBox := ![![⟨(98434801616861 : ℚ) / 1152921504606846976, (72729197075757 : ℚ) / 576460752303423488⟩, ⟨(844047559531359 : ℚ) / 1152921504606846976, (986209971972689 : ℚ) / 1152921504606846976⟩, ⟨(921413712465979 : ℚ) / 1152921504606846976, (535765687674015 : ℚ) / 576460752303423488⟩], ![⟨(-141259358014959 : ℚ) / 1152921504606846976, (-858595677155 : ℚ) / 144115188075855872⟩, ⟨(-2541677143252531 : ℚ) / 1152921504606846976, (-1075442991099889 : ℚ) / 576460752303423488⟩, ⟨(-318397148653199 : ℚ) / 144115188075855872, (-1073805807301371 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step166_accepted : step166.check = true := by
  apply step166.check_of_parts ABCFlow.Leg6Trace.Q2.step166_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
