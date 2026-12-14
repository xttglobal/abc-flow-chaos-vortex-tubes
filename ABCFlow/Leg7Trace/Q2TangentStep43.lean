/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState44
import ABCFlow.Leg7Data.Q2TangentState43
import ABCFlow.Leg7Trace.Q2Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(57559947759609 : ℚ) / 1152921504606846976, (67253124074667 : ℚ) / 1152921504606846976⟩, ⟨(-2645118901939 : ℚ) / 72057594037927936, (-35087976186951 : ℚ) / 1152921504606846976⟩, ⟨(19543539637315 : ℚ) / 576460752303423488, (45863363215025 : ℚ) / 1152921504606846976⟩], ![⟨(17481039233675 : ℚ) / 72057594037927936, (332210212073771 : ℚ) / 1152921504606846976⟩, ⟨(-921941820024887 : ℚ) / 1152921504606846976, (-452513708204603 : ℚ) / 576460752303423488⟩, ⟨(-487304562247235 : ℚ) / 1152921504606846976, (-52722258131249 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg7Trace.Q2.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
