/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState15
import ABCFlow.Leg2Data.Q2TangentState14
import ABCFlow.Leg2Trace.Q2Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(116810049167 : ℚ) / 144115188075855872, (566815670561 : ℚ) / 576460752303423488⟩, ⟨(-180647644671 : ℚ) / 288230376151711744, (-591603754511 : ℚ) / 1152921504606846976⟩, ⟨(189938283359 : ℚ) / 144115188075855872, (406385084815 : ℚ) / 288230376151711744⟩], ![⟨(-83013682577267 : ℚ) / 576460752303423488, (-144410043470221 : ℚ) / 1152921504606846976⟩, ⟨(-377503704509587 : ℚ) / 1152921504606846976, (-175439619071281 : ℚ) / 576460752303423488⟩, ⟨(-171757227526127 : ℚ) / 576460752303423488, (-315610785431843 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg2Trace.Q2.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
