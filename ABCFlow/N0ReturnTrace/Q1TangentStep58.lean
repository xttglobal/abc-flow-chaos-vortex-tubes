/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState59
import ABCFlow.N0ReturnData.Q1TangentState58
import ABCFlow.N0ReturnTrace.Q1Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(555976314263165 : ℚ) / 1152921504606846976, (615753218641313 : ℚ) / 1152921504606846976⟩, ⟨(-274636087453141 : ℚ) / 576460752303423488, (-489321995215203 : ℚ) / 1152921504606846976⟩, ⟨(428093948272653 : ℚ) / 1152921504606846976, (237905781345817 : ℚ) / 576460752303423488⟩], ![⟨(3046577315208365 : ℚ) / 1152921504606846976, (1693227426259139 : ℚ) / 576460752303423488⟩, ⟨(-3453747973097109 : ℚ) / 1152921504606846976, (-1558647624782751 : ℚ) / 576460752303423488⟩, ⟨(2351359692427671 : ℚ) / 1152921504606846976, (2672718984871661 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.N0ReturnTrace.Q1.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
