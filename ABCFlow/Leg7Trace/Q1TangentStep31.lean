/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState32
import ABCFlow.Leg7Data.Q1TangentState31
import ABCFlow.Leg7Trace.Q1Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(10053750957871 : ℚ) / 1152921504606846976, (11519454391439 : ℚ) / 1152921504606846976⟩, ⟨(-973307422859 : ℚ) / 288230376151711744, (-776203089983 : ℚ) / 288230376151711744⟩, ⟨(7855570735157 : ℚ) / 1152921504606846976, (1098152076379 : ℚ) / 144115188075855872⟩], ![⟨(9760766704553 : ℚ) / 576460752303423488, (29102229767447 : ℚ) / 1152921504606846976⟩, ⟨(-208065154395865 : ℚ) / 288230376151711744, (-406674223863029 : ℚ) / 576460752303423488⟩, ⟨(-757910092912005 : ℚ) / 1152921504606846976, (-746086434525905 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg7Trace.Q1.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
