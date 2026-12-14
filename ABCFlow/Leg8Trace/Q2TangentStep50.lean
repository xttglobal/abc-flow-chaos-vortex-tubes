/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState51
import ABCFlow.Leg8Data.Q2TangentState50
import ABCFlow.Leg8Trace.Q2Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(96050480840739 : ℚ) / 576460752303423488, (224971464992835 : ℚ) / 1152921504606846976⟩, ⟨(-86422202747547 : ℚ) / 576460752303423488, (-144391156954065 : ℚ) / 1152921504606846976⟩, ⟨(139418163899671 : ℚ) / 1152921504606846976, (164887873133229 : ℚ) / 1152921504606846976⟩], ![⟨(482605761506067 : ℚ) / 576460752303423488, (142351429471705 : ℚ) / 144115188075855872⟩, ⟨(-171640576451023 : ℚ) / 144115188075855872, (-1239153703431993 : ℚ) / 1152921504606846976⟩, ⟨(85470204921739 : ℚ) / 288230376151711744, (257147243353023 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg8Trace.Q2.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
