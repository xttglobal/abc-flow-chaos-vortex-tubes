/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState99
import ABCFlow.Leg7Data.Q3TangentState98
import ABCFlow.Leg7Trace.Q3Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-36484481734759 : ℚ) / 144115188075855872, (-138504533063583 : ℚ) / 576460752303423488⟩, ⟨(-344304353466485 : ℚ) / 288230376151711744, (-674978284841351 : ℚ) / 576460752303423488⟩, ⟨(-718718871767701 : ℚ) / 576460752303423488, (-702731578573735 : ℚ) / 576460752303423488⟩], ![⟨(-488325782310099 : ℚ) / 576460752303423488, (-935280844903457 : ℚ) / 1152921504606846976⟩, ⟨(-4934813563256635 : ℚ) / 1152921504606846976, (-4805905413572835 : ℚ) / 1152921504606846976⟩, ⟨(-2500741227552155 : ℚ) / 576460752303423488, (-303211665518469 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg7Trace.Q3.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
