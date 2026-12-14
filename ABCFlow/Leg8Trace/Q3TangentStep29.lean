/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState30
import ABCFlow.Leg8Data.Q3TangentState29
import ABCFlow.Leg8Trace.Q3Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(2080952262597 : ℚ) / 288230376151711744, (1189810894945 : ℚ) / 144115188075855872⟩, ⟨(-2767802005631 : ℚ) / 1152921504606846976, (-2170491293761 : ℚ) / 1152921504606846976⟩, ⟨(6840048777537 : ℚ) / 1152921504606846976, (7615840725711 : ℚ) / 1152921504606846976⟩], ![⟨(135358397757 : ℚ) / 36028797018963968, (3235833433361 : ℚ) / 288230376151711744⟩, ⟨(-753434867303957 : ℚ) / 1152921504606846976, (-734138082912989 : ℚ) / 1152921504606846976⟩, ⟨(-689451168054313 : ℚ) / 1152921504606846976, (-337658143222505 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg8Trace.Q3.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
