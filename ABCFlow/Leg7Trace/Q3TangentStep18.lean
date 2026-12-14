/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState19
import ABCFlow.Leg7Data.Q3TangentState18
import ABCFlow.Leg7Trace.Q3Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(964495659583 : ℚ) / 576460752303423488, (2201005523725 : ℚ) / 1152921504606846976⟩, ⟨(-111125150473 : ℚ) / 288230376151711744, (-94375380709 : ℚ) / 288230376151711744⟩, ⟨(2195930235191 : ℚ) / 1152921504606846976, (1199795086729 : ℚ) / 576460752303423488⟩], ![⟨(-48652153244725 : ℚ) / 576460752303423488, (-41522527209173 : ℚ) / 576460752303423488⟩, ⟨(-495813175866973 : ℚ) / 1152921504606846976, (-465930707435391 : ℚ) / 1152921504606846976⟩, ⟨(-234323273440297 : ℚ) / 576460752303423488, (-439741017641951 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg7Trace.Q3.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
