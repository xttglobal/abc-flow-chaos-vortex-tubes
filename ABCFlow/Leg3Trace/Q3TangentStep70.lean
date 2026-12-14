/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState71
import ABCFlow.Leg3Data.Q3TangentState70
import ABCFlow.Leg3Trace.Q3Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(280355057430963 : ℚ) / 1152921504606846976, (322537303832779 : ℚ) / 1152921504606846976⟩, ⟨(-313794138099419 : ℚ) / 1152921504606846976, (-68452183014939 : ℚ) / 288230376151711744⟩, ⟨(93677427341593 : ℚ) / 1152921504606846976, (17965531656561 : ℚ) / 144115188075855872⟩], ![⟨(193201978288937 : ℚ) / 144115188075855872, (917346320414195 : ℚ) / 576460752303423488⟩, ⟨(-2095871194065499 : ℚ) / 1152921504606846976, (-1803883559711589 : ℚ) / 1152921504606846976⟩, ⟨(977166761209425 : ℚ) / 1152921504606846976, (319321941460151 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg3Trace.Q3.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
