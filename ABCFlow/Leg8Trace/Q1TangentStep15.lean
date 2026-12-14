/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState16
import ABCFlow.Leg8Data.Q1TangentState15
import ABCFlow.Leg8Trace.Q1Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(323513411267 : ℚ) / 288230376151711744, (382583215675 : ℚ) / 288230376151711744⟩, ⟨(-698818450963 : ℚ) / 1152921504606846976, (-567273174785 : ℚ) / 1152921504606846976⟩, ⟨(1853380087027 : ℚ) / 1152921504606846976, (499354142631 : ℚ) / 288230376151711744⟩], ![⟨(-146246013382585 : ℚ) / 1152921504606846976, (-126578830980191 : ℚ) / 1152921504606846976⟩, ⟨(-12644268784431 : ℚ) / 36028797018963968, (-377648770390661 : ℚ) / 1152921504606846976⟩, ⟨(-92994784399451 : ℚ) / 288230376151711744, (-10757920071377 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg8Trace.Q1.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
