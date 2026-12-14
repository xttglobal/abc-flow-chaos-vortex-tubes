/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState84
import ABCFlow.Leg4Data.Q2TangentState83
import ABCFlow.Leg4Trace.Q2Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(102739553117559 : ℚ) / 1152921504606846976, (57244453047195 : ℚ) / 576460752303423488⟩, ⟨(-276327095998717 : ℚ) / 1152921504606846976, (-31376867756909 : ℚ) / 144115188075855872⟩, ⟨(-154984625932501 : ℚ) / 576460752303423488, (-273270429487405 : ℚ) / 1152921504606846976⟩], ![⟨(153917357435721 : ℚ) / 576460752303423488, (91170633769729 : ℚ) / 288230376151711744⟩, ⟨(-1087905300374247 : ℚ) / 1152921504606846976, (-252623752585315 : ℚ) / 288230376151711744⟩, ⟨(-113746618476765 : ℚ) / 144115188075855872, (-763935988012689 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg4Trace.Q2.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
