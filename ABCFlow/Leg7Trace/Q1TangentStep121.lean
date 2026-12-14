/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState122
import ABCFlow.Leg7Data.Q1TangentState121
import ABCFlow.Leg7Trace.Q1Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(61831016522375 : ℚ) / 288230376151711744, (296456469698055 : ℚ) / 1152921504606846976⟩, ⟨(61777934038679 : ℚ) / 1152921504606846976, (30170385452639 : ℚ) / 288230376151711744⟩, ⟨(-201479298755883 : ℚ) / 576460752303423488, (-89999346209415 : ℚ) / 288230376151711744⟩], ![⟨(1067846515920031 : ℚ) / 1152921504606846976, (40414651165095 : ℚ) / 36028797018963968⟩, ⟨(375576676559689 : ℚ) / 1152921504606846976, (9921316368009 : ℚ) / 18014398509481984⟩, ⟨(-1675541066437759 : ℚ) / 1152921504606846976, (-726436315765691 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg7Trace.Q1.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
