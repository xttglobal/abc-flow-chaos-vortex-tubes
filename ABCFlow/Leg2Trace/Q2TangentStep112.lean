/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState113
import ABCFlow.Leg2Data.Q2TangentState112
import ABCFlow.Leg2Trace.Q2Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(47430001627105 : ℚ) / 1152921504606846976, (64253098750693 : ℚ) / 1152921504606846976⟩, ⟨(-220306407749717 : ℚ) / 1152921504606846976, (-2825673888291 : ℚ) / 18014398509481984⟩, ⟨(-150698029320517 : ℚ) / 576460752303423488, (-68449853589853 : ℚ) / 288230376151711744⟩], ![⟨(147439397685699 : ℚ) / 576460752303423488, (182489551265049 : ℚ) / 576460752303423488⟩, ⟨(-842723140060259 : ℚ) / 1152921504606846976, (-673162819280971 : ℚ) / 1152921504606846976⟩, ⟨(-592312527297235 : ℚ) / 576460752303423488, (-135213944471147 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg2Trace.Q2.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
