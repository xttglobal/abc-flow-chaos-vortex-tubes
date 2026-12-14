/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState111
import ABCFlow.Leg4Data.Q1TangentState110
import ABCFlow.Leg4Trace.Q1Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-7686834300719 : ℚ) / 576460752303423488, (7495505686475 : ℚ) / 1152921504606846976⟩, ⟨(-105595177558221 : ℚ) / 288230376151711744, (-359207780577539 : ℚ) / 1152921504606846976⟩, ⟨(-60288862469979 : ℚ) / 144115188075855872, (-210500387963607 : ℚ) / 576460752303423488⟩], ![⟨(44051357066133 : ℚ) / 1152921504606846976, (31285129134671 : ℚ) / 288230376151711744⟩, ⟨(-734865007487959 : ℚ) / 576460752303423488, (-1236889546107185 : ℚ) / 1152921504606846976⟩, ⟨(-102634433371143 : ℚ) / 72057594037927936, (-178347144556943 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg4Trace.Q1.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
