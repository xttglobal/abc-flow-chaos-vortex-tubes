/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState83
import ABCFlow.Leg4Data.Q1TangentState82
import ABCFlow.Leg4Trace.Q1Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(28409657600387 : ℚ) / 288230376151711744, (7797811022023 : ℚ) / 72057594037927936⟩, ⟨(-251478390534831 : ℚ) / 1152921504606846976, (-231617263886367 : ℚ) / 1152921504606846976⟩, ⟨(-34231319230633 : ℚ) / 144115188075855872, (-239417680864073 : ℚ) / 1152921504606846976⟩], ![⟨(44256701467323 : ℚ) / 144115188075855872, (51742189471115 : ℚ) / 144115188075855872⟩, ⟨(-1014107960876449 : ℚ) / 1152921504606846976, (-959336488217633 : ℚ) / 1152921504606846976⟩, ⟨(-95996941674839 : ℚ) / 144115188075855872, (-314531352181239 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg4Trace.Q1.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
