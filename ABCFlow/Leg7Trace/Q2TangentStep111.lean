/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState112
import ABCFlow.Leg7Data.Q2TangentState111
import ABCFlow.Leg7Trace.Q2Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(8412240120385 : ℚ) / 576460752303423488, (39499010583563 : ℚ) / 1152921504606846976⟩, ⟨(-369734561819865 : ℚ) / 1152921504606846976, (-38967031480603 : ℚ) / 144115188075855872⟩, ⟨(-220487698639721 : ℚ) / 576460752303423488, (-97216373707315 : ℚ) / 288230376151711744⟩], ![⟨(186307782575243 : ℚ) / 1152921504606846976, (269333067860265 : ℚ) / 1152921504606846976⟩, ⟨(-82961861968955 : ℚ) / 72057594037927936, (-1103744052461081 : ℚ) / 1152921504606846976⟩, ⟨(-778179121585649 : ℚ) / 576460752303423488, (-85660071726949 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg7Trace.Q2.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
