/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState48
import ABCFlow.Leg4Data.Q0TangentState47
import ABCFlow.Leg4Trace.Q0Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(92496048367209 : ℚ) / 1152921504606846976, (54268072286003 : ℚ) / 576460752303423488⟩, ⟨(-77809909570043 : ℚ) / 1152921504606846976, (-32358835316645 : ℚ) / 576460752303423488⟩, ⟨(65697429646569 : ℚ) / 1152921504606846976, (77862204571817 : ℚ) / 1152921504606846976⟩], ![⟨(472551108400433 : ℚ) / 1152921504606846976, (140157738666245 : ℚ) / 288230376151711744⟩, ⟨(-233526341544119 : ℚ) / 288230376151711744, (-883470379753675 : ℚ) / 1152921504606846976⟩, ⟨(-130483083973111 : ℚ) / 1152921504606846976, (-15692961679687 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg4Trace.Q0.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
