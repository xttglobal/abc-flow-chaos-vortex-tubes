/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState94
import ABCFlow.Leg8Data.Q1TangentState93
import ABCFlow.Leg8Trace.Q1Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-51620564302739 : ℚ) / 288230376151711744, (-83837824932875 : ℚ) / 576460752303423488⟩, ⟨(-581022999396113 : ℚ) / 576460752303423488, (-1055735988740077 : ℚ) / 1152921504606846976⟩, ⟨(-9350174273631 : ℚ) / 9007199254740992, (-1092418069332017 : ℚ) / 1152921504606846976⟩], ![⟨(-706456702957469 : ℚ) / 1152921504606846976, (-586725919037903 : ℚ) / 1152921504606846976⟩, ⟨(-123578468086371 : ℚ) / 36028797018963968, (-447731868225233 : ℚ) / 144115188075855872⟩, ⟨(-1958426629748509 : ℚ) / 576460752303423488, (-442616821896781 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg8Trace.Q1.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
