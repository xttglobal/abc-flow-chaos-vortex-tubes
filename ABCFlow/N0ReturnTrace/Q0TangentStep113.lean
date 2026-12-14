/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState114
import ABCFlow.N0ReturnData.Q0TangentState113
import ABCFlow.N0ReturnTrace.Q0Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(33750545379565 : ℚ) / 576460752303423488, (10759700174377 : ℚ) / 144115188075855872⟩, ⟨(-49377384364305 : ℚ) / 288230376151711744, (-157446284324083 : ℚ) / 1152921504606846976⟩, ⟨(-301730637105895 : ℚ) / 1152921504606846976, (-278735349504945 : ℚ) / 1152921504606846976⟩], ![⟨(176750811489455 : ℚ) / 576460752303423488, (53632940992429 : ℚ) / 144115188075855872⟩, ⟨(-687019578570939 : ℚ) / 1152921504606846976, (-262293228614995 : ℚ) / 576460752303423488⟩, ⟨(-69595420867889 : ℚ) / 72057594037927936, (-1035911669058685 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.N0ReturnTrace.Q0.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
