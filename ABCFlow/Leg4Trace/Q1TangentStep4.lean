/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState5
import ABCFlow.Leg4Data.Q1TangentState4
import ABCFlow.Leg4Trace.Q1Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-284548179451 : ℚ) / 576460752303423488, (-126080379693 : ℚ) / 288230376151711744⟩, ⟨(-1652290840155 : ℚ) / 1152921504606846976, (-1621866651901 : ℚ) / 1152921504606846976⟩, ⟨(339064071573 : ℚ) / 576460752303423488, (414834461139 : ℚ) / 576460752303423488⟩], ![⟨(-46643572331575 : ℚ) / 144115188075855872, (-364585473484929 : ℚ) / 1152921504606846976⟩, ⟨(-56062865786399 : ℚ) / 1152921504606846976, (-980533041895 : ℚ) / 144115188075855872⟩, ⟨(-74604881430587 : ℚ) / 1152921504606846976, (-55751743101655 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg4Trace.Q1.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
