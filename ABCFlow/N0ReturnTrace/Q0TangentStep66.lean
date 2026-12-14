/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState67
import ABCFlow.N0ReturnData.Q0TangentState66
import ABCFlow.N0ReturnTrace.Q0Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(503066308653719 : ℚ) / 1152921504606846976, (280487483273879 : ℚ) / 576460752303423488⟩, ⟨(-134622797889589 : ℚ) / 288230376151711744, (-242256591263415 : ℚ) / 576460752303423488⟩, ⟨(40237818959741 : ℚ) / 144115188075855872, (383920755566461 : ℚ) / 1152921504606846976⟩], ![⟨(2632440213885615 : ℚ) / 1152921504606846976, (745411789237897 : ℚ) / 288230376151711744⟩, ⟨(-3237475014613425 : ℚ) / 1152921504606846976, (-2895290301230361 : ℚ) / 1152921504606846976⟩, ⟨(2098298401994411 : ℚ) / 1152921504606846976, (606512795900663 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.N0ReturnTrace.Q0.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
