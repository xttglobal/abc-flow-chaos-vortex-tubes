/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState95
import ABCFlow.Leg7Data.Q0TangentState94
import ABCFlow.Leg7Trace.Q0Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-54595554201213 : ℚ) / 288230376151711744, (-88703330325797 : ℚ) / 576460752303423488⟩, ⟨(-307790279168177 : ℚ) / 288230376151711744, (-1118395768833527 : ℚ) / 1152921504606846976⟩, ⟨(-1267336981345501 : ℚ) / 1152921504606846976, (-1156535606748931 : ℚ) / 1152921504606846976⟩], ![⟨(-390195506721377 : ℚ) / 576460752303423488, (-648288150988827 : ℚ) / 1152921504606846976⟩, ⟨(-2183102654104033 : ℚ) / 576460752303423488, (-3950731058767181 : ℚ) / 1152921504606846976⟩, ⟨(-4319601198337585 : ℚ) / 1152921504606846976, (-3900455347378187 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg7Trace.Q0.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
