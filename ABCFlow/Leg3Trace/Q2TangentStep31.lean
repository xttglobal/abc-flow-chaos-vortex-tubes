/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState32
import ABCFlow.Leg3Data.Q2TangentState31
import ABCFlow.Leg3Trace.Q2Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(4457206711875 : ℚ) / 576460752303423488, (2559000327267 : ℚ) / 288230376151711744⟩, ⟨(-3611217993119 : ℚ) / 1152921504606846976, (-2874406330095 : ℚ) / 1152921504606846976⟩, ⟨(6950377808263 : ℚ) / 1152921504606846976, (3895218216677 : ℚ) / 576460752303423488⟩], ![⟨(5250061021409 : ℚ) / 288230376151711744, (31003103734247 : ℚ) / 1152921504606846976⟩, ⟨(-386609222191601 : ℚ) / 576460752303423488, (-189721894093723 : ℚ) / 288230376151711744⟩, ⟨(-693619993761161 : ℚ) / 1152921504606846976, (-343371632120659 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg3Trace.Q2.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
