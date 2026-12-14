/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState26
import ABCFlow.N0ReturnData.Q2TangentState25
import ABCFlow.N0ReturnTrace.Q2Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(2339845067745 : ℚ) / 576460752303423488, (5315012493841 : ℚ) / 1152921504606846976⟩, ⟨(-238022891145 : ℚ) / 288230376151711744, (-45710756589 : ℚ) / 72057594037927936⟩, ⟨(4295623273133 : ℚ) / 1152921504606846976, (593075903623 : ℚ) / 144115188075855872⟩], ![⟨(-13568459210257 : ℚ) / 576460752303423488, (-9515812816487 : ℚ) / 576460752303423488⟩, ⟨(-167704262400811 : ℚ) / 288230376151711744, (-645472967630097 : ℚ) / 1152921504606846976⟩, ⟨(-78162047761159 : ℚ) / 144115188075855872, (-602365639290021 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.N0ReturnTrace.Q2.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
