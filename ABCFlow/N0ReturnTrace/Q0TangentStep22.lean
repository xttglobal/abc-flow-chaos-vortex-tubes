/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState23
import ABCFlow.N0ReturnData.Q0TangentState22
import ABCFlow.N0ReturnTrace.Q0Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(3217267449741 : ℚ) / 1152921504606846976, (3644422980953 : ℚ) / 1152921504606846976⟩, ⟨(-451842053259 : ℚ) / 1152921504606846976, (-23522000895 : ℚ) / 72057594037927936⟩, ⟨(3213611147247 : ℚ) / 1152921504606846976, (1768717591291 : ℚ) / 576460752303423488⟩], ![⟨(-26444214752995 : ℚ) / 576460752303423488, (-10786039194195 : ℚ) / 288230376151711744⟩, ⟨(-74417859330683 : ℚ) / 144115188075855872, (-141971492082151 : ℚ) / 288230376151711744⟩, ⟨(-557053490565589 : ℚ) / 1152921504606846976, (-530913647107239 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.N0ReturnTrace.Q0.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
