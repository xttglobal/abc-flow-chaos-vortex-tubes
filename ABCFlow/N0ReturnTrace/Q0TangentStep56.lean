/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState57
import ABCFlow.N0ReturnData.Q0TangentState56
import ABCFlow.N0ReturnTrace.Q0Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(221497297373111 : ℚ) / 576460752303423488, (251212338691505 : ℚ) / 576460752303423488⟩, ⟨(-217174096357433 : ℚ) / 576460752303423488, (-188130833401177 : ℚ) / 576460752303423488⟩, ⟨(84577145454431 : ℚ) / 288230376151711744, (385818629770565 : ℚ) / 1152921504606846976⟩], ![⟨(2413498706156359 : ℚ) / 1152921504606846976, (171838648164437 : ℚ) / 72057594037927936⟩, ⟨(-1407997600129615 : ℚ) / 576460752303423488, (-2493182996640613 : ℚ) / 1152921504606846976⟩, ⟨(874246628186975 : ℚ) / 576460752303423488, (516235944766297 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.N0ReturnTrace.Q0.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
