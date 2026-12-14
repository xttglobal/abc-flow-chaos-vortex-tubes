/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState79
import ABCFlow.Leg6Data.Q0TangentState78
import ABCFlow.Leg6Trace.Q0Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(-16367424883171 : ℚ) / 576460752303423488, (-1722757201235 : ℚ) / 72057594037927936⟩, ⟨(-66093641662487 : ℚ) / 1152921504606846976, (-31265698879355 : ℚ) / 576460752303423488⟩, ⟨(-20147778868315 : ℚ) / 1152921504606846976, (-1541662204201 : ℚ) / 144115188075855872⟩], ![⟨(-7609892411081 : ℚ) / 36028797018963968, (-193271272286129 : ℚ) / 1152921504606846976⟩, ⟨(-845370246596921 : ℚ) / 1152921504606846976, (-103020380048141 : ℚ) / 144115188075855872⟩, ⟨(-46085598570765 : ℚ) / 144115188075855872, (-70081141302373 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg6Trace.Q0.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
