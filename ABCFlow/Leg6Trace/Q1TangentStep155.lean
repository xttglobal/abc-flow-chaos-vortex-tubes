/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState156
import ABCFlow.Leg6Data.Q1TangentState155
import ABCFlow.Leg6Trace.Q1Step155

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step155 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step155
  inputBox := box155
  outputBox := box156
  tubeBox := ![![⟨(310830888861499 : ℚ) / 1152921504606846976, (363951717058713 : ℚ) / 1152921504606846976⟩, ⟨(1780989288117197 : ℚ) / 1152921504606846976, (241342318047603 : ℚ) / 144115188075855872⟩, ⟨(1845517404099943 : ℚ) / 1152921504606846976, (499261313552203 : ℚ) / 288230376151711744⟩], ![⟨(-900612647119425 : ℚ) / 1152921504606846976, (-786581590357845 : ℚ) / 1152921504606846976⟩, ⟨(-607256715740147 : ℚ) / 144115188075855872, (-553509712673249 : ℚ) / 144115188075855872⟩, ⟨(-591035535234245 : ℚ) / 144115188075855872, (-2139791210667211 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step155_accepted : step155.check = true := by
  apply step155.check_of_parts ABCFlow.Leg6Trace.Q1.step155_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
