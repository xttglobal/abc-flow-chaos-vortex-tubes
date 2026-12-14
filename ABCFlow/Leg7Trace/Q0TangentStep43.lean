/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState44
import ABCFlow.Leg7Data.Q0TangentState43
import ABCFlow.Leg7Trace.Q0Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(28810148327421 : ℚ) / 576460752303423488, (67324940539285 : ℚ) / 1152921504606846976⟩, ⟨(-42387533512931 : ℚ) / 1152921504606846976, (-35142412415869 : ℚ) / 1152921504606846976⟩, ⟨(39134415361463 : ℚ) / 1152921504606846976, (45920694863907 : ℚ) / 1152921504606846976⟩], ![⟨(278221696202567 : ℚ) / 1152921504606846976, (330497626006977 : ℚ) / 1152921504606846976⟩, ⟨(-919466103178525 : ℚ) / 1152921504606846976, (-451351424930213 : ℚ) / 576460752303423488⟩, ⟨(-486664822927799 : ℚ) / 1152921504606846976, (-421300041983463 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg7Trace.Q0.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
