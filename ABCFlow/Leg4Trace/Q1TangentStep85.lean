/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState86
import ABCFlow.Leg4Data.Q1TangentState85
import ABCFlow.Leg4Trace.Q1Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(76537751382113 : ℚ) / 1152921504606846976, (22755244023847 : ℚ) / 288230376151711744⟩, ⟨(-86135953563609 : ℚ) / 288230376151711744, (-38325907946995 : ℚ) / 144115188075855872⟩, ⟨(-392161176035353 : ℚ) / 1152921504606846976, (-87146190656441 : ℚ) / 288230376151711744⟩], ![⟨(201322587242057 : ℚ) / 1152921504606846976, (130253650384535 : ℚ) / 576460752303423488⟩, ⟨(-1290827241091653 : ℚ) / 1152921504606846976, (-1164583393739605 : ℚ) / 1152921504606846976⟩, ⟨(-1207106973208687 : ℚ) / 1152921504606846976, (-1039526547967205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg4Trace.Q1.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
