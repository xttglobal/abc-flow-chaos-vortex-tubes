/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState85
import ABCFlow.Leg3Data.Q0TangentState84
import ABCFlow.Leg3Trace.Q0Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(15349478124757 : ℚ) / 288230376151711744, (38142503638987 : ℚ) / 576460752303423488⟩, ⟨(-327826866441155 : ℚ) / 1152921504606846976, (-145395110832171 : ℚ) / 576460752303423488⟩, ⟨(-11620345132047 : ℚ) / 36028797018963968, (-41353282423133 : ℚ) / 144115188075855872⟩], ![⟨(43025063144317 : ℚ) / 288230376151711744, (239351184581879 : ℚ) / 1152921504606846976⟩, ⟨(-1427623638908041 : ℚ) / 1152921504606846976, (-641929625662681 : ℚ) / 576460752303423488⟩, ⟨(-167691554108211 : ℚ) / 144115188075855872, (-145020709484075 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg3Trace.Q0.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
