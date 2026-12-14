/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState41
import ABCFlow.Leg3Data.Q1TangentState40
import ABCFlow.Leg3Trace.Q1Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(16443849842039 : ℚ) / 576460752303423488, (4792290248959 : ℚ) / 144115188075855872⟩, ⟨(-11241860840843 : ℚ) / 576460752303423488, (-9281825247671 : ℚ) / 576460752303423488⟩, ⟨(2814102251359 : ℚ) / 144115188075855872, (819329480875 : ℚ) / 36028797018963968⟩], ![⟨(88110475996209 : ℚ) / 576460752303423488, (26311832711657 : ℚ) / 144115188075855872⟩, ⟨(-811327454805915 : ℚ) / 1152921504606846976, (-804963662801915 : ℚ) / 1152921504606846976⟩, ⟨(-134283483829527 : ℚ) / 288230376151711744, (-491912808058375 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg3Trace.Q1.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
