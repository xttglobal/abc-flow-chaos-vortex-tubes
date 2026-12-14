/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState123
import ABCFlow.Leg6Data.Q0TangentState122
import ABCFlow.Leg6Trace.Q0Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(-1035665334570381 : ℚ) / 1152921504606846976, (-494327124718919 : ℚ) / 576460752303423488⟩, ⟨(875520827210929 : ℚ) / 1152921504606846976, (931702304289747 : ℚ) / 1152921504606846976⟩, ⟨(-96625266057793 : ℚ) / 144115188075855872, (-371468884728165 : ℚ) / 576460752303423488⟩], ![⟨(4334775654483907 : ℚ) / 1152921504606846976, (2275919896031127 : ℚ) / 576460752303423488⟩, ⟨(-4834104078257105 : ℚ) / 1152921504606846976, (-4583338518144445 : ℚ) / 1152921504606846976⟩, ⟨(1768781406178605 : ℚ) / 576460752303423488, (3770394131627041 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg6Trace.Q0.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
