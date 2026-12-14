/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState119
import ABCFlow.Leg4Data.Q1TangentState118
import ABCFlow.Leg4Trace.Q1Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(131715550170513 : ℚ) / 1152921504606846976, (158442976295489 : ℚ) / 1152921504606846976⟩, ⟨(-10387598047315 : ℚ) / 144115188075855872, (-10263433470821 : ℚ) / 288230376151711744⟩, ⟨(-296704288348189 : ℚ) / 1152921504606846976, (-286885435672447 : ℚ) / 1152921504606846976⟩], ![⟨(280676965255527 : ℚ) / 576460752303423488, (676246645658093 : ℚ) / 1152921504606846976⟩, ⟨(-229603730253101 : ℚ) / 1152921504606846976, (-55910646229829 : ℚ) / 1152921504606846976⟩, ⟨(-561948159446933 : ℚ) / 576460752303423488, (-263824792184453 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg4Trace.Q1.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
