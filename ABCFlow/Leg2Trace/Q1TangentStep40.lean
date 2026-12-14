/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState41
import ABCFlow.Leg2Data.Q1TangentState40
import ABCFlow.Leg2Trace.Q1Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(17660924136363 : ℚ) / 576460752303423488, (41175450738331 : ℚ) / 1152921504606846976⟩, ⟨(-24151170540351 : ℚ) / 1152921504606846976, (-4985003173183 : ℚ) / 288230376151711744⟩, ⟨(12086782834261 : ℚ) / 576460752303423488, (14075657528119 : ℚ) / 576460752303423488⟩], ![⟨(179788414025321 : ℚ) / 1152921504606846976, (13417848387333 : ℚ) / 72057594037927936⟩, ⟨(-407104736647415 : ℚ) / 576460752303423488, (-807347063871709 : ℚ) / 1152921504606846976⟩, ⟨(-534628303229823 : ℚ) / 1152921504606846976, (-488942797132173 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg2Trace.Q1.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
