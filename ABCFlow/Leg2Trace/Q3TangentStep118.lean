/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState119
import ABCFlow.Leg2Data.Q3TangentState118
import ABCFlow.Leg2Trace.Q3Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(153513792318245 : ℚ) / 1152921504606846976, (45763104621039 : ℚ) / 288230376151711744⟩, ⟨(-19136401392895 : ℚ) / 1152921504606846976, (10524351318111 : ℚ) / 576460752303423488⟩, ⟨(-142703483499921 : ℚ) / 576460752303423488, (-265875499515917 : ℚ) / 1152921504606846976⟩], ![⟨(742400382265563 : ℚ) / 1152921504606846976, (221827386357543 : ℚ) / 288230376151711744⟩, ⟨(13879143167993 : ℚ) / 576460752303423488, (54366230642451 : ℚ) / 288230376151711744⟩, ⟨(-318003528833099 : ℚ) / 288230376151711744, (-1151579274438587 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg2Trace.Q3.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
