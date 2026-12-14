/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState108
import ABCFlow.Leg4Data.Q2TangentState107
import ABCFlow.Leg4Trace.Q2Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-86420836898347 : ℚ) / 1152921504606846976, (-57686826961985 : ℚ) / 1152921504606846976⟩, ⟨(-626994578932451 : ℚ) / 1152921504606846976, (-539440596506923 : ℚ) / 1152921504606846976⟩, ⟨(-342962346029281 : ℚ) / 576460752303423488, (-297795142575761 : ℚ) / 576460752303423488⟩], ![⟨(-202714072004377 : ℚ) / 1152921504606846976, (-97464546681971 : ℚ) / 1152921504606846976⟩, ⟨(-548193582087391 : ℚ) / 288230376151711744, (-1873569876712415 : ℚ) / 1152921504606846976⟩, ⟨(-291301238211935 : ℚ) / 144115188075855872, (-251116254377855 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg4Trace.Q2.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
