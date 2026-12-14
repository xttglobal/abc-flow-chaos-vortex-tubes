/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState104
import ABCFlow.Leg2Data.Q3TangentState103
import ABCFlow.Leg2Trace.Q3Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-139570907306089 : ℚ) / 1152921504606846976, (-55558855090097 : ℚ) / 576460752303423488⟩, ⟨(-738773709943039 : ℚ) / 1152921504606846976, (-645886071783799 : ℚ) / 1152921504606846976⟩, ⟨(-798507189744021 : ℚ) / 1152921504606846976, (-351609404074023 : ℚ) / 576460752303423488⟩], ![⟨(-108673323819861 : ℚ) / 288230376151711744, (-78789475182173 : ℚ) / 288230376151711744⟩, ⟨(-722572722763003 : ℚ) / 288230376151711744, (-2516372994044211 : ℚ) / 1152921504606846976⟩, ⟨(-3024555665167425 : ℚ) / 1152921504606846976, (-661880979401519 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg2Trace.Q3.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
