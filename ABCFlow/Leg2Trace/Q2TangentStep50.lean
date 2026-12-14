/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState51
import ABCFlow.Leg2Data.Q2TangentState50
import ABCFlow.Leg2Trace.Q2Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(84559519170635 : ℚ) / 576460752303423488, (24754070666807 : ℚ) / 144115188075855872⟩, ⟨(-76234278040607 : ℚ) / 576460752303423488, (-31848289423405 : ℚ) / 288230376151711744⟩, ⟨(30726173330361 : ℚ) / 288230376151711744, (145331978797871 : ℚ) / 1152921504606846976⟩], ![⟨(15155531621703 : ℚ) / 18014398509481984, (1144146296808547 : ℚ) / 1152921504606846976⟩, ⟨(-1372966367660083 : ℚ) / 1152921504606846976, (-309477541039693 : ℚ) / 288230376151711744⟩, ⟨(353565902208905 : ℚ) / 1152921504606846976, (131589014933503 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg2Trace.Q2.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
