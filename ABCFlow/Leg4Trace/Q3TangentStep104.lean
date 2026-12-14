/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState105
import ABCFlow.Leg4Data.Q3TangentState104
import ABCFlow.Leg4Trace.Q3Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-169268135935217 : ℚ) / 1152921504606846976, (-138998810229881 : ℚ) / 1152921504606846976⟩, ⟨(-111896106281955 : ℚ) / 144115188075855872, (-395850731071485 : ℚ) / 576460752303423488⟩, ⟨(-959724025527501 : ℚ) / 1152921504606846976, (-855007144587361 : ℚ) / 1152921504606846976⟩], ![⟨(-125203031257599 : ℚ) / 288230376151711744, (-385300482548099 : ℚ) / 1152921504606846976⟩, ⟨(-1568014885485669 : ℚ) / 576460752303423488, (-1378157762257739 : ℚ) / 576460752303423488⟩, ⟨(-408998870113073 : ℚ) / 144115188075855872, (-2892676829824273 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg4Trace.Q3.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
