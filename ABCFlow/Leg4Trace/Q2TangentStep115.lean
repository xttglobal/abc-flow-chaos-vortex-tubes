/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState116
import ABCFlow.Leg4Data.Q2TangentState115
import ABCFlow.Leg4Trace.Q2Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(75178250010029 : ℚ) / 1152921504606846976, (94969064468745 : ℚ) / 1152921504606846976⟩, ⟨(-48739820720737 : ℚ) / 288230376151711744, (-152987996896253 : ℚ) / 1152921504606846976⟩, ⟨(-313172986204041 : ℚ) / 1152921504606846976, (-145468083053029 : ℚ) / 576460752303423488⟩], ![⟨(89026792471239 : ℚ) / 288230376151711744, (435560683785565 : ℚ) / 1152921504606846976⟩, ⟨(-81997245707913 : ℚ) / 144115188075855872, (-490373900868369 : ℚ) / 1152921504606846976⟩, ⟨(-1118529465991525 : ℚ) / 1152921504606846976, (-520990400103251 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg4Trace.Q2.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
