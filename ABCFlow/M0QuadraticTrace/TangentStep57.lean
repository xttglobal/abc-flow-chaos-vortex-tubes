/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState58
import ABCFlow.M0QuadraticData.TangentState57
import ABCFlow.M0QuadraticTrace.Step57

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step57 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(-127200480911465 : ℚ) / 288230376151711744, (-449609289686339 : ℚ) / 1152921504606846976⟩, ⟨(348813949580103 : ℚ) / 1152921504606846976, (397536441904151 : ℚ) / 1152921504606846976⟩, ⟨(-112657745743809 : ℚ) / 288230376151711744, (-24494382459929 : ℚ) / 72057594037927936⟩], ![⟨(2500737211488829 : ℚ) / 1152921504606846976, (2873804187743593 : ℚ) / 1152921504606846976⟩, ⟨(-2215654300086771 : ℚ) / 1152921504606846976, (-58192850748027 : ℚ) / 36028797018963968⟩, ⟨(2587484434405549 : ℚ) / 1152921504606846976, (1474592646148971 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts M0QuadraticTrace.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
