/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState16
import ABCFlow.Leg4Data.Q3TangentState15
import ABCFlow.Leg4Trace.Q3Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(991372546565 : ℚ) / 1152921504606846976, (73300773675 : ℚ) / 72057594037927936⟩, ⟨(-33566756367 : ℚ) / 72057594037927936, (-218270796727 : ℚ) / 576460752303423488⟩, ⟨(1418294495421 : ℚ) / 1152921504606846976, (1528762498251 : ℚ) / 1152921504606846976⟩], ![⟨(-73617181198243 : ℚ) / 576460752303423488, (-127709927499661 : ℚ) / 1152921504606846976⟩, ⟨(-50505595274617 : ℚ) / 144115188075855872, (-377140203802243 : ℚ) / 1152921504606846976⟩, ⟨(-23275394322323 : ℚ) / 72057594037927936, (-21540438581083 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg4Trace.Q3.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
