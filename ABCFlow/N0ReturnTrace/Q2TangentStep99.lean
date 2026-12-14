/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState100
import ABCFlow.N0ReturnData.Q2TangentState99
import ABCFlow.N0ReturnTrace.Q2Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-60906841951977 : ℚ) / 288230376151711744, (-112299028698115 : ℚ) / 576460752303423488⟩, ⟨(-142191295673489 : ℚ) / 144115188075855872, (-1055290675898351 : ℚ) / 1152921504606846976⟩, ⟨(-1198882992076697 : ℚ) / 1152921504606846976, (-70037347252707 : ℚ) / 72057594037927936⟩], ![⟨(-804403590469375 : ℚ) / 1152921504606846976, (-717978399753157 : ℚ) / 1152921504606846976⟩, ⟨(-4116259908254891 : ℚ) / 1152921504606846976, (-3800106484465775 : ℚ) / 1152921504606846976⟩, ⟨(-4215309549759283 : ℚ) / 1152921504606846976, (-3917602308372965 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.N0ReturnTrace.Q2.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
