/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState67
import ABCFlow.Leg6Data.Q1TangentState66
import ABCFlow.Leg6Trace.Q1Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(-31930071761665 : ℚ) / 288230376151711744, (-15629535156249 : ℚ) / 144115188075855872⟩, ⟨(-156732999868817 : ℚ) / 1152921504606846976, (-76404161590665 : ℚ) / 576460752303423488⟩, ⟨(54394044251983 : ℚ) / 576460752303423488, (14423168311331 : ℚ) / 144115188075855872⟩], ![⟨(-561968886670461 : ℚ) / 576460752303423488, (-274903529651671 : ℚ) / 288230376151711744⟩, ⟨(-1583050608407927 : ℚ) / 1152921504606846976, (-194222191964037 : ℚ) / 144115188075855872⟩, ⟨(131247845298179 : ℚ) / 144115188075855872, (1132878692859427 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg6Trace.Q1.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
