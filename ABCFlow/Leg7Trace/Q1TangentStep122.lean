/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState123
import ABCFlow.Leg7Data.Q1TangentState122
import ABCFlow.Leg7Trace.Q1Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(72123298241279 : ℚ) / 288230376151711744, (345535965357487 : ℚ) / 1152921504606846976⟩, ⟨(113656546453407 : ℚ) / 1152921504606846976, (178884761006803 : ℚ) / 1152921504606846976⟩, ⟨(-446221325290403 : ℚ) / 1152921504606846976, (-12279432421717 : ℚ) / 36028797018963968⟩], ![⟨(619489699362179 : ℚ) / 576460752303423488, (750837215847627 : ℚ) / 576460752303423488⟩, ⟨(593067596228861 : ℚ) / 1152921504606846976, (883180588424161 : ℚ) / 1152921504606846976⟩, ⟨(-1877217101917149 : ℚ) / 1152921504606846976, (-200937547341693 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg7Trace.Q1.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
