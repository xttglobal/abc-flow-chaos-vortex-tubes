/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState163
import ABCFlow.Leg6Data.Q0TangentState162
import ABCFlow.Leg6Trace.Q0Step162

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step162 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step162
  inputBox := box162
  outputBox := box163
  tubeBox := ![![⟨(133341322011961 : ℚ) / 576460752303423488, (78822008389921 : ℚ) / 288230376151711744⟩, ⟨(1380098316866931 : ℚ) / 1152921504606846976, (1554478931691559 : ℚ) / 1152921504606846976⟩, ⟨(1483276523903283 : ℚ) / 1152921504606846976, (1661768269534643 : ℚ) / 1152921504606846976⟩], ![⟨(-599983050751727 : ℚ) / 1152921504606846976, (-447071129874899 : ℚ) / 1152921504606846976⟩, ⟨(-980701164796185 : ℚ) / 288230376151711744, (-1720584711575733 : ℚ) / 576460752303423488⟩, ⟨(-3940143646983965 : ℚ) / 1152921504606846976, (-1726732826223387 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step162_accepted : step162.check = true := by
  apply step162.check_of_parts ABCFlow.Leg6Trace.Q0.step162_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
