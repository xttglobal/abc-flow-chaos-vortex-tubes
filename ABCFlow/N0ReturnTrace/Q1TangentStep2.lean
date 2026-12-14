/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState3
import ABCFlow.N0ReturnTrace.Q1TangentStep1
import ABCFlow.N0ReturnTrace.Q1Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-780542528407 : ℚ) / 1152921504606846976, (-11662868539 : ℚ) / 18014398509481984⟩, ⟨(-498298552413 : ℚ) / 288230376151711744, (-1900158212269 : ℚ) / 1152921504606846976⟩, ⟨(448439676175 : ℚ) / 1152921504606846976, (168954998927 : ℚ) / 288230376151711744⟩], ![⟨(-378964673768881 : ℚ) / 1152921504606846976, (-376933292740653 : ℚ) / 1152921504606846976⟩, ⟨(37477829647683 : ℚ) / 1152921504606846976, (86065407811797 : ℚ) / 1152921504606846976⟩, ⟨(-39205825045165 : ℚ) / 1152921504606846976, (-3148720464209 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.N0ReturnTrace.Q1.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
