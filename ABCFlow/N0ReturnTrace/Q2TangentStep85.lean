/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState86
import ABCFlow.N0ReturnData.Q2TangentState85
import ABCFlow.N0ReturnTrace.Q2Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(12036930538299 : ℚ) / 288230376151711744, (8506670886629 : ℚ) / 144115188075855872⟩, ⟨(-53651437296241 : ℚ) / 144115188075855872, (-94522240727079 : ℚ) / 288230376151711744⟩, ⟨(-240631416049995 : ℚ) / 576460752303423488, (-107122950927155 : ℚ) / 288230376151711744⟩], ![⟨(94441321778001 : ℚ) / 1152921504606846976, (170053639641797 : ℚ) / 1152921504606846976⟩, ⟨(-51285107162197 : ℚ) / 36028797018963968, (-1459986732743561 : ℚ) / 1152921504606846976⟩, ⟨(-791230125334855 : ℚ) / 576460752303423488, (-86032490937111 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.N0ReturnTrace.Q2.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
