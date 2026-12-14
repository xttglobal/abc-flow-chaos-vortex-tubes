/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState25
import ABCFlow.Leg2Data.Q0TangentState24
import ABCFlow.Leg2Trace.Q0Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(480156669867 : ℚ) / 144115188075855872, (1089321546051 : ℚ) / 288230376151711744⟩, ⟨(-170472786449 : ℚ) / 288230376151711744, (-528548711645 : ℚ) / 1152921504606846976⟩, ⟨(1812727105377 : ℚ) / 576460752303423488, (249962302069 : ℚ) / 72057594037927936⟩], ![⟨(-35395076630949 : ℚ) / 1152921504606846976, (-26920537216035 : ℚ) / 1152921504606846976⟩, ⟨(-646346078942911 : ℚ) / 1152921504606846976, (-620100801478495 : ℚ) / 1152921504606846976⟩, ⟨(-603777086710337 : ℚ) / 1152921504606846976, (-144876718079613 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg2Trace.Q0.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
