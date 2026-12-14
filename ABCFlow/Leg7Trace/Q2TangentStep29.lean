/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState30
import ABCFlow.Leg7Data.Q2TangentState29
import ABCFlow.Leg7Trace.Q2Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(7706848123187 : ℚ) / 1152921504606846976, (8795640813913 : ℚ) / 1152921504606846976⟩, ⟨(-2462769444281 : ℚ) / 1152921504606846976, (-969457596985 : ℚ) / 576460752303423488⟩, ⟨(6339826794595 : ℚ) / 1152921504606846976, (7048790850913 : ℚ) / 1152921504606846976⟩], ![⟨(2935538674217 : ℚ) / 1152921504606846976, (5585446003155 : ℚ) / 576460752303423488⟩, ⟨(-24949860508737 : ℚ) / 36028797018963968, (-775005884568069 : ℚ) / 1152921504606846976⟩, ⟨(-739212149115407 : ℚ) / 1152921504606846976, (-360384899433847 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg7Trace.Q2.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
