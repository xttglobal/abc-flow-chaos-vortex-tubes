/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState95
import ABCFlow.Leg4Data.Q3TangentState94
import ABCFlow.Leg4Trace.Q3Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-160340192126717 : ℚ) / 1152921504606846976, (-31311009898735 : ℚ) / 288230376151711744⟩, ⟨(-257206297324827 : ℚ) / 288230376151711744, (-927431699343643 : ℚ) / 1152921504606846976⟩, ⟨(-1058622659877537 : ℚ) / 1152921504606846976, (-120070762888515 : ℚ) / 144115188075855872⟩], ![⟨(-576987620051389 : ℚ) / 1152921504606846976, (-462695892295293 : ℚ) / 1152921504606846976⟩, ⟨(-451506227502505 : ℚ) / 144115188075855872, (-810558763494489 : ℚ) / 288230376151711744⟩, ⟨(-3577060709550033 : ℚ) / 1152921504606846976, (-1604766817087289 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg4Trace.Q3.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
