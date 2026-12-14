/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState25
import ABCFlow.Leg2Data.Q2TangentState24
import ABCFlow.Leg2Trace.Q2Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(959934998217 : ℚ) / 288230376151711744, (272214314353 : ℚ) / 72057594037927936⟩, ⟨(-340570098175 : ℚ) / 576460752303423488, (-66010215663 : ℚ) / 144115188075855872⟩, ⟨(906020030887 : ℚ) / 288230376151711744, (3997831975105 : ℚ) / 1152921504606846976⟩], ![⟨(-35278045883203 : ℚ) / 1152921504606846976, (-6698063095917 : ℚ) / 288230376151711744⟩, ⟨(-646804667278283 : ℚ) / 1152921504606846976, (-155125500131793 : ℚ) / 288230376151711744⟩, ⟨(-604164315281663 : ℚ) / 1152921504606846976, (-72481717106123 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg2Trace.Q2.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
