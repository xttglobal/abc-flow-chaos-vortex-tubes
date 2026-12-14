/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState58
import ABCFlow.N0ReturnData.Q0TangentState57
import ABCFlow.N0ReturnTrace.Q0Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(500738121741547 : ℚ) / 1152921504606846976, (560520236185701 : ℚ) / 1152921504606846976⟩, ⟨(-492584313337927 : ℚ) / 1152921504606846976, (-216521952036821 : ℚ) / 576460752303423488⟩, ⟨(96075211245409 : ℚ) / 288230376151711744, (432122015098473 : ℚ) / 1152921504606846976⟩], ![⟨(341683282397639 : ℚ) / 144115188075855872, (1536150289483407 : ℚ) / 576460752303423488⟩, ⟨(-783850670335219 : ℚ) / 288230376151711744, (-2803090373305343 : ℚ) / 1152921504606846976⟩, ⟨(2053161160964719 : ℚ) / 1152921504606846976, (593036328800389 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.N0ReturnTrace.Q0.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
