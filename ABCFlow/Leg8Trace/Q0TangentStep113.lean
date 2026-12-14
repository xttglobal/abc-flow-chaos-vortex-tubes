/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState114
import ABCFlow.Leg8Data.Q0TangentState113
import ABCFlow.Leg8Trace.Q0Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(70648233734685 : ℚ) / 1152921504606846976, (90616859018101 : ℚ) / 1152921504606846976⟩, ⟨(-108191698628179 : ℚ) / 576460752303423488, (-43235652922447 : ℚ) / 288230376151711744⟩, ⟨(-326014697552725 : ℚ) / 1152921504606846976, (-300412485797575 : ℚ) / 1152921504606846976⟩], ![⟨(350783969963129 : ℚ) / 1152921504606846976, (213562891539211 : ℚ) / 576460752303423488⟩, ⟨(-710561883526763 : ℚ) / 1152921504606846976, (-544892054806025 : ℚ) / 1152921504606846976⟩, ⟨(-565071700995097 : ℚ) / 576460752303423488, (-1048154481659419 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg8Trace.Q0.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
