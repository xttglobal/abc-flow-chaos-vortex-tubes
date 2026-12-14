/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState45
import ABCFlow.Leg4Data.Q0TangentState44
import ABCFlow.Leg4Trace.Q0Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(28780655378135 : ℚ) / 576460752303423488, (67407956527671 : ℚ) / 1152921504606846976⟩, ⟨(-44776749523459 : ℚ) / 1152921504606846976, (-37158684618227 : ℚ) / 1152921504606846976⟩, ⟨(19948319161279 : ℚ) / 576460752303423488, (23528620765549 : ℚ) / 576460752303423488⟩], ![⟨(284731135788989 : ℚ) / 1152921504606846976, (169315504538853 : ℚ) / 576460752303423488⟩, ⟨(-822475724406675 : ℚ) / 1152921504606846976, (-401565455384591 : ℚ) / 576460752303423488⟩, ⟨(-90322567276837 : ℚ) / 288230376151711744, (-293312377135071 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg4Trace.Q0.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
