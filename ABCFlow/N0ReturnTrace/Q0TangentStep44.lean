/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState45
import ABCFlow.N0ReturnData.Q0TangentState44
import ABCFlow.N0ReturnTrace.Q0Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(4403719935395 : ℚ) / 72057594037927936, (82488275722311 : ℚ) / 1152921504606846976⟩, ⟨(-13736248225039 : ℚ) / 288230376151711744, (-45594816225091 : ℚ) / 1152921504606846976⟩, ⟨(48634087666509 : ℚ) / 1152921504606846976, (14329774193683 : ℚ) / 288230376151711744⟩], ![⟨(356878568441893 : ℚ) / 1152921504606846976, (211721013773417 : ℚ) / 576460752303423488⟩, ⟨(-443567287198031 : ℚ) / 576460752303423488, (-856972890832759 : ℚ) / 1152921504606846976⟩, ⟨(-154514051178311 : ℚ) / 576460752303423488, (-231039462401507 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.N0ReturnTrace.Q0.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
