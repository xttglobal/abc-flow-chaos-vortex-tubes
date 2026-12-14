/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState84
import ABCFlow.Leg4Data.Q3TangentState83
import ABCFlow.Leg4Trace.Q3Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(102928201380917 : ℚ) / 1152921504606846976, (28670756048725 : ℚ) / 288230376151711744⟩, ⟨(-8635581715645 : ℚ) / 36028797018963968, (-62762834668289 : ℚ) / 288230376151711744⟩, ⟨(-154958807328453 : ℚ) / 576460752303423488, (-273206012586725 : ℚ) / 1152921504606846976⟩], ![⟨(38788258947859 : ℚ) / 144115188075855872, (367434270024963 : ℚ) / 1152921504606846976⟩, ⟨(-273255576622161 : ℚ) / 288230376151711744, (-1015277836235857 : ℚ) / 1152921504606846976⟩, ⟨(-457493953955035 : ℚ) / 576460752303423488, (-384115751977979 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg4Trace.Q3.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
