/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState51
import ABCFlow.Leg3Data.Q3TangentState50
import ABCFlow.Leg3Trace.Q3Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(157468217783229 : ℚ) / 1152921504606846976, (184428658851263 : ℚ) / 1152921504606846976⟩, ⟨(-141900162016605 : ℚ) / 1152921504606846976, (-118541808057971 : ℚ) / 1152921504606846976⟩, ⟨(114507573809407 : ℚ) / 1152921504606846976, (135440854352643 : ℚ) / 1152921504606846976⟩], ![⟨(119290818320611 : ℚ) / 144115188075855872, (1126004853535829 : ℚ) / 1152921504606846976⟩, ⟨(-21210412225161 : ℚ) / 18014398509481984, (-1224913002474835 : ℚ) / 1152921504606846976⟩, ⟨(340747261929441 : ℚ) / 1152921504606846976, (511481380594203 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg3Trace.Q3.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
