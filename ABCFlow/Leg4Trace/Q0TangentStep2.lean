/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState3
import ABCFlow.Leg4Trace.Q0TangentStep1
import ABCFlow.Leg4Trace.Q0Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-319860739607 : ℚ) / 576460752303423488, (-76476264225 : ℚ) / 144115188075855872⟩, ⟨(-811179693815 : ℚ) / 576460752303423488, (-1546071877561 : ℚ) / 1152921504606846976⟩, ⟨(364765210757 : ℚ) / 1152921504606846976, (137430286121 : ℚ) / 288230376151711744⟩], ![⟨(-189241890119233 : ℚ) / 576460752303423488, (-376427796815193 : ℚ) / 1152921504606846976⟩, ⟨(2425963376789 : ℚ) / 72057594037927936, (10919817972009 : ℚ) / 144115188075855872⟩, ⟨(-19819018288685 : ℚ) / 576460752303423488, (-25487279662309 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg4Trace.Q0.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
