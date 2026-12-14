/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState39
import ABCFlow.Leg6Data.Q0TangentState38
import ABCFlow.Leg6Trace.Q0Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(16106325075039 : ℚ) / 1152921504606846976, (16417779654203 : ℚ) / 1152921504606846976⟩, ⟨(-14498784094329 : ℚ) / 576460752303423488, (-13488422983783 : ℚ) / 576460752303423488⟩, ⟨(-805371269957 : ℚ) / 576460752303423488, (123876893797 : ℚ) / 144115188075855872⟩], ![⟨(66476777306189 : ℚ) / 1152921504606846976, (105354506495451 : ℚ) / 1152921504606846976⟩, ⟨(222839284055925 : ℚ) / 576460752303423488, (16874229617885 : ℚ) / 36028797018963968⟩, ⟨(24004001598539 : ℚ) / 36028797018963968, (844488619019879 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg6Trace.Q0.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
