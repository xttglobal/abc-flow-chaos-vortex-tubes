/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState120
import ABCFlow.Leg7Data.Q2TangentState119
import ABCFlow.Leg7Trace.Q2Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(181620462857005 : ℚ) / 1152921504606846976, (218250692637175 : ℚ) / 1152921504606846976⟩, ⟨(-30359124031871 : ℚ) / 1152921504606846976, (19092382246805 : ℚ) / 1152921504606846976⟩, ⟨(-10712163508031 : ℚ) / 36028797018963968, (-79648899629871 : ℚ) / 288230376151711744⟩], ![⟨(200503428926563 : ℚ) / 288230376151711744, (484290760452863 : ℚ) / 576460752303423488⟩, ⟨(-7223666244553 : ℚ) / 1152921504606846976, (207440966343407 : ℚ) / 1152921504606846976⟩, ⟨(-1388314605734733 : ℚ) / 1152921504606846976, (-312503570876331 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg7Trace.Q2.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
