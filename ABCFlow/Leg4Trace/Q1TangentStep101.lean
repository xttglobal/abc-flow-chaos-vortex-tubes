/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState102
import ABCFlow.Leg4Data.Q1TangentState101
import ABCFlow.Leg4Trace.Q1Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-117361142326925 : ℚ) / 576460752303423488, (-107681343221923 : ℚ) / 576460752303423488⟩, ⟨(-144342400385217 : ℚ) / 144115188075855872, (-267351100667385 : ℚ) / 288230376151711744⟩, ⟨(-1213923618807459 : ℚ) / 1152921504606846976, (-283137098064617 : ℚ) / 288230376151711744⟩], ![⟨(-372295654360451 : ℚ) / 576460752303423488, (-660844499729859 : ℚ) / 1152921504606846976⟩, ⟨(-1997259829361695 : ℚ) / 576460752303423488, (-229684204078471 : ℚ) / 72057594037927936⟩, ⟨(-1023624452870999 : ℚ) / 288230376151711744, (-3792010264472433 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg4Trace.Q1.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
