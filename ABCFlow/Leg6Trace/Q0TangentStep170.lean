/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState171
import ABCFlow.Leg6Data.Q0TangentState170
import ABCFlow.Leg6Trace.Q0Step170

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step170 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step170
  inputBox := box170
  outputBox := box171
  tubeBox := ![![⟨(-26396263180837 : ℚ) / 1152921504606846976, (7382656711743 : ℚ) / 1152921504606846976⟩, ⟨(31061144668073 : ℚ) / 72057594037927936, (587764673883431 : ℚ) / 1152921504606846976⟩, ⟨(287739049023139 : ℚ) / 576460752303423488, (664625932931043 : ℚ) / 1152921504606846976⟩], ![⟨(100482650780917 : ℚ) / 576460752303423488, (291955040628143 : ℚ) / 1152921504606846976⟩, ⟨(-191139929012013 : ℚ) / 144115188075855872, (-1270284069148969 : ℚ) / 1152921504606846976⟩, ⟨(-396239559579059 : ℚ) / 288230376151711744, (-168686405472411 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step170_accepted : step170.check = true := by
  apply step170.check_of_parts ABCFlow.Leg6Trace.Q0.step170_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
