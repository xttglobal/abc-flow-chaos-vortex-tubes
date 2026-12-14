/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState97
import ABCFlow.Leg4Data.Q0TangentState96
import ABCFlow.Leg4Trace.Q0Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-218930818623089 : ℚ) / 1152921504606846976, (-11690789376419 : ℚ) / 72057594037927936⟩, ⟨(-1189742634864347 : ℚ) / 1152921504606846976, (-549247783600477 : ℚ) / 576460752303423488⟩, ⟨(-611685828271831 : ℚ) / 576460752303423488, (-565623850795893 : ℚ) / 576460752303423488⟩], ![⟨(-740293070534055 : ℚ) / 1152921504606846976, (-639832184068827 : ℚ) / 1152921504606846976⟩, ⟨(-512380780106367 : ℚ) / 144115188075855872, (-3764518298997237 : ℚ) / 1152921504606846976⟩, ⟨(-2045059486610521 : ℚ) / 576460752303423488, (-3744712237160537 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg4Trace.Q0.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
