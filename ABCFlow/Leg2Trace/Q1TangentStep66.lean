/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState67
import ABCFlow.Leg2Data.Q1TangentState66
import ABCFlow.Leg2Trace.Q1Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(469901044031183 : ℚ) / 1152921504606846976, (261919442587353 : ℚ) / 576460752303423488⟩, ⟨(-502844764766841 : ℚ) / 1152921504606846976, (-226293041387541 : ℚ) / 576460752303423488⟩, ⟨(37646582048335 : ℚ) / 144115188075855872, (358924647748199 : ℚ) / 1152921504606846976⟩], ![⟨(661213997230813 : ℚ) / 288230376151711744, (748656845106601 : ℚ) / 288230376151711744⟩, ⟨(-3249905410110465 : ℚ) / 1152921504606846976, (-2907305260818663 : ℚ) / 1152921504606846976⟩, ⟨(2108461728800455 : ℚ) / 1152921504606846976, (304589175239643 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg2Trace.Q1.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
