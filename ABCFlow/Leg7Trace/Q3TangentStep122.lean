/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState123
import ABCFlow.Leg7Data.Q3TangentState122
import ABCFlow.Leg7Trace.Q3Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(288094416300125 : ℚ) / 1152921504606846976, (345170203822501 : ℚ) / 1152921504606846976⟩, ⟨(14088223006461 : ℚ) / 144115188075855872, (178003869097957 : ℚ) / 1152921504606846976⟩, ⟨(-223078173221909 : ℚ) / 576460752303423488, (-24554723422847 : ℚ) / 72057594037927936⟩], ![⟨(77904282329989 : ℚ) / 72057594037927936, (1511190998221791 : ℚ) / 1152921504606846976⟩, ⟨(592694404980179 : ℚ) / 1152921504606846976, (885146187131585 : ℚ) / 1152921504606846976⟩, ⟨(-1890723942347903 : ℚ) / 1152921504606846976, (-809576987505755 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg7Trace.Q3.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
