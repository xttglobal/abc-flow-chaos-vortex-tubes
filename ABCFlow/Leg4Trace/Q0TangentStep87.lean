/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState88
import ABCFlow.Leg4Data.Q0TangentState87
import ABCFlow.Leg4Trace.Q0Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(42084039184695 : ℚ) / 1152921504606846976, (61162076866951 : ℚ) / 1152921504606846976⟩, ⟨(-441884910438281 : ℚ) / 1152921504606846976, (-97131208505779 : ℚ) / 288230376151711744⟩, ⟨(-963416277023 : ℚ) / 2251799813685248, (-3431078960867 : ℚ) / 9007199254740992⟩], ![⟨(76924177537867 : ℚ) / 1152921504606846976, (73067072855703 : ℚ) / 576460752303423488⟩, ⟨(-1597555973337319 : ℚ) / 1152921504606846976, (-353584767984741 : ℚ) / 288230376151711744⟩, ⟨(-1560652850391897 : ℚ) / 1152921504606846976, (-1357880750802807 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg4Trace.Q0.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
