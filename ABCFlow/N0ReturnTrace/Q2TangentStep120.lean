/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState121
import ABCFlow.N0ReturnData.Q2TangentState120
import ABCFlow.N0ReturnTrace.Q2Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(56158700703217 : ℚ) / 288230376151711744, (267640537514319 : ℚ) / 1152921504606846976⟩, ⟨(15586176849427 : ℚ) / 288230376151711744, (114106956893711 : ℚ) / 1152921504606846976⟩, ⟨(-361889071076809 : ℚ) / 1152921504606846976, (-162144122438233 : ℚ) / 576460752303423488⟩], ![⟨(496708165539635 : ℚ) / 576460752303423488, (1192644822421325 : ℚ) / 1152921504606846976⟩, ⟨(381126107086297 : ℚ) / 1152921504606846976, (19151616010767 : ℚ) / 36028797018963968⟩, ⟨(-772798646710221 : ℚ) / 576460752303423488, (-337293759418337 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.N0ReturnTrace.Q2.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
