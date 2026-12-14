/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState41
import ABCFlow.Leg3Data.Q2TangentState40
import ABCFlow.Leg3Trace.Q2Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(32873092077011 : ℚ) / 1152921504606846976, (19160443242713 : ℚ) / 576460752303423488⟩, ⟨(-22468077293935 : ℚ) / 1152921504606846976, (-4637676809735 : ℚ) / 288230376151711744⟩, ⟨(22501670451243 : ℚ) / 1152921504606846976, (26204972561895 : ℚ) / 1152921504606846976⟩], ![⟨(88326852006327 : ℚ) / 576460752303423488, (105497740749325 : ℚ) / 576460752303423488⟩, ⟨(-203054576199449 : ℚ) / 288230376151711744, (-402903159305785 : ℚ) / 576460752303423488⟩, ⟨(-33593859561515 : ℚ) / 72057594037927936, (-30765151235779 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg3Trace.Q2.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
