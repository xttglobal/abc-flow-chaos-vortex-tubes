/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState91
import ABCFlow.Leg7Data.Q3TangentState90
import ABCFlow.Leg7Trace.Q3Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-63051787558601 : ℚ) / 1152921504606846976, (-26685956333267 : ℚ) / 1152921504606846976⟩, ⟨(-807874964091899 : ℚ) / 1152921504606846976, (-709641301192777 : ℚ) / 1152921504606846976⟩, ⟨(-53427697231275 : ℚ) / 72057594037927936, (-761655345685957 : ℚ) / 1152921504606846976⟩], ![⟨(-148169799068487 : ℚ) / 576460752303423488, (-5463887147769 : ℚ) / 36028797018963968⟩, ⟨(-184305796781329 : ℚ) / 72057594037927936, (-2590336509919849 : ℚ) / 1152921504606846976⟩, ⟨(-45300776850243 : ℚ) / 18014398509481984, (-2544607153575963 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg7Trace.Q3.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
