/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState106
import ABCFlow.Leg3Data.Q0TangentState105
import ABCFlow.Leg3Trace.Q0Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-85928158614327 : ℚ) / 1152921504606846976, (-60142214028707 : ℚ) / 1152921504606846976⟩, ⟨(-558627695522473 : ℚ) / 1152921504606846976, (-481654779019731 : ℚ) / 1152921504606846976⟩, ⟨(-610661656260951 : ℚ) / 1152921504606846976, (-530556669105599 : ℚ) / 1152921504606846976⟩], ![⟨(-59010695489805 : ℚ) / 288230376151711744, (-63246365591623 : ℚ) / 576460752303423488⟩, ⟨(-2276892514019377 : ℚ) / 1152921504606846976, (-1953920503997951 : ℚ) / 1152921504606846976⟩, ⟨(-2406707626783155 : ℚ) / 1152921504606846976, (-2079313370417127 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg3Trace.Q0.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
