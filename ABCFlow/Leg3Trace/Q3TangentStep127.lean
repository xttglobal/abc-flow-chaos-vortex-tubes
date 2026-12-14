/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState128
import ABCFlow.Leg3Data.Q3TangentState127
import ABCFlow.Leg3Trace.Q3Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(531393060360715 : ℚ) / 1152921504606846976, (271951873170837 : ℚ) / 576460752303423488⟩, ⟨(102907614605785 : ℚ) / 288230376151711744, (26408128721811 : ℚ) / 72057594037927936⟩, ⟨(-305362030445601 : ℚ) / 576460752303423488, (-298738854687093 : ℚ) / 576460752303423488⟩], ![⟨(2625464633534953 : ℚ) / 1152921504606846976, (1358884066055897 : ℚ) / 576460752303423488⟩, ⟨(533170594860661 : ℚ) / 288230376151711744, (2211403480998679 : ℚ) / 1152921504606846976⟩, ⟨(-3066551520186315 : ℚ) / 1152921504606846976, (-2967060175814715 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg3Trace.Q3.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
