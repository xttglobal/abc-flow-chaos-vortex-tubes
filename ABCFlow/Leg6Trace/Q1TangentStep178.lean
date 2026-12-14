/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState179
import ABCFlow.Leg6Data.Q1TangentState178
import ABCFlow.Leg6Trace.Q1Step178

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step178 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step178
  inputBox := box178
  outputBox := box179
  tubeBox := ![![⟨(-118754328049949 : ℚ) / 576460752303423488, (-191067927825475 : ℚ) / 1152921504606846976⟩, ⟨(56995929070201 : ℚ) / 1152921504606846976, (61921672529531 : ℚ) / 576460752303423488⟩, ⟨(197135634530987 : ℚ) / 576460752303423488, (418638070312365 : ℚ) / 1152921504606846976⟩], ![⟨(683607014175409 : ℚ) / 1152921504606846976, (849406596416045 : ℚ) / 1152921504606846976⟩, ⟨(-262046487381199 : ℚ) / 1152921504606846976, (-4363354672289 : ℚ) / 144115188075855872⟩, ⟨(-590093812083681 : ℚ) / 576460752303423488, (-1044709608127751 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step178_accepted : step178.check = true := by
  apply step178.check_of_parts ABCFlow.Leg6Trace.Q1.step178_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
