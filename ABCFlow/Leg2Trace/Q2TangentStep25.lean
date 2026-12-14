/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState26
import ABCFlow.Leg2Data.Q2TangentState25
import ABCFlow.Leg2Trace.Q2Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(4354362704689 : ℚ) / 1152921504606846976, (2472786367105 : ℚ) / 576460752303423488⟩, ⟨(-443064263827 : ℚ) / 576460752303423488, (-340332588827 : ℚ) / 576460752303423488⟩, ⟨(3996963287813 : ℚ) / 1152921504606846976, (4414756310601 : ℚ) / 1152921504606846976⟩], ![⟨(-849384611621 : ℚ) / 36028797018963968, (-4770044818907 : ℚ) / 288230376151711744⟩, ⟨(-670637829740235 : ℚ) / 1152921504606846976, (-161328933624513 : ℚ) / 288230376151711744⟩, ⟨(-625150128562831 : ℚ) / 1152921504606846976, (-150558576964671 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg2Trace.Q2.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
