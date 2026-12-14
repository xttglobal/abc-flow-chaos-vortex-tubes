/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState80
import ABCFlow.Leg4Data.Q2TangentState79
import ABCFlow.Leg4Trace.Q2Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(36175310856817 : ℚ) / 288230376151711744, (158694312363413 : ℚ) / 1152921504606846976⟩, ⟨(-104340683614999 : ℚ) / 576460752303423488, (-203446703440081 : ℚ) / 1152921504606846976⟩, ⟨(-176041429264211 : ℚ) / 1152921504606846976, (-35947173104003 : ℚ) / 288230376151711744⟩], ![⟨(517513570745853 : ℚ) / 1152921504606846976, (602446704463257 : ℚ) / 1152921504606846976⟩, ⟨(-484543589820119 : ℚ) / 576460752303423488, (-922800769304775 : ℚ) / 1152921504606846976⟩, ⟨(-382805213821627 : ℚ) / 1152921504606846976, (-238691281197209 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg4Trace.Q2.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
