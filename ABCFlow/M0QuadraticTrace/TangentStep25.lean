/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState26
import ABCFlow.M0QuadraticData.TangentState25
import ABCFlow.M0QuadraticTrace.Step25

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step25 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(-2276156851139 : ℚ) / 576460752303423488, (-62524661137 : ℚ) / 18014398509481984⟩, ⟨(351145023451 : ℚ) / 576460752303423488, (448020084893 : ℚ) / 576460752303423488⟩, ⟨(-3994322724269 : ℚ) / 1152921504606846976, (-901111247747 : ℚ) / 288230376151711744⟩], ![⟨(60818161727927 : ℚ) / 1152921504606846976, (32198002193399 : ℚ) / 576460752303423488⟩, ⟨(636098414551511 : ℚ) / 1152921504606846976, (660085724373917 : ℚ) / 1152921504606846976⟩, ⟨(634231382742307 : ℚ) / 1152921504606846976, (660934856758953 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts M0QuadraticTrace.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
