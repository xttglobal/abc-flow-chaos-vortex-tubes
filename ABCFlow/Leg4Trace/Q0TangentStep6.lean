/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState7
import ABCFlow.Leg4Data.Q0TangentState6
import ABCFlow.Leg4Trace.Q0Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-3245081585 : ℚ) / 9007199254740992, (-299743062119 : ℚ) / 1152921504606846976⟩, ⟨(-397976370253 : ℚ) / 288230376151711744, (-1511569649245 : ℚ) / 1152921504606846976⟩, ⟨(899465780591 : ℚ) / 1152921504606846976, (249115553431 : ℚ) / 288230376151711744⟩], ![⟨(-175665281394681 : ℚ) / 576460752303423488, (-332904834883555 : ℚ) / 1152921504606846976⟩, ⟨(-35181512301671 : ℚ) / 288230376151711744, (-96916531585085 : ℚ) / 1152921504606846976⟩, ⟨(-120703264143807 : ℚ) / 1152921504606846976, (-96098075385401 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg4Trace.Q0.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
