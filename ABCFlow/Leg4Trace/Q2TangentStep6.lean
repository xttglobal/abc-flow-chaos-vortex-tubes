/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState7
import ABCFlow.Leg4Data.Q2TangentState6
import ABCFlow.Leg4Trace.Q2Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-207690915983 : ℚ) / 576460752303423488, (-149870655293 : ℚ) / 576460752303423488⟩, ⟨(-1591939253077 : ℚ) / 1152921504606846976, (-1511613799503 : ℚ) / 1152921504606846976⟩, ⟨(899336482407 : ℚ) / 1152921504606846976, (996309713079 : ℚ) / 1152921504606846976⟩], ![⟨(-351300273346139 : ℚ) / 1152921504606846976, (-332869268410861 : ℚ) / 1152921504606846976⟩, ⟨(-4397243478283 : ℚ) / 36028797018963968, (-96906463310443 : ℚ) / 1152921504606846976⟩, ⟨(-60396411331451 : ℚ) / 576460752303423488, (-48090168140567 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg4Trace.Q2.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
