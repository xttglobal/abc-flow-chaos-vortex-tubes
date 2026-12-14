/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState61
import ABCFlow.Leg4Data.Q2TangentState60
import ABCFlow.Leg4Trace.Q2Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(594530680439733 : ℚ) / 1152921504606846976, (650968630514325 : ℚ) / 1152921504606846976⟩, ⟨(-593214896374727 : ℚ) / 1152921504606846976, (-267503373154645 : ℚ) / 576460752303423488⟩, ⟨(234319278802529 : ℚ) / 576460752303423488, (514553796233361 : ℚ) / 1152921504606846976⟩], ![⟨(1613664935892431 : ℚ) / 576460752303423488, (1773579654245847 : ℚ) / 576460752303423488⟩, ⟨(-1815685327761585 : ℚ) / 576460752303423488, (-826458237397363 : ℚ) / 288230376151711744⟩, ⟨(1298239387811687 : ℚ) / 576460752303423488, (5672429627313 : ℚ) / 2251799813685248⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg4Trace.Q2.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
