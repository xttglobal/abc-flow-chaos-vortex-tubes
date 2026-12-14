/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState148
import ABCFlow.Leg6Data.Q2TangentState147
import ABCFlow.Leg6Trace.Q2Step147

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step147 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step147
  inputBox := box147
  outputBox := box148
  tubeBox := ![![⟨(-74098182473875 : ℚ) / 1152921504606846976, (-4430583781677 : ℚ) / 144115188075855872⟩, ⟨(720531348605503 : ℚ) / 1152921504606846976, (413171094855283 : ℚ) / 576460752303423488⟩, ⟨(816319486511063 : ℚ) / 1152921504606846976, (230035456236761 : ℚ) / 288230376151711744⟩], ![⟨(-44303371279653 : ℚ) / 576460752303423488, (10120603615883 : ℚ) / 1152921504606846976⟩, ⟨(-553258908150233 : ℚ) / 288230376151711744, (-1933160681642371 : ℚ) / 1152921504606846976⟩, ⟨(-2025109659120039 : ℚ) / 1152921504606846976, (-862563362623697 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step147_accepted : step147.check = true := by
  apply step147.check_of_parts ABCFlow.Leg6Trace.Q2.step147_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
