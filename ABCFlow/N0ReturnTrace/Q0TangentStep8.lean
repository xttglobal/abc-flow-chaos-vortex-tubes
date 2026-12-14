/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState9
import ABCFlow.N0ReturnData.Q0TangentState8
import ABCFlow.N0ReturnTrace.Q0Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-200129888035 : ℚ) / 1152921504606846976, (-6332137241 : ℚ) / 576460752303423488⟩, ⟨(-107872260563 : ℚ) / 72057594037927936, (-1565572994621 : ℚ) / 1152921504606846976⟩, ⟨(316093409859 : ℚ) / 288230376151711744, (663390698517 : ℚ) / 576460752303423488⟩], ![⟨(-311433015403597 : ℚ) / 1152921504606846976, (-286286870452775 : ℚ) / 1152921504606846976⟩, ⟨(-211956277846463 : ℚ) / 1152921504606846976, (-175233579265609 : ℚ) / 1152921504606846976⟩, ⟨(-43557991819281 : ℚ) / 288230376151711744, (-36515327428845 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.N0ReturnTrace.Q0.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
