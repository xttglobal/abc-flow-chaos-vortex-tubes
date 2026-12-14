/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState32
import ABCFlow.N0ReturnData.Q1TangentState31
import ABCFlow.N0ReturnTrace.Q1Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(10292778764727 : ℚ) / 1152921504606846976, (11818690900169 : ℚ) / 1152921504606846976⟩, ⟨(-4169260609309 : ℚ) / 1152921504606846976, (-3318362335791 : ℚ) / 1152921504606846976⟩, ⟨(8025421830791 : ℚ) / 1152921504606846976, (281098454877 : ℚ) / 36028797018963968⟩], ![⟨(21846235303479 : ℚ) / 1152921504606846976, (31990695790877 : ℚ) / 1152921504606846976⟩, ⟨(-773540593040461 : ℚ) / 1152921504606846976, (-759141484775977 : ℚ) / 1152921504606846976⟩, ⟨(-86594988020333 : ℚ) / 144115188075855872, (-685967021289633 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.N0ReturnTrace.Q1.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
