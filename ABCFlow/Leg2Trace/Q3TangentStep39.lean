/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState40
import ABCFlow.Leg2Data.Q3TangentState39
import ABCFlow.Leg2Trace.Q3Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(15165262107235 : ℚ) / 576460752303423488, (35308576522733 : ℚ) / 1152921504606846976⟩, ⟨(-19927755630023 : ℚ) / 1152921504606846976, (-8210396124417 : ℚ) / 576460752303423488⟩, ⟨(20831886806281 : ℚ) / 1152921504606846976, (24163729942637 : ℚ) / 1152921504606846976⟩], ![⟨(151274322208935 : ℚ) / 1152921504606846976, (181199920359307 : ℚ) / 1152921504606846976⟩, ⟨(-202492721640939 : ℚ) / 288230376151711744, (-805314554870245 : ℚ) / 1152921504606846976⟩, ⟨(-71774340898207 : ℚ) / 144115188075855872, (-534888325288359 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg2Trace.Q3.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
