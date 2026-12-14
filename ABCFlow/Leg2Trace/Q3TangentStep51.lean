/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState52
import ABCFlow.Leg2Data.Q3TangentState51
import ABCFlow.Leg2Trace.Q3Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(98904851154403 : ℚ) / 576460752303423488, (115623542100629 : ℚ) / 576460752303423488⟩, ⟨(-90890129223971 : ℚ) / 576460752303423488, (-76125963385063 : ℚ) / 576460752303423488⟩, ⟨(36283633169497 : ℚ) / 288230376151711744, (171286328285713 : ℚ) / 1152921504606846976⟩], ![⟨(1143374911055337 : ℚ) / 1152921504606846976, (1345726052828129 : ℚ) / 1152921504606846976⟩, ⟨(-1536697112972359 : ℚ) / 1152921504606846976, (-686129711197157 : ℚ) / 576460752303423488⟩, ⟨(525712226321659 : ℚ) / 1152921504606846976, (722983103599371 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg2Trace.Q3.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
