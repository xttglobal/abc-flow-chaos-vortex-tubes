/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState26
import ABCFlow.Leg7Data.Q2TangentState25
import ABCFlow.Leg7Trace.Q2Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(4630748417629 : ℚ) / 1152921504606846976, (5248578946477 : ℚ) / 1152921504606846976⟩, ⟨(-922752144439 : ℚ) / 1152921504606846976, (-721367075735 : ℚ) / 1152921504606846976⟩, ⟨(2117716133177 : ℚ) / 576460752303423488, (4675424148641 : ℚ) / 1152921504606846976⟩], ![⟨(-3432571783365 : ℚ) / 144115188075855872, (-9762609757729 : ℚ) / 576460752303423488⟩, ⟨(-175769790556837 : ℚ) / 288230376151711744, (-673912581716253 : ℚ) / 1152921504606846976⟩, ⟨(-165501259170077 : ℚ) / 288230376151711744, (-317712500331123 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg7Trace.Q2.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
