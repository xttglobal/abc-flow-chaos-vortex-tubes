/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState84
import ABCFlow.N0ReturnData.Q0TangentState83
import ABCFlow.N0ReturnTrace.Q0Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(41804498908781 : ℚ) / 576460752303423488, (3092897361805 : ℚ) / 36028797018963968⟩, ⟨(-168122499827143 : ℚ) / 576460752303423488, (-300315120362203 : ℚ) / 1152921504606846976⟩, ⟨(-382541799440363 : ℚ) / 1152921504606846976, (-169845939378177 : ℚ) / 576460752303423488⟩], ![⟨(112963784841009 : ℚ) / 576460752303423488, (145339273887733 : ℚ) / 576460752303423488⟩, ⟨(-1319809788742733 : ℚ) / 1152921504606846976, (-1199125955310601 : ℚ) / 1152921504606846976⟩, ⟨(-75064888973257 : ℚ) / 72057594037927936, (-1031310294606953 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.N0ReturnTrace.Q0.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
