/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState114
import ABCFlow.Leg4Data.Q1TangentState113
import ABCFlow.Leg4Trace.Q1Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(10314213988099 : ℚ) / 288230376151711744, (60190768114453 : ℚ) / 1152921504606846976⟩, ⟨(-137339780835649 : ℚ) / 576460752303423488, (-227589544967001 : ℚ) / 1152921504606846976⟩, ⟨(-179113485480369 : ℚ) / 576460752303423488, (-322227675199489 : ℚ) / 1152921504606846976⟩], ![⟨(59393413421403 : ℚ) / 288230376151711744, (38382426093709 : ℚ) / 144115188075855872⟩, ⟨(-944188264542779 : ℚ) / 1152921504606846976, (-191239405529739 : ℚ) / 288230376151711744⟩, ⟨(-1244054984157459 : ℚ) / 1152921504606846976, (-69939643957757 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg4Trace.Q1.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
